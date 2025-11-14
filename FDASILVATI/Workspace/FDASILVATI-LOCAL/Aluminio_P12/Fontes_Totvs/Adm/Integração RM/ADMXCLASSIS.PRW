#INCLUDE "PROTHEUS.CH"
#INCLUDE "COLORS.CH"
#INCLUDE "ADMXCLASSIS.CH"
#DEFINE cSenhaEnc "PEvaCEkaMAmi"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³			                                                              ³±±
±±³     ROTINAS GENERICAS DE CONTEXTO FINANCEIRO/CONTABIL USADAS          ³±±
±±³		 PELA INTEGRACAO PROTHEUS X RM CLASSISNET E RM BIBLIOS			  ³±±
±±³			                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsProcBx
Dispara o processamento da baixa de titulos, replicando as informacoes para as 
tabelas do Corpore e exibindo a tela de processamento do tipo "MsgRun"

@param nSE1Rec 		Recno da SE1 referente ao titulo baixado.  
	   cGeraINT 	Gera registro na INT_TITULO (1 - Sim, 0 - Nao)
	   cROTIMPORT   Nome da rotina responsavel pela baixa (FIN070 por exemplo)
@author  Cesar A. Bianchi / Alberto Deviviente / Michelle Grecco
@version P10
@since 	 24/04/09
@return Nil
/*/
//-------------------------------------------------------------------------------------
Function ClsProcBx(nSE1Rec,cGeraINT,cROTIMPORT) 
local cRMver		:= ClsVerBsRM()

	If cRMver > "11.82.01"
		MsgRun(STR0005,STR0006,{|| ClsBxaTit2(nSE1Rec,cGeraINT,cROTIMPORT) })  //"Replicando dados da integração Protheus x Corpore"
	Else
		MsgRun(STR0005,STR0006,{|| ClsBxaTit(nSE1Rec,cGeraINT,cROTIMPORT) })  //"Replicando dados da integração Protheus x Corpore"
	EndIf
	
Return	

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsBxaTit
Replica a baixa do titulo para dentro do CorporeRM de acordo com a sua origem 
(Biblios, Classis Net)  

@param nSE1Rec 		Recno da SE1 referente ao titulo baixado.  
	   cGeraINT 	Gera registro na INT_TITULO (1 - Sim, 0 - Nao)
	   cROTIMPORT   Nome da rotina responsavel pela baixa (FIN070 por exemplo)
@author  Cesar A. Bianchi / Alberto Deviciente / Michelle Grecco
@version P10
@since 	 23/04/09
@see ClsProcBx()
@return Nil
/*/
//-------------------------------------------------------------------------------------
Function ClsBxaTit(nSE1Rec,cGeraINT,cROTIMPORT)
Local lRet  		:= .T.
Local aArea 		:= getArea()
Local nAmbTop 		:= 0
Local nAmbCLASSIS 	:= 0
Local lOk			:= .F.
Local cCodCxa		:= " "
Local cQuery 		:= " "
Local cEmpresa		:= SM0->M0_CODIGO
Local cConta		:= " "
Local cSTATUSLAN  	:= '1' //1=Baixado
Local cPROCIMPORT 	:= 'U' //U=Update
Local cFLAGSCONTA   := " "
Local cHist   		:= Replace(SE1->E1_HIST,"'","''")
Local cCliente 		:= Replace(SE1->E1_NOMCLI,"'","''")
Local cSimbolo		:= "R$"
Local cRotGrava     := cROTIMPORT
Local cOBSIMPORT	:= " "
Local nValorCancelado := 0
Local nIDContaCorrente:= 0
Local nValorSCC 	:= 0
Local cNaturezSCC 	:= ""
Local nTipoPG 		:= 2
Local aDados		:= {}
local cRMver			:= ClsVerBsRM()

Default cROTIMPORT  := " "
Default cROTGRAVA   := " "


//Valida se esta usando gestão
if  FWSizeFilial() > 2
	cEmpresa	:= CLSFILGES(SM0->M0_CODIGO,FWxFilial())[1]
EndIf

If Empty(AllTrim(cEmpresa))
	cEmpresa := "' '"	
EndIf 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona na SE1 passado como parametro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SE1')
SE1->(dbSetOrder(1))
SE1->(dbGoTo(nSE1Rec))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca a conexao com a base do Corpore³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lOk := _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)

if lOk	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seta a conexao do TOP com a base do Corpore³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCSetConn(nAmbTOP)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca o codigo da conta caixa³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cQuery := " SELECT SA6.A6_CODCXA CODCXA FROM " + retsqlname('SA6') + " SA6 "
	cQuery += " WHERE SA6.A6_FILIAL = '" + xFilial('SA6') + "'"
	cQuery += " 	AND SA6.A6_COD = '" + SE1->E1_PORTADO + "'" 
	cQuery += "		AND SA6.A6_AGENCIA = '" + SE1->E1_AGEDEP + "'"
	cQuery += "     AND SA6.A6_NUMCON = '" + SE1->E1_CONTA + "'" 
	cQuery += "     AND D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)	
	cCodCxa := TCQ->CODCXA
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seta a conexao do TOP com a base da Corpore³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCSetConn(nAmbCLASSIS)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca o Numero correto da Conta no Classis³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " SELECT NROCONTA NROCONTA FROM FCXA "
	cQuery += " WHERE CODCOLIGADA = " + cEmpresa
	cQuery += " 	AND CODCXA = '" + cCodCXA + "'"
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)
	cConta := TCQ->NROCONTA

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se eh baixa parcial³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if SE1->E1_SALDO > 0
		
		cNaturezSCC := "D" 	//D=Débito
		nTipoPG     := 2  	//2=Pagamento A MENOR
		nValorSCC 	:= SE1->E1_SALDO
		
		//Insere registro na tabela SCONTACORRENTE do Classis.NET para registrar (Debitos e Creditos)
		//Verifica se ja existe registro de PGTO. A MENOR (Debito) na tabela SCONTACORRENTE
		cQuery := "SELECT COUNT(*) TOTAL FROM SCONTACORRENTE "
		cQuery += " WHERE CODCOLIGADA = " + cEmpresa
		cQuery += " 	AND RA = '" + RTrim(SE1->E1_NUMRA) + "'"
		cQuery += " 	AND IDHABILITACAOFILIAL = '" + alltrim(str(SE1->E1_IDAPLIC)) + "'"
		cQuery += " 	AND IDLAN = '" + alltrim(str(SE1->E1_IDLAN)) + "'"
		cQuery += " 	AND CODCOLCFO = " + cEmpresa
		cQuery += "     AND CODCFO = '" + SE1->E1_CLIENTE + "'"
		cQuery += "     AND NATUREZA = 'D' "
		cQuery += "     AND TIPO = 2 "
		cQuery := ChangeQuery(cQuery)
		iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)
		
		if TCQ->TOTAL > 0
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Insere um registro de RESTITUICAO (Credito) na tabela SCONTACORRENTE³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cFLAGSCONTA := '1' //'1'=Para indicar que existe registro referente a esse titulo gerado na SCONTACORRENTE
			
			cQuery := " UPDATE SCONTACORRENTE SET VALOR = "+alltrim(str(nValorSCC))+", DATA = "+ClsQryDat(SE1->E1_BAIXA,.F.)
			cQuery += " WHERE CODCOLIGADA = " + cEmpresa
			cQuery += " 	AND RA = '" + RTrim(SE1->E1_NUMRA) + "'"
			cQuery += " 	AND IDHABILITACAOFILIAL = '" + alltrim(str(SE1->E1_IDAPLIC)) + "'"
			cQuery += " 	AND IDLAN = '" + alltrim(str(SE1->E1_IDLAN)) + "'"
			cQuery += " 	AND CODCOLCFO = " + cEmpresa
			cQuery += "     AND CODCFO = '" + SE1->E1_CLIENTE + "'"
			cQuery += "     AND NATUREZA = 'D' " //D=Debito
			cQuery += "     AND TIPO = 2  " //2=PAGTO A MENOR
			If TCSqlExec(cQuery) < 0
				Conout(TcSqlError())
				lRet := .F.
			else
				TcSqlExec( "COMMIT" )
			endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Pega os valor anteriores ja lancados (Desconto, Multa, Juros, Valor Liq.)³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cQuery := " SELECT VALORDESCONTO, VALORMULTA, VALORJUROS, VALORBAIXADO FROM FLAN "
			cQuery += "  WHERE CODCOLIGADA = " + cEmpresa 
			cQuery += "    AND IDLAN = " + alltrim(str(SE1->E1_IDLAN))
			cQuery := ChangeQuery(cQuery)
			iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)
										                  
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calcula os valor que serao atualizados na tabela FLAN (Descont, Multa, Juros, Valor Liq.)³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nValorDescont := TCQ->VALORDESCONTO + SE1->E1_DESCONT
			nValorMulta   := TCQ->VALORMULTA + SE1->E1_MULTA
			nValorJuros   := TCQ->VALORJUROS + SE1->E1_JUROS
			nValorBaixado := TCQ->VALORBAIXADO + SE1->E1_VALLIQ
		else
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Busca o proximo IDCONTACORRENTE para inserir na tabela SCONTACORRENTE³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			nIDContaCorrente := ClsNxtIdCC(nAmbTop,nAmbClassis)

			//Insere um registro de pagto A MENOR (Debito) na tabela SCONTACORRENTE do RM Classis Net
   			aDados := {}
		   	aAdd(aDados,{"CODCOLIGADA" 			, cEmpresa							})
		   	aAdd(aDados,{"IDCONTACORRENTE" 		, alltrim(str(nIDContaCorrente)) 	})
		   	aAdd(aDados,{"RA" 					, "'" + SE1->E1_NUMRA + "'"			})
		   	aAdd(aDados,{"IDHABILITACAOFILIAL" 	, alltrim(str(SE1->E1_IDAPLIC))	})
		   	aAdd(aDados,{"IDLAN" 				, alltrim(str(SE1->E1_IDLAN))		})
		   	aAdd(aDados,{"VALOR" 				, alltrim(str(nValorSCC))			})
		   	aAdd(aDados,{"NATUREZA" 			, "'" + cNaturezSCC + "'"			})
		   	aAdd(aDados,{"TIPO" 				, alltrim(str(nTipoPG))				})
		   	aAdd(aDados,{"DATA" 				, ClsQryDat(SE1->E1_BAIXA,.F.)		})
		   	aAdd(aDados,{"CODUSUARIO" 			, "'mestre'" 						})
		   	aAdd(aDados,{"CODCOLCFO" 			, cEmpresa							})
		   	aAdd(aDados,{"CODCFO" 				, "'" + SE1->E1_CLIENTE + "'" 		})
			cQuery := ClsQryIns(aDados,"SCONTACORRENTE")
			if TCSqlExec( cQuery ) < 0
				Conout(TcSqlError())
				lRet := .F.
			else
				TcSqlExec( "COMMIT" )
			endif
			
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calcula os valores que serao atualizados na tabela FLAN (Desconto, Multa, Juros, Valor Liq.)³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nValorDescont	:= SE1->E1_DESCONT
			nValorMulta 	:= SE1->E1_MULTA
			nValorJuros 	:= SE1->E1_JUROS
			nValorBaixado 	:= SE1->E1_VALLIQ
		endif
							
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza o registro referente na tabela FLAN do Classis.NET para baixado³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := " UPDATE FLAN "
		cQuery += " SET DATABAIXA = " + ClsQryDat(SE1->E1_BAIXA,.T.)
		cQuery += ", VALORDESCONTO = " + alltrim(str(nValorDescont))
		cQuery += ", VALORMULTA = " + alltrim(str(nValorMulta)) 
		cQuery += ", VALORJUROS = " + alltrim(str(nValorJuros))
		cQuery += ", VALORBAIXADO = " + alltrim(str(nValorBaixado))
		cQuery += ", JUROSDIA = " + alltrim(str(SE1->E1_PORCJUR))
		cQuery += ", MULTADIA = " + alltrim(str(SE1->E1_MULTDIA))
		cQuery += ", STATUSLAN = '" + cSTATUSLAN + "'"
		cQuery += " WHERE CODCOLIGADA = " + cEmpresa
		cQuery += " 	AND IDLAN = " + alltrim(str(SE1->E1_IDLAN))
		If TCSqlExec(cQuery) < 0
			Conout(TcSqlError())
			lRet := .F.
		else
			TcSqlExec( "COMMIT" )
			
			
			If cRMver > "11.82.01"
				//Atualiza o registro referente na tabela FBOLETO do Classis.NET para baixado
				cQuery := " UPDATE FBOLETO "
				cQuery += " SET STATUS = " + ClsQryDat(SE1->E1_BAIXA,.T.)
				cQuery += " WHERE CODCOLIGADA = " + cEmpresa
				cQuery += " 	AND IDLAN = " + alltrim(str(SE1->E1_IDLAN))
				
				If TCSqlExec(cQuery) < 0
					Conout(TcSqlError())
					lRet := .F.
				else
					TcSqlExec( "COMMIT" )
				EndIf
			EndIf
		EndIf
		
	Else	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se o Titulo foi totalmente baixado³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    
		//Verifica se ocorreram baixas parciais anteriormente para este titulo.
		//Caso tenha ocorrido, exclui o registro de debito existente na SCONTACORRENTE
		cQuery := "SELECT COUNT(*) TOTAL FROM SCONTACORRENTE "
		cQuery += " WHERE CODCOLIGADA = " + cEmpresa
		cQuery += " 	AND RA = '" + RTrim(SE1->E1_NUMRA) + "'"
		cQuery += " 	AND IDHABILITACAOFILIAL = '" + alltrim(str(SE1->E1_IDAPLIC)) + "'"
		cQuery += " 	AND IDLAN = '" + alltrim(str(SE1->E1_IDLAN)) + "'"
		cQuery += " 	AND CODCOLCFO = " + cEmpresa
		cQuery += "     AND CODCFO = '" + SE1->E1_CLIENTE + "'"
		cQuery += "     AND NATUREZA = 'D' "
		cQuery += "     AND TIPO = 2 "
		cQuery := ChangeQuery(cQuery)
		iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)
		
		if TCQ->TOTAL > 0

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Insere um registro de RESTITUICAO (Credito) na tabela SCONTACORRENTE do Classis.NET³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cFLAGSCONTA := '1' 	//'1'=Para indicar que existe registro referente a esse titulo gerado na SCONTACORRENTE
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Exclui o registro existente de PGTO. A MENOR (Debito) na tabela SCONTACORRENTE³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cQuery := " delete from SCONTACORRENTE"
			cQuery += "  where CODCOLIGADA = "+cEmpresa+" and IDLAN = "+alltrim(str(SE1->E1_IDLAN))
			cQuery += "    and NATUREZA = 'D' and TIPO = 2" //D=Debito ### 2=PAGTO A MENOR
			If TCSqlExec(cQuery) < 0
				Conout(TcSqlError())
				lRet := .F.
			else
				TcSqlExec( "COMMIT" )
			endif
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Pega os valor anteriores ja lancados (Desconto, Multa, Juros, Valor Liq.)³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cQuery := " SELECT VALORDESCONTO, VALORMULTA, VALORJUROS, VALORBAIXADO FROM FLAN "
			cQuery += " WHERE CODCOLIGADA = " + cEmpresa 
			cQuery += " 	AND IDLAN = "+ alltrim(str(SE1->E1_IDLAN))
			cQuery := ChangeQuery(cQuery)
			iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)
										                  
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calcula os valor que serao atualizados na tabela FLAN (Descont, Multa, Juros, Valor Liq.)³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nValorDescont := TCQ->VALORDESCONTO + SE1->E1_DESCONT
			nValorMulta   := TCQ->VALORMULTA + SE1->E1_MULTA
			nValorJuros   := TCQ->VALORJUROS + SE1->E1_JUROS
			nValorBaixado := TCQ->VALORBAIXADO + SE1->E1_VALLIQ
		else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calcula os valores que serao atualizados na tabela FLAN (Descont, Multa, Juros, Valor Liq.)³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nValorDescont	:= SE1->E1_DESCONT
			nValorMulta 	:= SE1->E1_MULTA
			nValorJuros 	:= SE1->E1_JUROS
			nValorBaixado 	:= SE1->E1_VALLIQ		   
					
		endif			
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza o registro referente na tabela FLAN do Classis.NET para baixado³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := " UPDATE FLAN "
		cQuery += " SET DATABAIXA = " + ClsQryDat(SE1->E1_BAIXA,.T.)
		cQuery += ", VALORDESCONTO = " + alltrim(str(nValorDescont))
		cQuery += ", VALORMULTA = " + alltrim(str(nValorMulta)) 
		cQuery += ", VALORJUROS = " + alltrim(str(nValorJuros))
		cQuery += ", VALORBAIXADO = " + alltrim(str(nValorBaixado))
		cQuery += ", JUROSDIA = " + alltrim(str(SE1->E1_PORCJUR))
		cQuery += ", MULTADIA = " + alltrim(str(SE1->E1_MULTDIA))
		cQuery += ", STATUSLAN = '" + cSTATUSLAN + "'"
		cQuery += " WHERE CODCOLIGADA = " + cEmpresa
		cQuery += " 	AND IDLAN = " + alltrim(str(SE1->E1_IDLAN))
		If TCSqlExec(cQuery) < 0
			Conout(TcSqlError())
			lRet := .F.
		else
			TcSqlExec( "COMMIT" )
			
			//Atualiza o registro referente na tabela FBOLETO do Classis.NET para baixado
			cQuery := " UPDATE FBOLETO "
			cQuery += " SET STATUS = 1 "
			cQuery += " WHERE CODCOLIGADA = " + cEmpresa
			cQuery += " 	AND IDBOLETO = " + alltrim(str(SE1->E1_IDBOLET))
			
			If TCSqlExec(cQuery) < 0
				Conout(TcSqlError())
				lRet := .F.
			else
				TcSqlExec( "COMMIT" )
			endif
		endif
	endif
					
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera registro na INT_TITULO³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if cGeraINT = '1'		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seta a conexao do TOP com a base do Protheus³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TCSetConn(nAmbTOP)
		//Monta a query de Insert na INT_TITULO
		aDados := {}
		aAdd(aDados,{"TIT_COLIGADA"  			, substr(SM0->M0_CODIGO,1,2)	 			})
		aAdd(aDados,{"TIT_FILIAL"  				, "'" + SM0->M0_CODFIL + "'"				})
		aAdd(aDados,{"TIT_PREFIXO"  			, "'" + SE1->E1_PREFIXO + "'"				})
		aAdd(aDados,{"TIT_IDTITULO"  			, "'" + SE1->E1_NUM + "'" 		 			})
		aAdd(aDados,{"TIT_IDLAN"  				, "'" + alltrim(str(SE1->E1_IDLAN)) + "'" 	})
		aAdd(aDados,{"TIT_NRDOC"  				, "'" + alltrim(SE1->E1_NRDOC) + "'"		})
		aAdd(aDados,{"TIT_PARCELA"  			, "'" + SE1->E1_PARCELA + "'"				})
		aAdd(aDados,{"TIT_TIPO"  				, "'" + SE1->E1_TIPO + "'" 					})
		aAdd(aDados,{"TIT_PAGREC"  				, "'1'"										})
		aAdd(aDados,{"TIT_NATUREZA"  			, "'" + SE1->E1_NATUREZA + "'"				})
		aAdd(aDados,{"TIT_COLIGADACLI"			, cEmpresa 									})
		aAdd(aDados,{"TIT_CLIENTE"  			, "'" + SE1->E1_CLIENTE + "'"				})
		aAdd(aDados,{"TIT_NOMECLI"  			, "'" + cCliente + "'"						})
		aAdd(aDados,{"TIT_EMISSAO"  			, ClsQryDat(SE1->E1_EMIS1,.F.)				})
		aAdd(aDados,{"TIT_VENCIMENTO"  			, ClsQryDat(SE1->E1_VENCTO,.F.)			})
		aAdd(aDados,{"TIT_VALOR"  				, alltrim(str(SE1->E1_VALOR))				})
		aAdd(aDados,{"TIT_VALORBAIXADO"			, alltrim(str(nVALORBAIXADO))				})
		aAdd(aDados,{"TIT_DATABAIXA"  			, ClsQryDat(SE1->E1_BAIXA,.F.)				})
		aAdd(aDados,{"TIT_HISTORICO"  			, "'" + cHist + "'"							})
		aAdd(aDados,{"TIT_DESCONTO" 		 	, alltrim(str(SE1->E1_DESCONT))			})
		aAdd(aDados,{"TIT_MOEDA"  				, "'" +  cSimbolo + "'"						})
		aAdd(aDados,{"TIT_NUMRA"  				, "'" + SE1->E1_NUMRA + "'"					})
		aAdd(aDados,{"TIT_VALORBOLSA" 		 	, alltrim(str(SE1->E1_VLBOLSA))			})
		aAdd(aDados,{"TIT_MULTADIA"  			, alltrim(str(SE1->E1_MULTA))				})
		aAdd(aDados,{"TIT_MULTA" 				, alltrim(str(SE1->E1_MULTA))				})
		aAdd(aDados,{"TIT_JUROSDIA"  			, alltrim(str(SE1->E1_VALJUR))				})
		aAdd(aDados,{"TIT_JUROS"  				, alltrim(str(SE1->E1_JUROS))				})
		aAdd(aDados,{"TIT_CENTROCUSTO" 			, "'" + SE1->E1_CCD + "'"					})
		aAdd(aDados,{"TIT_ORIGEM"  				, "'" + SE1->E1_ORIGEM + "'"				})
		aAdd(aDados,{"TIT_STATUS"  				, "'" + SE1->E1_STATUS + "'"				})
		aAdd(aDados,{"TIT_FLAGSCONTA" 			, "'" + cFLAGSCONTA + "'"					})
		aAdd(aDados,{"TIT_IDHABILITACAOFILIAL"	, alltrim(str(SE1->E1_IDAPLIC))   			})
		aAdd(aDados,{"TIT_DATAGRAVA"  			, ClsQryDat(dDataBase,.T.)					})
		aAdd(aDados,{"TIT_HORAGRAVA"  			, "'" + Time() + "'"						})
		aAdd(aDados,{"TIT_USUGRAVA"  			, "'PROTHEUS'"								})
		aAdd(aDados,{"TIT_STATUSIMPORT"			, "'2'"										})
		aAdd(aDados,{"TIT_ROTIMPORT"  			, "'" + cROTIMPORT + "'"					})
		aAdd(aDados,{"TIT_ROTGRAVA"  			, "'" + cROTGRAVA + "'"						})
		aAdd(aDados,{"TIT_OBSIMPORT"  			, "'" + cOBSIMPORT + "'"					})
		aAdd(aDados,{"TIT_PROCIMPORT"  			, "'" + cPROCIMPORT + "'"					})
		aAdd(aDados,{"TIT_TIPOPROC"  			, "'BXA'"									})
		aAdd(aDados,{"TIT_RECNOSE1"  			,  alltrim(str(SE1->(Recno())))			})
		aAdd(aDados,{"TIT_VALORCANCELADOBAIXA"	,alltrim(str(nValorCancelado))	  			})
		aAdd(aDados,{"TIT_ITEMCONTABIL"			, "'" + SE1->E1_ITEMD + "'"					})
		aAdd(aDados,{"TIT_CLASSEVALOR" 			, "'" + SE1->E1_CLVLDB + "'"				})
		aAdd(aDados,{"TIT_BANCO"  				, "'" + SE1->E1_PORTADO  + "'"				})
		aAdd(aDados,{"TIT_AGENCIA" 				, "'" +  SE1->E1_AGEDEP + "'"				})
		aAdd(aDados,{"TIT_CONTABCO"  			, "'" + SE1->E1_CONTA + "'"					})
		aAdd(aDados,{"TIT_NOSSONUMERO"		 	, "'" + SE1->E1_NUMBCO + "'"				})
		aAdd(aDados,{"TIT_SERVICO"  			, "'" + SE1->E1_SERVICO + "'"				})
		aAdd(aDados,{"TIT_IDBOLETO"  			, alltrim(str(SE1->E1_IDBOLET))  			})
		aAdd(aDados,{"TIT_NUMEROINSC"  			, alltrim(str(SE1->E1_NUMINSC))	 		})
		aAdd(aDados,{"TIT_PROCEL"  				, alltrim(str(SE1->E1_PROCEL))	 			})
		If ClsVersion("TIT_VALORBOLSAPONT")
			aAdd(aDados,{"TIT_VALORBOLSAPONT"	, alltrim(str(SE1->E1_VLBOLP))				})
		EndIf		
		If ClsVersion("TIT_VALORFIES")
			aAdd(aDados,{"TIT_VALORFIES"		, alltrim(str(SE1->E1_VLFIES))				})
		EndIf
		If ClsVersion("TIT_TURMA")
			aAdd(aDados,{"TIT_TURMA"			,"'" + SE1->E1_TURMA + "'"					})
		EndIf
    	If ClsVersion("TIT_PRODUTO")
 			aAdd(aDados,{"TIT_PRODUTO"			,"'" + SE1->E1_PRODUTO + "'"				})
    	EndIf    	
    	If ClsVersion("TIT_NENSINO")
 			aAdd(aDados,{"TIT_NENSINO"			, alltrim(str(SE1->E1_NIVENS))				})
    	EndIf   	
    	If ClsVersion("TIT_PLNPAG")
 			aAdd(aDados,{"TIT_PLNPAG"			,"'" + SE1->E1_PLNPAG + "'"					})
    	EndIf
		//Monta o Insert		
		cQuery := ClsQryIns(aDados,"INT_TITULO")	
		if TcSqlExec(cQuery) < 0
			conout(TcSqlError())
		else
			TcSqlExec( "COMMIT" )
		endif
	endif
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Finaliza a conexao do TOP com o ambiente do RM Corpore³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	TcUnLink(nAmbCLASSIS)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Alterna o TOP para o ambiente do Protheus³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	TCSetConn(nAmbTOP)
endif

RestArea(aArea)
Return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsBxaTit2
Replica a baixa do titulo para dentro do CorporeRM de acordo com a sua origem 
(Biblios, Classis Net)  

@param nSE1Rec 		Recno da SE1 referente ao titulo baixado.  
	   cGeraINT 	Gera registro na INT_TITULO (1 - Sim, 0 - Nao)
	   cROTIMPORT   Nome da rotina responsavel pela baixa (FIN070 por exemplo)
@author  Caio quiqueto
@version P11
@since 	 23/04/09
@see ClsProcBx()
@return Nil
/*/
//-------------------------------------------------------------------------------------
Function ClsBxaTit2(nSE1Rec,cGeraINT,cROTIMPORT)
Local lRet  		:= .T.
Local aArea 		:= getArea()
Local nAmbTop 		:= 0
Local nAmbCLASSIS 	:= 0
Local lOk			:= .F.
Local cCodCxa		:= " "
Local cQuery 		:= " "
Local cEmpresa		:= SM0->M0_CODIGO
Local cConta		:= " "
Local cSTATUSLAN  	:= '1' //1=Baixado
Local cPROCIMPORT 	:= 'U' //U=Update
Local cFLAGSCONTA   := " "
Local cHist   		:= Replace(SE1->E1_HIST,"'","''")
Local cCliente 		:= Replace(SE1->E1_NOMCLI,"'","''")
Local cSimbolo		:= "R$"
Local cRotGrava     := cROTIMPORT
Local cOBSIMPORT	:= " "
Local nValorCancelado := 0
Local nIDContaCorrente:= 0
Local nValorSCC 	:= 0
Local cNaturezSCC 	:= ""
Local nTipoPG 		:= 2
Local aDados		:= {}
local cRMver		:= ClsVerBsRM()
Local cIdBaixa 	:= 0
Local nContOp		:= 1
Local cTipBol		:= ""
Local cTipBol2	:= ""
local nBolsapont	:= 0
local nBolsa		:= 0
local nFlanBaixaOri := 0


Local nValorDescont	:= 0
Local nValorMulta		:= 0
Local nValorJuros		:= 0
Local nValorBaixado	:= 0
Local nValorBxori		:= 0 
Local codbolcond		:= ""
Local CodBolInco		:= ""
Local lMSSQL := "MSSQL"$Upper(TCGetDB())

Default cROTIMPORT  := " "
Default cROTGRAVA   := " "

//Valida se esta usando gestão
if FWSizeFilial() > 2
	cEmpresa	:= CLSFILGES(SM0->M0_CODIGO,FWCodFil())[1]
EndIf

If Empty(AllTrim(cEmpresa))
	cEmpresa := "' '"	
EndIf 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona na SE1 passado como parametro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SE1')
SE1->(dbSetOrder(1))
SE1->(dbGoTo(nSE1Rec))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca a conexao com a base do Corpore³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lOk := _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)

if SE5->(FieldPos("E5_MSEXP")) == 0
	lOk:=.F.

	Help( ,, 'Campo não liberado',, 'O campo E5_MSEXP não foi liberado, favor liberar este campo para o funcionamento correto da integração.', 1, 0 )

	//Finaliza a conexao do TOP com o ambiente do RM Corpore
	TcUnLink(nAmbCLASSIS)
	
	//Alterna o TOP para o ambiente do Protheus
	TCSetConn(nAmbTOP)
	
EndIF
 
if lOk	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seta a conexao do TOP com a base do Corpore³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCSetConn(nAmbTOP)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca o codigo da conta caixa³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cQuery := " SELECT SA6.A6_CODCXA CODCXA FROM " + retsqlname('SA6') + " SA6 "
	cQuery += " WHERE SA6.A6_FILIAL = '" + xFilial('SA6') + "'"
	cQuery += " 	AND SA6.A6_COD = '" + SE1->E1_PORTADO + "'" 
	cQuery += "		AND SA6.A6_AGENCIA = '" + SE1->E1_AGEDEP + "'"
	cQuery += "     AND SA6.A6_NUMCON = '" + SE1->E1_CONTA + "'" 
	cQuery += "     AND D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)	
	cCodCxa := TCQ->CODCXA
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seta a conexao do TOP com a base da Corpore³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCSetConn(nAmbCLASSIS)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca o Numero correto da Conta no Classis³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " SELECT NROCONTA NROCONTA FROM FCXA "
	cQuery += " WHERE CODCOLIGADA = " + cEmpresa
	cQuery += " 	AND CODCXA = '" + cCodCXA + "'"
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)
	cConta := TCQ->NROCONTA
			
	TCSetConn(nAmbTOP)
	
	If lMSSQL
		cQuery := "SELECT TIT_VALORBOLSAPONT,TIT_VALORBOLSA,TIT_VENCIMENTO FROM INT_TITULO "
		cQuery += "WHERE TIT_NRDOC = '" + SE1->E1_NRDOC + "' "  
		cQuery += "AND TIT_PREFIXO = '" + SE1->E1_PREFIXO + "' "
		cQuery += "AND TIT_PARCELA = '" + SE1->E1_PARCELA + "' "
		cQuery += "AND TIT_TIPO = '" + SE1->E1_TIPO + "' "
		cQuery := ChangeQuery(cQuery)
		iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)
		cData		:= TCQ->TIT_VENCIMENTO
		nBolsa		:= SE1->E1_VLBOLSA
	Else
		cQuery := "SELECT TIT_VALORBOLSAPONT,TIT_VALORBOLSA,
		cQuery += "TO_CHAR(TIT_VENCIMENTO,'DD/MM/YYYY') AS TIT_VENCIMENTO FROM INT_TITULO "
		cQuery += "WHERE TIT_NRDOC = '" + SE1->E1_NRDOC + "' "  
		cQuery += "AND TIT_PREFIXO = '" + SE1->E1_PREFIXO + "' "
		cQuery += "AND TIT_PARCELA = '" + SE1->E1_PARCELA + "' "
		cQuery += "AND TIT_TIPO = '" + SE1->E1_TIPO + "' "
		cQuery := ChangeQuery(cQuery)
		iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)
		cData		:= CtoD(TCQ->TIT_VENCIMENTO)
		nBolsa		:= SE1->E1_VLBOLSA
	EndIf
	
	If cData >= dDataBase
		nBolsaPont	:= SE1->E1_VLBOLP
	Else
		nBolsaPont		:= 0
	EndIf
	
	
	aTipoCur:= CLSTIPCUR(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO)
	cTipoCur:= aTipoCur[8]
	
	TCSetConn(nAmbCLASSIS)
	
	cQuery := "SELECT texto FROM sparam "
	cQuery += "where id = 'CAMPOOPCBOLSAVAV' "
	cQuery += " and codcoligada = " + cEmpresa
	cQuery += " and CODTIPOCURSO = " + str(cTipoCur)
	iif(Select('TCQBOL')>0,TCQBOL->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQBOL", .F., .T.)
	cTipBol 	:= TCQBOL->TEXTO
	TCQBOL->(dbCloseArea())
		
	cQuery := "SELECT texto FROM sparam "
	cQuery += "where id = 'CAMPOOPCBOLSA' "
	cQuery += " and codcoligada = " + cEmpresa
	cQuery += " and CODTIPOCURSO = " + str(cTipoCur)
	iif(Select('TCQBOL')>0,TCQBOL2->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQBOL2", .F., .T.)
	cTipBol2 := TCQBOL2->TEXTO
	TCQBOL2->(dbCloseArea())

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se eh baixa parcial³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if SE1->E1_SALDO > 0
		
		cNaturezSCC := "D" 	//D=Débito
		nTipoPG     := 2  	//2=Pagamento A MENOR
		nValorSCC 	:= SE1->E1_SALDO
		
		//Insere registro na tabela SCONTACORRENTE do Classis.NET para registrar (Debitos e Creditos)
		//Verifica se ja existe registro de PGTO. A MENOR (Debito) na tabela SCONTACORRENTE
		
		/*cQuery := "SELECT COUNT(*) TOTAL FROM SCONTACORRENTE "
		cQuery += " WHERE CODCOLIGADA = " + cEmpresa
		cQuery += " 	AND RA = '" + RTrim(SE1->E1_NUMRA) + "'"
		cQuery += " 	AND IDHABILITACAOFILIAL = '" + alltrim(str(SE1->E1_IDAPLIC)) + "'"
		cQuery += " 	AND IDLAN = '" + alltrim(str(SE1->E1_IDLAN)) + "'"
		cQuery += " 	AND CODCOLCFO = " + cEmpresa
		cQuery += "     AND CODCFO = '" + SE1->E1_CLIENTE + "'"
		cQuery += "     AND NATUREZA = 'D' "
		cQuery += "     AND TIPO = 2 "
		cQuery := ChangeQuery(cQuery)
		iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)
		
		if TCQ->TOTAL > 0
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Insere um registro de RESTITUICAO (Credito) na tabela SCONTACORRENTE³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cFLAGSCONTA := '1' //'1'=Para indicar que existe registro referente a esse titulo gerado na SCONTACORRENTE
			
			cQuery := " UPDATE SCONTACORRENTE SET VALOR = "+alltrim(str(nValorSCC))+", DATA = "+ClsQryDat(SE1->E1_BAIXA,.F.)
			cQuery += " WHERE CODCOLIGADA = " + cEmpresa
			cQuery += " 	AND RA = '" + RTrim(SE1->E1_NUMRA) + "'"
			cQuery += " 	AND IDHABILITACAOFILIAL = '" + alltrim(str(SE1->E1_IDAPLIC)) + "'"
			cQuery += " 	AND IDLAN = '" + alltrim(str(SE1->E1_IDLAN)) + "'"
			cQuery += " 	AND CODCOLCFO = " + cEmpresa
			cQuery += "     AND CODCFO = '" + SE1->E1_CLIENTE + "'"
			cQuery += "     AND NATUREZA = 'D' " //D=Debito
			cQuery += "     AND TIPO = 2  " //2=PAGTO A MENOR
			If TCSqlExec(cQuery) < 0
				Conout(TcSqlError())
				lRet := .F.
			else
				TcSqlExec( "COMMIT" )
			endif*/
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Pega os valor anteriores ja lancados (Desconto, Multa, Juros, Valor Liq.)³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cQuery := " SELECT VALORORIGINALBX, VALORJUROSBX, VALORDESCONTOBX,VALORMULTABX,VALORBAIXADO, STATUSLAN FROM FLAN "
			cQuery += "  WHERE CODCOLIGADA = " + cEmpresa 
			cQuery += "    AND IDLAN = " + alltrim(str(SE1->E1_IDLAN))
			cQuery := ChangeQuery(cQuery)
			iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)
										                  
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calcula os valor que serao atualizados na tabela FLAN (Descont, Multa, Juros, Valor Liq.)³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IF TCQ->STATUSLAN == 0
				nValorDescont := SE1->E1_DESCONT  - nBolsa - nBolsapont
				nValorMulta   := SE1->E1_MULTA
				nValorJuros   := SE1->E1_JUROS
				nValorBaixado := SE1->E1_VALLIQ
				nValorBxori	:= nValorBaixado + nValorDescont + nBolsa + nBolsapont - nValorMulta - nValorJuros
			else
				nValorDescont := TCQ->VALORDESCONTO + SE1->E1_DESCONT
				nValorMulta   := TCQ->VALORMULTA + SE1->E1_MULTA
				nValorJuros   := TCQ->VALORJUROS + SE1->E1_JUROS
				nValorBaixado := TCQ->VALORBAIXADO + SE1->E1_VALLIQ
				nValorBxori	:= TCQ->VALORORIGINALBX + (SE1->E1_VALLIQ + SE1->E1_DESCONT - SE1->E1_MULTA - SE1->E1_JUROS)
			EndIf
		/*else
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Busca o proximo IDCONTACORRENTE para inserir na tabela SCONTACORRENTE³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			nIDContaCorrente := ClsNxtIdCC(nAmbTop,nAmbClassis)

			//Insere um registro de pagto A MENOR (Debito) na tabela SCONTACORRENTE do RM Classis Net
   			aDados := {}
		   	aAdd(aDados,{"CODCOLIGADA" 			, cEmpresa							})
		   	aAdd(aDados,{"IDCONTACORRENTE" 		, alltrim(str(nIDContaCorrente)) 	})
		   	aAdd(aDados,{"RA" 					, "'" + SE1->E1_NUMRA + "'"			})
		   	aAdd(aDados,{"IDHABILITACAOFILIAL" 	, alltrim(str(SE1->E1_IDAPLIC))	})
		   	aAdd(aDados,{"IDLAN" 				, alltrim(str(SE1->E1_IDLAN))		})
		   	aAdd(aDados,{"VALOR" 				, alltrim(str(nValorSCC))			})
		   	aAdd(aDados,{"NATUREZA" 			, "'" + cNaturezSCC + "'"			})
		   	aAdd(aDados,{"TIPO" 				, alltrim(str(nTipoPG))				})
		   	aAdd(aDados,{"DATA" 				, ClsQryDat(SE1->E1_BAIXA,.F.)		})
		   	aAdd(aDados,{"CODUSUARIO" 			, "'mestre'" 						})
		   	aAdd(aDados,{"CODCOLCFO" 			, cEmpresa							})
		   	aAdd(aDados,{"CODCFO" 				, "'" + SE1->E1_CLIENTE + "'" 		})
			cQuery := ClsQryIns(aDados,"SCONTACORRENTE")
			if TCSqlExec( cQuery ) < 0
				Conout(TcSqlError())
				lRet := .F.
			else
				TcSqlExec( "COMMIT" )
			endif
			
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calcula os valores que serao atualizados na tabela FLAN (Desconto, Multa, Juros, Valor Liq.)³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nValorDescont := SE1->E1_DESCONT  - nBolsa - nBolsapont
			nValorMulta   := SE1->E1_MULTA
			nValorJuros   := SE1->E1_JUROS
			nValorBaixado := SE1->E1_VALLIQ
			nValorBxori	:= nValorBaixado + nValorDescont +  nBolsa + nBolsapont - nValorMulta - nValorJuros
		endif*/
							
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza o registro referente na tabela FLAN do Classis.NET para baixado³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := " UPDATE FLAN "
		cQuery += " SET DATABAIXA = " + ClsQryDat(SE1->E1_BAIXA,.T.)
		cQuery += ", VALORDESCONTO = " + alltrim(str(nValorDescont))
		cQuery += ", VALORBAIXADO = " + alltrim(str(nValorBaixado))

		cQuery += ", VALORORIGINALBX = " 	+ alltrim(str(nValorBxori))
		cQuery += ", VALORJUROSBX = " 		+ alltrim(str(nValorJuros))
		cQuery += ", VALORDESCONTOBX = " 	+ alltrim(str(nValorDescont ))
		cQuery += ", VALORMULTABX = " 		+ alltrim(str(nValorMulta))
		
		cQuery += ", STATUSLAN = 4	"
		
		if TYPE("Lbolsa") != "U" .and. Lbolsa
			If !EMPTY(cTipBol)
				cQuery += "," + alltrim(cTipBol) + "BX = " + STR(nBolsa)
			EndIf
		
			If !EMPTY(cTipBol2)
				cQuery += "," + alltrim(cTipBol2) + "BX = " + STR(nBolsapont)
			EndIf		
		EndIf
		
		cQuery += " WHERE CODCOLIGADA = " + cEmpresa
		cQuery += " 	AND IDLAN = " + alltrim(str(SE1->E1_IDLAN))
		If TCSqlExec(cQuery) < 0
			Conout(TcSqlError())
			lRet := .F.
		else
			TcSqlExec( "COMMIT" )
						
			If cRMver > "11.82.01"

				cIdBaixa:=ClsNxtGaut(nAmbTop,nAmbCLASSIS,"F","IDCONVENIO")
				
				
				TCSetConn(nAmbTOP)
				
				DBSelectArea("SE5")
				If Reclock("SE5",.F.)
					SE5->E5_MSEXP := alltrim(str(cIdBaixa))
					MsUnLock()			
				Endif
			
				TCSetConn(nAmbCLASSIS)

				nFlanBaixaOri :=  SE1->E1_VALLIQ + SE1->E1_DESCONT - SE1->E1_MULTA - SE1->E1_JUROS
			 
				cQuery := " INSERT INTO FLANBAIXA  "	
				cQuery += " (CODCOLIGADA ,IDLAN ,IDBAIXA,DATABAIXA,STATUS,VALORBAIXA,VALORORIGINAL,VALORDESCONTO,VALORJUROS,VALORMULTA"
				cQuery += " ,CODCOLCXA,IDTRANSACAO,VALORCAP,VALORINSS,VALORIRRF,VALORSESTSENAT,VALORDEVOLUCAO,VALORNOTACREDITO"
				cQuery += " ,VALORNOTACREDITOADIANTAMENTO,VALORVINCULADO,VALORJUROSVENDOR,VALORRETENCOES,VALORPERDAFINANCEIRA,VALORDESCONTOACORDO"
				cQuery += " ,VALORJUROSACORDO,VALORACRESCIMOACORDO,MODELOCONTABILIZACAO,DIFBAIXAPARCIAL,TIPORETORNOBANCARIO,ORIGEMVALORDESCONTO"
				cQuery += " ,ORIGEMVALORJUROS,ORIGEMVALORMULTA,ORIGEMVALORCAP,TIPOBAIXA
				cQuery += " ,VALOROP1,VALOROP2,VALOROP3,VALOROP4,VALOROP5,VALOROP6,VALOROP7,VALOROP8)"
				cQuery += " VALUES"
				cQuery += " (" + cEmpresa  + "," + alltrim(str(SE1->E1_IDLAN)) + "," + alltrim(str(cIdBaixa)) + "," + ClsQryDat(SE1->E1_BAIXA,.T.) + ",0,"
				cQuery +=  alltrim(str(SE1->E1_VALLIQ)) + "," + alltrim(str(nFlanBaixaOri)) + "," 
				if TYPE("Lbolsa") != "U" .and. lbolsa
					cQuery +=  alltrim(str(SE1->E1_DESCONT - nBolsapont - nBolsa)) + "," 
				else
					cQuery +=  alltrim(str(SE1->E1_DESCONT)) + "," 
				EndIF
					
				cQuery +=  alltrim(str(SE1->E1_JUROS)) + "," + alltrim(str(SE1->E1_MULTA)) + ",0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
				
				
				while nContOp < 9
					If substr(alltrim(cTipBol),-1,1) == alltrim(str(nContOp)) .and. (TYPE("Lbolsa") != "U" .and. lbolsa)
						cQuery += "," + alltrim(STR(nBolsapont))
					ElseIf substr(alltrim(cTipBol2),-1,1) == alltrim(str(nContOp)) .and. ( TYPE("Lbolsa") != "U" .and. lbolsa)
						cQuery += "," + alltrim(STR(nBolsa))
					Else
						cQuery += ",0"
					EndIf
					nContOp++
				EndDo
				cQuery += ")" 
				
				
				If TCSqlExec(cQuery) < 0
					Conout(TcSqlError())
					lRet := .F.
				else
					TcSqlExec( "COMMIT" )
				
					//Atualiza o registro referente na tabela FBOLETO do Classis.NET para baixado
					cQuery := " UPDATE FBOLETO "
					cQuery += " SET STATUS = 4"
					cQuery += " WHERE CODCOLIGADA = " + cEmpresa
					cQuery += " 	AND IDBOLETO = " + alltrim(str(SE1->E1_IDBOLET))
					
					If TCSqlExec(cQuery) < 0
						Conout(TcSqlError())
						lRet := .F.
					else
						TcSqlExec( "COMMIT" )
					EndIf
				EndIf
			EndIf
		EndIf
		
	Else	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se o Titulo foi totalmente baixado³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    
		//Verifica se ocorreram baixas parciais anteriormente para este titulo.
		//Caso tenha ocorrido, exclui o registro de debito existente na SCONTACORRENTE
		
		
		/*cQuery := "SELECT COUNT(*) TOTAL FROM SCONTACORRENTE "
		cQuery += " WHERE CODCOLIGADA = " + cEmpresa
		cQuery += " 	AND RA = '" + RTrim(SE1->E1_NUMRA) + "'"
		cQuery += " 	AND IDHABILITACAOFILIAL = '" + alltrim(str(SE1->E1_IDAPLIC)) + "'"
		cQuery += " 	AND IDLAN = '" + alltrim(str(SE1->E1_IDLAN)) + "'"
		cQuery += " 	AND CODCOLCFO = " + cEmpresa
		cQuery += "     AND CODCFO = '" + SE1->E1_CLIENTE + "'"
		cQuery += "     AND NATUREZA = 'D' "
		cQuery += "     AND TIPO = 2 "
		cQuery := ChangeQuery(cQuery)
		iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)
		
		if TCQ->TOTAL > 0

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Insere um registro de RESTITUICAO (Credito) na tabela SCONTACORRENTE do Classis.NET³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cFLAGSCONTA := '1' 	//'1'=Para indicar que existe registro referente a esse titulo gerado na SCONTACORRENTE
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Exclui o registro existente de PGTO. A MENOR (Debito) na tabela SCONTACORRENTE³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cQuery := " delete from SCONTACORRENTE"
			cQuery += "  where CODCOLIGADA = "+cEmpresa+" and IDLAN = "+alltrim(str(SE1->E1_IDLAN))
			cQuery += "    and NATUREZA = 'D' and TIPO = 2" //D=Debito ### 2=PAGTO A MENOR
			If TCSqlExec(cQuery) < 0
				Conout(TcSqlError())
				lRet := .F.
			else
				TcSqlExec( "COMMIT" )
			endif*/
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Pega os valor anteriores ja lancados (Desconto, Multa, Juros, Valor Liq.)³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cQuery := " SELECT VALORORIGINALBX, VALORJUROSBX, VALORDESCONTOBX,VALORMULTABX,VALORBAIXADO, STATUSLAN FROM FLAN "
			cQuery += " WHERE CODCOLIGADA = " + cEmpresa 
			cQuery += " 	AND IDLAN = "+ alltrim(str(SE1->E1_IDLAN))
			cQuery := ChangeQuery(cQuery)
			iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)
										                  
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calcula os valor que serao atualizados na tabela FLAN (Descont, Multa, Juros, Valor Liq.)³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IF TCQ->STATUSLAN == 0
				nValorDescont := SE1->E1_DESCONT  - nBolsa - nBolsapont
				nValorMulta   := SE1->E1_MULTA
				nValorJuros   := SE1->E1_JUROS
				nValorBaixado := SE1->E1_VALLIQ
				nValorBxori	:= (SE1->E1_VALLIQ + SE1->E1_DESCONT - SE1->E1_MULTA - SE1->E1_JUROS)
			else
				nValorDescont := TCQ->VALORDESCONTO + (SE1->E1_DESCONT)
				nValorMulta   := TCQ->VALORMULTA + SE1->E1_MULTA
				nValorJuros   := TCQ->VALORJUROS + SE1->E1_JUROS
				nValorBaixado := TCQ->VALORBAIXADO + SE1->E1_VALLIQ
				nValorBxori	:= TCQ->VALORORIGINALBX + (	SE1->E1_VALLIQ + SE1->E1_DESCONT - SE1->E1_MULTA - SE1->E1_JUROS)
			EndIf
		/*else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Calcula os valores que serao atualizados na tabela FLAN (Descont, Multa, Juros, Valor Liq.)³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nValorDescont := SE1->E1_DESCONT  - nBolsa - nBolsapont
			nValorMulta   := SE1->E1_MULTA
			nValorJuros   := SE1->E1_JUROS
			nValorBaixado := SE1->E1_VALLIQ
			nValorBxori	:= (SE1->E1_VALLIQ + SE1->E1_DESCONT - SE1->E1_MULTA - SE1->E1_JUROS)
					
		endif*/			
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza o registro referente na tabela FLAN do Classis.NET para baixado³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := " UPDATE FLAN "
		cQuery += " SET DATABAIXA = " + ClsQryDat(SE1->E1_BAIXA,.T.)
		cQuery += ", VALORBAIXADO = " + alltrim(str(nValorBaixado))
		cQuery += ", VALORORIGINALBX = " 	+ alltrim(str(nValorBxori))
		cQuery += ", VALORJUROSBX = " 		+ alltrim(str(nValorJuros))
		cQuery += ", VALORDESCONTOBX = " 	+ alltrim(str(nValorDescont))
		cQuery += ", VALORMULTABX = " 		+ alltrim(str(nValorMulta))
		if TYPE("Lbolsa") != "U" .and. lbolsa
			If !EMPTY(cTipBol)
				cQuery += "," + alltrim(cTipBol) + "BX = " + STR(nBolsa)
			EndIf
			
			If !EMPTY(cTipBol2)
				cQuery += "," + alltrim(cTipBol2) + "BX = " + STR(nBolsapont)
			EndIf
		endif
		cQuery += ", STATUSLAN = '" + cSTATUSLAN + "'"
		cQuery += " WHERE CODCOLIGADA = " + cEmpresa
		cQuery += " 	AND IDLAN = " + alltrim(str(SE1->E1_IDLAN))
		
		
		If TCSqlExec(cQuery) < 0
			Conout(TcSqlError())
			lRet := .F.
		else
			TcSqlExec( "COMMIT" )
			
			If cRMver > "11.82.01"
				
				cIdBaixa:=ClsNxtGaut(nAmbTop,nAmbCLASSIS,"F","IDCONVENIO")
				
				TCSetConn(nAmbTOP)
				
				DBSelectArea("SE5")
				If !SE5->(Eof())
					If Reclock("SE5",.F.)
						SE5->E5_MSEXP := alltrim(str(cIdBaixa))
						MsUnLock()			
					Endif
				EndIf
		
				nFlanBaixaOri :=  SE1->E1_VALLIQ + SE1->E1_DESCONT - SE1->E1_MULTA - SE1->E1_JUROS
				
				TCSetConn(nAmbCLASSIS)
				
				cQuery := " INSERT INTO FLANBAIXA  "	
				cQuery += " (CODCOLIGADA ,IDLAN ,IDBAIXA,DATABAIXA,STATUS,VALORBAIXA,VALORORIGINAL,VALORDESCONTO,VALORJUROS,VALORMULTA"
				cQuery += " ,CODCOLCXA,IDTRANSACAO,VALORCAP,VALORINSS,VALORIRRF,VALORSESTSENAT,VALORDEVOLUCAO,VALORNOTACREDITO"
				cQuery += " ,VALORNOTACREDITOADIANTAMENTO,VALORVINCULADO,VALORJUROSVENDOR,VALORRETENCOES,VALORPERDAFINANCEIRA,VALORDESCONTOACORDO"
				cQuery += " ,VALORJUROSACORDO,VALORACRESCIMOACORDO,MODELOCONTABILIZACAO,DIFBAIXAPARCIAL,TIPORETORNOBANCARIO,ORIGEMVALORDESCONTO"
				cQuery += " ,ORIGEMVALORJUROS,ORIGEMVALORMULTA,ORIGEMVALORCAP,TIPOBAIXA
				cQuery += " ,VALOROP1,VALOROP2,VALOROP3,VALOROP4,VALOROP5,VALOROP6,VALOROP7,VALOROP8)"
				cQuery += " VALUES"
				cQuery += " (" + cEmpresa  + "," + alltrim(str(SE1->E1_IDLAN)) + "," + alltrim(str(cIdBaixa)) + "," + ClsQryDat(SE1->E1_BAIXA,.T.) + ",0,"
				cQuery +=  alltrim(str(SE1->E1_VALLIQ)) + "," + alltrim(str(nFlanBaixaOri)) + "," 
				if TYPE("Lbolsa") != "U" .and. lbolsa
					cQuery +=  alltrim(str(SE1->E1_DESCONT - nBolsapont - nBolsa)) + "," 
				else
					cQuery +=  alltrim(str(SE1->E1_DESCONT)) + "," 
				EndIF
					
				cQuery +=  alltrim(str(SE1->E1_JUROS)) + "," + alltrim(str(SE1->E1_MULTA)) + ",0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0,0
				
				while nContOp < 9
					If substr(alltrim(cTipBol),-1,1) == alltrim(str(nContOp)) .and. ( TYPE("Lbolsa") != "U" .and. lbolsa)
						cQuery += "," + alltrim(STR(nBolsapont))
					ElseIf substr(alltrim(cTipBol2),-1,1) == alltrim(str(nContOp)) .and. (TYPE("Lbolsa") != "U" .and. lbolsa)
						cQuery += "," + alltrim(STR(nBolsa))
					Else
						cQuery += ",0"
					EndIf
					nContOp++
				EndDo
				cQuery += ")" 
				
				
				If TCSqlExec(cQuery) < 0
					Conout(TcSqlError())
					lRet := .F.
				else
					TcSqlExec( "COMMIT" )
				
					//Atualiza o registro referente na tabela FBOLETO do Classis.NET para baixado
					cQuery := " UPDATE FBOLETO "
					cQuery += " SET STATUS = 1"
					cQuery += " WHERE CODCOLIGADA = " + cEmpresa
					cQuery += " 	AND IDBOLETO = " + alltrim(str(SE1->E1_IDBOLET))
					
					If TCSqlExec(cQuery) < 0
						Conout(TcSqlError())
						lRet := .F.
					else
						TcSqlExec( "COMMIT" )
						
						
						if TYPE("Lbolsa") != "U" .and. lbolsa
						
							cQuery := "Select CodBolsa from SBOLSALAN WHERE"
							cQuery += " CODCOLIGADA = '" + cEmpresa + "'"
							cQuery += " and IDLAN ='" + alltrim(str(SE1->E1_IDLAN)) + "'"
							cQuery := ChangeQuery(cQuery)
							iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
							dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)
							
							while !tcq->(EOF())
								cQuery := "Select count(codbolsa) TOTAL from sBolsa "
								cQuery += " where CODCOLIGADA = '" + cEmpresa + "'"
								cQuery += " and codbolsa = " + TCQ->CodBolsa
								cQuery += " and VALIDADELIMITADA = 0"
								cQuery := ChangeQuery(cQuery)
								iif(Select('TCQ2')>0,TCQ2->(dbCloseArea()),Nil)
								dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ2", .F., .T.)
								
								If TCQ2->TOTAL = 1
									codbolcond := TCQ->CodBolsa
								Else
									CodBolInco	:= TCQ->CodBolsa
								EndIF
								
								TCQ->(DBskip())
							Enddo
							if TYPE("Lbolsa") != "U" .and. lbolsa
								cQuery := "update SBOLSALAN set VALORBAIXA = '" + alltrim(str(nBolsa)) + "'"
								cQuery += " where CODCOLIGADA = '" + cEmpresa + "'"
								cQuery += " and IDLAN ='" + alltrim(str(SE1->E1_IDLAN)) + "'"
								cQuery += " and codbolsa = " + codbolinco
								If TCSqlExec(cQuery) < 0
									Conout(TcSqlError())
									lRet := .F.
								else
									TcSqlExec( "COMMIT" )
								EndIf
		
								cQuery := "update SBOLSALAN set VALORBAIXA = '" + alltrim(str(nBolsapont)) + "'"
								cQuery += " where CODCOLIGADA = '" + cEmpresa + "'"
								cQuery += " and IDLAN ='" + alltrim(str(SE1->E1_IDLAN)) + "'"
								cQuery += " and codbolsa = " + codbolcond
								If TCSqlExec(cQuery) < 0
									Conout(TcSqlError())
									lRet := .F.
								else
									TcSqlExec( "COMMIT" )
								EndIf
							EndIf
						EndIf
					EndIf
				EndIf
			EndIf
		EndIf
	EndIf
					
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera registro na INT_TITULO³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if cGeraINT = '1'		
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seta a conexao do TOP com a base do Protheus³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TCSetConn(nAmbTOP)
		//Monta a query de Insert na INT_TITULO
		aDados := {}
		aAdd(aDados,{"TIT_COLIGADA"  			, cEmpresa	 			})
		aAdd(aDados,{"TIT_FILIAL"  				, "'" + SM0->M0_CODFIL + "'"				})
		aAdd(aDados,{"TIT_PREFIXO"  			, "'" + SE1->E1_PREFIXO + "'"				})
		aAdd(aDados,{"TIT_IDTITULO"  			, "'" + SE1->E1_NUM + "'" 		 			})
		aAdd(aDados,{"TIT_IDLAN"  				, "'" + alltrim(str(SE1->E1_IDLAN)) + "'" 	})
		aAdd(aDados,{"TIT_NRDOC"  				, "'" + alltrim(SE1->E1_NRDOC) + "'"		})
		aAdd(aDados,{"TIT_PARCELA"  			, "'" + SE1->E1_PARCELA + "'"				})
		aAdd(aDados,{"TIT_TIPO"  				, "'" + SE1->E1_TIPO + "'" 					})
		aAdd(aDados,{"TIT_PAGREC"  				, "'1'"										})
		aAdd(aDados,{"TIT_NATUREZA"  			, "'" + SE1->E1_NATUREZA + "'"				})
		aAdd(aDados,{"TIT_COLIGADACLI"			, cEmpresa 									})
		aAdd(aDados,{"TIT_CLIENTE"  			, "'" + SE1->E1_CLIENTE + "'"				})
		aAdd(aDados,{"TIT_NOMECLI"  			, "'" + cCliente + "'"						})
		aAdd(aDados,{"TIT_EMISSAO"  			, ClsQryDat(SE1->E1_EMIS1,.F.)				})
		aAdd(aDados,{"TIT_VENCIMENTO"  			, ClsQryDat(SE1->E1_VENCTO,.F.)			})
		aAdd(aDados,{"TIT_VALOR"  				, alltrim(str(SE1->E1_VALOR))				})
		aAdd(aDados,{"TIT_VALORBAIXADO"			, alltrim(str(nVALORBAIXADO))				})
		aAdd(aDados,{"TIT_DATABAIXA"  			, ClsQryDat(SE1->E1_BAIXA,.F.)				})
		aAdd(aDados,{"TIT_HISTORICO"  			, "'" + cHist + "'"							})
		aAdd(aDados,{"TIT_DESCONTO" 		 	, alltrim(str(SE1->E1_DESCONT))			})
		aAdd(aDados,{"TIT_MOEDA"  				, "'" +  cSimbolo + "'"						})
		aAdd(aDados,{"TIT_NUMRA"  				, "'" + SE1->E1_NUMRA + "'"					})
		aAdd(aDados,{"TIT_VALORBOLSA" 		 	, alltrim(str(SE1->E1_VLBOLSA))			})
		aAdd(aDados,{"TIT_MULTADIA"  			, alltrim(str(SE1->E1_MULTA))				})
		aAdd(aDados,{"TIT_MULTA" 				, alltrim(str(SE1->E1_MULTA))				})
		aAdd(aDados,{"TIT_JUROSDIA"  			, alltrim(str(SE1->E1_VALJUR))				})
		aAdd(aDados,{"TIT_JUROS"  				, alltrim(str(SE1->E1_JUROS))				})
		aAdd(aDados,{"TIT_CENTROCUSTO" 			, "'" + SE1->E1_CCD + "'"					})
		aAdd(aDados,{"TIT_ORIGEM"  				, "'" + SE1->E1_ORIGEM + "'"				})
		aAdd(aDados,{"TIT_STATUS"  				, "'" + SE1->E1_STATUS + "'"				})
		aAdd(aDados,{"TIT_FLAGSCONTA" 			, "'" + cFLAGSCONTA + "'"					})
		aAdd(aDados,{"TIT_IDHABILITACAOFILIAL"	, alltrim(str(SE1->E1_IDAPLIC))   			})
		aAdd(aDados,{"TIT_DATAGRAVA"  			, ClsQryDat(dDataBase,.T.)					})
		aAdd(aDados,{"TIT_HORAGRAVA"  			, "'" + Time() + "'"						})
		aAdd(aDados,{"TIT_USUGRAVA"  			, "'PROTHEUS'"								})
		aAdd(aDados,{"TIT_STATUSIMPORT"			, "'2'"										})
		aAdd(aDados,{"TIT_ROTIMPORT"  			, "'" + cROTIMPORT + "'"					})
		aAdd(aDados,{"TIT_ROTGRAVA"  			, "'" + cROTGRAVA + "'"						})
		aAdd(aDados,{"TIT_OBSIMPORT"  			, "'" + cOBSIMPORT + "'"					})
		aAdd(aDados,{"TIT_PROCIMPORT"  			, "'" + cPROCIMPORT + "'"					})
		aAdd(aDados,{"TIT_TIPOPROC"  			, "'BXA'"									})
		aAdd(aDados,{"TIT_RECNOSE1"  			,  alltrim(str(SE1->(Recno())))			})
		aAdd(aDados,{"TIT_VALORCANCELADOBAIXA"	,alltrim(str(nValorCancelado))	  			})
		aAdd(aDados,{"TIT_ITEMCONTABIL"			, "'" + SE1->E1_ITEMD + "'"					})
		aAdd(aDados,{"TIT_CLASSEVALOR" 			, "'" + SE1->E1_CLVLDB + "'"				})
		aAdd(aDados,{"TIT_BANCO"  				, "'" + SE1->E1_PORTADO  + "'"				})
		aAdd(aDados,{"TIT_AGENCIA" 				, "'" +  SE1->E1_AGEDEP + "'"				})
		aAdd(aDados,{"TIT_CONTABCO"  			, "'" + SE1->E1_CONTA + "'"					})
		aAdd(aDados,{"TIT_NOSSONUMERO"		 	, "'" + SE1->E1_NUMBCO + "'"				})
		aAdd(aDados,{"TIT_SERVICO"  			, "'" + SE1->E1_SERVICO + "'"				})
		aAdd(aDados,{"TIT_IDBOLETO"  			, alltrim(str(SE1->E1_IDBOLET))  			})
		aAdd(aDados,{"TIT_NUMEROINSC"  			, alltrim(str(SE1->E1_NUMINSC))	 		})
		aAdd(aDados,{"TIT_PROCEL"  				, alltrim(str(SE1->E1_PROCEL))	 			})
		If ClsVersion("TIT_VALORBOLSAPONT")
			aAdd(aDados,{"TIT_VALORBOLSAPONT"	, alltrim(str(SE1->E1_VLBOLP))				})
		EndIf		
		If ClsVersion("TIT_VALORFIES")
			aAdd(aDados,{"TIT_VALORFIES"		, alltrim(str(SE1->E1_VLFIES))				})
		EndIf
		If ClsVersion("TIT_TURMA")
			aAdd(aDados,{"TIT_TURMA"			,"'" + SE1->E1_TURMA + "'"					})
		EndIf
    	If ClsVersion("TIT_PRODUTO")
 			aAdd(aDados,{"TIT_PRODUTO"			,"'" + SE1->E1_PRODUTO + "'"				})
    	EndIf    	
    	If ClsVersion("TIT_NENSINO")
 			aAdd(aDados,{"TIT_NENSINO"			, alltrim(str(SE1->E1_NIVENS))				})
    	EndIf   	
    	If ClsVersion("TIT_PLNPAG")
 			aAdd(aDados,{"TIT_PLNPAG"			,"'" + SE1->E1_PLNPAG + "'"					})
    	EndIf
		//Monta o Insert		
		cQuery := ClsQryIns(aDados,"INT_TITULO")	
		if TcSqlExec(cQuery) < 0
			conout(TcSqlError())
		else
			TcSqlExec( "COMMIT" )
		endif
	endif
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Finaliza a conexao do TOP com o ambiente do RM Corpore³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	TcUnLink(nAmbCLASSIS)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Alterna o TOP para o ambiente do Protheus³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	TCSetConn(nAmbTOP)
endif

RestArea(aArea)
Return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsProcCan
Dispara o processamento do cancelamento de baixa de titulos, replicando as informacoes
para as tabelas do Corpore e exibindo a tela de processamento do tipo "MsgRun"
@param nSE1Rec 		Recno da SE1 referente ao titulo com baixa cancelada.  
	   cGeraINT 	Gera registro na INT_TITULO (1 - Sim, 0 - Nao)
	   cROTIMPORT   Nome da rotina responsavel pelo cancelamento (FIN070 por exemplo)
@author  Cesar A. Bianchi / Alberto Deviviente / Michelle Grecco
@version P10
@since 	 23/04/09
@return Nil
/*/
//-------------------------------------------------------------------------------------
Function ClsProcCan(nSE1Rec,cGeraINT,cROTIMPORT) 
Local aArea := getArea()

MsgRun(STR0005,STR0006,{|| ClsCanTit(nSE1Rec,cGeraINT,cROTIMPORT) })

RestArea(aArea)	
Return	

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsCanTit
Replica o cancelamento de baixa do titulo para dentro do CorporeRM de acordo 
com a sua origem (Biblios, Classis Net)

@param nSE1Rec 		Recno da SE1 referente ao titulo com baixa cancelada.  
	   cGeraINT 	Gera registro na INT_TITULO (1 - Sim, 0 - Nao)
	   cROTIMPORT   Nome da rotina responsavel pelo cancelamento (FIN070 por exemplo)
@author  Cesar A. Bianchi / Alberto Deviviente / Michelle Grecco
@version P10
@since 	 23/04/09
@see ClsProcCan
@return Nil
/*/
//-------------------------------------------------------------------------------------
Function ClsCanTit(nSE1Rec,cGeraINT,cROTIMPORT)
Local cQuery 		:= " "
Local cFLAGSCONTA 	:= ' '
Local lOk			:= .F.
Local nAmbClassis 	:= 0
Local nAmbTop 		:= 0
Local cEmpresa		:= SM0->M0_CODIGO
Local cPROCIMPORT   := 'U' //U=Update
Local cCliente 		:= Replace(SE1->E1_NOMCLI,"'","''")
Local cHist   		:= Replace(SE1->E1_HIST,"'","''")
Local cSimbolo		:= "R$"
Local cROTGRAVA   	:= cRotImport
Local cOBSIMPORT	:= " "
Local nValorCancelado := SE5->E5_VALOR
Local cIDBAIXa		:= IIF(SE5->(FieldPos("E5_MSEXP")) > 0, SE5->E5_MSEXP, "")  
Local nIDContaCorrente:= 0
Local nValorSCC 	:= 0
Local cNaturezSCC 	:= ""
Local nTipoPG 		:= 2
Local lExcSCC 		:= .F.
Local aDados		:= {}
local cRMver		:= ClsVerBsRM()

Default cRotImport  := " "
Default cROTGRAVA   := " "

//Valida se esta usando gestão
if FWSizeFilial() > 2
	cEmpresa	:= CLSFILGES(SM0->M0_CODIGO,FWxFilial())[1]
EndIf

If Empty(AllTrim(cEmpresa))
	cEmpresa := "' '"	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona na SE1 passado como parametro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SE1')
SE1->(dbSetOrder(1))
SE1->(dbGoTo(nSE1Rec))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca a conexao com a base do Corpore³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lOk := _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)

if lOk	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seta a conexao do TOP com a base da Corpore³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCSetConn(nAmbTOP)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca o codigo da conta caixa³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cQuery := " SELECT SA6.A6_CODCXA CODCXA FROM " + retsqlname('SA6') + " SA6 "
	cQuery += " WHERE SA6.A6_FILIAL = '" + xFilial('SA6') + "'"
	cQuery += " 	AND SA6.A6_COD = '" + SE1->E1_PORTADO + "'" 
	cQuery += "		AND SA6.A6_AGENCIA = '" + SE1->E1_AGEDEP + "'"
	cQuery += "     AND SA6.A6_NUMCON = '" + SE1->E1_CONTA + "'" 
	cQuery += "     AND D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)	
	cCodCxa := TCQ->CODCXA
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seta a conexao do TOP com a base da Corpore³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCSetConn(nAmbCLASSIS)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca o Numero correto da Conta no Classis³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " SELECT NROCONTA NROCONTA FROM FCXA "
	cQuery += " WHERE CODCOLIGADA = " + cEmpresa
	cQuery += " 	AND CODCXA = '" + cCodCXA + "'"
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)
	cConta := TCQ->NROCONTA
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se foi cancelada a baixa total do titulo³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	if SE1->E1_SALDO == SE1->E1_VALOR
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Exclui o registro de PAGTO. A MENOR (Debito) da tabela SCONTACORRENTE     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := " DELETE FROM SCONTACORRENTE "
		cQuery += " WHERE CODCOLIGADA = " + cEmpresa 
		cQuery += " AND RA = '" + RTrim(SE1->E1_NUMRA) + "'"
		cQuery += " AND IDHABILITACAOFILIAL = " + alltrim(str(SE1->E1_IDAPLIC)) 
		cQuery += " AND IDLAN = " + alltrim(str(SE1->E1_IDLAN))
		cQuery += " AND CODCOLCFO = " + cEmpresa
		cQuery += " AND CODCFO = '" + SE1->E1_CLIENTE + "'"
		cQuery += " AND NATUREZA = 'D' and TIPO = 2" //D=Debito ### 2=PAGTO A MENOR"
		if TcSqlExec(cQuery) < 0
			conout(TcSqlError())
		else
			TcSqlExec( "COMMIT" )
		endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seta o valor do STATUS do titulo para Aberto. (0=Aberto; 1=Baixado)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cSTATUSLAN 		:= '0' //0=Aberto
		nValorBaixado 	:= 0
		lExcSCC := .T.
		
		//Pega os valores anteriores ja lancados (Desconto, Multa, Juros, Valor Liq.)
		cQuery := " SELECT VALORDESCONTO, VALORMULTA, VALORJUROS, VALORBAIXADO FROM FLAN"
		cQuery += " WHERE CODCOLIGADA = " + cEmpresa
		cQuery += " 	AND IDLAN = " + alltrim(str(SE1->E1_IDLAN))
		cQuery := ChangeQuery(cQuery)
		iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)
							
		nValorDescont := 0
		nValorMulta   := 0
		nValorJuros   := 0

	else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Foi cancelada a baixa parcial do titulo³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		
		cNaturezSCC := "D" 	//D=Débito
		nTipoPG     := 2  	//2=Pagamento A MENOR
		nValorSCC 	:= SE1->E1_SALDO
		
		//Verifica se ja existe registro de PGTO. A MENOR (Debito) na tabela SCONTACORRENTE
		cQuery := "SELECT COUNT(*) TOTAL FROM SCONTACORRENTE "
		cQuery += " WHERE CODCOLIGADA = " + cEmpresa
		cQuery += " 	AND RA = '" + RTrim(SE1->E1_NUMRA) + "'"
		cQuery += " 	AND IDHABILITACAOFILIAL = '" + alltrim(str(SE1->E1_IDAPLIC)) + "'"
		cQuery += " 	AND IDLAN = '" + alltrim(str(SE1->E1_IDLAN)) + "'"
		cQuery += " 	AND CODCOLCFO = " + cEmpresa
		cQuery += "     AND CODCFO = '" + SE1->E1_CLIENTE + "'"
		cQuery += "     AND NATUREZA = 'D' " //Debito
		cQuery += "     AND TIPO = 2 " //Pagamento a Menor
		cQuery := ChangeQuery(cQuery)
		iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)
		
		if TCQ->TOTAL > 0
			//Atualiza o valor de debito do registro existente na SCONTACORRENTE
			cQuery := "update SCONTACORRENTE "
			cQuery += "  set VALOR = "+alltrim(str(nValorSCC))+", DATA = "+iif(empty(dTos(SE1->E1_BAIXA)),'NULL',ClsQryDat(SE1->E1_BAIXA,.F.))
			cQuery += " WHERE CODCOLIGADA = " + cEmpresa
			cQuery += " 	AND RA = '" + RTrim(SE1->E1_NUMRA) + "'"
			cQuery += " 	AND IDHABILITACAOFILIAL = '" + alltrim(str(SE1->E1_IDAPLIC)) + "'"
			cQuery += " 	AND IDLAN = '" + alltrim(str(SE1->E1_IDLAN)) + "'"
			cQuery += " 	AND CODCOLCFO = " + cEmpresa
			cQuery += "     AND CODCFO = '" + SE1->E1_CLIENTE + "'"
			cQuery += "     AND NATUREZA = 'D' " //Debito
			cQuery += "     AND TIPO = 2 " //Pagamento a Menor
			if TcSqlExec(cQuery) < 0
				conout(TcSqlError())
			else
				TcSqlExec( "COMMIT" )
			endif
		else
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Busca o proximo IDCONTACORRENTE para inserir na tabela SCONTACORRENTE³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			nIDContaCorrente := ClsNxtIdCC(nAmbTop,nAmbClassis)

			//Insere um registro de pagto A MENOR (Debito) na tabela SCONTACORRENTE do RM Classis Net
			aDados := {}
			aAdd(aDados,{"CODCOLIGADA"			,cEmpresa							})
			aAdd(aDados,{"IDCONTACORRENTE"		,alltrim(str(nIDContaCorrente))		})						
			aAdd(aDados,{"RA"					,"'" + SE1->E1_NUMRA + "'"			})
			aAdd(aDados,{"IDHABILITACAOFILIAL"	,alltrim(str(SE1->E1_IDAPLIC))		})
			aAdd(aDados,{"IDLAN"				,alltrim(str(SE1->E1_IDLAN))		})
			aAdd(aDados,{"VALOR"				,alltrim(str(nValorSCC))			})
			aAdd(aDados,{"NATUREZA"				,"'" + cNaturezSCC + "'"			})
			aAdd(aDados,{"TIPO"					,alltrim(str(nTipoPG))				})
			aAdd(aDados,{"DATA"					,ClsQryDat(SE1->E1_BAIXA,.F.)		})			
			aAdd(aDados,{"CODUSUARIO"			,"'mestre'"							})
			aAdd(aDados,{"CODCOLCFO"			,cEmpresa							})
			aAdd(aDados,{"CODCFO"				,"'" + SE1->E1_CLIENTE + "'"		})
			cQuery := ClsQryIns(aDados,"SCONTACORRENTE")
			if TCSqlExec( cQuery ) < 0
				Conout(TcSqlError())
			else
				TcSqlExec( "COMMIT" )
			endif
		endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Pega os valores anteriores ja lancados (Desconto, Multa, Juros, Valor Liq.)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := " SELECT VALORDESCONTO, VALORMULTA, VALORJUROS, VALORBAIXADO FROM FLAN"
		cQuery += " WHERE CODCOLIGADA = " + cEmpresa
		cQuery += " 	AND IDLAN = " + alltrim(str(SE1->E1_IDLAN))
		cQuery := ChangeQuery(cQuery)
		iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)
							
		nValorDescont := TCQ->VALORDESCONTO - SE1->E1_DESCONT
		nValorMulta   := TCQ->VALORMULTA - SE1->E1_MULTA
		nValorJuros   := TCQ->VALORJUROS - SE1->E1_JUROS
		nValorBaixado := TCQ->VALORBAIXADO - nValorCancelado
		cSTATUSLAN 	  := '4' //1=Baixado, pois ja ocorreu alguma baixa parcial deste titulo
		
	endif
					
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza o registro referente na tabela FLAN do Classis.NET³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " UPDATE FLAN "
	cQuery += " SET DATABAIXA = " + if(lExcSCC,"NULL",ClsQryDat(SE1->E1_BAIXA,.T.))
	cQuery += " ,VALORBAIXADO = " + alltrim(str(nValorBaixado))
	cQuery += ", VALORDESCONTO = " + alltrim(str(nValorDescont))
	cQuery += ", VALORMULTA = " + alltrim(str(nValorMulta)) 
	cQuery += ", VALORJUROS = " + alltrim(str(nValorJuros)) 
	cQuery += " ,STATUSLAN = '" + cSTATUSLAN + "'"
	cQuery += " WHERE CODCOLIGADA = " + cEmpresa 
	cQuery += " 	AND IDLAN = " + alltrim(str(SE1->E1_IDLAN))
	if TcSqlExec(cQuery) < 0
		conout(TcSqlError())
	else
		TcSqlExec( "COMMIT" )
	endif
	
	If cRMver > "11.82.01"
		cQuery := " UPDATE FLANBAIXA"
		cQuery += " SET STATUS = 1 "
		cQuery += " Where codcoligada = " + cEmpresa 
		cQuery += " AND IDlan = " + alltrim(str(SE1->E1_IDLAN))
		cQuery += " AND IDBaixa = " + cIDBAIXa
		if TcSqlExec(cQuery) < 0
			conout(TcSqlError())
		else
			TcSqlExec( "COMMIT" )
		endif
		
		//Atualiza o registro referente na tabela FLAN do Classis.NET
		cQuery := " UPDATE FBOLETO "
		cQuery += " SET STATUS = 0 "
		cQuery += " WHERE CODCOLIGADA = " + cEmpresa 
		cQuery += " 	AND IDBOLETO = " + alltrim(str(SE1->E1_IDBOLET)) 
		if TcSqlExec(cQuery) < 0
			conout(TcSqlError())
		else
			TcSqlExec( "COMMIT" )
		endif
	EndIf
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera registro na INT_TITULO³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	if cGeraINT = '1'		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seta a conexao do TOP com a base do Protheus³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TCSetConn(nAmbTOP)	
		aDados := {}		
		aAdd(aDados,{"TIT_COLIGADA"				,substr(SM0->M0_CODIGO,1,2)			})
		aAdd(aDados,{"TIT_FILIAL"				,"'" + SM0->M0_CODFIL + "'"				})
		aAdd(aDados,{"TIT_PREFIXO"				,"'" + SE1->E1_PREFIXO + "'"			})		
		aAdd(aDados,{"TIT_IDTITULO"				,"'" + SE1->E1_NUM + "'"				})
		aAdd(aDados,{"TIT_IDLAN"				,"'" + alltrim(str(SE1->E1_IDLAN)) + "'"	})
		aAdd(aDados,{"TIT_NRDOC"			   	,"'" + alltrim(SE1->E1_NRDOC) + "'"	})
		aAdd(aDados,{"TIT_PARCELA"		   		,"'" + SE1->E1_PARCELA + "'"			})
		aAdd(aDados,{"TIT_TIPO"		 	   		,"'" + SE1->E1_TIPO + "'" 				})
		aAdd(aDados,{"TIT_PAGREC"		   		,"1"									})
		aAdd(aDados,{"TIT_NATUREZA"		   		,"'" + SE1->E1_NATUREZA + "'"			})
		aAdd(aDados,{"TIT_COLIGADACLI"	   		,cEmpresa								})
		aAdd(aDados,{"TIT_CLIENTE"		   		,"'" + SE1->E1_CLIENTE + "'"			})
		aAdd(aDados,{"TIT_NOMECLI"		   		,"'" + cCliente + "'"					})
		aAdd(aDados,{"TIT_EMISSAO"		   		,ClsQryDat(SE1->E1_EMIS1,.F.)			})
		aAdd(aDados,{"TIT_VENCIMENTO"	   		,ClsQryDat(SE1->E1_VENCTO,.F.)			})
		aAdd(aDados,{"TIT_VALOR"		   		,alltrim(str(SE1->E1_VALOR))			})
		aAdd(aDados,{"TIT_VALORBAIXADO"	   		,alltrim(str(nVALORBAIXADO))			})
		aAdd(aDados,{"TIT_DATABAIXA"	   		,ClsQryDat(dDataBase,.T.)				})
		aAdd(aDados,{"TIT_HISTORICO"	   		,"'" + cHist + "'"						})
		aAdd(aDados,{"TIT_DESCONTO"		   		,alltrim(str(SE1->E1_DESCONT)) 		})
		aAdd(aDados,{"TIT_MOEDA"		   		,"'" + cSimbolo + "'" 					})
		aAdd(aDados,{"TIT_NUMRA"		   		,"'" + 	SE1->E1_NUMRA + "'" 			})
		aAdd(aDados,{"TIT_VALORBOLSA"	   		,alltrim(str(SE1->E1_VLBOLSA)) 		})
		aAdd(aDados,{"TIT_MULTADIA"		   		,alltrim(str(SE1->E1_MULTA))			})
		aAdd(aDados,{"TIT_MULTA"		   		,alltrim(str(SE1->E1_MULTA)) 			})
		aAdd(aDados,{"TIT_JUROSDIA"		   		,alltrim(str(SE1->E1_VALJUR))			})
		aAdd(aDados,{"TIT_JUROS"		   		,alltrim(str(SE1->E1_JUROS))			})
		aAdd(aDados,{"TIT_CENTROCUSTO"	   		,"'" + SE1->E1_CCD + "'"				})
		aAdd(aDados,{"TIT_ORIGEM"		   		,"'" + SE1->E1_ORIGEM + "'"				})
		aAdd(aDados,{"TIT_STATUS"		   		,"'" + SE1->E1_STATUS + "'"				})
		aAdd(aDados,{"TIT_FLAGSCONTA"	   		,"'" + cFLAGSCONTA + "'"				})
		aAdd(aDados,{"TIT_IDHABILITACAOFILIAL"	,alltrim(str(SE1->E1_IDAPLIC))			})
		aAdd(aDados,{"TIT_DATAGRAVA"			,ClsQryDat(dDataBase,.T.)				})
		aAdd(aDados,{"TIT_HORAGRAVA"			,"'" + Time() + "'"						})
		aAdd(aDados,{"TIT_USUGRAVA"				,"'PROTHEUS'"							})
		aAdd(aDados,{"TIT_STATUSIMPORT"			,"'2'"									})
		aAdd(aDados,{"TIT_ROTIMPORT"			,"'" + cROTIMPORT + "'"					})
		aAdd(aDados,{"TIT_ROTGRAVA"				,"'" +  cROTGRAVA + "'"					})
		aAdd(aDados,{"TIT_OBSIMPORT"			,"'" + cOBSIMPORT + "'"				 	})
		aAdd(aDados,{"TIT_PROCIMPORT"			,"'" + cPROCIMPORT + "'"				})
		aAdd(aDados,{"TIT_TIPOPROC"				,"'CBX'"								})
		aAdd(aDados,{"TIT_RECNOSE1"				,alltrim(str(SE1->(Recno())))			})
		aAdd(aDados,{"TIT_VALORCANCELADOBAIXA"	,alltrim(str(nValorCancelado))			})
		aAdd(aDados,{"TIT_ITEMCONTABIL"			,"'" + SE1->E1_ITEMD + "'"				})
		aAdd(aDados,{"TIT_CLASSEVALOR"			,"'" + SE1->E1_CLVLDB + "'"				})
		aAdd(aDados,{"TIT_BANCO"  		 		,"'" + SE1->E1_PORTADO + "'"			})
		aAdd(aDados,{"TIT_AGENCIA"		 		,"'" + SE1->E1_AGEDEP + "'"				})
		aAdd(aDados,{"TIT_CONTABCO"		 		,"'" + SE1->E1_CONTA + "'"				})
		aAdd(aDados,{"TIT_NOSSONUMERO"	 		,"'" + SE1->E1_NUMBCO + "'"				})
		aAdd(aDados,{"TIT_SERVICO"		 		,"'" + SE1->E1_SERVICO + "'"			})
		aAdd(aDados,{"TIT_IDBOLETO"		 		,alltrim(str(SE1->E1_IDBOLET))			})
		aAdd(aDados,{"TIT_NUMEROINSC"	 		, alltrim(str(SE1->E1_NUMINSC))		})
		aAdd(aDados,{"TIT_PROCEL"		 		,alltrim(str(SE1->E1_PROCEL))			})
		If ClsVersion("TIT_VALORBOLSAPONT")
			aAdd(aDados,{"TIT_VALORBOLSAPONT"	, alltrim(str(SE1->E1_VLBOLP))			})
		EndIf		
		If ClsVersion("TIT_VALORFIES")
			aAdd(aDados,{"TIT_VALORFIES"		, alltrim(str(SE1->E1_VLFIES))			})
		EndIf
		If ClsVersion("TIT_TURMA")
			aAdd(aDados,{"TIT_TURMA"			,"'" + SE1->E1_TURMA + "'"				})
		EndIf
    	If ClsVersion("TIT_PRODUTO")
 			aAdd(aDados,{"TIT_PRODUTO"			,"'" + SE1->E1_PRODUTO + "'"			})
    	EndIf    	
    	If ClsVersion("TIT_NENSINO")
 			aAdd(aDados,{"TIT_NENSINO"			, alltrim(str(SE1->E1_NIVENS))			})
    	EndIf   	
    	If ClsVersion("TIT_PLNPAG")
 			aAdd(aDados,{"TIT_PLNPAG"			,"'" + SE1->E1_PLNPAG + "'"				})
    	EndIf
		//Monta a query
		cQuery := ClsQryIns(aDados,"INT_TITULO")
		If TcSqlExec(cQuery) < 0
			conout(TcSqlError())
		Else
			TcSqlExec( "COMMIT" )
		Endif
	Endif
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Finaliza a conexao do TOP com o ambiente do RM Corpore³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	TcUnLink(nAmbCLASSIS)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Alterna o TOP para o ambiente do Protheus³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	TCSetConn(nAmbTOP)	

endif

Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsProcExc
Dispara o processamento da exclusao de titulos replicando as informacoes para
as tabelas do Corpore e exibindo a tela de processamento do tipo "MsgRun" 

@param nSE1Rec 		Recno da SE1 referente ao titulo excluido.  
	   cGeraINT 	Gera registro na INT_TITULO (1 - Sim, 0 - Nao)
	   cROTIMPORT   Nome da rotina responsavel pela exclusao (FIN040 por exemplo)
@author  Cesar A. Bianchi / Alberto Deviviente / Michelle Grecco
@version P10
@since 	 23/04/09
@return Nil
/*/
//-------------------------------------------------------------------------------------
Function ClsProcExc(nSE1Rec,cGeraINT,cROTIMPORT) 
Local aArea := getArea()

MsgRun(STR0005,STR0006,{|| ClsExcTit(nSE1Rec,cGeraINT,cROTIMPORT) })

RestArea(aArea)	
Return	

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsExcTit
Replica a exclusao do titulo para dentro do CorporeRM de acordo com a sua origem (Biblios, Classis Net)
@param nSE1Rec 		Recno da SE1 referente ao titulo excluido.  
	   cGeraINT 	Gera registro na INT_TITULO (1 - Sim, 0 - Nao)
	   cROTIMPORT   Nome da rotina responsavel pela exclusao (FIN040 por exemplo)
@author  Cesar A. Bianchi / Alberto Deviviente / Michelle Grecco
@version P10
@since 	 23/04/09
@see ClsProcExc
@return Nil
/*/
//-------------------------------------------------------------------------------------
Function ClsExcTit(nSE1Rec,cGeraINT,cROTIMPORT)
Local cQuery  := " "
Local cPROCIMPORT := 'D' //D=Deleção
Local aTables := {}	
Local cEmpresa := SM0->M0_CODIGO
Local nAmbTop := 0
Local nAmbClassis := 0
Local cCliente 		:= Replace(SE1->E1_NOMCLI,"'","''")
Local cHist   		:= Replace(SE1->E1_HIST,"'","''")
Local cSimbolo		:= "R$"
Local cROTGRAVA   	:= cRotImport
Local cOBSIMPORT	:= " "
Local NVALORBAIXADO	:= 0
Local NVALORCANCELADO := 0
Local CFLAGSCONTA	:= ' '
Local lOracle		:= "ORACLE" $ Upper(TCGetDB())
Local lExclContrat  := .F. //Indica se exclui o contrato, nos casos de cancelamento de Liquidacao (Negociacao)
Local nCount  		:= 0
Local nIdParc  		:= 0
Local nIdPerlet
Local cCodContrat
Local cRa 			:= ""
Local aDados		:= {}
local cRMver			:= ClsVerBsRM()
Local cRMfilial	:= SM0->M0_CODFIL

Default cRotImport  := " " 
Default cROTGRAVA   := " " 

//Valida se esta usando gestão
if FWSizeFilial() > 2
	cEmpresa	:= CLSFILGES(SM0->M0_CODIGO,FWxFilial())[1]
	cRMfilial 	:= CLSFILGES(SM0->M0_CODIGO,FWxFilial())[2]
EndIf

If Empty(AllTrim(cEmpresa))
	cEmpresa := "' '"	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona na SE1 passado como parametro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SE1')
SE1->(dbSetOrder(1))
SE1->(dbGoTo(nSE1Rec))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca a conexao com a base do Corpore³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lOk := _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)

if lOk	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seta a conexao do TOP com a base da Corpore³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCSetConn(nAmbTOP)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca o codigo da conta caixa³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cQuery := " SELECT SA6.A6_CODCXA CODCXA FROM " + retsqlname('SA6') + " SA6 "
	cQuery += " WHERE SA6.A6_FILIAL = '" + xFilial('SA6') + "'"
	cQuery += " 	AND SA6.A6_COD = '" + SE1->E1_PORTADO + "'" 
	cQuery += "		AND SA6.A6_AGENCIA = '" + SE1->E1_AGEDEP + "'"
	cQuery += "     AND SA6.A6_NUMCON = '" + SE1->E1_CONTA + "'" 
	cQuery += "     AND D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)	
	cCodCxa := TCQ->CODCXA
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seta a conexao do TOP com a base da Corpore³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCSetConn(nAmbCLASSIS)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca o Numero correto da Conta no Classis³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " SELECT NROCONTA NROCONTA FROM FCXA "
	cQuery += " WHERE CODCOLIGADA = " + cEmpresa
	cQuery += " 	AND CODCXA = '" + cCodCXA + "'"
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)
	cConta := TCQ->NROCONTA
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Desabilita as constraints ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd(aTables,"SLAN")
	aAdd(aTables,"SBOLSALAN")
	aAdd(aTables,"FLANRATCCU")
	aAdd(aTables,"FLANCOMPL")
	aAdd(aTables,"FLAN")
	aAdd(aTables,"SCONTACORRENTE")
	aAdd(aTables,"LDESCLAN")
	//PxCConstr(.F.,aTables,nAmbCLASSIS,nAmbTop)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existe a tabela SLANCRED³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if lOracle
		cQuery := " SELECT COUNT(*) TOTAL FROM ALL_TABLES WHERE TABLE_NAME = 'SLANCRED' "
		iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)        
    else
   		cQuery := " SELECT ISNULL(count(NAME),0) TOTAL FROM sysobjects "
		cQuery += " WHERE name = 'SLANCRED' "
		iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)
    endif
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se a tabela SLANCRED existe, entao exclui as evidencias que ela possui³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If TCQ->TOTAL > 0	

		//::Desabilita as contraints da SLANCRED
		PxCConstr(.F.,{'SLANCRED'},nAmbCLASSIS,nAmbTop)		
		
		//::Exclui lancamentos da SLANCRED
		//::NAO IMPLEMENTADO POIS AINDA NAO TEMOS AMBIENTE COM ESTA TABELA - 28/04/2009 Cesar A. Bianchi:://

		//::Reabilita as constraints da SLANCRED
		PxCConstr(.T.,{'SLANCRED'},nAmbCLASSIS,nAmbTop)
	endif
					
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Exclui registro da tabela SBOLSALAN³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " DELETE FROM SBOLSALAN "
	cQuery += " WHERE CODCOLIGADA = " + cEmpresa 
	cQuery += " 	AND IDLAN = " + alltrim(str(SE1->E1_IDLAN))
	iif(TcSqlExec(cQuery) < 0,conout(TcSqlError()),TcSqlExec("COMMIT"))
	
	if cRotImport == "FIN460" //Chamada atraves da Rotina de Liquidacao (Negociacao)
		//Busca ID da Parcela a ser excluida da tabela SPARCELA
		cQuery := " SELECT IDPARCELA FROM SLAN "
		cQuery += " WHERE CODCOLIGADA = " + cEmpresa
		cQuery += " 	AND IDLAN = " + alltrim(str(SE1->E1_IDLAN))
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQTEMP", .F., .T.)
		nIdParc := TCQTEMP->IDPARCELA
		
		TCQTEMP->( dbCloseArea() )
		
		//Verifica se deve ou nao excluir o Contrato do aluno (tabela SCONTRATO)
		cQuery := "SELECT A.RA, A.CODCONTRATO, A.IDPERLET FROM SPARCELA A, SPARCELA B"
		cQuery += " WHERE B.CODCOLIGADA = " + cEmpresa
		cQuery += "   AND B.IDPARCELA = "+alltrim(str(nIdParc))
		cQuery += "   AND A.CODCOLIGADA = B.CODCOLIGADA"
		cQuery += "   AND A.RA = B.RA"
		cQuery += "   AND A.CODCONTRATO = B.CODCONTRATO"
		cQuery += "   AND A.IDPERLET = B.IDPERLET "
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQTEMP", .F., .T.)
		TCQTEMP->( dbEval( {|| nCount++ } ) )
		
		if nCount == 1 //Se for a ultima parcela que sera excluida, entao exclui o contrato tambem
			TCQTEMP->( dbGoTop() )
			lExclContrat := .T.
			cRa			:= Rtrim(TCQTEMP->RA)
			cCodContrat := TCQTEMP->CODCONTRATO
			nIdPerlet 	:= TCQTEMP->IDPERLET
		endif
		TCQTEMP->( dbCloseArea())
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Exclui registro da tabela SLAN³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " DELETE FROM SLAN "
	cQuery += " WHERE CODCOLIGADA = " + cEmpresa
	cQuery += " 	AND IDLAN = " + alltrim(str(SE1->E1_IDLAN))
	iif(TcSqlExec(cQuery) < 0,conout(TcSqlError()),TcSqlExec("COMMIT"))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Exclui registro da tabela SPARCELA³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if cRotImport == "FIN460" //Chamada atraves da Rotina de Liquidacao (Negociacao)
		cQuery := " DELETE FROM SPARCELA "
		cQuery += " WHERE SPARCELA.CODCOLIGADA = " + cEmpresa
		cQuery += " 	AND SPARCELA.IDPARCELA = "+alltrim(str(nIdParc))
		iif(TcSqlExec(cQuery) < 0,conout(TcSqlError()),TcSqlExec("COMMIT"))
		
		if lExclContrat	 //Exclui o contrato do aluno, pois nao existem mais parcelas associadas a este contrato
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Exclui registro da tabela SCONTRATO³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cQuery := " DELETE FROM SCONTRATO "
			cQuery += " WHERE CODCOLIGADA = " + cEmpresa
			cQuery += "   AND RA = '"+cRa+"'"
			cQuery += "   AND CODCONTRATO = '"+cCodContrat+"'"
			cQuery += "   AND IDPERLET = "+alltrim(str(nIdPerlet))
			iif(TcSqlExec(cQuery) < 0,conout(TcSqlError()),TcSqlExec("COMMIT"))
		endif
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Exclui registro da tabela FLANRATDEP³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " DELETE FROM FLANRATDEP "
	cQuery += " WHERE CODCOLIGADA =  " + cEmpresa
	cQuery += " 	AND IDLAN = " + alltrim(str(SE1->E1_IDLAN))
	iif(TcSqlExec(cQuery) < 0,conout(TcSqlError()),TcSqlExec("COMMIT"))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Exclui registro da tabela FLANRATCCU³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " DELETE FROM FLANRATCCU "
	cQuery += " WHERE CODCOLIGADA =  " + cEmpresa
	cQuery += " 	AND IDLAN = " + alltrim(str(SE1->E1_IDLAN))
	iif(TcSqlExec(cQuery) < 0,conout(TcSqlError()),TcSqlExec("COMMIT"))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Exclui todos o(s) registro(s) se existir na tabela SCONTACORRENTE ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " DELETE FROM SCONTACORRENTE "
	cQuery += " WHERE CODCOLIGADA = " + cEmpresa
	cQuery += " 	AND RA = '" + RTrim(SE1->E1_NUMRA) + "'"
	cQuery += " 	AND IDHABILITACAOFILIAL = " + alltrim(str(SE1->E1_IDAPLIC))
	cQuery += " 	AND IDLAN = " + alltrim(str(SE1->E1_IDLAN))
	cQuery += "    	AND CODCOLCFO = " + cEmpresa
	cQuery += " 	AND CODCFO = '" + SE1->E1_CLIENTE + "'" 
	iif(TcSqlExec(cQuery) < 0,conout(TcSqlError()),TcSqlExec("COMMIT"))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Exclui registro da tabela FLANCOMPL³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " DELETE FROM FLANCOMPL "
	cQuery += " WHERE CODCOLIGADA = " + cEmpresa
	cQuery += " 	AND IDLAN = " +  alltrim(str(SE1->E1_IDLAN)) 
	iif(TcSqlExec(cQuery) < 0,conout(TcSqlError()),TcSqlExec("COMMIT"))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Exclui registro da tabela LDESCLAN³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " DELETE FROM LDESCLAN "
	cQuery += " WHERE CODCOLIGADA = " + cEmpresa
	cQuery += " 	AND CODLANC = " + alltrim(str(SE1->E1_IDLAN))
   	iif(TcSqlExec(cQuery) < 0,conout(TcSqlError()),TcSqlExec("COMMIT"))
   	
   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Exclui registro da tabela SPSINSCRICAOAREAOFERTADA³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " DELETE FROM SPSINSCRICAOAREAOFERTADA "
	cQuery += " WHERE CODCOLIGADALAN = " + cEmpresa
	cQuery += " 	AND IDLAN = " + alltrim(str(SE1->E1_IDLAN))
   	iif(TcSqlExec(cQuery) < 0,conout(TcSqlError()),TcSqlExec("COMMIT"))
   	
   	If cRMver > "11.82.01"
		//Exclui registro da tabela FLANBOLETO
		cQuery := " DELETE FROM FLANBOLETO "
		cQuery += " WHERE CODCOLIGADA = " + cEmpresa
		cQuery += " 	AND IDLAN = " + alltrim(str(SE1->E1_IDLAN))
		cQuery += " 	AND IDBOLETO = " + alltrim(str(SE1->E1_IDBOLET))
	   	iif(TcSqlExec(cQuery) < 0,conout(TcSqlError()),TcSqlExec("COMMIT"))
		
		//Exclui registro da tabela FBOLETO
		cQuery := " DELETE FROM FBOLETO "
		cQuery += " WHERE CODCOLIGADA = " + cEmpresa
		cQuery += " 	AND IDBOLETO = " + alltrim(str(SE1->E1_IDBOLET))
	   	iif(TcSqlExec(cQuery) < 0,conout(TcSqlError()),TcSqlExec("COMMIT"))
	EndIf	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Exclui registro da tabela FLAN³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " DELETE FROM FLAN "
	cQuery += " WHERE CODCOLIGADA = " + cEmpresa
	cQuery += " 	AND IDLAN = " + alltrim(str(SE1->E1_IDLAN))
   	iif(TcSqlExec(cQuery) < 0,conout(TcSqlError()),TcSqlExec("COMMIT"))
   	
   	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Reabilita todas as constraints desabilitadas. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//PxCConstr(.T.,aTables,nAmbCLASSIS,nAmbTop)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera registro na INT_TITULO³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if cGeraINT = '1'
		TCSetConn(nAmbTOP)	
		aAdd(aDados,{"TIT_COLIGADA"		,cEmpresa			})
		aAdd(aDados,{"TIT_FILIAL"		,"'" + cRMfilial + "'"					})
		aAdd(aDados,{"TIT_PREFIXO"		,"'" + SE1->E1_PREFIXO + "'"				})
		aAdd(aDados,{"TIT_IDTITULO"		,"'" +  SE1->E1_NUM + "'"					})
		aAdd(aDados,{"TIT_IDLAN"		,"'" + alltrim(str(SE1->E1_IDLAN)) + "'"	})
		aAdd(aDados,{"TIT_NRDOC"		,"'" + alltrim(SE1->E1_NRDOC) + "'"		})
		aAdd(aDados,{"TIT_PARCELA"		,"'" +  SE1->E1_PARCELA + "'"				})
		aAdd(aDados,{"TIT_TIPO"			,"'" + SE1->E1_TIPO + "'"					})
		aAdd(aDados,{"TIT_PAGREC"		, '1'										})
		aAdd(aDados,{"TIT_NATUREZA"		,"'" +  SE1->E1_NATUREZA + "'"				})
		aAdd(aDados,{"TIT_COLIGADACLI"	,cEmpresa									})
		aAdd(aDados,{"TIT_CLIENTE"		,"'" +  SE1->E1_CLIENTE + "'"				})
		aAdd(aDados,{"TIT_NOMECLI"		,"'" +  cCliente + "'"						})
		aAdd(aDados,{"TIT_EMISSAO"		,ClsQryDat(SE1->E1_EMIS1,.F.)				})
		aAdd(aDados,{"TIT_VENCIMENTO"	,ClsQryDat(SE1->E1_VENCTO,.F.)				})
		aAdd(aDados,{"TIT_VALOR"		,alltrim(str(SE1->E1_VALOR))				})
		aAdd(aDados,{"TIT_VALORBAIXADO",alltrim(str(nVALORBAIXADO))				})
		aAdd(aDados,{"TIT_DATABAIXA"	,ClsQryDat(SE1->E1_BAIXA,.F.)				})
		aAdd(aDados,{"TIT_HISTORICO"	,"'" +  cHist + "'"							})
		aAdd(aDados,{"TIT_DESCONTO"		,alltrim(str(SE1->E1_DESCONT))				})
		aAdd(aDados,{"TIT_MOEDA"		,"'" + cSimbolo + "'"						})
		aAdd(aDados,{"TIT_NUMRA"		,"'" +  SE1->E1_NUMRA + "'"					})
		aAdd(aDados,{"TIT_VALORBOLSA"	,alltrim(str(SE1->e1_VLBOLSA))				})
		aAdd(aDados,{"TIT_MULTADIA"		,alltrim(str(SE1->E1_MULTA))				})
		aAdd(aDados,{"TIT_MULTA"		,alltrim(str(SE1->E1_MULTA))				})
		aAdd(aDados,{"TIT_JUROSDIA"		,alltrim(str(SE1->E1_VALJUR))				})
		aAdd(aDados,{"TIT_JUROS"		,alltrim(str(SE1->E1_JUROS))				})
		aAdd(aDados,{"TIT_CENTROCUSTO"	,"'" + SE1->E1_CCD + "'"					})
		aAdd(aDados,{"TIT_ORIGEM"		,"'" + SE1->E1_ORIGEM + "'"					})
		aAdd(aDados,{"TIT_STATUS"		,"'" + SE1->E1_STATUS + "'"					})
		aAdd(aDados,{"TIT_FLAGSCONTA"	,"'" + cFLAGSCONTA + "'"					})
		aAdd(aDados,{"TIT_IDHABILITACAOFILIAL",alltrim(str(SE1->E1_IDAPLIC))		})
		aAdd(aDados,{"TIT_DATAGRAVA"	,ClsQryDat(dDataBase,.T.)					})
		aAdd(aDados,{"TIT_HORAGRAVA"	,"'" + Time() + "'"							})
		aAdd(aDados,{"TIT_USUGRAVA"		,"'" + "PROTHEUS" + "'"						})
		aAdd(aDados,{"TIT_STATUSIMPORT"	,"'" + "2" + "'"							})
		aAdd(aDados,{"TIT_ROTIMPORT"	,"'" + cROTIMPORT + "'"						})
		aAdd(aDados,{"TIT_ROTGRAVA"		,"'" + cROTGRAVA + "'"						})
		aAdd(aDados,{"TIT_OBSIMPORT"	,"'" + cOBSIMPORT + "'"						})
		aAdd(aDados,{"TIT_PROCIMPORT"	,"'" + cPROCIMPORT + "'"					})
		aAdd(aDados,{"TIT_TIPOPROC"		,"'" + "EXC" + "'"							})
		aAdd(aDados,{"TIT_RECNOSE1"		,alltrim(str(SE1->(Recno())))				})
		aAdd(aDados,{"TIT_VALORCANCELADOBAIXA",alltrim(str(nValorCancelado))		})
		aAdd(aDados,{"TIT_ITEMCONTABIL"	,"'" +  SE1->E1_ITEMD + "'"					})
		aAdd(aDados,{"TIT_CLASSEVALOR"	,"'" +  SE1->E1_CLVLDB + "'"				})
		aAdd(aDados,{"TIT_BANCO"		,"'" +  SE1->E1_PORTADO + "'"				})
		aAdd(aDados,{"TIT_AGENCIA"		,"'" +  SE1->E1_AGEDEP + "'"				})
		aAdd(aDados,{"TIT_CONTABCO"		,"'" +  SE1->E1_CONTA + "'"					})
		aAdd(aDados,{"TIT_NOSSONUMERO"	,"'" +  SE1->E1_NUMBCO + "'"				})
		aAdd(aDados,{"TIT_SERVICO"		,"'" +  SE1->E1_SERVICO + "'"				})
		aAdd(aDados,{"TIT_IDBOLETO"		,alltrim(str(SE1->E1_IDBOLET))				})
		aAdd(aDados,{"TIT_NUMEROINSC"	,alltrim(str(SE1->E1_NUMINSC))				})
		aAdd(aDados,{"TIT_PROCEL"		,alltrim(str(SE1->E1_PROCEL))				})
		If ClsVersion("TIT_VALORBOLSAPONT")
			aAdd(aDados,{"TIT_VALORBOLSAPONT"	, alltrim(str(SE1->E1_VLBOLP))		})
		EndIf		
		If ClsVersion("TIT_VALORFIES")
			aAdd(aDados,{"TIT_VALORFIES"	, alltrim(str(SE1->E1_VLFIES))			})
		EndIf
		If ClsVersion("TIT_TURMA")
			aAdd(aDados,{"TIT_TURMA"	,"'" + SE1->E1_TURMA + "'"					})
		EndIf
    	If ClsVersion("TIT_PRODUTO")
 			aAdd(aDados,{"TIT_PRODUTO"	,"'" + SE1->E1_PRODUTO + "'"				})
    	EndIf    	
    	If ClsVersion("TIT_NENSINO")
 			aAdd(aDados,{"TIT_NENSINO"	, alltrim(str(SE1->E1_NIVENS))				})
    	EndIf   	
    	If ClsVersion("TIT_PLNPAG")
 			aAdd(aDados,{"TIT_PLNPAG"	,"'" + SE1->E1_PLNPAG + "'"					})
    	EndIf
    	    	
    	//Monta a query e executa   	
    	cQuery := ClsQryIns(aDados,"INT_TITULO")
		if TcSqlExec(cQuery) < 0
			conout(TcSqlError())
		else
			TcSqlExec("COMMIT")
		endif
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Finaliza a conexao do TOP com o ambiente do RM Corpore³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	TcUnLink(nAmbCLASSIS)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Alterna o TOP para o ambiente do Protheus³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	TCSetConn(nAmbTOP)	
endif

Return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsProcAlt
Dispara o processamento da alteracao de titulos replicando as informacoes para 
as tabelas do Corpore e exibindo a tela de processamento do tipo "MsgRun" 
@param nSE1Rec 		Recno da SE1 referente ao titulo alterado.  
	   cGeraINT 	Gera registro na INT_TITULO (1 - Sim, 0 - Nao)
	   cROTIMPORT   Nome da rotina responsavel pela alteracao (FIN040 por exemplo)
@author  Cesar A. Bianchi / Alberto Deviviente / Michelle Grecco
@version P10
@since 	 23/04/09
@return Nil
/*/
//-------------------------------------------------------------------------------------
Function ClsProcAlt(nSE1Rec,cGeraINT,cROTIMPORT) 
Local aArea := getArea()

MsgRun(STR0005,STR0006,{|| ClsTitAlt(nSE1Rec,cGeraINT,cROTIMPORT) })

RestArea(aArea)	
Return	

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsProcAlt
Replica a alteracao  do titulo para dentro do CorporeRM de acordo com a sua origem (Biblios, Classis Net) 
@param nSE1Rec 		Recno da SE1 referente ao titulo alterado.  
	   cGeraINT 	Gera registro na INT_TITULO (1 - Sim, 0 - Nao)
	   cROTIMPORT   Nome da rotina responsavel pela alteracao (FIN040 por exemplo)
@author  Cesar A. Bianchi / Alberto Deviviente / Michelle Grecco
@version P10
@since 	 23/04/09
@see ClsProcAlt
@return Nil
/*/
//-------------------------------------------------------------------------------------
Function ClsTitAlt(nSE1Rec,cGeraINT,cROTIMPORT)
Local cQuery  := " "
Local cEmpresa := SM0->M0_CODIGO
Local nAmbTop := 0
Local nAmbClassis := 0
Local cCliente 		:= Replace(SE1->E1_NOMCLI,"'","''")
Local cHist   		:= Replace(SE1->E1_HIST,"'","''")
Local cSimbolo		:= "R$"      
Local cPROCIMPORT   := 'U' //U=Update
Local cROTGRAVA   	:= cRotImport
Local cOBSIMPORT	:= " "
Local NVALORBAIXADO	:= 0
Local NVALORCANCELADO:= 0
Local CFLAGSCONTA	:= ' '
Local aDados		:= {}
Default cRotImport  := " "
Default cROTGRAVA   := " "

//Valida se esta usando gestão
If FWSizeFilial() > 2
	cEmpresa	:= CLSFILGES(SM0->M0_CODIGO,FWxFilial())[1]
EndIf

If Empty(AllTrim(cEmpresa))
	cEmpresa := "' '"	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona na SE1 passado como parametro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SE1')
SE1->(dbSetOrder(1))
SE1->(dbGoTo(nSE1Rec))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca a conexao com a base do Corpore³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lOk := _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)

if lOk	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seta a conexao do TOP com a base da Corpore³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCSetConn(nAmbTOP)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca o codigo da conta caixa³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cQuery := " SELECT SA6.A6_CODCXA CODCXA FROM " + retsqlname('SA6') + " SA6 "
	cQuery += " WHERE SA6.A6_FILIAL = '" + xFilial('SA6') + "'"
	cQuery += " 	AND SA6.A6_COD = '" + SE1->E1_PORTADO + "'" 
	cQuery += "		AND SA6.A6_AGENCIA = '" + SE1->E1_AGEDEP + "'"
	cQuery += "     AND SA6.A6_NUMCON = '" + SE1->E1_CONTA + "'" 
	cQuery += "     AND D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)	
	cCodCxa := TCQ->CODCXA
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seta a conexao do TOP com a base da Corpore³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCSetConn(nAmbCLASSIS)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca o Numero correto da Conta no Classis³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " SELECT NROCONTA NROCONTA FROM FCXA "
	cQuery += " WHERE CODCOLIGADA = " + cEmpresa
	cQuery += " 	AND CODCXA = '" + cCodCXA + "'"
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)
	cConta := TCQ->NROCONTA
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seta o valor do STATUS do titulo. (0=Aberto; 1=Baixado)³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if SE1->E1_SALDO == SE1->E1_VALOR
		cSTATUSLAN := '0' //--0=Aberto
	else
		cSTATUSLAN := '1' //--1=Baixado
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza a tabela FLAN³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " UPDATE FLAN "
	cQuery += " SET DATAVENCIMENTO = " + ClsQryDat(SE1->E1_VENCREA,.F.)
	cQuery += " , VALORORIGINAL = " + alltrim(str(SE1->E1_VALOR))
	cQuery += " , HISTORICO = '" + cHist + "'" 
	cQuery += " , JUROSDIA = " + alltrim(str(SE1->E1_PORCJUR))
	cQuery += " , STATUSLAN = '" + cSTATUSLAN + "'" 
	cQuery += " WHERE CODCOLIGADA = " + cEmpresa
	cQuery += " 	AND IDLAN = " + alltrim(str(SE1->E1_IDLAN))
	iif(TcSqlExec(cQuery) < 0,conout(TcSqlError()),TcSqlExec("COMMIT"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Atualiza a tabela FLANCOMPL³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " UPDATE FLANCOMPL "  
	cQuery += " SET IDNATUREZA = '" + SE1->E1_NATUREZ + "'" 
	cQuery += " WHERE CODCOLIGADA = " + cEmpresa 
	cQuery += " 	AND IDLAN = " + alltrim(str(SE1->E1_IDLAN))
	iif(TcSqlExec(cQuery) < 0,conout(TcSqlError()),TcSqlExec("COMMIT"))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera registro na INT_TITULO³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if cGeraINT = '1'
		TCSetConn(nAmbTOP)	
		aAdd(aDados,{"TIT_COLIGADA"				,cEmpresa			})
		aAdd(aDados,{"TIT_FILIAL"				,"'" + SM0->M0_CODFIL + "'"					})
		aAdd(aDados,{"TIT_PREFIXO"				,"'" + SE1->E1_PREFIXO + "'"				})
		aAdd(aDados,{"TIT_IDTITULO"				,"'" +  SE1->E1_NUM + "'"					})
		aAdd(aDados,{"TIT_IDLAN"				,"'" + alltrim(str(SE1->E1_IDLAN)) + "'"	})
		aAdd(aDados,{"TIT_NRDOC"				,"'" + alltrim(SE1->E1_NRDOC) + "'"		})
		aAdd(aDados,{"TIT_PARCELA"				,"'" +  SE1->E1_PARCELA + "'"				})
		aAdd(aDados,{"TIT_TIPO"					,"'" + SE1->E1_TIPO + "'"					})
		aAdd(aDados,{"TIT_PAGREC"				,'1'										})
		aAdd(aDados,{"TIT_NATUREZA"				,"'" +  SE1->E1_NATUREZA + "'"				})
		aAdd(aDados,{"TIT_COLIGADACLI"			,cEmpresa									})
		aAdd(aDados,{"TIT_CLIENTE"				,"'" +  SE1->E1_CLIENTE + "'"				})
		aAdd(aDados,{"TIT_NOMECLI"				,"'" +  cCliente + "'"						})
		aAdd(aDados,{"TIT_EMISSAO"				,ClsQryDat(SE1->E1_EMIS1,.F.)				})
		aAdd(aDados,{"TIT_VENCIMENTO"			,ClsQryDat(SE1->E1_VENCTO,.F.)				})
		aAdd(aDados,{"TIT_VALOR"				,alltrim(str(SE1->E1_VALOR))				})
		aAdd(aDados,{"TIT_VALORBAIXADO"			,alltrim(str(nVALORBAIXADO))				})
		aAdd(aDados,{"TIT_DATABAIXA"			,ClsQryDat(SE1->E1_BAIXA,.F.)				})
		aAdd(aDados,{"TIT_HISTORICO"			,"'" +  cHist + "'"							})
		aAdd(aDados,{"TIT_DESCONTO"				,alltrim(str(SE1->E1_DESCONT))				})
		aAdd(aDados,{"TIT_MOEDA"				,"'" + cSimbolo + "'"						})
		aAdd(aDados,{"TIT_NUMRA"				,"'" +  SE1->E1_NUMRA + "'"					})
		aAdd(aDados,{"TIT_VALORBOLSA"			,alltrim(str(SE1->E1_VLBOLSA))				})
		aAdd(aDados,{"TIT_MULTADIA"				,alltrim(str(SE1->E1_MULTA))				})
		aAdd(aDados,{"TIT_MULTA"				,alltrim(str(SE1->E1_MULTA))				})
		aAdd(aDados,{"TIT_JUROSDIA"				,alltrim(str(SE1->E1_VALJUR))				})
		aAdd(aDados,{"TIT_JUROS"				,alltrim(str(SE1->E1_JUROS))				})
		aAdd(aDados,{"TIT_CENTROCUSTO"			,"'" + SE1->E1_CCD + "'"					})
		aAdd(aDados,{"TIT_ORIGEM"				,"'" + SE1->E1_ORIGEM + "'"					})
		aAdd(aDados,{"TIT_STATUS"				,"'" + SE1->E1_STATUS + "'"					})
		aAdd(aDados,{"TIT_FLAGSCONTA"			,"'" + cFLAGSCONTA + "'"					})
		aAdd(aDados,{"TIT_IDHABILITACAOFILIAL"	,alltrim(str(SE1->E1_IDAPLIC))				})
		aAdd(aDados,{"TIT_DATAGRAVA"			,ClsQryDat(dDataBase,.T.)					})
		aAdd(aDados,{"TIT_HORAGRAVA"			,"'" + Time() + "'"							})
		aAdd(aDados,{"TIT_USUGRAVA"				,"'" + "PROTHEUS" + "'"						})
		aAdd(aDados,{"TIT_STATUSIMPORT"			,"'" + "2" + "'"							})
		aAdd(aDados,{"TIT_ROTIMPORT"			,"'" + cROTIMPORT + "'"						})
		aAdd(aDados,{"TIT_ROTGRAVA"				,"'" + cROTGRAVA + "'"						})
		aAdd(aDados,{"TIT_OBSIMPORT"			,"'" + cOBSIMPORT + "'"						})
		aAdd(aDados,{"TIT_PROCIMPORT"			,"'" + cPROCIMPORT + "'"					})
		aAdd(aDados,{"TIT_TIPOPROC"				,"'" + "ALT" + "'"							})
		aAdd(aDados,{"TIT_RECNOSE1"				,alltrim(str(SE1->(Recno())))				})
		aAdd(aDados,{"TIT_VALORCANCELADOBAIXA"	,alltrim(str(nValorCancelado))				})
		aAdd(aDados,{"TIT_ITEMCONTABIL"			,"'" +  SE1->E1_ITEMD + "'"					})
		aAdd(aDados,{"TIT_CLASSEVALOR"			,"'" +  SE1->E1_CLVLDB + "'"				})
		aAdd(aDados,{"TIT_BANCO"				,"'" +  SE1->E1_PORTADO + "'"				})
		aAdd(aDados,{"TIT_AGENCIA"				,"'" +  SE1->E1_AGEDEP + "'"				})
		aAdd(aDados,{"TIT_CONTABCO"				,"'" +  SE1->E1_CONTA + "'"					})
		aAdd(aDados,{"TIT_NOSSONUMERO"			,"'" +  SE1->E1_NUMBCO + "'"				})
		aAdd(aDados,{"TIT_SERVICO"				,"'" + SE1->E1_SERVICO + "'"				})
		aAdd(aDados,{"TIT_IDBOLETO"				,alltrim(str(SE1->E1_IDBOLET))				})
		aAdd(aDados,{"TIT_NUMEROINSC"			,alltrim(str(SE1->E1_NUMINSC))				})
		aAdd(aDados,{"TIT_PROCEL"				,alltrim(str(SE1->E1_PROCEL))				})
		If ClsVersion("TIT_VALORBOLSAPONT")
			aAdd(aDados,{"TIT_VALORBOLSAPONT"	, alltrim(str(SE1->E1_VLBOLP))			})
		EndIf		
		If ClsVersion("TIT_VALORFIES")
			aAdd(aDados,{"TIT_VALORFIES"   		, alltrim(str(SE1->E1_VLFIES))			})
		EndIf
		If ClsVersion("TIT_TURMA")
			aAdd(aDados,{"TIT_TURMA"			,"'" + SE1->E1_TURMA + "'"				})
		EndIf
    	If ClsVersion("TIT_PRODUTO")
 			aAdd(aDados,{"TIT_PRODUTO" 			,"'" + SE1->E1_PRODUTO + "'"			})
    	EndIf    	
    	If ClsVersion("TIT_NENSINO")
 			aAdd(aDados,{"TIT_NENSINO"			, alltrim(str(SE1->E1_NIVENS))			})
    	EndIf   	
    	If ClsVersion("TIT_PLNPAG")
 			aAdd(aDados,{"TIT_PLNPAG" 			,"'" + SE1->E1_PLNPAG + "'"				})
    	EndIf
        //Monta a query e executa
		cQuery := ClsQryIns(aDados,"INT_TITULO")
		iif(TcSqlExec(cQuery) < 0,conout(TcSqlError()),TcSqlExec("COMMIT"))
	endif
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Finaliza a conexao do TOP com o ambiente do RM Corpore³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	TcUnLink(nAmbCLASSIS)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Alterna o TOP para o ambiente do Protheus³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	TCSetConn(nAmbTOP)
endif

Return
 
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsProcInc
Dispara o processamento da inclusao de titulos replicando as informacoes para 
as tabelas do Corpore e exibindo a tela de processamento do tipo "MsgRun" 
@param nSE1Rec 		Recno da SE1 referente ao titulo incluido
	   cGeraINT 	Gera registro na INT_TITULO (1 - Sim, 0 - Nao)
	   cROTIMPORT   Nome da rotina responsavel pela inclusao (FIN040 por exemplo)
@author  Cesar A. Bianchi / Alberto Deviviente / Michelle Grecco
@version P10
@since 	 23/04/09
@return Nil
/*/
//-------------------------------------------------------------------------------------
Function ClsProcInc(nSE1Rec,cGeraINT,cROTIMPORT,cServ) 
Local aArea := getArea()

MsgRun(STR0005,STR0006,{|| ClsTitInc(nSE1Rec,cGeraINT,cROTIMPORT,cServ) })

RestArea(aArea)	
Return	

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsTitInc
Replica a inclusao do titulo para dentro do CorporeRM de acordo com a sua origem (Biblios, Classis Net)
@param nSE1Rec 		Recno da SE1 referente ao titulo incluido
	   cGeraINT 	Gera registro na INT_TITULO (1 - Sim, 0 - Nao)
	   cROTIMPORT   Nome da rotina responsavel pela inclusao (FIN040 por exemplo)
@author Cesar A. Bianchi / Alberto Deviviente / Michelle Grecco
@version P10
@since 	 23/04/09
@see ClsProcInc 
@return Nil
/*/
//-------------------------------------------------------------------------------------
Function ClsTitInc(nSE1Rec,cGeraINT,cROTIMPORT,cServ)
Local cQuery  		:= " "
Local cEmpresa 		:= SM0->M0_CODIGO
Local nAmbTop  		:= 0
Local nAmbClassis 	:= 0
Local cCliente 		:= Replace(SE1->E1_NOMCLI,"'","''")
Local cHist   		:= Replace(SE1->E1_HIST,"'","''")
Local cSimbolo		:= "R$"      
Local cPROCIMPORT   := 'I' //I=Insert
Local cROTGRAVA   	:= cRotImport
Local cOBSIMPORT	:= " "
Local NVALORBAIXADO	:= 0
Local NVALORCANCELADO:= 0
Local CFLAGSCONTA	:= ' '
Local aDados		:= {}
Local nNFOUDUP 		:= 0
Local nTAXASVENDOR  := 0
Local nJUROSVENDOR  := 0
Local nCODCOLCXA    := Val(cEmpresa)
Local nSTATUSEXPORTACAO := 0
Local nNUMLOTECONTABIL := 0
Local nSTATUSEXTRATO := 0
Local nCNABSTATUS := 0
Local nREEMBOLSAVEL := 0
Local nBAIXAAUTORIZADA := 1
Local nTEMCHEQUEPARCIAL := 0
Local nJAIMPRIMIU := 0
Local nNUMBLOQUEIOS := 0
Local nALTERACAOBLOQUEADA := 0
Local nDESCONTADO := 0
Local nINSSEMOUTRAEMPRESA := 0
Local nPERCENTBASEINSS := 0
Local nPERCBASEINSSEMPREGADO := 0
Local nIMPOSTOEDITADO := 0
Local nREUTILIZACAO 	:= 0
Local cIDConvenio   	:=""
Local cConvenio   	:=""
local cRMver			:= ClsVerBsRM()
Default cRotImport  	:= " "
Default cROTGRAVA   	:= " "
Default cServ			:= " "

//valida se esta usando gestão
if FWSizeFilial() > 2
	cEmpresa	:= CLSFILGES(SM0->M0_CODIGO,FWCodFil())[1]
	cRMfilial	:= CLSFILGES(SM0->M0_CODIGO,FWCodFil())[2]
	nCODCOLCXA	:= val(cEmpresa)
Else
	cEmpresa	:= SM0->M0_CODIGO
	cRmFilial	:= SE1->E1_FILIAL
endIf

If Empty(AllTrim(cEmpresa))
	cEmpresa := "' '"	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona na SE1 passado como parametro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SE1')
SE1->(dbSetOrder(1))
SE1->(dbGoTo(nSE1Rec))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca a conexao com a base do Corpore³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lOk := _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)

if lOk .and. !Empty(SE1->E1_NUMRA)	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seta a conexao do TOP com a base da Corpore³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCSetConn(nAmbTOP)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca o codigo da conta caixa³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cRMver > "11.82.01"
		cCodCxa := CNTCXARM(SE1->E1_NUMLIQ) //Seleciona a conta caixa de acordo com a configuração do RM
	Else
		IF SE1->E1_ORIGEM = "FINA460 "	
			cQuery := " SELECT SA6.A6_CODCXA CODCXA FROM " + retsqlname('SA6') + " SA6 "
			cQuery += " WHERE SA6.A6_FILIAL = '" + xFilial('SA6') + "'"
			cQuery += " 	AND SA6.A6_COD = '" 		+ SE1->E1_BCOCHQ + "'" 
			cQuery += "	AND SA6.A6_AGENCIA = '" 	+ SE1->E1_AGECHQ + "'"
			cQuery += "   AND SA6.A6_NUMCON = '" 	+ SE1->E1_CTACHQ + "'" 
			cQuery += "   AND D_E_L_E_T_ = ' ' "
			cQuery := ChangeQuery(cQuery)
			iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)	
			cCodCxa := TCQ->CODCXA
		Else
			cQuery := " SELECT SA6.A6_CODCXA CODCXA FROM " + retsqlname('SA6') + " SA6 "
			cQuery += " WHERE SA6.A6_FILIAL = '" + xFilial('SA6') + "'"
			cQuery += " 	AND SA6.A6_COD = '" 		+ SE1->E1_PORTADO + "'" 
			cQuery += "	AND SA6.A6_AGENCIA = '" 	+ SE1->E1_AGEDEP + "'"
			cQuery += "   AND SA6.A6_NUMCON = '" 	+ SE1->E1_CONTA + "'" 
			cQuery += "   AND D_E_L_E_T_ = ' ' "
			cQuery := ChangeQuery(cQuery)
			iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)	
			cCodCxa := TCQ->CODCXA
		EndIf
	EndIf
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seta a conexao do TOP com a base da Corpore³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCSetConn(nAmbCLASSIS)
	
	//Busca o Numero correto da Conta no Classis
	cQuery := "SELECT CONVENIO,IDCONVENIO FROM FCONVENIO"
	cQuery += " WHERE CODCOLIGADA = " + cEmpresa
	cQuery += " 	AND CODCXA = '" + alltrim(cCodCXA) + "'"
	cQuery += "   AND FDEFAULT = 1"
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)
	cIDConvenio := TCQ-> IDCONVENIO
	cConvenio := TCQ-> CONVENIO
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca o Numero correto da Conta no Classis³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " SELECT NROCONTA NROCONTA FROM FCXA "
	cQuery += " WHERE CODCOLIGADA = " + cEmpresa
	cQuery += " 	AND CODCXA = '" + alltrim(cCodCXA) + "'"
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)
	cConta := TCQ->NROCONTA
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o cliente para o qual o titulo foi incluido pertence ao CLASSIS³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " SELECT COUNT(CODCFO) TOTAL FROM FCFO " 
	cQuery += " WHERE CODCOLIGADA = " + cEmpresa 
	cQuery += " AND CODCFO = '" + SE1->E1_CLIENTE + "'"
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)
					
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Somente prosegue com o processamento para inclusao do titulo na FLAN                                ³
	//³	se o cliente para o qual o titulo que foi incluido no Protheus pertencer ao CLASSIS.NET (RM) tambem³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if TCQ->TOTAL > 0
		if SE1->E1_SALDO == SE1->E1_VALOR
			cSTATUSLAN := '0' //0=Aberto
		else
			cSTATUSLAN := '1' //1=Baixado
		Endif
							
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Busca o proximo IDLAN para inserir na tabela FLAN ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nE1_IDLAN := ClsNxtIdLa(nAmbTop,nAmbCLASSIS)
							
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Busca o proximo IDBOLETO para inserir na tabela FLAN³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		nE1_IDBOLET 	:= ClsNxtIdBo(nAmbTop,nAmbCLASSIS)
        
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Busca o proximo CODTDOBOL (Numero do Documento) para inserir na tabela FLAN³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		cE1_NRDOC		:= alltrim(str(ClsNxtNrDc(nAmbTop,nAmbCLASSIS)))
		nREUTILIZACAO 	:= val(SE1->E1_PARCELA)
		
		TCSetConn(nAmbTOP)
		
		IF ExistBlock("FA60LIQ")
			ExecBlock("FA60LIQ",.F.,.F.,{nE1_IDBOLET})
		EndIf
		
		TCSetConn(nAmbCLASSIS)			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Insere um novo registro na tabela FLAN³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := " INSERT INTO FLAN "
		cQuery += " (CODCOLIGADA,IDLAN,CODFILIAL,NUMERODOCUMENTO, "
		cQuery += " PARCELA,CODTDO,CODCOLCFO,CODCFO, "
		cQuery += " DATAEMISSAO,DATAVENCIMENTO,VALORORIGINAL,DATABAIXA,HISTORICO, "
		cQuery += " TIPOCONTABILLAN,VALORDESCONTO,VALORMULTA,VALORJUROS,VALORBAIXADO, "
		cQuery += " JUROSDIA,MULTADIA,CODMOEVALORORIGINAL,STATUSLAN,CODCCUSTO,CODAPLICACAO,PAGREC, "
		cQuery += " NFOUDUP, TAXASVENDOR, JUROSVENDOR, CODCOLCXA, STATUSEXPORTACAO, NUMLOTECONTABIL, STATUSEXTRATO, CNABSTATUS, "
		cQuery += " REEMBOLSAVEL, BAIXAAUTORIZADA, TEMCHEQUEPARCIAL, JAIMPRIMIU, NUMBLOQUEIOS, ALTERACAOBLOQUEADA, DESCONTADO, "
		cQuery += " INSSEMOUTRAEMPRESA, PERCENTBASEINSS, PERCBASEINSSEMPREGADO, IMPOSTOEDITADO, REUTILIZACAO, IDBOLETO"
		If cRMver > "11.82.01"
			cQuery += ",CNABNOSSONUMERO,CONVENIO,IDCONVENIO,CODCXA) "
		Else
			cQuery += ")"
		EndIf
		cQuery += " VALUES (" + cEmpresa + ", " + alltrim(str(nE1_IDLAN))
		cQuery += ", '" + cRMfilial + "','" + cE1_NRDOC + "'," + alltrim(str(val(SE1->E1_PARCELA))) + ",'" + alltrim(SE1->E1_TIPO) + "',"
		cQuery += cEmpresa + ",'" + SE1->E1_CLIENTE + "'," + ClsQryDat(SE1->E1_EMISSAO,.F.) + "," + ClsQryDat(SE1->E1_VENCREA,.F.) + ","
		cQuery += alltrim(str(SE1->E1_VALOR))   + "," + "NULL" + ",'" + cHIST + "',3,"
		cQuery += alltrim(str(SE1->E1_DESCONT)) + "," + alltrim(str(SE1->E1_MULTA)) + "," + alltrim(str(SE1->E1_JUROS)) + ","
		cQuery += alltrim(str(SE1->E1_VALLIQ))  + "," + alltrim(str(SE1->E1_PORCJUR)) + ","
		cQuery += alltrim(str(SE1->E1_MULTDIA)) + ",'"+ cSimbolo + "','" + cSTATUSLAN + "'," +  iif(Empty(SE1->E1_CCD),'NULL'," '" + SE1->E1_CCD + "' ") + ",'PR',1,"
		cQuery += alltrim(str(nNFOUDUP)) + "," + alltrim(str(nTAXASVENDOR)) + "," + alltrim(str(nJUROSVENDOR)) + ","
		cQuery += alltrim(str(nCODCOLCXA)) + "," +  alltrim(str(nSTATUSEXPORTACAO)) + "," + alltrim(str(nNUMLOTECONTABIL)) + ","
		cQuery += alltrim(str(nSTATUSEXTRATO)) + "," + alltrim(str(nCNABSTATUS)) + "," + alltrim(str(nREEMBOLSAVEL)) + ","
		cQuery += alltrim(str(nBAIXAAUTORIZADA)) + "," + alltrim(str(nTEMCHEQUEPARCIAL)) + "," + alltrim(str(nJAIMPRIMIU)) + ","
		cQuery += alltrim(str(nNUMBLOQUEIOS)) + "," + alltrim(str(nALTERACAOBLOQUEADA)) + "," + alltrim(str(nDESCONTADO)) + ","
		cQuery += alltrim(str(nINSSEMOUTRAEMPRESA)) + "," + alltrim(str(nPERCENTBASEINSS)) + "," + alltrim(str(nPERCBASEINSSEMPREGADO)) + ","
		cQuery += alltrim(str(nIMPOSTOEDITADO)) + "," + alltrim(str(nREUTILIZACAO)) + "," + alltrim(str(nE1_IDBOLET))
		If cRMver > "11.82.01"
			cQuery += ",'" + alltrim(SE1->E1_NUMBCO) + "'," + alltrim(cConvenio) + "," + alltrim(str(cIDConvenio)) + ",'" + alltrim(cCodCxa) + "')"
		Else
			cQuery += ")"
		EndIf
		iif(TcSqlExec(cQuery)<0,Conout(TcSqlError()),TcSqlExec("COMMIT"))
							
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Insere o registro na tabela FLANCOMPL (campos complementares da tabela FLAN)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := " INSERT INTO FLANCOMPL "
		cQuery += " (CODCOLIGADA, IDLAN, IDPREFIXO, IDPROTHEUS, IDNATUREZA, NOME, RA) "
		cQuery += " VALUES (" + cEmpresa + "," + alltrim(str(nE1_IDLAN))
		cQuery += ",'" + SE1->E1_PREFIXO + "','" + SE1->E1_NUM + "','" + SE1->E1_NATUREZ + "','" + SE1->E1_NOMCLI + "','" + SE1->E1_NUMRA + "')"
		iif(TcSqlExec(cQuery)<0,Conout(TcSqlError()),TcSqlExec("COMMIT"))
		
		if cRMver > "11.82.01"
			//Insere o registro na tabela FBOLETO()
			cQuery := " INSERT INTO FBOLETO "
			cQuery += " (CODCOLIGADA,IDBOLETO,IDCONVENIO,TIPO,CODCOLSACADO,SACADO,VENCIMENTO,CODFILIAL,DATAEMISSAO,NOSSONUMERO) "
			cQuery += " VALUES (" + cEmpresa + "," + alltrim(str(nE1_IDBOLET)) + "," +alltrim(str(cIDCONVENIO)) + ", 2" 
			cQuery += "," + alltrim(str(val(cEmpresa))) + ",'" + SE1->E1_CLIENTE + "'," + ClsQryDat(SE1->E1_VENCREA,.F.) 
			cQuery += "," + cRMfilial + "," + ClsQryDat(SE1->E1_EMISSAO,.F.) + ",'" + alltrim(SE1->E1_NUMBCO) + "')"
			iif(TcSqlExec(cQuery)<0,Conout(TcSqlError()),TcSqlExec("COMMIT"))
	
			//Insere o registro na tabela FLANBOLETO()
			cQuery := " INSERT INTO FLANBOLETO "
			cQuery += " (CODCOLIGADA,IDBOLETO ,IDLAN) "
			cQuery += " VALUES (" + cEmpresa + "," + alltrim(str(nE1_IDBOLET))+ "," + alltrim(str(nE1_IDLAN)) + ")"
			iif(TcSqlExec(cQuery)<0,Conout(TcSqlError()),TcSqlExec("COMMIT"))
		EndIf			
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seta a conexao do TOP com a base do Protheus³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TCSetConn(nAmbTOP)
										
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza os campos E1_IDLAN, E1_NRDOC e E1_IDBOLETO do registro que acabou de ser criado na SE1³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        RecLock('SE1',.F.)
		SE1->E1_IDLAN 	:= nE1_IDLAN
		SE1->E1_NRDOC 	:= cE1_NRDOC
		SE1->E1_IDBOLET := nE1_IDBOLET
		SE1->(msUnlock())
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Gera registro na INT_TITULO³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if cGeraINT = '1'		           	
			aAdd(aDados,{"TIT_COLIGADA"					,cEmpresa			})
			aAdd(aDados,{"TIT_FILIAL"					,"'" + SM0->M0_CODFIL + "'"				})
			aAdd(aDados,{"TIT_PREFIXO"					,"'" + cRMfilial + "'"			})
			aAdd(aDados,{"TIT_IDTITULO"					,"'" +  SE1->E1_NUM + "'"				})
			aAdd(aDados,{"TIT_IDLAN"					,"'" + alltrim(str(nE1_IDLAN)) + "'"	})
			aAdd(aDados,{"TIT_NRDOC"					,"'" + alltrim(cE1_NRDOC) + "'"			})
			aAdd(aDados,{"TIT_PARCELA"					,"'" +  SE1->E1_PARCELA + "'"			})
			aAdd(aDados,{"TIT_TIPO"						,"'" + SE1->E1_TIPO + "'"				})
			aAdd(aDados,{"TIT_PAGREC"					,"1"									})
			aAdd(aDados,{"TIT_NATUREZA"					,"'" +  SE1->E1_NATUREZA + "'"			})
			aAdd(aDados,{"TIT_COLIGADACLI"				,cEmpresa								})
			aAdd(aDados,{"TIT_CLIENTE"					,"'" +  SE1->E1_CLIENTE + "'"			})
			aAdd(aDados,{"TIT_NOMECLI"					,"'" +  cCliente + "'"					})
			aAdd(aDados,{"TIT_EMISSAO"					,ClsQryDat(SE1->E1_EMIS1,.F.)			})
			aAdd(aDados,{"TIT_VENCIMENTO"				,ClsQryDat(SE1->E1_VENCTO,.F.)			})
			aAdd(aDados,{"TIT_VALOR"					,alltrim(str(SE1->E1_VALOR))			})
			aAdd(aDados,{"TIT_VALORBAIXADO"				,alltrim(str(nVALORBAIXADO))			})
			aAdd(aDados,{"TIT_DATABAIXA"				,ClsQryDat(CTOD("  /  /  "),.T.)									})
			aAdd(aDados,{"TIT_HISTORICO"				,"'" +  cHist + "'"						})
			aAdd(aDados,{"TIT_DESCONTO"					,alltrim(str(SE1->E1_DESCONT))			})
			aAdd(aDados,{"TIT_MOEDA"					,"'" + cSimbolo + "'"					})
			aAdd(aDados,{"TIT_NUMRA"					,"'" +  SE1->E1_NUMRA + "'"				})
			aAdd(aDados,{"TIT_VALORBOLSA"				,alltrim(str(SE1->e1_VLBOLSA))			})
			aAdd(aDados,{"TIT_MULTADIA"					,alltrim(str(SE1->E1_MULTA))			})
			aAdd(aDados,{"TIT_MULTA"					,alltrim(str(SE1->E1_MULTA))			})
			aAdd(aDados,{"TIT_JUROSDIA"					,alltrim(str(SE1->E1_VALJUR))			})
			aAdd(aDados,{"TIT_JUROS"					,alltrim(str(SE1->E1_JUROS))			})
			aAdd(aDados,{"TIT_CENTROCUSTO"				,"'" + SE1->E1_CCD + "'"				})
			aAdd(aDados,{"TIT_ORIGEM"					,"'" + SE1->E1_ORIGEM + "'"				})
			aAdd(aDados,{"TIT_STATUS"					,"'" + SE1->E1_STATUS + "'"				})
			aAdd(aDados,{"TIT_FLAGSCONTA"				,"'" + cFLAGSCONTA + "'"				})
			aAdd(aDados,{"TIT_IDHABILITACAOFILIAL"		,alltrim(str(SE1->E1_IDAPLIC))			})
			aAdd(aDados,{"TIT_DATAGRAVA"				,ClsQryDat(dDataBase,.T.)				})
			aAdd(aDados,{"TIT_HORAGRAVA"				,"'" + Time() + "'"						})
			aAdd(aDados,{"TIT_USUGRAVA"					,"'" + 'PROTHEUS' + "'"					})
			aAdd(aDados,{"TIT_STATUSIMPORT"				,"'" + "2" + "'"						})
			aAdd(aDados,{"TIT_ROTIMPORT"				,"'" + cROTIMPORT + "'"					})
			aAdd(aDados,{"TIT_ROTGRAVA"					,"'" + cROTGRAVA + "'"					})
			aAdd(aDados,{"TIT_OBSIMPORT"				,"'" + cOBSIMPORT + "'"					})
			aAdd(aDados,{"TIT_PROCIMPORT"				,"'" + cPROCIMPORT + "'"				})
			aAdd(aDados,{"TIT_TIPOPROC"					,"'" + 'ALT' + "'"						})
			aAdd(aDados,{"TIT_RECNOSE1"					,alltrim(str(SE1->(Recno())))			})
			aAdd(aDados,{"TIT_VALORCANCELADOBAIXA"		,alltrim(str(nValorCancelado)) 			})
			aAdd(aDados,{"TIT_ITEMCONTABIL"				,"'" +  SE1->E1_ITEMD + "'"				})
			aAdd(aDados,{"TIT_CLASSEVALOR"				,"'" +  SE1->E1_CLVLDB + "'"			})
			aAdd(aDados,{"TIT_BANCO"					,"'" +  SE1->E1_PORTADO + "'"			})
			aAdd(aDados,{"TIT_AGENCIA"					,"'" +  SE1->E1_AGEDEP + "'"			})
			aAdd(aDados,{"TIT_CONTABCO"					,"'" +  SE1->E1_CONTA + "'"				})
			aAdd(aDados,{"TIT_NOSSONUMERO"				,"'" +  SE1->E1_NUMBCO + "'"			})
			aAdd(aDados,{"TIT_SERVICO"					,"'" + cServ + "'"						})
			aAdd(aDados,{"TIT_IDBOLETO"					,alltrim(str(nE1_IDBOLET))				})
			aAdd(aDados,{"TIT_NUMEROINSC"				,alltrim(str(SE1->E1_NUMINSC))			})
			aAdd(aDados,{"TIT_PROCEL"					,alltrim(str(SE1->E1_PROCEL))			})
			If ClsVersion("TIT_VALORBOLSAPONT")
				aAdd(aDados,{"TIT_VALORBOLSAPONT"  		, alltrim(str(SE1->E1_VLBOLP))			})
			EndIf		
			If ClsVersion("TIT_VALORFIES")
				aAdd(aDados,{"TIT_VALORFIES"   			, alltrim(str(SE1->E1_VLFIES))			})
			EndIf
			If ClsVersion("TIT_TURMA")
				aAdd(aDados,{"TIT_TURMA"				,"'" + SE1->E1_TURMA + "'"				})
			EndIf
	    	If ClsVersion("TIT_PRODUTO")
	 			aAdd(aDados,{"TIT_PRODUTO" 				,"'" + SE1->E1_PRODUTO + "'"			})
	    	EndIf    	
	    	If ClsVersion("TIT_NENSINO")
	 			aAdd(aDados,{"TIT_NENSINO"				, alltrim(str(SE1->E1_NIVENS))			})
	    	EndIf   	                            	
	    	If ClsVersion("TIT_PLNPAG")
	 			aAdd(aDados,{"TIT_PLNPAG" 				,"'" + SE1->E1_PLNPAG + "'"				})
	    	EndIf
	        //Monta a query e executa
			cQuery := ClsQryIns(aDados,"INT_TITULO")
			iif(TcSqlExec(cQuery) < 0,conout(TcSqlError()),TcSqlExec("COMMIT"))
		endif
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Finaliza a conexao do TOP com o ambiente do RM Corpore³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
		TcUnLink(nAmbCLASSIS)
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Alterna o TOP para o ambiente do Protheus³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		TCSetConn(nAmbTOP)
	endif		
endif		
			
Return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsProcTrf
Dispara o processamento da transferencia de tit. replicando as informacoes para as 
tabelas do Corpore e exibindo a tela de processamento do tipo "MsgRun"
@param nSE1Rec 		Recno da SE1 referente ao titulo transferido
	   cGeraINT 	Gera registro na INT_TITULO (1 - Sim, 0 - Nao)
	   cROTIMPORT   Nome da rotina responsavel pela transferencia (FIN040 por exemplo)
@author Cesar A. Bianchi / Alberto Deviviente / Michelle Grecco
@version P10
@since 	 23/04/09
@return Nil
/*/
//-------------------------------------------------------------------------------------
Function ClsProcTrf(nSE1Rec,cGeraINT,cROTIMPORT) 
Local aArea := getArea()

MsgRun(STR0005,STR0006,{|| ClsTitTrf(nSE1Rec,cGeraINT,cROTIMPORT) })

RestArea(aArea)	
Return	

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsTitTrf
Replica a transferencia do titulo para dentro do CorporeRM
@param nSE1Rec 		Recno da SE1 referente ao titulo transferido
	   cGeraINT 	Gera registro na INT_TITULO (1 - Sim, 0 - Nao)
	   cROTIMPORT   Nome da rotina responsavel pela transferencia (FIN040 por exemplo)
@author Cesar A. Bianchi / Alberto Deviviente / Michelle Grecco
@version P10
@since 	 23/04/09
@see ClsProcTrf
@return Nil
/*/
//-------------------------------------------------------------------------------------
Function ClsTitTrf(nSE1Rec,cGeraINT,cROTIMPORT)
Local cQuery  		:= " "
Local cEmpresa 		:= SM0->M0_CODIGO
Local nAmbTop  		:= 0
Local nAmbClassis 	:= 0
Local cCliente 		:= Replace(SE1->E1_NOMCLI,"'","''")
Local cHist   		:= Replace(SE1->E1_HIST,"'","''")
Local cSimbolo		:= "R$"      
Local cPROCIMPORT   := 'U' //U=Update
Local cROTGRAVA   	:= cRotImport
Local cOBSIMPORT	:= " "
Local NVALORBAIXADO	:= 0
Local NVALORCANCELADO:= 0
Local CFLAGSCONTA	:= ' '
Local aDados		:= {} 
Local cCodCXA       := ""
local cRMver			:= ClsVerBsRM()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona na SE1 passado como parametro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea('SE1')
SE1->(dbSetOrder(1))
SE1->(dbGoTo(nSE1Rec))

if !empty(SE1->E1_PORTADO)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca o codigo da conta caixa³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	cQuery := " SELECT SA6.A6_CODCXA CODCXA FROM " + retsqlname('SA6') + " SA6 "
	cQuery += " WHERE SA6.A6_FILIAL = '" + xFilial('SA6') + "'"
	cQuery += " 	AND SA6.A6_COD = '" + SE1->E1_PORTADO + "'" 
	cQuery += "		AND SA6.A6_AGENCIA = '" + SE1->E1_AGEDEP + "'"
	cQuery += "     AND SA6.A6_NUMCON = '" + SE1->E1_CONTA + "'" 
	cQuery += "     AND D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)	
	cCodCxa := TCQ->CODCXA		
	TCQ->(dbCloseArea())
EndIf	

If Empty(AllTrim(cEmpresa))
	cEmpresa := "' '"	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca a conexao com a base do Corpore³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lOk := _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)

if lOk
	//Se titulo esta em CARTEIRA
 	if empty(SE1->E1_PORTADO)					
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Posiveis Situacoes do CNABSTATUS:                                            ³
		//³0=NAO REMETIDO                                                               ³
		//³1=REMETIDO                                                                   ³
		//³2=REGISTRADO                                                                 ³
		//³3=RECUSADO                                                                   ³
		//³4=BAIXADO                                                                    ³
		//³5=CANCELADO                                                                  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seta a conexao do TOP com a base da Corpore³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TCSetConn(nAmbClassis)
		
		//Atualiza o Banco, a Conta Caixa, o Nosso Numero e o CNABSTATUS da tabela FLAN
		cQuery := " UPDATE FLAN "
		cQuery += " SET CNABBANCO = NULL, "
		cQuery += " CNABNOSSONUMERO = NULL, "
		cQuery += " CODCXA = NULL, "
		cQuery += " CNABSTATUS = 0 " //0 = NAO REMETIDO
		cQuery += " WHERE CODCOLIGADA = " + cEmpresa
		cQuery += " AND IDLAN = " + alltrim(str(SE1->E1_IDLAN))
		TcSqlExec(cQuery)
		TcSqlExec("COMMIT")
		
		if cRMver > "11.82.01"
			cQuery := " UPDATE FLAN "
			cQuery += " SET IDCONVENIO = NULL "
			cQuery += "  WHERE CODCOLIGADA = " + cEmpresa + " AND IDLAN = " + alltrim(str(SE1->E1_IDLAN))
			TcSqlExec(cQuery)
			TcSqlExec("COMMIT")
		
		
			cQuery := " UPDATE FBOLETO "
			//cQuery += " SET IDBOLETO = NULL, "
			cQuery += " SET IDCONVENIO = NULL, "
			cQuery += " CODCOLSACADO = NULL, "
			cQuery += " SACADO = 0 " //0 = NAO REMETIDO
			cQuery += " WHERE CODCOLIGADA = " + cEmpresa
			cQuery += " AND IDBOLETO = " + alltrim(str(SE1->E1_IDBOLET))
			TcSqlExec(cQuery)
			TcSqlExec("COMMIT")
		endIF
	else

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seta a conexao do TOP com a base da Corpore³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TCSetConn(nAmbClassis)
		
		//Titulo esta em cobranca	
		//Verifica se foi alterado o Banco, Agencia ou Conta
		cQuery := " SELECT COUNT(CODCXA) TOTAL FROM FLAN "
		cQuery += " WHERE CODCOLIGADA = " + cEmpresa
		cQuery += " AND IDLAN = " + alltrim(str(SE1->E1_IDLAN))
		cQuery += " AND CODCXA = '" + cCodCXA + "' "
		cQuery += " AND CNABBANCO = '" + SE1->E1_PORTADO + "'" 
		cQuery := ChangeQuery(cQuery)
		iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)

		if TCQ->TOTAL == 0
			//Atualiza o Banco, a Conta Caixa, o Nosso Numero, o CNABSTATUS e o IDBOLETO da tabela FLAN
			cQuery := " UPDATE FLAN "
			cQuery += " SET CNABBANCO = '" + SE1->E1_PORTADO + "'" 
			cQuery += " , CODCXA = '" + cCodCXA + "'"
			cQuery += " ,CNABNOSSONUMERO = '" + SE1->E1_NUMBCO + "'"
			cQuery += " ,CNABSTATUS = 1" //1=REMETIDO
			//cQuery += " ,IDBOLETO = " + alltrim(str(SE1->E1_IDBOLET))
			cQuery += "  WHERE CODCOLIGADA = " + cEmpresa + " AND IDLAN = " + alltrim(str(SE1->E1_IDLAN))
			TcSqlExec(cQuery)
			TcSqlExec("COMMIT")
			
			if cRMver > "11.82.01"
				//Busca o Numero correto da Conta no Classis
				cQuery := "SELECT IDCONVENIO FROM FCONVENIO"
				cQuery += " WHERE CODCOLIGADA = " + cEmpresa
				cQuery += " 	AND CODCXA = '" + cCodCXA + "'"
				cQuery += "   AND FDEFAULT = 1"
				cQuery := ChangeQuery(cQuery)
				iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
				dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)
				cIDConvenio := TCQ-> IDCONVENIO
				
				cQuery := " UPDATE FLAN "
				cQuery += " SET IDCONVENIO = " + alltrim(str(cIDConvenio))
				cQuery += "  WHERE CODCOLIGADA = " + cEmpresa + " AND IDLAN = " + alltrim(str(SE1->E1_IDLAN))
				TcSqlExec(cQuery)
				TcSqlExec("COMMIT")
			
				//Atualiza o Banco, a Conta Caixa, o Nosso Numero, o CNABSTATUS e o IDBOLETO da tabela FBoleto
				cQuery := " UPDATE FBOLETO "
				cQuery += " SET CNABBANCO = '" + SE1->E1_PORTADO + "'" 
				cQuery += " , CODCXA = '" + cCodCXA + "'"
				cQuery += " ,CNABNOSSONUMERO = '" + SE1->E1_NUMBCO + "'"
				cQuery += " ,CNABSTATUS = 1" //1=REMETIDO
				cQuery += " ,IDBOLETO = " + alltrim(str(SE1->E1_IDBOLET))
				cQuery += " ,IDCONVENIO = " + alltrim(str(cIDConvenio))
				cQuery += "  WHERE CODCOLIGADA = " + cEmpresa + " AND IDBOLETO = " + alltrim(str(SE1->E1_IDBOLET))
				TcSqlExec(cQuery)
				TcSqlExec("COMMIT")			
			EndIf
		else
			//Atualiza o Nosso Numero da tabela FLAN
			cQuery := " UPDATE FLAN "
			cQuery += " SET CNABNOSSONUMERO = " + SE1->E1_NUMBCO
			cQuery += " ,CNABSTATUS = 1" //1=REMETIDO
			//cQuery += " ,IDBOLETO = " + alltrim(str(SE1->E1_IDBOLET))
			cQuery += " WHERE CODCOLIGADA = " + cEmpresa 
			cQuery += " AND IDLAN = " + alltrim(str(SE1->E1_IDLAN))
			TcSqlExec(cQuery)								
			TcSqlExec("COMMIT")
		endif
	endif
					
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	TCSetConn(nAmbTop)		//Alterna o top para a conexao com a base do protheus.
	TCUnLink(nAmbClassis)	//Finaliza a conexao do top com a base do corpore.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Gera registro na INT_TITULO³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if cGeraINT == '1'
		aAdd(aDados,{"TIT_COLIGADA"       		, substr(SM0->M0_CODIGO,1,2)			})
		aAdd(aDados,{"TIT_FILIAL"         	 	, "'" + SM0->M0_CODFIL + "'"			})
		aAdd(aDados,{"TIT_PREFIXO"        		, "'" + SE1->E1_PREFIXO	+ "'"			})
		aAdd(aDados,{"TIT_IDTITULO"        	, "'" + SE1->E1_NUM	 + "'"				})
		aAdd(aDados,{"TIT_IDLAN"          		, "'" + alltrim(str(SE1->E1_IDLAN))+"'"})
		aAdd(aDados,{"TIT_NRDOC"          		, "'" + alltrim(SE1->E1_NRDOC) +"'"	})
		aAdd(aDados,{"TIT_PARCELA"          	, "'" + SE1->E1_PARCELA	+ "'"			})
		aAdd(aDados,{"TIT_TIPO"          		, "'" + SE1->E1_TIPO + "'"				})
		aAdd(aDados,{"TIT_PAGREC"          	, "'1'"									})		
		aAdd(aDados,{"TIT_NATUREZA"          	, "'" + SE1->E1_NATUREZA+ "'"			})
		aAdd(aDados,{"TIT_COLIGADACLI"			, cEmpresa									})
		aAdd(aDados,{"TIT_CLIENTE"          	, "'" + SE1->E1_CLIENTE +"'"			})
		aAdd(aDados,{"TIT_NOMECLI"          	, "'" + cCliente + "'"					})
		aAdd(aDados,{"TIT_EMISSAO"          	, ClsQryDat(SE1->E1_EMIS1,.F.)			})		
		aAdd(aDados,{"TIT_VENCIMENTO"			, ClsQryDat(SE1->E1_VENCTO,.F.)			})
		aAdd(aDados,{"TIT_VALOR"          		, alltrim(str(SE1->E1_VALOR))			})
		aAdd(aDados,{"TIT_VALORBAIXADO"        	, alltrim(str(nVALORBAIXADO))			})
		aAdd(aDados,{"TIT_DATABAIXA"          	, "' '"									})
		aAdd(aDados,{"TIT_HISTORICO"          	, "'" + cHist + "'"						})		
		aAdd(aDados,{"TIT_DESCONTO"          	, alltrim(str(SE1->E1_DESCONT))			})		
		aAdd(aDados,{"TIT_MOEDA"           		, "'" + cSimbolo + "'"					})
		aAdd(aDados,{"TIT_NUMRA"           		, "'" + SE1->E1_NUMRA+"'"				})
		aAdd(aDados,{"TIT_VALORBOLSA"          	, alltrim(str(SE1->E1_VLBOLSA))	   		})
		aAdd(aDados,{"TIT_MULTADIA"          	, alltrim(str(SE1->E1_MULTA))			})		
		aAdd(aDados,{"TIT_MULTA"           		, alltrim(str(SE1->E1_MULTA))			})
		aAdd(aDados,{"TIT_JUROSDIA"          	, alltrim(str(SE1->E1_VALJUR))			})		
		aAdd(aDados,{"TIT_JUROS"          		, alltrim(str(SE1->E1_JUROS))			})
		aAdd(aDados,{"TIT_CENTROCUSTO"         	, "'" + SE1->E1_CCD + "'"				})		
		aAdd(aDados,{"TIT_ORIGEM"          		, "'" + SE1->E1_ORIGEM + "'"			})
		aAdd(aDados,{"TIT_STATUS"          		, "'" + SE1->E1_STATUS + "'"			})		
		aAdd(aDados,{"TIT_FLAGSCONTA"          	, "'" + cFLAGSCONTA	 + "'"				})
		aAdd(aDados,{"TIT_IDHABILITACAOFILIAL"  , alltrim(str(SE1->E1_IDAPLIC))		})		
		aAdd(aDados,{"TIT_DATAGRAVA"          	, ClsQryDat(dDataBase,.T.) 				})
		aAdd(aDados,{"TIT_HORAGRAVA"          	, "'" + Time() + "'"					})		
		aAdd(aDados,{"TIT_USUGRAVA"          	, "'PROTHEUS'"							})
		aAdd(aDados,{"TIT_STATUSIMPORT"         , "'2'"									})		
		aAdd(aDados,{"TIT_ROTIMPORT"          	, "'S'"									})
		aAdd(aDados,{"TIT_ROTGRAVA"          	, "'" + cROTGRAVA + "'"					})		
		aAdd(aDados,{"TIT_OBSIMPORT"          	, "'" + cOBSIMPORT+ "'"					})
		aAdd(aDados,{"TIT_PROCIMPORT"          	, "'" + cPROCIMPORT + "'"				})		
		aAdd(aDados,{"TIT_TIPOPROC"          	, "'ALT'"								})
		aAdd(aDados,{"TIT_RECNOSE1"          	, alltrim(str(SE1->(Recno())))			})		
		aAdd(aDados,{"TIT_VALORCANCELADOBAIXA"  , alltrim(str(nValorCancelado))		})
		aAdd(aDados,{"TIT_ITEMCONTABIL"         , "'" + SE1->E1_ITEMD + "'"			})		
		aAdd(aDados,{"TIT_CLASSEVALOR"          , "'" + SE1->E1_CLVLDB	+ "'"			})
		aAdd(aDados,{"TIT_BANCO"          		, "'" + SE1->E1_PORTADO + "'"			})
		aAdd(aDados,{"TIT_AGENCIA"          	, "'" + SE1->E1_AGEDEP	+ "'"			})		
		aAdd(aDados,{"TIT_CONTABCO"         	, "'" + SE1->E1_CONTA + "'"				})
		aAdd(aDados,{"TIT_NOSSONUMERO"         	, "'" +SE1->E1_NUMBCO + "'"				})		
		aAdd(aDados,{"TIT_SERVICO"          	, "'" + SE1->E1_SERVICO + "'"			})
		aAdd(aDados,{"TIT_IDBOLETO"          	, alltrim(str(SE1->E1_IDBOLET))		})		
		aAdd(aDados,{"TIT_NUMEROINSC"          	, alltrim(str(SE1->E1_NUMINSC))		})
		aAdd(aDados,{"TIT_PROCEL"          		, alltrim(str(SE1->E1_PROCEL))			})
		If ClsVersion("TIT_VALORBOLSAPONT")
			aAdd(aDados,{"TIT_VALORBOLSAPONT"	, alltrim(str(SE1->E1_VLBOLP))			})
		EndIf		
		If ClsVersion("TIT_VALORFIES")
			aAdd(aDados,{"TIT_VALORFIES"   		, alltrim(str(SE1->E1_VLFIES))			})
		EndIf
		If ClsVersion("TIT_TURMA")
			aAdd(aDados,{"TIT_TURMA"			,"'" + SE1->E1_TURMA + "'"				})
		EndIf
    	If ClsVersion("TIT_PRODUTO")
 			aAdd(aDados,{"TIT_PRODUTO" 			,"'" + SE1->E1_PRODUTO + "'"			})
    	EndIf    	
    	If ClsVersion("TIT_NENSINO")
 			aAdd(aDados,{"TIT_NENSINO"			, alltrim(str(SE1->E1_NIVENS))			})
    	EndIf   	
    	If ClsVersion("TIT_PLNPAG")
 			aAdd(aDados,{"TIT_PLNPAG" 			,"'" + SE1->E1_PLNPAG + "'"				})
		EndIf
		cQuery := ClsQryIns(aDados,"INT_TITULO")
		iif(TcSqlExec(cQuery) < 0,conout(TcSqlError()),TcSqlExec("COMMIT"))
	endif
endif
                                   
Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsNxtIdLa
Funcao generica para busca do proximo codigo de IDLAN de acordo com a GAUTOINC.
@param nSE1Rec 	nAmbTop - ID da conexao do top com o banco do Protheus
				nAmbClas -ID da conexao do top com o banco do CorporeRM
@author Cesar A. Bianchi / Alberto Deviviente / Michelle Grecco
@version P10
@since 	 07/04/09
@see ClsProcTrf
@return cIdLan
/*/
//-------------------------------------------------------------------------------------
Function ClsNxtIdLa(nAmbTop,nAmbClas)
Local cNext 	  := 0
Local cQuery	  := ""
Default nAmbTop   := 0
Default nAmbClas  := 0

TCSetConn(nAmbTop)

//valida se esta usando gestão
if  FWSizeFilial() > 2
	cEmpresa	:= CLSFILGES(SM0->M0_CODIGO,FWCodFil())[1]
else
	cEmpresa	:= substr(SM0->M0_CODIGO,1,2)
EndIf

If Empty(AllTrim(cEmpresa))
	cEmpresa := "' '"	
EndIf

TCSetConn(nAmbClas)

if nAmbTop > 0 .or. nAmbClas > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se possui o reg da IDLAN da GAUTOINC³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := ' SELECT COUNT(VALAUTOINC) TOTAL FROM GAUTOINC'
	cQuery += " WHERE CODCOLIGADA = " + cEmpresa
	cQuery += "   AND CODSISTEMA = 'F' "
	cQuery += "   AND CODAUTOINC = 'IDLAN'"
    cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)							
	if TCQ->TOTAL > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Busca o proximo IDLAN para inserir na tabela FLAN³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := " SELECT (VALAUTOINC + 1) PROX FROM GAUTOINC "
		cQuery += " WHERE CODCOLIGADA = " + cEmpresa
		cQuery += "   AND CODSISTEMA = 'F' "
		cQuery += "   AND CODAUTOINC = 'IDLAN'"
	    cQuery := ChangeQuery(cQuery)
		iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)
		cNext := TCQ->PROX								


		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza a GAUTOINC com o IDLAN+1³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := " UPDATE GAUTOINC "
		cQuery += " SET VALAUTOINC = " + alltrim(str(cNext))
		cQuery += " WHERE CODCOLIGADA = " + cEmpresa
		cQuery += "   AND CODSISTEMA = 'F' "
		cQuery += "   AND CODAUTOINC = 'IDLAN'"
	    TcSqlExec(cQuery)   
		conout(TcSqlError())   					             
		TcSqlExec("COMMIT")
	else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Insere registro na GAUTOINC para o campo IDLAN³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cNext := 1
		cQuery := " INSERT INTO GAUTOINC "
		cQuery += " (CODCOLIGADA, CODSISTEMA, CODAUTOINC, VALAUTOINC) "
		cQuery += " VALUES (" + cEmpresa + ",'F','IDLAN'," + alltrim(str(cNext)) + ")'
	    TcSqlExec(cQuery)   
		conout(TcSqlError())   					             
		TcSqlExec("COMMIT")
    endif
    iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)		
endif	

Return cNext

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsNxtIdBo
Funcao generica para busca do proximo codigo de IDBOLETO de acordo com a GAUTOINC.
@param nSE1Rec 	nAmbTop - ID da conexao do top com o banco do Protheus
				nAmbClas -ID da conexao do top com o banco do CorporeRM
@author Cesar A. Bianchi / Alberto Deviviente / Michelle Grecco
@version P10
@since 	 07/04/09
@see ClsProcTrf
@return cIdBol
/*/
//-------------------------------------------------------------------------------------
Function ClsNxtIdBo(nAmbTop,nAmbClas)
Local cNext := 0
Local cQuery := ""
Default nAmbTop  := 0
Default nAmbClas := 0
   
TCSetConn(nAmbTop)

//valida se esta usando gestão
if  FWSizeFilial() > 2
	cEmpresa	:= CLSFILGES(SM0->M0_CODIGO,FWCodFil())[1]
else
	cEmpresa	:= substr(SM0->M0_CODIGO,1,2)
EndIf

If Empty(AllTrim(cEmpresa))
	cEmpresa := "' '"	
EndIf

TCSetConn(nAmbClas)
       

if nAmbTop > 0 .or. nAmbClas > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Antes de buscar verifica se o registro de controle de numeracao ja existe na tabela GAUTOINC³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " SELECT COUNT(VALAUTOINC) TOTAL FROM GAUTOINC "
	cQuery += " WHERE CODCOLIGADA = " + cEmpresa
	cQuery += "   AND CODSISTEMA = 'F' "
	cQuery += "   AND CODAUTOINC = 'IDBOLETO'"
 	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)							
	if TCQ->TOTAL > 0
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Busca o proximo IDBOLETO para inserir na tabela FLAN³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := " SELECT (VALAUTOINC + 1) PROX FROM GAUTOINC "
		cQuery += " WHERE CODCOLIGADA = " + cEmpresa
		cQuery += "   AND CODSISTEMA = 'F' "
		cQuery += "   AND CODAUTOINC = 'IDBOLETO'"
	 	cQuery := ChangeQuery(cQuery)
		iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)							
		cNext := TCQ->PROX								
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza a tabela GAUTOINC para o campo IDBOLETO³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := "UPDATE GAUTOINC "
		cQuery += " SET VALAUTOINC = " + alltrim(str(cNext))
		cQuery += " WHERE CODCOLIGADA = " + cEmpresa
		cQuery += "   AND CODSISTEMA = 'F' "
		cQuery += "   AND CODAUTOINC = 'IDBOLETO'"
		TCSqlExec(cQuery)
		Conout(TcSqlError())
		TcSqlExec("COMMIT")
	else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Insere registro na tabela GAUTOINC para o campo IDBOLETO³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cNext  := 1
		cQuery := " INSERT INTO GAUTOINC " 
		cQuery += " (CODCOLIGADA, CODSISTEMA, CODAUTOINC, VALAUTOINC) "
		cQuery += "  VALUES (" + cEmpresa + ",'F','IDBOLETO'," + alltrim(str(cNext)) + ")"
		TCSqlExec(cQuery)
		Conout(TcSqlError())
		TcSqlExec("COMMIT")
	endif
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
endif

Return cNext

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsNxtNrDc
Funcao generica para busca do proximo codigo de CODTDOBOL de acordo com a GAUTOINC.
@param nSE1Rec 	nAmbTop - ID da conexao do top com o banco do Protheus
				nAmbClas -ID da conexao do top com o banco do CorporeRM
@author Cesar A. Bianchi / Alberto Deviviente / Michelle Grecco
@version P10
@since 	 07/04/09
@see ClsProcTrf
@return cCodTdBol
/*/
//-------------------------------------------------------------------------------------
Function ClsNxtNrDc(nAmbTop,nAmbClas)
Local cNext := 0
Local cQuery := ""
Default nAmbTop  := 0
Default nAmbClas := 0
   
   
TCSetConn(nAmbTop)

//valida se esta usando gestão
if  FWSizeFilial() > 2
	cEmpresa	:= CLSFILGES(SM0->M0_CODIGO,FWCodFil())[1]
else
	cEmpresa	:= substr(SM0->M0_CODIGO,1,2)
EndIf

If Empty(AllTrim(cEmpresa))
	cEmpresa := "' '"	
EndIf

TCSetConn(nAmbClas)

if nAmbTop > 0 .or. nAmbClas > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Antes de buscar verifica se o registro de controle de numeracao ja existe na tabela GAUTOINC³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := " SELECT COUNT(VALAUTOINC) TOTAL FROM GAUTOINC "
	cQuery += " WHERE CODCOLIGADA = " + cEmpresa
	cQuery += "   AND CODSISTEMA = 'F' "
	cQuery += "   AND CODAUTOINC = 'CODTDOBOL'"
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)							
	if TCQ->TOTAL > 0
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Busca o proximo CODTDOBOL ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := " SELECT (VALAUTOINC+1) PROX FROM GAUTOINC "
		cQuery += " WHERE CODCOLIGADA = " + cEmpresa
		cQuery += "   AND CODSISTEMA = 'F' "
		cQuery += "   AND CODAUTOINC = 'CODTDOBOL'"
		cQuery := ChangeQuery(cQuery)
		iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)
		cNext := TCQ->PROX
										
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza a tabela GAUTOINC para o campo CODTDOBOL³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := " UPDATE GAUTOINC " 
		cQuery += "   SET VALAUTOINC = " + alltrim(str(cNext))
		cQuery += " WHERE CODCOLIGADA = " + cEmpresa
		cQuery += "   AND CODSISTEMA = 'F' "
		cQuery += "   AND CODAUTOINC = 'CODTDOBOL'"
		TCSqlExec(cQuery)
		Conout(TcSqlError())
		TcSqlExec("COMMIT")
	else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inserer registro na tabela GAUTOINC para o campo CODTDOBOL³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cNext := 1
		cQuery := " INSERT INTO GAUTOINC "
		cQuery += " (CODCOLIGADA, CODSISTEMA, CODAUTOINC, VALAUTOINC) "
		cQuery += "  VALUES (" + cEmpresa + ",'F','CODTDOBOL'," + alltrim(str(cNext)) + ")"
		TCSqlExec(cQuery)
		Conout(TcSqlError())
		TcSqlExec("COMMIT")
	endif
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
endif

Return cNext

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsNxtIdCC
Funcao generica para busca do proximo codigo de ClsNxtIdCC de acordo com a GAUTOINC.
@param nSE1Rec 	nAmbTop - ID da conexao do top com o banco do Protheus
					nAmbClas -ID da conexao do top com o banco do CorporeRM
@author Cesar A. Bianchi / Alberto Deviviente / Michelle Grecco
@version P10
@since 	 07/04/09
@see ClsProcTrf
@return cIdCC
/*/
//-------------------------------------------------------------------------------------
Function ClsNxtIdCC(nAmbTop,nAmbClas)
Local cNext := 0
Local cQuery := ""
Local cEmpresa := SM0->M0_CODIGO
Default nAmbTop  := 0
Default nAmbClas := 0
  
//valida se esta usando gestão
if  FWSizeFilial() > 2
	TCSetConn(nAmbTOP)
	cEmpresa	:= CLSFILGES(SM0->M0_CODIGO,FWxFilial())[1]
	TCSetConn(nAmbClas)
EndIf

If Empty(AllTrim(cEmpresa))
	cEmpresa := "' '"	
EndIf
   
   
if nAmbTop > 0 .or. nAmbClas > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Antes de buscar verifica se o registro de controle de numeracao ja existe na tabela GAUTOINC³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cQuery := "	SELECT COUNT(VALAUTOINC) TOTAL FROM GAUTOINC "
	cQuery += " WHERE CODCOLIGADA = "  + substr(cEmpresa,1,2)
	cQuery += " 	AND CODSISTEMA = 'S' "
	cQuery += "   	AND CODAUTOINC = 'IDCONTACORRENTE' "
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)							
	
	if TCQ->TOTAL > 0	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Busca o proximo IDCONTACORRENTE ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := " SELECT (VALAUTOINC + 1) PROX FROM GAUTOINC "
		cQuery += " WHERE CODCOLIGADA = " + substr(cEmpresa,1,2)
		cQuery += " 	AND CODSISTEMA = 'S'"
		cQuery += "   	AND CODAUTOINC = 'IDCONTACORRENTE'"
		cQuery := ChangeQuery(cQuery)
		iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)
		cNext := TCQ->PROX
												
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza a tabela GAUTOINC para o campo IDCONTACORRENTE³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := " UPDATE GAUTOINC "
		cQuery += " SET VALAUTOINC = " + alltrim(str(cNext))
		cQuery += " WHERE CODCOLIGADA = " + substr(cEmpresa,1,2) 
		cQuery += "    AND CODSISTEMA = 'S' "
		cQuery += "    AND CODAUTOINC = 'IDCONTACORRENTE'"
		TCSqlExec(cQuery)
		Conout(TcSqlError())
		TcSqlExec("COMMIT")
	else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Inserer registro na tabela GAUTOINC para o campo IDCONTACORRENTE³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cNext := 1
		cQuery := " INSERT INTO GAUTOINC "
		cQuery += " (CODCOLIGADA, CODSISTEMA, CODAUTOINC, VALAUTOINC) "
		cQuery += "  VALUES (" + substr(cEmpresa,2,1) + ",'S','IDCONTACORRENTE'," + alltrim(str(cNext)) + ")"
		TCSqlExec(cQuery)
		Conout(TcSqlError())
		TcSqlExec("COMMIT")
	endif
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
endif

Return cNext

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsNxtCodC
Funcao generica para busca do proximo codigo de de cliente (FCFO) de acordo com a GAUTOINC.
@author Cesar A. Bianchi / Alberto Deviviente / Michelle Grecco
@version P10
@since 	 07/04/09
@see ClsProcTrf
@return cCodCli
/*/
//-------------------------------------------------------------------------------------
Function ClsNxtCodC()
Local aArea 	  := getArea()
Local cRet  	  := ''
Local cQuery 	  := ''
Local nAmbTop 	  := 0
Local nAmbClassis := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca a conexao com a base do Corpore³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
If _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)
	
	//Seta a conexao do TOP com a base do Corpore
	TCSetConn(nAmbCLASSIS)
	
	//Busca o proximo codigo CODCFO
	cQuery := " SELECT MAX(VALAUTOINC)+1 CODCFO FROM GAUTOINC WHERE CODAUTOINC = 'CODCFO' AND CODSISTEMA = 'F' "	
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)
	cRet := alltrim(str(TCQ->CODCFO))
	cRet := Replicate('0',TamSx3('A1_COD')[1] - len(cRet)) + cRet
	                               
	//Atualiza a CODCFO com o novo codigo.
	cQuery := " UPDATE GAUTOINC SET VALAUTOINC = " + alltrim(str(TCQ->CODCFO)) + " WHERE CODAUTOINC = 'CODCFO' AND CODSISTEMA = 'F' "
	iif(TcSqlExec(cQuery)<0,conout(TcSqlError()),TcSqlExec("COMMIT"))	
	
   	//Fecha a conexao com o ambiente classis
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	TCSetConn(nAmbTop)
	TCUnLink(nAmbClassis)
endif

RestArea(aArea)
Return cRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsNewCont
Cria um novo contrato na SCONTRATO

@author Cesar A. Bianchi / Alberto Deviviente / Michelle Grecco
@param nIdLan - IdLan do novo titulo
	   cRa    - Nro Ra do novo contrato
	   cMatApl- Matriz Aplicada
@version P10
@since 	 07/04/09
@see ClsProcTrf
@return nCodContrato
/*/
//-------------------------------------------------------------------------------------
Function ClsNewCont(nIdLan,cRa,cMatApl)
Local aDados		:= {}
Local cAlias		:= "SCONTRATO"
Local cQuery 		:= ""
Local nContrato 	:= 0
Local nAmbTop		:= 0
Local nAmbClassis 	:= 0
Local aPeriod		:= ClsIdPerio(nIdLan) //Coleta o IdhabilitacaoFilial e o IdPeriodo referente
Local cEmpresa		:= substr(SM0->M0_CODIGO,2,1)
Local cFil			:= alltrim(str(val(SM0->M0_CODFIL))) //Retira zero a esquerda
Default nIdLan		:= 0

if nIdLan > 0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca a conexao com a base do Corpore³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)
		
		TCSetConn(nAmbTOP)
		
		//valida se esta usando gestão
		if  FWSizeFilial() > 2
			cEmpresa	:= CLSFILGES(SM0->M0_CODIGO,FWCodFil())[1]
			cFil		:= CLSFILGES(SM0->M0_CODIGO,FWCodFil())[2]
		else
			cEmpresa	:= substr(SM0->M0_CODIGO,1,2)
		EndIf
			           
		//Seta a conexao do TOP com a base do Corpore                                                           
		TCSetConn(nAmbCLASSIS)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Coleta qual o proximo codigo de contrato disponivel na GAUTOINC³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := "SELECT VALAUTOINC FROM GAUTOINC"
		cQuery += " WHERE CODCOLIGADA = "+cEmpresa+" AND CODSISTEMA = 'S' AND CODAUTOINC = 'CODCONTRATO'"
		iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)
		
		if TCQ->( !EoF() )
			nContrato := TCQ->VALAUTOINC+1
			
			//Atualiza a tabela GAUTOINC
			cQuery := "UPDATE GAUTOINC SET VALAUTOINC = "+alltrim(str(nContrato))
			cQuery += " WHERE CODCOLIGADA = "+cEmpresa+" AND CODSISTEMA = 'S' AND CODAUTOINC = 'CODCONTRATO'"
			TcSqlExec(cQuery)
			TcSqlExec("COMMIT")
		else
			nContrato := 1
			
			//Atualiza a tabela GAUTOINC
			cQuery := "INSERT INTO GAUTOINC "
			cQuery += " (CODCOLIGADA, CODSISTEMA, CODAUTOINC, VALAUTOINC)
			cQuery += " VALUES( "+cEmpresa+", 'S', 'CODCONTRATO', "+alltrim(str(nContrato))+")"
			TcSqlExec(cQuery)
			TcSqlExec("COMMIT")
		endif
		
		TCQ->(dbCloseArea())
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Monta o array de insert na SCONTRATO e realiza o insert³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aAdd(aDados,{"CODCOLIGADA"			, cEmpresa						})
		aAdd(aDados,{"RA"                  	, "'"+alltrim(cRa)+"'"			})
		aAdd(aDados,{"IDPERLET"            	, alltrim(str(aPeriod[2]))		})
		aAdd(aDados,{"CODCONTRATO"         	, alltrim(str(nContrato))		})
		aAdd(aDados,{"IDHABILITACAOFILIAL" 	, cMatApl						})
		aAdd(aDados,{"CODPLANOPGTO"        	, "NULL"						})
		aAdd(aDados,{"DTCONTRATO"          	, ClsQryDat(dDatabase,.F.)		})
		aAdd(aDados,{"DTASSINATURA"        	, "NULL"						})
		aAdd(aDados,{"DIAVENCIMENTO"       	, "NULL"						})
		aAdd(aDados,{"CODFILIAL"           	, cFil							})
	  	aAdd(aDados,{"CODTIPOCURSO"       	, alltrim(str(aPeriod[3]))		})
		aAdd(aDados,{"TIPOCONTRATO"        	, "'A'"							})
		aAdd(aDados,{"CODCCUSTO"           	, "NULL"						})
		aAdd(aDados,{"ASSINADO"            	, "'N'"							})
		aAdd(aDados,{"DIAFIXO"             	, "'N'"							})
		aAdd(aDados,{"STATUS"              	, "'N'"					 		})
		aAdd(aDados,{"TIPOBOLSA"          	, "'S'" 						})
		aAdd(aDados,{"DTCANCELAMENTO"      	, "NULL"						})
		aAdd(aDados,{"IDOPERACAO"          	, "NULL"						})
		aAdd(aDados,{"VALORSERVICO"        	, "NULL"						})
		aAdd(aDados,{"DESCONTO"            	, "NULL"						})
		aAdd(aDados,{"VALORBOLSA"          	, "NULL"						})		
		cQuery := ClsQryIns(aDados,cAlias)
		//Executa a Query
		iif(TcSqlExec(cQuery)<0,conout(TcSqlError()),TcSqlExec("COMMIT"))
		
		//Fecha a conexao com o ambiente classis
		TCSetConn(nAmbTop)
		TCUnLink(nAmbClassis)			
    endif
endif

Return nContrato

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsNewParc
Cria uma nova parcela na SLAN e SPARCELA dentro do contrato passado como parametro.

@param  nPerlet - Periodo letivo associado ao contrato.
		nContrato - Contrato aonde sera criada a nova parcela
		cServ - Código de Servico da nova parcela.
		nRecSE1 - Recno da SE1 do titulo associado a nova parcela

@author  Cesar A. Bianchi
@version P10
@since 	 14/05/09
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Function ClsNewParc(nPerlet,nContrato,cServ,nRecSE1)
Local aArea			:= getArea()
Local aDados		:= {}
Local cQuery 		:= ""
Local nAmbTop		:= 0
Local nAmbClassis 	:= 0
Local cEmpresa		:= substr(SM0->M0_CODIGO,2,1)
Local nNextIdParc	:= 0
Local nNextNuParc	:= 0
Local cAlias 		:= GetNextAlias()

Default nRecSE1		:= 0
Default cServ		:= "0"

dbSelectArea('SE1')
SE1->(dbSetOrder(1))
SE1->(dbGoTo(nRecSE1))

if SE1->E1_IDLAN > 0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca a conexao com a base do Corpore³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)
		//valida se esta usando gestão
		TCSetConn(nAmbTOP)
		if  FWSizeFilial() > 2
			cEmpresa	:= CLSFILGES(SM0->M0_CODIGO,FWCodFil())[1]
		else
			cEmpresa	:= substr(SM0->M0_CODIGO,1,2)
		EndIf
		
		If Empty(AllTrim(cEmpresa))
			cEmpresa := "' '"	
		EndIf
		
		//Seta a conexao do TOP com a base do Corpore
		TCSetConn(nAmbCLASSIS)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Busca o proximo IDPARCELA disponivel³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se possui o reg da IDPARCELA da GAUTOINC ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQuery := " SELECT COUNT(VALAUTOINC) TOTAL FROM GAUTOINC"
		cQuery += " WHERE CODCOLIGADA = " + cEmpresa
		cQuery += "   AND CODSISTEMA = 'S' "
		cQuery += "   AND CODAUTOINC = 'IDPARCELA'"
	    cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias, .F., .T.)							
		
		if (cAlias)->TOTAL > 0
			
			(cAlias)->( dbCloseArea() )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Busca o proximo IDPARCELA na tabela GAUTOINC     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cQuery := " SELECT VALAUTOINC FROM GAUTOINC "
			cQuery += " WHERE CODCOLIGADA = " + cEmpresa
			cQuery += "   AND CODSISTEMA = 'S' "
			cQuery += "   AND CODAUTOINC = 'IDPARCELA'"
		    cQuery := ChangeQuery(cQuery)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias, .F., .T.)
			
			nNextIdParc := (cAlias)->VALAUTOINC + 1
			
			(cAlias)->( dbCloseArea() )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza a GAUTOINC com o IDPARCELA+1 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cQuery := " UPDATE GAUTOINC "
			cQuery += " SET VALAUTOINC = " + alltrim(str(nNextIdParc))
			cQuery += " WHERE CODCOLIGADA = " + cEmpresa
			cQuery += "   AND CODSISTEMA = 'S' "
			cQuery += "   AND CODAUTOINC = 'IDPARCELA'"
		    if TcSqlExec(cQuery) < 0
				conout(TcSqlError())
			else
				TcSqlExec("COMMIT")
			endif
		else
		
			(cAlias)->( dbCloseArea() )
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Insere registro na GAUTOINC para o campo IDPARCELA³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			nNextIdParc := 1
			cQuery := " INSERT INTO GAUTOINC "
			cQuery += " (CODCOLIGADA, CODSISTEMA, CODAUTOINC, VALAUTOINC) "
			cQuery += " VALUES (" + cEmpresa + ",'S','IDPARCELA'," + alltrim(str(nNextIdParc)) + ")'
		    if TcSqlExec(cQuery) < 0
				conout(TcSqlError())
			else
				TcSqlExec("COMMIT")
			endif
	    endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Busca a proximo PARCELA disponivel³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
		cQuery := " SELECT (MAX(PARCELA)+1) NEXTPARC FROM SPARCELA "
		cQuery += " WHERE CODCOLIGADA = " + cEmpresa
		cQuery += "   AND RA = '"+ Rtrim(SE1->E1_NUMRA)+"'"
		cQuery += "   AND CODCONTRATO = " + alltrim(str(nContrato))
		cQuery += "   AND IDPERLET = " + alltrim(str(nPerlet)) 
		iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)
		nNextNuParc := TCQ->NEXTPARC 
		if nNextNuParc == 0
			nNextNuParc := 1
		endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Monta o array de insert na SPARCELA e realiza o insert³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aDados := {}
		aAdd(aDados,{"CODCOLIGADA" 			,cEmpresa						})   		
		aAdd(aDados,{"IDPARCELA"          	,alltrim(str(nNextIdParc))		})
		aAdd(aDados,{"RA"                  	,"'"+alltrim(SE1->E1_NUMRA)+"'"	})
		aAdd(aDados,{"CODCONTRATO"         	,alltrim(str(nContrato))		})
		aAdd(aDados,{"IDPERLET"				,alltrim(str(nPerlet))			})
		aAdd(aDados,{"CODSERVICO"          	,alltrim(cServ)					})
		aAdd(aDados,{"PARCELA"				,alltrim(str(nNextNuParc)) 		})
		aAdd(aDados,{"COTA"					,"1"							})
		aAdd(aDados,{"VALOR"				,alltrim(str(SE1->E1_VALOR))	})
		aAdd(aDados,{"DTVENCIMENTO"			,ClsQryDat(SE1->E1_VENCTO,.F.)})
		aAdd(aDados,{"DESCONTO"				,alltrim(str(SE1->E1_DESCONT))	})
		aAdd(aDados,{"TIPODESC"            	,"'V'"							})
		aAdd(aDados,{"TIPOPARCELA"         	,"'A'"							})
		aAdd(aDados,{"VALORAUTOMATICO"		,"'N'"							})
		aAdd(aDados,{"DTCOMPETENCIA"       	,ClsQryDat(SE1->E1_EMISSAO,.F.)	})
		//Monta a Query
		cQuery := ClsQryIns(aDados,"SPARCELA")
		//Executa a Query
		iif(TcSqlExec(cQuery)<0,conout(TcSqlError()),TcSqlExec("COMMIT"))
        
   		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Monta o array de insert na SLAN e realiza o insert³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aDados := {}
		aAdd(aDados,{"CODCOLIGADA"		, cEmpresa							})
		aAdd(aDados,{"IDLAN"				, alltrim(str(SE1->E1_IDLAN))	}) 
		aAdd(aDados,{"IDPARCELA"			, alltrim(str(nNextIdParc))		})
		aAdd(aDados,{"CODPARCELALAN"	, "'" + cEmpresa + "/" + alltrim(str(SE1->E1_IDLAN)) + "/" + alltrim(str(nNextIdParc)) + "P'" 	})
		//Monta a Query
		cQuery := ClsQryIns(aDados,"SLAN")
		//Executa a Query
		iif(TcSqlExec(cQuery)<0,conout(TcSqlError()),TcSqlExec("COMMIT"))
    
    	//Fecha a conexao com o ambiente classis
		iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
		TCSetConn(nAmbTop)
		TCUnLink(nAmbClassis)
    endif
    
endif

RestArea(aArea)
Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsQryDat
Realiza o tratamento de sintaxe entre Oracle e MsSql para as queries que possuam inserts de campo "DateTime" 

@param  dOpc1: Data a ser Convertida.
		lOpc2: Retornar Data + Hora (somente se MsSql)

@author  Cesar A. Bianchi
@version P10
@since 	 30/04/09
@return  cRet - Conteudo da query pronto para o insert (Se MsSql = 'AAAAMMDD', Se Oracle = TO_DATE('AAAAMMDD', 'YYYYMMDD'))
/*/
//-------------------------------------------------------------------------------------

Function ClsQryDat(dData,lTime)
Local cRet 		:= " "
Local lOracle	:= "ORACLE" $ Upper(TCGetDB())
Default dData 	:= CTOD("01/01/1900")
Default lTime	:= .F.

if empty(dtos(dData))
	dData := CTOD("01/01/1900")	
endif

if lOracle
	cRet := " TO_DATE('" + dtos(dData) + "', 'YYYYMMDD') "
else
    cRet :=  dtos(dData) + iif(lTime," " + Time(),"")
    cRet := " '" + cRet + "' "
endif

Return cRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsIdPerio
Retorna um array com codigo do contrato e periodo letivo de um titulo passado como parametro. (generica) 

@param  nIdLan - ID do lancamento do titulo a ser pesquisado 

@author  Cesar A. Bianchi
@version P10
@since 	 14/05/09 
@return  aRet - Array com as informacoes do titulo pesquisado (Contrato e Perlet)
/*/
//-------------------------------------------------------------------------------------
Function ClsIdPerio(nIdLan,lNContr)
Local nAmbTop 		:= 0
Local nAmbClassis 	:= 0
Local nPerlet 		:= 0
local nPerletAux		:= 0
Local cQuery 		:= ""
Local cEmpresa		:= substr(SM0->M0_CODIGO,2,1)
Local nIdHF			:= 0
Local nTipCur		:= 0
Local nCodSer		:= 0
local cCodFil		:= ""
Default nIdLan 		:= 0
Default lNContr	:= .F.

if nIdLan > 0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca a conexao com a base do Corpore³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)

		//Seta a conexao do TOP com a base do Protheus
		TCSetConn(nAmbTOP)
		
		//valida se esta usando gestão
		if  FWSizeFilial() > 2
			cEmpresa	:= CLSFILGES(SM0->M0_CODIGO,FWCodFil())[1]
			cCodFil	:= CLSFILGES(SM0->M0_CODIGO,FWCodFil())[2]
		else
			cEmpresa	:= substr(SM0->M0_CODIGO,1,2)
			cCodFil	:= SM0->M0_CODFIL
		EndIf
		
		If Empty(AllTrim(cEmpresa))
			cEmpresa := "' '"	
		EndIf
		
		//Busca o codigo da IDHABILITACAOFILIAL
		cQuery := " SELECT TIT_IDHABILITACAOFILIAL IDHF, TIT_NUMRA NUMRA, TIT_SERVICO SERVICO FROM INT_TITULO "
		cQuery += " WHERE TIT_IDLAN = " + alltrim(str(nIdLan))
		cQuery := ChangeQuery(cQuery)
		iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)
		nIdHF := TCQ->IDHF
		cRa   := alltrim(TCQ->NUMRA)
		nCodSer := TCQ->SERVICO
		
		//Seta a conexao do TOP com a base do Corpore
		TCSetConn(nAmbCLASSIS)
		
		//Com a IDHF, busca o idperlet
		cQuery := " SELECT IDPERLET PERLET, CODTIPOCURSO CONTEXTO FROM SCONTRATO "
		cQuery += " WHERE CODCOLIGADA = " + cEmpresa
		if !Empty(cRa)
			cQuery += " 	AND RA = '"+cRa+"'"
		endif
		cQuery += " 	AND IDHABILITACAOFILIAL = " + alltrim(str(nIdHF))
		cQuery := ChangeQuery(cQuery)
		iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)
		nPerlet := TCQ->PERLET
		nTipCur := TCQ->CONTEXTO
		
		//Rotina ira Pegar o Periodo letivo corrente na base da RM
		IF GetNewPar("MV_RMPERAT", .F.) .AND. lNContr 
			//Consulta se permite agrupar titulos de diferentes matrizes aplicadas
			cQuery := " SELECT TEXTO FROM SPARAM 
			cQuery += " WHERE CODCOLIGADA = " + cEmpresa 
			cQuery += " 	AND CODTIPOCURSO = " + alltrim(str(nTipCur))
			cQuery += " 	AND CODFILIAL = " + cCodFil
			cQuery += " 	AND ID = 'ACORDOCONTRATOSDIF' "
			cQuery := ChangeQuery(cQuery)
			iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
			dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'TCQ', .F., .T.)
			nPerletAux := alltrim(TCQ->TEXTO)
			
			cQuery := "SELECT COUNT(*) Total FROM SMATRICPL"
			cQuery += 		" WHERE IDPERLET = " + nPerletAux 
			cQuery += 		" AND RA = '" + cRa + "'" 
			cQuery += 		" AND IDHABILITACAOFILIAL = " +  alltrim(str(nIdHF))
			
			cQuery := ChangeQuery(cQuery)
			iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
			dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'TCQ', .F., .T.)
			//deve verificar se o aluno esta mariculado neste periodo letivo
			IF TCQ->Total > 0
				nPerlet :=	nPerletAux
			Else
				//se o aluno não tiver matricula ira pegar o periodo mais recente que ele se matriculou
				cQuery := "SELECT IDPERLET FROM SMATRICPL"
				cQuery +=		" WHERE RA = '" + cRa + "'"
				cQuery +=		" AND IDHABILITACAOFILIAL = " +  alltrim(str(nIdHF))
				cQuery +=		" ORDER BY DTMATRICULA DESC"
				
				cQuery := ChangeQuery(cQuery)
				iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
				dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'TCQ', .F., .T.)
				
				nPerlet :=TCQ->IDPERLET
			
			endIF			
			
		EndIf
		
		//Fecha a conexao com o banco do corpore
		iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
		TCSetConn(nAmbTOP)
		TcUnLink(nAmbClassis)
		
	endif

endif
	
Return {nIdHF,nPerlet,nTipCur,nCodSer} 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsQryIns
Retorna uma query do tipo "INSERT" de acordo c/ parametros. Solucao alternativa para 
facilitar a manutencao de queryes que possuam um numero muito grande de campos.

@param  aDados - Array com os campos + informacao a ser inserida, ex: {"CAMPO1","'VALOR1'"}
        cAlias - Alias da tabela a ser realizado o INSERT

@author  Cesar A. Bianchi
@version P10
@since 	 14/05/09 
@return  cQuery - Query de insert pronta para ser executada.
/*/
//-------------------------------------------------------------------------------------
Function ClsQryIns(aDados,cAlias)
Local cRet := ""
Local nX   := 0
Default aDados := {}
Default cAlias := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a primeira secao do INSERT³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cRet := " INSERT INTO " + alltrim(cAlias) + " ( "
For nX := 1 to len(aDados)
	cRet += alltrim(aDados[nX,1]) + iif(nX < len(aDados), "," ,"")
Next nX
cRet += " )"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a secao VALUES³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cRet += " VALUES ( "
For nX := 1 to len(aDados)
	cRet += aDados[nX,2] + iif(nX < len(aDados), "," ,"")
Next nX
cRet += " )"

Return cRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsQryUpd
Retorna uma query do tipo "UPDATE" de acordo c/ parametros. Solucao alternativa 
para facilitar a manutencao de queryes que possuam um numero muito grande de campos.


@param  aDados - Array com os campos + informacao a ser inserida, ex: {"CAMPO1","'VALOR1'"}
        aWhere - Array com os campos + operador + valor ser considerado na clausula WHERE do update ex ("AND","CAMPO1","=","'VALOR1'") 
        cAlias - Alias da tabela a ser realizado o UPDATE

@author  Cesar A. Bianchi
@version P10
@since 	 14/05/09 
@return  cQuery - Query de update pronta para ser executada.
/*/
//-------------------------------------------------------------------------------------
Function ClsQryUpd(aDados,aWhere,cAlias)
Local cRet := ""
Local nX   := 0
Default aDados := {}
Default aWhere := {}
Default cAlias := ""

If !Empty(cAlias) .and. len(aDados) > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a primeira secao do UPDATE³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cRet := " UPDATE " + alltrim(cAlias)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a secao VALUES³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cRet += " SET "
	For nX := 1 to len(aDados)
		cRet += aDados[nX,1] + " = " + aDados[nX,2] + iif(nX < len(aDados), "," ,"")
	Next nX

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a secao WHERE³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if len(aWhere) > 0
		cRet += " WHERE "
		For nX := 1 to len(aWhere)
			If nX == 1
				cRet += aWhere[nX,2] + " " + aWhere[nX,3] + " " + aWhere[nX,4] + " "
			else
				cRet += aWhere[nX,1] + " " + aWhere[nX,2] + " " + aWhere[nX,3] + " " + aWhere[nX,4] + " "
			EndIf
		Next nX
	EndIf
EndIf

Return cRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _IntRMIDBol
Busca o proximo numero do IDBOLETO na tabela GAUTOINC do RM Classis Net


@param 	nAmbTOP - ID da conexao do banco de dados do protheus no TopConnect
	    nAmbCLASSIS - ID da conexao do banco de dados do Corpore no TopConnect

@author  Alberto Deviciente
@version P10
@since 	 09/12/08 
@return  nIdBoleto - Proximo numero de IDBoleto disponivel para uso
/*/
//-------------------------------------------------------------------------------------
Function _IntRMIDBol(nAmbTOP, nAmbCLASSIS)
Local cAlias 	:= GetNextAlias()	
Local cCodigo 	:= ""

// Alterna o TOP para o ambiente do Classis Net (RM)
TCSetConn( nAmbCLASSIS )

if TCCanOpen("GAUTOINC") //Verifica se existe no banco de dados a tabela de controle de auto-numeracao do RM Classis Net
	//Busca o proximo numero do IDBOLETO na tabela GAUTOINC do RM Classis Net
	cQuery := "SELECT VALAUTOINC "
	cQuery += "  FROM GAUTOINC "
	cQuery += " WHERE CODCOLIGADA = "+SM0->M0_CODIGO
	cQuery += "   AND CODSISTEMA = 'F'"
	cQuery += "   AND CODAUTOINC = 'IDBOLETO'"
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias, .F., .T.)
	
	cCodigo := AllTrim(Str((cAlias)->VALAUTOINC+1))
	
	(cAlias)->( dbCloseArea() )
	dbSelectArea("SE1")
	
	
	//Antes de atualizar a tabela de controle de numeracao do RM Classis Net, verifica se o registro ja existe
	cQuery := "SELECT COUNT(VALAUTOINC) AS QTD"
	cQuery += "  FROM GAUTOINC"
	cQuery += " WHERE CODCOLIGADA = "+SM0->M0_CODIGO+" AND CODSISTEMA = 'F' AND CODAUTOINC = 'IDBOLETO'"
	cQuery := ChangeQuery(cQuery)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias, .F., .T.)
	
	//Se ja existir o registro somente atualiza, senao insere o registro
	if (cAlias)->QTD > 0
		//Atualiza a tabela de controle de numeracao do CLASSIS.NET (RM)
		cQuery := "UPDATE GAUTOINC SET VALAUTOINC = "+cCodigo
		cQuery += " WHERE CODCOLIGADA = "+SM0->M0_CODIGO
		cQuery += "   AND CODSISTEMA = 'F'"
		cQuery += "   AND CODAUTOINC = 'IDBOLETO'"
	else
		//Insere o registro na tabela de controle de numeracao do CLASSIS.NET (RM)
		cQuery := "INSERT INTO GAUTOINC "
		cQuery += " (CODCOLIGADA, CODSISTEMA, CODAUTOINC, VALAUTOINC)
		cQuery += " VALUES( "+SM0->M0_CODIGO+", 'F', 'IDBOLETO', "+cCodigo+")"
	endif
	
	TcSqlExec( cQuery )
	TcSqlExec("COMMIT")
	
	(cAlias)->( dbCloseArea() )
	dbSelectArea("SE1")
	
else
	MsgSTop(STR0007 + Chr(13)+Chr(10)+Chr(13)+Chr(10)+ STR0008 +Chr(13)+Chr(10)+ STR0009 ) //"Não foi possível buscar o próximo IDBOLETO." + " [Problema:] " + "Não foi encontrada a tabela [GAUTOINC] na base de dados do RM Classis Net."
	lOk := .F.
endif

TCUNLINK(nAmbCLASSIS) // Finaliza a conexao do TOP com o ambiente RM Classis Net [nAmbCLASSIS]

// Alterna o TOP para o ambiente do Protheus
TCSetConn( nAmbTOP )

Return cCodigo

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} _IntRMTpCon
Funcao GENERICA utilizada para clientes que possuem a integracao Protheus x Classis Net.
Busca conexao com as bases de dados (Protheus e CorporeRM)

@param 	nAmbTOP - (REFERENCIA) Variavel que contera o ID da conexao do banco de dados do protheus no TopConnect
	    nAmbCLASSIS - (REFERENCIA) Variavel que contera o ID da conexao do banco de dados do Corpore no TopConnect
	    lMsgPadr - Flag para controlar se exibe a mensagem padrao que nao conseguiu efetuar a integracao entre os bancos

@author  Alberto Deviciente
@version P10
@since 	 19/06/08
@return  lOk - .T. para conexoes OK / .F. para erro em alguma das conexoes.
/*/
//-------------------------------------------------------------------------------------
Function _IntRMTpCon(nAmbTOP,nAmbCLASSIS,lMsgPadr)
Local lTopOK 	:= .T.
Local cAlias 	:= getNextAlias() 
Local lOracle	:= "ORACLE" $ Upper(TCGetDB())
Local cMsgPadr 	:= ""

//Declara as variaveis de conexao com as bases protheus X corpore
Private cIniFile 		:= GetAdv97()
Private cLastConn		:= ""
Private cProtect		:= ""
Private nPort			:= 0
Private cTopDataBase 	:= ""
Private cTopAlias 		:= ""
Private cTopServer 		:= ""
Private cBaseRM         := ""

Default lMsgPadr 		:= .F. //Se for .T. , entao adiciona a mensagem padrao que nao conseguiu efetuar a integracao

if lMsgPadr //Se for .T. , entao adiciona a mensagem padrao que nao conseguiu efetuar a integracao
	cMsgPadr := STR0010 + Chr(13)+Chr(10)+Chr(13)+Chr(10)  //"Não foi possível completar a integração com o Sistema RM Classis Net."
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Pega conexao atual do Protheus com o TOP³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nAmbTOP		:= advConnection()

nAmbCLASSIS := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca no SERVER.INI o TopServer, TopDataBase e TopAlias utilizado.³
//³Para Microsiga 11, considera tanto o parametro precedido de "Top" ³
//³como tambem o parametro precedido de "db", pois em ambos os casos ³
//³funcionam - SIGA3286												 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTopServer := GetPvProfString( GetEnvServer(), "DbServer"  , "", cIniFile )
if empty(cTopServer)
	cTopServer := GetPvProfString( GetEnvServer(), "TopServer"  , "", cIniFile )
Endif
cTopDataBase := GetPvProfString( GetEnvServer(), "DbDataBase", "", cIniFile )
If Empty(cTopDataBase)
	cTopDataBase := GetPvProfString( GetEnvServer(), "TopDataBase", "", cIniFile )
EndIf
cTopAlias := GetPvProfString( GetEnvServer(), "DbAlias"	, ""   , cIniFile )
If Empty(cTopAlias)
	cTopAlias := GetPvProfString( GetEnvServer(), "TopAlias"	, ""   , cIniFile )
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se nao localizou as variaveis do Top declaradas dentro da secao de ambiente, ³
//³entao procura na Secao [TopConnect] (ou [dbAcess] caso seja P11)    			³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if empty(cTopServer)
	cTopServer := GetPvProfString("dbAccess", "Server", "", cIniFile )	
	If Empty(cTopServer)
		cTopServer := GetPvProfString("TopConnect", "Server", "", cIniFile )
	EndIf	
	//Se mesmo assim nao localizou, entao printa mensagem de erro
	if empty(cTopServer)
		MsgSTop(cMsgPadr+STR0008+Chr(13)+Chr(10)+STR0011+ cIniFile) //"O TopServer não está configurado corretamente no arquivo "
		lTopOk := .F.
	endif
endif                                                             
if empty(cTopDataBase)  
	cTopDataBase := GetPvProfString( "dbAccess", "DataBase", "", cIniFile )
	If Empty(cTopDataBase)
		cTopDataBase := GetPvProfString( "TopConnect", "DataBase", "", cIniFile )
	EndIf
	//Se mesmo assim nao localizou, entao printa mensagem de erro
	if Empty(cTopDataBase)
		MsgSTop(cMsgPadr+STR0008+Chr(13)+Chr(10) + STR0012 + cIniFile)  //"O TopDataBase não está configurado corretamente no arquivo "
		lTopOk := .F.
	endif
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca o Alias da Base de Dados do CLASSIS.NET NA TABELA INT_ALIASBD ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lTopOk
	if TCCanOpen("INT_ALIASBD") 
		cQuery := "SELECT INT_ALIAS "
		cQuery += "  FROM INT_ALIASBD "
		cQuery += " WHERE INT_SISTEMA = 'RM'"
	
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias, .F., .T.)
		
		if (cAlias)->( !EoF() )
			cBaseRM := alltrim((cAlias)->INT_ALIAS)
		endif
		(cAlias)->( dbCloseArea() )
	else
		MsgSTop(cMsgPadr+STR0008+Chr(13)+Chr(10)+STR0013) //"Não foi encontrada a tabela INT_ALIASBD na base de dados."
		lTopOk := .F.
	endif
endif
         
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida se a base do CORPORE esta configurada no TOPCONECT³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if lTopOk
	if empty(cBaseRM)
		MsgSTop(cMsgPadr+STR0008+Chr(13)+Chr(10)+ STR0014 )  //"O Alias para o Banco de Dados RM não foi encontrado ou está em branco. Verifique a tabela INT_ALIASBD"
		lTopOk := .F.
	endif
	if empty(cTopServer)
		MsgSTop(cMsgPadr+ STR0008 +Chr(13)+Chr(10)+ STR0015 + cIniFile) //"O TopServer não está configurado corretamente no arquivo "
		lTopOk := .F.
	endif
endif

if lTopOk
	cProtect  := GetPvProfString("TopConnect","ProtheusOnly","0",cIniFile)
	cProtect  := GetSrvProfString("TopProtheusOnly",cProtect)
	nPort     := Val(GetPvProfString("TopConnect","Port","0",cInIfile ))
	nPort     := Val(GetSrvProfString("TopPort",StrZero(nPort,4,0)))   //Soh Para Conexao TCPIP
	if empty(nPort)
		nPort     := Val(GetPvProfString("TopConnect","Port","0",cInIfile ))
		nPort     := Val(GetSrvProfString("DBPort",StrZero(nPort,4,0)))   //Soh Para Conexao TCPIP	
	EndIf
	
	IF cProtect == "1"
		cProtect := "@@__@@"    //Assinatura para o TOP
	Else
		cProtect := ""
	Endif
	
	cLastConn := cTopDataBase+";"+cBaseRM+";"+cTopServer
	
	//Faz conexao com TOP para base de dados do CLASSIS.NET (RM)
	nAmbCLASSIS := TCLink(cProtect+"@!!@"+cTopDataBase+"/"+cBaseRM,cTopServer,nPort)  // Nao Comer Licenca do Top
	IF nAmbCLASSIS < 0 // menor que zero eh codigo de erro
		nAmbCLASSIS := TCLink(cProtect+cTopDataBase+"/"+cBaseRM,cTopServer,nPort)
	Endif
	
	If nAmbCLASSIS < 0 // menor que zero eh codigo de erro
		IF Empty(cProtect)
			if lOracle
				cMsgPadr += STR0008+Chr(13)+Chr(10)+"TOPCONN Connection Failed - Error ("+Str(nAmbCLASSIS,4,0)+")"+cLastConn+Chr(10)+Chr(10)+ STR0016 //"Verifique se a configuração no TOPConnect está correta para a Base de Dados do RM ClassisNet."
			else
				cMsgPadr += STR0008+Chr(13)+Chr(10)+"TOPCONN Connection Failed - Error ("+Str(nAmbCLASSIS,4,0)+")"+cLastConn+Chr(10)+Chr(10)+ STR0017 //"Verifique se a configuração ODBC está correta."
			endif
			MsgSTop(cMsgPadr)
			lTopOk := .F.
		Else
			if lOracle
				cMsgPadr += STR0008+Chr(13)+Chr(10)+"TOPProtect Connection Failed - Error ("+Str(nAmbCLASSIS,4,0)+")"+cLastConn+Chr(10)+Chr(10)+ STR0016 //"Verifique se a configuração no TOPConnect está correta para a Base de Dados do RM Classis Net."
			else
				cMsgPadr += STR0008+Chr(13)+Chr(10)+"TOPProtect Connection Failed - Error ("+Str(nAmbCLASSIS,4,0)+")"+cLastConn+Chr(10)+Chr(10)+ STR0017 //"Verifique se a configuração ODBC está correta."
			endif
			MsgSTop(cMsgPadr)
			lTopOk := .F.
		Endif
	EndIf
endif

Return lTopOk

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsCCusto
Funcao responsavel pela Integracao de Centro de Custos entre os sistemas Protheus x RM Classis Net (RM)

@param 	ExpL1 = .T.=Reprocessamento do registro; .F.=Proc. Normal
		ExpC1 = ID do Registro na tabela de Integracao
		ExpL2 = Gera registro na tabela INT_CCUSTOLOG (.T.=Sim)
		ExpC2 = Tipo Operacao: (I=Insert; U=Update D=Delete)
		ExpC3 = Empresa
		ExpC4 = Filial
		ExpC5 = Cod. Centro de Custo
		ExpC6 = Descricao Centro de Custo
		ExpC7 = Permite Lancamento ("T"=Sim; "F"=Nao)
		ExpC8 = Cod. Reduzido do Centro de Custo

@author  Alberto Deviciente
@version P10
@since 	 23/06/09
@return  .T. = Executado com Sucesso / .F. = Ocorreu inconsistencia
/*/
//-------------------------------------------------------------------------------------
Function ClsCCusto(lReproc,cIdReg,lGeraLog, cOperacao, cEmp, cFil, cCCusto, cDescr, cPermitelanc, cCodReduzi)
Local nAmbTOP 		:= 0
Local nAmbCLASSIS 	:= 0
Local lTopOk  		:= .F.
Local lRet 			:= .F.
Local cUsuGrava 	:= "PROTHEUS"
Local cRotImport  	:= "S" //Para qual Rotina sera importado (S=RM Classis Net)
Local cRotGrava 	:= "CTB030" //Qual rotina esta fazendo a Gravacao
Local cQuery 		:= ""
Local cMsgLog 		:= ""
Local cStatusImport := ""
Local lContinua 	:= .T.

cCCusto 	:= alltrim(cCCusto)
cDescr 		:= alltrim(cDescr)
cCodReduzi	:= alltrim(cCodReduzi)

cDescr := Replace(cDescr,"'","''")

//Verifica se alguma variavel esta vazia e atribui um espaco para nao gerar erro qdo. for Banco de dados Oracle
cCCusto		:= iif(empty(cCCusto), " ", cCCusto)
cDescr		:= iif(empty(cDescr), " ", cDescr)
cCodReduzi	:= iif(empty(cCodReduzi), " ", cCodReduzi)

//valida se esta usando gestão
if  FWSizeFilial() > 2
	cEmp 		:= CLSFILGES(cEmp,cFilAnt)[1]
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca a conexao com a base do Sistema RM  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lTopOk := _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS,.T.)

if lTopOk
	lRet := .T.
	if cOperacao == "I" //Inclusao
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seta a conexao do TOP com a base do Sistema RM ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TCSetConn(nAmbCLASSIS)
		
		/* Antes de inserir verifica se ainda nao existe o registro na tabela GCCUSTO do RM */
		cQuery := "select count(CODCCUSTO) QTD"
		cQuery += "  from GCCUSTO "
		cQuery += " where CODCOLIGADA = "+cEmp+" and CODCCUSTO = '"+cCCusto+"'"
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "_GCC", .F., .F. ) 
		
		if _GCC->QTD == 0 //Registro ainda nao existe, entao efetua a insercao 
			/* Efetua a Inclusao do registro na tabela GCCUSTO */
			cQuery := "insert into GCCUSTO "
			cQuery += " (CODCOLIGADA, CODCCUSTO, NOME, PERMITELANC, ATIVO, CODREDUZIDO) "
			cQuery += " values ("+cEmp+", '"+cCCusto+"', '"+cDescr+"', '"+cPermitelanc+"', '"+cPermitelanc+"', '"+cCodReduzi+"')"
			if TcSqlExec(cQuery) < 0 //Verifica se ocorreu erro
				conout( STR0018+ " GCCUSTO " + STR0019 +Chr(10)+Chr(10)+alltrim(TcSqlError())) //"Ocorreu o seguinte erro ao tentar incluir o registro na tabela" ### "do sistema RM Classis Net: "
				MsgStop(STR0018+ " GCCUSTO " + STR0019 +Chr(10)+Chr(10)+alltrim(TcSqlError())) //"Ocorreu o seguinte erro ao tentar incluir o registro na tabela" ### "do sistema RM Classis Net: "
				lRet := .F.
				lContinua := .F.

				cMsgLog := alltrim(TcSqlError())
				cStatusImport := "3"
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Seta a conexao do TOP com a base da Protheus|
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				TCSetConn( nAmbTOP )
				
				if lReproc //Reprocessamento atraves do Monitor de Transacoes da Integracao
					//Apenas atualiza a mensagem de erro na tabela de integracao INT_CCUSTOLOG
					ClsCCLog(cIdReg,cEmp,cFil,cCCusto,cDescr,cPermitelanc,cCodReduzi,cStatusImport,cMsgLog,cUsuGrava,cRotImport,cRotGrava,cOperacao)
				else
					if lGeraLog //Gera registro de LOG na tabela INT_CCUSTOLOG
						//Inclui o registro da tabela INT_CCUSTOLOG, informando a inconsistencia existente
						ClsCCLog("",cEmp,cFil,cCCusto,cDescr,cPermitelanc,cCodReduzi,cStatusImport,cMsgLog,cUsuGrava,cRotImport,cRotGrava,cOperacao)
					endif
				endif
	
			else
				TcSqlExec("COMMIT")
			endif
			
			if lContinua
				/* Antes de inserir verifica se ainda nao existe o registro na tabela CCUSTOCOMPL */
				cQuery := "select count(CODCCUSTO) QTD "
				cQuery += "  from CCUSTOCOMPL "
				cQuery += " where CODCOLIGADA = "+cEmp+" and CODCCUSTO = '"+cCCusto+"'"
				dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "_GCCCOMPL", .F., .F. ) 
				
				if _GCCCOMPL->QTD == 0 //Registro ainda nao existe, entao efetua a insercao 
					/* Efetua a Inclusao do registro na tabela CCUSTOCOMPL */
					cQuery := "insert into CCUSTOCOMPL "
					cQuery += " (CODCOLIGADA, CODCCUSTO) "
					cQuery += " values ("+cEmp+", '"+cCCusto+"')"
					if TcSqlExec(cQuery) < 0 //Verifica se ocorreu erro
						conout( STR0018+" CCUSTOCOMPL "+ STR0019 +Chr(10)+Chr(10)+alltrim(TcSqlError())) //"Ocorreu o seguinte erro ao tentar incluir o registro na tabela" ### "do sistema RM Classis Net: "
						MsgStop(STR0018+" CCUSTOCOMPL "+ STR0019 +Chr(10)+Chr(10)+alltrim(TcSqlError())) //"Ocorreu o seguinte erro ao tentar incluir o registro na tabela" ### "do sistema RM Classis Net: "
						lRet := .F.
						
						cMsgLog := alltrim(TcSqlError())
						cStatusImport := "3"
						
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³Seta a conexao do TOP com a base da Protheus|
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						TCSetConn( nAmbTOP )
						
						if lReproc //Reprocessamento atraves do Monitor de Transacoes da Integracao
							//Apenas atualiza a mensagem de erro na tabela de integracao INT_CCUSTOLOG
							ClsCCLog(cIdReg,cEmp,cFil,cCCusto,cDescr,cPermitelanc,cCodReduzi,cStatusImport,cMsgLog,cUsuGrava,cRotImport,cRotGrava,cOperacao)
						else
							if lGeraLog //Gera registro de LOG na tabela INT_CCUSTOLOG
								//Inclui o registro da tabela INT_CCUSTOLOG, informando a inconsistencia existente
								ClsCCLog("",cEmp,cFil,cCCusto,cDescr,cPermitelanc,cCodReduzi,cStatusImport,cMsgLog,cUsuGrava,cRotImport,cRotGrava,cOperacao)
							endif
						endif
					else
						TcSqlExec("COMMIT")
					endif
				endif
				_GCCCOMPL->( dbCloseArea() )
			endif
		endif
		_GCC->( dbCloseArea() )
	elseif cOperacao == "U" //Alteracao
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seta a conexao do TOP com a base do Sistema RM ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TCSetConn(nAmbCLASSIS)
		
		/* Efetua a Alteracao */
		cQuery := "update GCCUSTO set"
		cQuery += " NOME = '"+cDescr+"', PERMITELANC = '"+cPermitelanc+"', ATIVO = '"+cPermitelanc+"', CODREDUZIDO = '"+cCodReduzi+"'"
		cQuery += " where CODCOLIGADA = "+cEmp+" and CODCCUSTO = '"+cCCusto+"'"
		if TcSqlExec(cQuery) < 0 //Verifica se ocorreu erro
			conout( STR0018 + " GCCUSTO " + STR0019 +Chr(10)+Chr(10)+alltrim(TcSqlError())) //"Ocorreu o seguinte erro ao tentar atualizar o registro na tabela" ### "do sistema RM Classis Net: "
			MsgStop(STR0018 + " GCCUSTO " + STR0019 +Chr(10)+Chr(10)+alltrim(TcSqlError())) //"Ocorreu o seguinte erro ao tentar atualizar o registro na tabela" ### "do sistema RM Classis Net: "
			lRet := .F.
			
			cMsgLog := alltrim(TcSqlError())
			cStatusImport := "3"
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Seta a conexao do TOP com a base da Protheus|
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TCSetConn( nAmbTOP )
			
			if lReproc //Reprocessamento atraves do Monitor de Transacoes da Integracao
				//Apenas atualiza a mensagem de erro na tabela de integracao INT_CCUSTOLOG
				ClsCCLog(cIdReg,cEmp,cFil,cCCusto,cDescr,cPermitelanc,cCodReduzi,cStatusImport,cMsgLog,cUsuGrava,cRotImport,cRotGrava,cOperacao)
			else
				if lGeraLog //Gera registro de LOG na tabela INT_CCUSTOLOG
					//Inclui o registro da tabela INT_CCUSTOLOG, informando a inconsistencia existente
					ClsCCLog("",cEmp,cFil,cCCusto,cDescr,cPermitelanc,cCodReduzi,cStatusImport,cMsgLog,cUsuGrava,cRotImport,cRotGrava,cOperacao)
				endif
			endif
		else
			TcSqlExec("COMMIT")
		endif
	elseif cOperacao == "D" //Exclusao
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seta a conexao do TOP com a base do Sistema RM ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TCSetConn(nAmbCLASSIS)
		
		/* Efetua a Exclusao */
		/* Efetua a Exclusao do registro na tabela CCUSTOCOMPL */
		cQuery := "delete from CCUSTOCOMPL "
		cQuery += " where CODCOLIGADA = "+cEmp+" and CODCCUSTO = '"+cCCusto+"'"
		if TcSqlExec(cQuery) < 0 //Verifica se ocorreu erro
			conout( STR0018 + " CCUSTOCOMPL "+ STR0019 +Chr(10)+Chr(10)+alltrim(TcSqlError())) //"Ocorreu o seguinte erro ao tentar excluir o registro na tabela" ### "do sistema RM Classis Net: "
			MsgStop(STR0018 + " CCUSTOCOMPL "+ STR0019 +Chr(10)+Chr(10)+alltrim(TcSqlError())) //"Ocorreu o seguinte erro ao tentar excluir o registro na tabela" ### "do sistema RM Classis Net: "
			lRet := .F.
			lContinua := .F.
			
			cMsgLog := alltrim(TcSqlError())
			cStatusImport := "3"
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Seta a conexao do TOP com a base da Protheus|
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TCSetConn( nAmbTOP )
			
			if lReproc //Reprocessamento atraves do Monitor de Transacoes da Integracao
				//Apenas atualiza a mensagem de erro na tabela de integracao INT_CCUSTOLOG
				ClsCCLog(cIdReg,cEmp,cFil,cCCusto,cDescr,cPermitelanc,cCodReduzi,cStatusImport,cMsgLog,cUsuGrava,cRotImport,cRotGrava,cOperacao)
			else
				if lGeraLog //Gera registro de LOG na tabela INT_CCUSTOLOG
					//Inclui o registro da tabela INT_CCUSTOLOG, informando a inconsistencia existente
					ClsCCLog("",cEmp,cFil,cCCusto,cDescr,cPermitelanc,cCodReduzi,cStatusImport,cMsgLog,cUsuGrava,cRotImport,cRotGrava,cOperacao)
				endif
			endif
		else
			TcSqlExec("COMMIT")
		endif
		
		if lContinua
			/* Efetua a Exclusao do registro na tabela GCCUSTO */
			cQuery := "delete from GCCUSTO"
			cQuery += " where CODCOLIGADA = "+cEmp+" and CODCCUSTO = '"+cCCusto+"'"
			if TcSqlExec(cQuery) < 0 //Verifica se ocorreu erro
				conout( STR0018 +" GCCUSTO "+ STR0019 +Chr(10)+Chr(10)+alltrim(TcSqlError())) //"Ocorreu o seguinte erro ao tentar excluir o registro na tabela" ### "do sistema RM Classis Net: "
				MsgStop(STR0018 +" GCCUSTO "+ STR0019 +Chr(10)+Chr(10)+alltrim(TcSqlError())) //"Ocorreu o seguinte erro ao tentar excluir o registro na tabela" ### "do sistema RM Classis Net: "
				lRet := .F.
				
				cMsgLog := alltrim(TcSqlError())
				cStatusImport := "3"
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Seta a conexao do TOP com a base da Protheus|
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				TCSetConn( nAmbTOP )
					
				if lReproc //Reprocessamento atraves do Monitor de Transacoes da Integracao
					//Apenas atualiza a mensagem de erro na tabela de integracao INT_CCUSTOLOG
					ClsCCLog(cIdReg,cEmp,cFil,cCCusto,cDescr,cPermitelanc,cCodReduzi,cStatusImport,cMsgLog,cUsuGrava,cRotImport,cRotGrava,cOperacao)
				else
					if lGeraLog //Gera registro de LOG na tabela INT_CCUSTOLOG
						//Inclui o registro da tabela INT_CCUSTOLOG, informando a inconsistencia existente
						ClsCCLog("",cEmp,cFil,cCCusto,cDescr,cPermitelanc,cCodReduzi,cStatusImport,cMsgLog,cUsuGrava,cRotImport,cRotGrava,cOperacao)
					endif
				endif
			else
				TcSqlExec("COMMIT")
			endif
		endif
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seta a conexao do TOP com a base da Protheus|
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCSetConn( nAmbTOP )
	
	TCUNLINK(nAmbCLASSIS) //Finaliza a conexao do TOP com a base do Sistema RM
endif

Return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsCCLog
Funcao responsavel pela Integracao de Centro de Custos entre os sistemas Protheus x RM Classis Net (RM). 
Faz a gravacao de LOG na tabela INT_CCUSTOLOG.

@param  ExpC1  = ID do Registro na tabela de Integracao
		ExpC2  = Empresa
		ExpC3  = Filial
		ExpC4  = Cod. Centro de Custo
		ExpC5  = Descricao do Centro de Custo
		ExpC6  = Permite Lancamento ("T"=Sim; "F"=Nao)
		ExpC7  = Cod. Reduzido do Centro de Custo
		ExpC8  = Status Importacao (1=Pendente;2=Processado;3=Erro)
		ExpC9  = Mensagem da Insconsistencia ocorrida.
		ExpC10  = Usuario Responsavel pela gravacao.
		ExpC11 = Rotina destino da Importacao. Ex.: (S=Classis)
		ExpC12 = Rotina Responsavel pela gravacao.
		ExpC13 = Operacao Executada (I=Insert; U=Update; D=Delete)

@author  Alberto Deviciente
@version P10
@since 	 08/07/09
@return  .T. = Executado com Sucesso / .F. = Ocorreu algum erro
/*/
//-------------------------------------------------------------------------------------
Function ClsCCLog(cIdReg,cEmp,cFil,cCodCC,cDescricao,cPermitelanc,cCodReduzi,cStatusImport,cMsgLog,cUsuGrava,cRotImport,cRotGrava,cOperacao)
Local lRet 		:= .T.
Local lOracle	:= "ORACLE"$Upper(TCGetDB())
Local cDtGrava 	:= ""
Local cQuery 	:= ""

cMsgLog := Replace(cMsgLog,"'","''")
cMsgLog := SubStr(cMsgLog,1,250)

if lOracle //Se for Banco de Dados Oracle, trata o campo tipo DATA diferentemente
	cDtGrava := "to_date('"+dToS(dDataBase)+"','YYYYMMDD')"
else //SQL Server
	cDtGrava := "'"+dToS(dDataBase)+"'"
endif

if empty(cIdReg)
	//Insere registro na tabela INT_CCUSTOLOG informando a inconsistencia ocorrida
	cQuery := "insert into INT_CCUSTOLOG "
	cQuery += " (CCT_COLIGADA, CCT_FILIAL, CCT_CODCUSTO, CCT_DESCRICAO, CCT_PERMITELANC, CCT_STATUS, CCT_CODREDUZI, CCT_DATAGRAVA, CCT_HORAGRAVA, CCT_USUGRAVA, CCT_STATUSIMPORT, CCT_ROTIMPORT, CCT_ROTGRAVA, CCT_OBSIMPORT, CCT_PROCIMPORT) "
	cQuery += "  values ("+cEmp+", '"+cFil+"', '"+cCodCC+"', '"+cDescricao+"', '"+cPermitelanc+"', '"+cPermitelanc+"', '"+cCodReduzi+"', "+cDtGrava+", '"+Time()+"', '"+cUsuGrava+"', '"+cStatusImport+"', '"+cRotImport+"', '"+cRotGrava+"', '"+cMsgLog+"', '"+cOperacao+"')"
	if TcSqlExec(cQuery) < 0 //Verifica se ocorreu erro
		conout( STR0018+" INT_CCUSTOLOG: "+Chr(10)+Chr(10)+alltrim(TcSqlError())) //"Ocorreu o seguinte erro ao tentar incluir o registro na tabela"
		MsgStop(STR0018+" INT_CCUSTOLOG: "+Chr(10)+Chr(10)+alltrim(TcSqlError())) //"Ocorreu o seguinte erro ao tentar incluir o registro na tabela"
		lRet := .F.
	else
		TcSqlExec("COMMIT")
	endif
else
	//Atualiza o registro na tabela INT_CCUSTOLOG informando a inconsistencia ocorrida
	cQuery := "UPDATE INT_CCUSTOLOG "
	cQuery += " SET CCT_DATAGRAVA = "+cDtGrava+", CCT_HORAGRAVA = '"+Time()+"', CCT_OBSIMPORT = '"+cMsgLog+"'"
	cQuery += " WHERE CCT_ID = "+cIdReg
	if TcSqlExec(cQuery) < 0 //Verifica se ocorreu erro
		conout( STR0020 +" INT_CCUSTOLOG: "+Chr(10)+Chr(10)+alltrim(TcSqlError())) //"Ocorreu o seguinte erro ao tentar atualizar o registro na tabela"
		MsgStop(STR0020 +" INT_CCUSTOLOG: "+Chr(10)+Chr(10)+alltrim(TcSqlError())) //"Ocorreu o seguinte erro ao tentar atualizar o registro na tabela"
		lRet := .F.
	else
		TcSqlExec("COMMIT")
	endif
endif

Return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsMoedaC
Funcao responsavel pela Integracao de Centro de Custos entre os sistemas Protheus x RM Classis Net (RM). 
Faz a gravacao de LOG na tabela INT_CCUSTOLOG.

@param 	ExpL1 = .T.=Reprocessamento do registro; .F.=Proc. Normal
		ExpC1 = ID do Registro na tabela de Integracao
		ExpL2 = Gera registro na tabela INT_CCUSTOLOG (.T.=Sim)
		ExpC2 = Tipo Operacao: (I=Insert; U=Update D=Delete)
		ExpC3 = Empresa
		ExpC4 = Filial
		ExpC5 = Cod. Moeda
		ExpC6 = Simbolo anterior da Moeda
		ExpC7 = Simbolo atual da Moeda
		ExpC8 = Descricao da Moeda
		ExpN1 = Qtde. de casas Decimais

@author  Alberto Deviciente
@version P10
@since 	 24/06/09
@return  .T. = Executado com Sucesso / .F. = Ocorreu algum erro
/*/
//-------------------------------------------------------------------------------------
Function ClsMoedaC(lReproc, cIdReg, lGeraLog, cOperacao, cEmp, cFil, cMoeda, cSimbOld, cSimbNew, cDescricao, nDecimal)
Local nAmbTOP 		:= 0
Local nAmbCLASSIS 	:= 0
Local lTopOk  		:= .F.
Local lRet 			:= .F.
Local cUsuGrava 	:= "PROTHEUS"
Local cRotImport  	:= "S" //Para qual Rotina sera importado (S=RM Classis Net)
Local cRotGrava 	:= "CTB140" //Qual rotina esta fazendo a Gravacao
Local cQuery 		:= ""
Local cTipo 		:= "M" //Para referenciar que estah sendo gravado um tipo MOEDA e não um INDICE
Local cMsgLog 		:= ""
Local cStatusImport := ""

cSimbOld	:= rtrim(cSimbOld)
cSimbNew	:= rtrim(cSimbNew)
cDescricao 	:= rtrim(cDescricao)

cDescricao := Replace(cDescricao,"'","''")

//Verifica se alguma variavel esta vazia e atribui um espaco para nao gerar erro qdo. for Banco de dados Oracle
cSimbOld	:= iif(empty(cSimbOld), " ", cSimbOld)
cSimbNew	:= iif(empty(cSimbNew), " ", cSimbNew)
cDescricao 	:= iif(empty(cDescricao), " ", cDescricao)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca a conexao com a base do Sistema RM  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lTopOk := _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS,.T.)

if lTopOk
	lRet := .T.
	if cOperacao == "I" //Inclusao
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seta a conexao do TOP com a base do Sistema RM ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TCSetConn(nAmbCLASSIS)
		
		/* Antes de inserir verifica se ainda nao existe o registro */
		cQuery := "select count(SIMBOLO) QTD"
		cQuery += "  from GMOEDA "
		cQuery += " where SIMBOLO = '"+cSimbNew+"'"
		dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "_QRYMOE", .F., .F. ) 
		
		if _QRYMOE->QTD == 0 //Registro ainda nao existe, entao efetua a insercao 
			/* Efetua a Inclusao */
			cQuery := "insert into GMOEDA "
			cQuery += " (SIMBOLO, DESCRICAO, NUMCASASDECIMAIS, TIPO) "
			cQuery += " values ('"+cSimbNew+"', '"+cDescricao+"', "+alltrim(str(nDecimal))+", '"+cTipo+"')"
			if TcSqlExec(cQuery) < 0 //Verifica se ocorreu erro
				conout( STR0018+" GMOEDA "+"do sistema RM Classis Net: "+Chr(10)+Chr(10)+alltrim(TcSqlError())) //"Ocorreu o seguinte erro ao tentar incluir o registro na tabela" ### "do sistema RM Classis Net: "
				MsgStop(STR0018+" GMOEDA "+"do sistema RM Classis Net: "+Chr(10)+Chr(10)+alltrim(TcSqlError())) //"Ocorreu o seguinte erro ao tentar incluir o registro na tabela" ### "do sistema RM Classis Net: "
				lRet := .F.
				
				cMsgLog := alltrim(TcSqlError())
				cStatusImport := "3"
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Seta a conexao do TOP com a base da Protheus|
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				TCSetConn( nAmbTOP )
				
				if lReproc //Reprocessamento atraves do Monitor de Transacoes da Integracao
					//Apenas atualiza a mensagem de erro na tabela de integracao INT_MOEDALOG
					ClsMoedLog(cIdReg,cEmp,cFil,cMoeda,cSimbNew,cSimbOld,cDescricao,nDecimal,cTipo,cStatusImport,cMsgLog,cUsuGrava,cRotImport,cRotGrava,cOperacao)
				else
					if lGeraLog //Gera registro de LOG na tabela INT_MOEDALOG
						//Inclui o registro da tabela INT_MOEDALOG, informando a inconsistência existente
						ClsMoedLog("",cEmp,cFil,cMoeda,cSimbNew,cSimbOld,cDescricao,nDecimal,cTipo,cStatusImport,cMsgLog,cUsuGrava,cRotImport,cRotGrava,cOperacao)
					endif
				endif
			else
				TcSqlExec("COMMIT")
			endif
		endif
		_QRYMOE->( dbCloseArea() )
	elseif cOperacao == "U" //Alteracao
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seta a conexao do TOP com a base do Sistema RM ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TCSetConn(nAmbCLASSIS)
		
		if cSimbOld <> cSimbNew //Verifica se foi alterado o conteudo do campo SIMBOLO (campo chave da tabela GMOEDA )
			/* Antes de atualizar verifica se ja existe o registro com o mesmo simbolo cadastrado, pois o campo SIMBOLO eh chave da tabela GMOEDA */
			cQuery := "select count(SIMBOLO) QTD"
			cQuery += "  from GMOEDA "
			cQuery += " where SIMBOLO = '"+cSimbNew+"'"
			dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "_QRYMOE", .F., .F. ) 

			if _QRYMOE->QTD == 0 //Registro ainda nao existe, entao efetua a atualizacao
				/* Efetua a Alteracao */
				cQuery := "update GMOEDA set"
				cQuery += " SIMBOLO = '"+cSimbNew+"', DESCRICAO = '"+cDescricao+"', NUMCASASDECIMAIS = "+alltrim(str(nDecimal))+", TIPO = '"+cTipo+"'"
				cQuery += "  where SIMBOLO = '"+cSimbOld+"'"
				if TcSqlExec(cQuery) < 0 //Verifica se ocorreu erro
					conout( STR0020+" GMOEDA "+STR0019+Chr(10)+Chr(10)+alltrim(TcSqlError())) //"Ocorreu o seguinte erro ao tentar atualizar o registro na tabela" ### "do sistema RM Classis Net: "
					MsgStop(STR0020+" GMOEDA "+STR0019+Chr(10)+Chr(10)+alltrim(TcSqlError())) //"Ocorreu o seguinte erro ao tentar atualizar o registro na tabela" ### "do sistema RM Classis Net: "
					lRet := .F.
					
					cMsgLog := alltrim(TcSqlError())
					cStatusImport := "3"
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Seta a conexao do TOP com a base da Protheus|
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					TCSetConn( nAmbTOP )
					
					if lReproc //Reprocessamento atraves do Monitor de Transacoes da Integracao
						//Apenas atualiza a mensagem de erro na tabela de integracao INT_MOEDALOG
						ClsMoedLog(cIdReg,cEmp,cFil,cMoeda,cSimbNew,cSimbOld,cDescricao,nDecimal,cTipo,cStatusImport,cMsgLog,cUsuGrava,cRotImport,cRotGrava,cOperacao)
					else
						if lGeraLog //Gera registro de LOG na tabela INT_MOEDALOG
							//Inclui o registro da tabela INT_MOEDALOG, informando a inconsistência existente
							ClsMoedLog("",cEmp,cFil,cMoeda,cSimbNew,cSimbOld,cDescricao,nDecimal,cTipo,cStatusImport,cMsgLog,cUsuGrava,cRotImport,cRotGrava,cOperacao)
						endif
					endif
				else
					TcSqlExec("COMMIT")
				endif
				
			else //Registro ja existe. Entao efetua a exclusao do registro encontrado para nao gerar erro de chave duplicada e atualiza o outro registro
				/* Efetua a Exclusao */
				cQuery := "delete from GMOEDA"
				cQuery += " where SIMBOLO = '"+cSimbNew+"'"
				if TcSqlExec(cQuery) < 0 //Verifica se ocorreu erro
					conout( STR0021+" GMOEDA "+STR0019+Chr(10)+Chr(10)+alltrim(TcSqlError())) //"Ocorreu o seguinte erro ao tentar excluir o registro na tabela" ### "do sistema RM Classis Net: "
					MsgStop(STR0021+" GMOEDA "+STR0019+Chr(10)+Chr(10)+alltrim(TcSqlError())) //"Ocorreu o seguinte erro ao tentar excluir o registro na tabela" ### "do sistema RM Classis Net: "
					lRet := .F.
					
					cMsgLog := alltrim(TcSqlError())
					cStatusImport := "3"
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Seta a conexao do TOP com a base da Protheus|
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					TCSetConn( nAmbTOP )
					
					if lReproc //Reprocessamento atraves do Monitor de Transacoes da Integracao
						//Apenas atualiza a mensagem de erro na tabela de integracao INT_MOEDALOG
						ClsMoedLog(cIdReg,cEmp,cFil,cMoeda,cSimbNew,cSimbOld,cDescricao,nDecimal,cTipo,cStatusImport,cMsgLog,cUsuGrava,cRotImport,cRotGrava,cOperacao)
					else
						if lGeraLog //Gera registro de LOG na tabela INT_MOEDALOG
							//Inclui o registro da tabela INT_MOEDALOG, informando a inconsistência existente
							ClsMoedLog("",cEmp,cFil,cMoeda,cSimbNew,cSimbOld,cDescricao,nDecimal,cTipo,cStatusImport,cMsgLog,cUsuGrava,cRotImport,cRotGrava,cOperacao)
						endif
					endif
				else
					TcSqlExec("COMMIT")
				endif
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Seta a conexao do TOP com a base do Sistema RM ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				TCSetConn(nAmbCLASSIS)
				
				/* Efetua a Alteracao */
				cQuery := "update GMOEDA set"
				cQuery += " SIMBOLO = '"+cSimbNew+"', DESCRICAO = '"+cDescricao+"', NUMCASASDECIMAIS = "+alltrim(str(nDecimal))+", TIPO = '"+cTipo+"'"
				cQuery += "   where SIMBOLO = '"+cSimbOld+"'"
				
				if TcSqlExec(cQuery) < 0 //Verifica se ocorreu erro
					conout( STR0020+" GMOEDA "+STR0019+Chr(10)+Chr(10)+alltrim(TcSqlError())) //"Ocorreu o seguinte erro ao tentar atualizar o registro na tabela" ### "do sistema RM Classis Net: "
					MsgStop(STR0020+" GMOEDA "+STR0019+Chr(10)+Chr(10)+alltrim(TcSqlError())) //"Ocorreu o seguinte erro ao tentar atualizar o registro na tabela" ### "do sistema RM Classis Net: "
					lRet := .F.
					
					cMsgLog := alltrim(TcSqlError())
					cStatusImport := "3"
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Seta a conexao do TOP com a base da Protheus|
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					TCSetConn( nAmbTOP )
					
					if lReproc //Reprocessamento atraves do Monitor de Transacoes da Integracao
						//Apenas atualiza a mensagem de erro na tabela de integracao INT_MOEDALOG
						ClsMoedLog(cIdReg,cEmp,cFil,cMoeda,cSimbNew,cSimbOld,cDescricao,nDecimal,cTipo,cStatusImport,cMsgLog,cUsuGrava,cRotImport,cRotGrava,cOperacao)
					else
						if lGeraLog //Gera registro de LOG na tabela INT_MOEDALOG
							//Inclui o registro da tabela INT_MOEDALOG, informando a inconsistência existente
							ClsMoedLog("",cEmp,cFil,cMoeda,cSimbNew,cSimbOld,cDescricao,nDecimal,cTipo,cStatusImport,cMsgLog,cUsuGrava,cRotImport,cRotGrava,cOperacao)
						endif
					endif
				else
					TcSqlExec("COMMIT")
				endif
			endif
			_QRYMOE->( dbCloseArea() )
		else
			/* Efetua a Alteracao */
			cQuery := "update GMOEDA set"
			cQuery += " SIMBOLO = '"+cSimbNew+"', DESCRICAO = '"+cDescricao+"', NUMCASASDECIMAIS = "+alltrim(str(nDecimal))+", TIPO = '"+cTipo+"'"
			cQuery += "  where SIMBOLO = '"+cSimbOld+"'"
			if TcSqlExec(cQuery) < 0 //Verifica se ocorreu erro
				conout( STR0020+" GMOEDA "+STR0019+Chr(10)+Chr(10)+alltrim(TcSqlError())) //"Ocorreu o seguinte erro ao tentar atualizar o registro na tabela" ### "do sistema RM Classis Net: "
				MsgStop(STR0020+" GMOEDA "+STR0019+Chr(10)+Chr(10)+alltrim(TcSqlError())) //"Ocorreu o seguinte erro ao tentar atualizar o registro na tabela" ### "do sistema RM Classis Net: "
				lRet := .F.
				
				cMsgLog := alltrim(TcSqlError())
				cStatusImport := "3"
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Seta a conexao do TOP com a base da Protheus|
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				TCSetConn( nAmbTOP )
				
				if lReproc //Reprocessamento atraves do Monitor de Transacoes da Integracao
					//Apenas atualiza a mensagem de erro na tabela de integracao INT_MOEDALOG
					ClsMoedLog(cIdReg,cEmp,cFil,cMoeda,cSimbNew,cSimbOld,cDescricao,nDecimal,cTipo,cStatusImport,cMsgLog,cUsuGrava,cRotImport,cRotGrava,cOperacao)
				else
					if lGeraLog //Gera registro de LOG na tabela INT_MOEDALOG
						//Inclui o registro da tabela INT_MOEDALOG, informando a inconsistência existente
						ClsMoedLog("",cEmp,cFil,cMoeda,cSimbNew,cSimbOld,cDescricao,nDecimal,cTipo,cStatusImport,cMsgLog,cUsuGrava,cRotImport,cRotGrava,cOperacao)
					endif
				endif
			else
				TcSqlExec("COMMIT")
			endif

		endif
	elseif cOperacao == "D" //Exclusao
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Seta a conexao do TOP com a base do Sistema RM ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TCSetConn(nAmbCLASSIS)
		
		/* Efetua a Exclusao */
		cQuery := "delete from GMOEDA"
		cQuery += " where SIMBOLO = '"+cSimbNew+"'"
		if TcSqlExec(cQuery) < 0 //Verifica se ocorreu erro
			conout( STR0021+" GMOEDA "+STR0019+Chr(10)+Chr(10)+alltrim(TcSqlError())) //"Ocorreu o seguinte erro ao tentar excluir o registro na tabela" ### "do sistema RM Classis Net: "
			MsgStop(STR0021+" GMOEDA "+STR0019+Chr(10)+Chr(10)+alltrim(TcSqlError())) //"Ocorreu o seguinte erro ao tentar excluir o registro na tabela" ### "do sistema RM Classis Net: "
			lRet := .F.
			
			cMsgLog := alltrim(TcSqlError())
			cStatusImport := "3"
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Seta a conexao do TOP com a base da Protheus|
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TCSetConn( nAmbTOP )
			
			if lReproc //Reprocessamento atraves do Monitor de Transacoes da Integracao
				//Apenas atualiza a mensagem de erro na tabela de integracao INT_MOEDALOG
				ClsMoedLog(cIdReg,cEmp,cFil,cMoeda,cSimbNew,cSimbOld,cDescricao,nDecimal,cTipo,cStatusImport,cMsgLog,cUsuGrava,cRotImport,cRotGrava,cOperacao)
			else
				if lGeraLog //Gera registro de LOG na tabela INT_MOEDALOG
					//Inclui o registro da tabela INT_MOEDALOG, informando a inconsistência existente
					ClsMoedLog("",cEmp,cFil,cMoeda,cSimbNew,cSimbOld,cDescricao,nDecimal,cTipo,cStatusImport,cMsgLog,cUsuGrava,cRotImport,cRotGrava,cOperacao)
				endif
			endif
		else
			TcSqlExec("COMMIT")
		endif
	endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Seta a conexao do TOP com a base da Protheus|
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	TCSetConn( nAmbTOP )
	
	TCUNLINK(nAmbCLASSIS) //Finaliza a conexao do TOP com a base do Sistema RM
endif

Return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsMoedLog
Funcao responsavel pela Integracao de Moedas Contabeis entre os sistemas Protheus x RM Classis Net (RM).
Faz a gravacao de LOG na tabela INT_MOEDALOG.

@param 	ExpC1  = ID do Registro na tabela de Integracao
		ExpC2  = Empresa
		ExpC3  = Filial
		ExpC4  = Cod. Moeda
		ExpC5  = Simbolo atual da Moeda
		ExpC6  = Simbolo anterior da Moeda
		ExpC7  = Descricao da Moeda
		ExpN1  = Qtde. de casas Decimais
		ExpC8  = "M"=MOEDA; "I"=INDICE
		ExpC9  = Status Importacao (1=Pendente;2=Processado;3=Erro)
		ExpC10 = Mensagem da Insconsistencia ocorrida.
		ExpC11 = Usuario Responsavel pela gravacao.
		ExpC12 = Rotina destino da Importacao. Ex.: (S=Classis)
		ExpC13 = Rotina Responsavel pela gravacao.
		ExpC14 = Operacao Executada (I=Insert; U=Update; D=Delete)

@author  Alberto Deviciente
@version P10
@since 	 03/07/09
@return  .T. = Executado com Sucesso / .F. = Ocorreu algum erro
/*/
//-------------------------------------------------------------------------------------
Function ClsMoedLog(cIdReg,cEmp,cFil,cMoeda,cSimbNew,cSimbOld,cDescricao,nDecimal,cTipo,cStatusImport,cMsgLog,cUsuGrava,cRotImport,cRotGrava,cOperacao)
Local lRet 		:= .T.
Local lOracle	:= "ORACLE"$Upper(TCGetDB())
Local cDtGrava 	:= ""
Local cQuery 	:= ""

cMsgLog := Replace(cMsgLog,"'","''")
cMsgLog := SubStr(cMsgLog,1,250)

if lOracle //Se for Banco de Dados Oracle, trata o campo tipo DATA diferentemente
	cDtGrava := "to_date('"+dToS(dDataBase)+"','YYYYMMDD')"
else //SQL Server
	cDtGrava := "'"+dToS(dDataBase)+"'"
endif

if empty(cIdReg)
	//Insere registro na tabela INT_MOEDALOG informando a inconsistencia ocorrida
	cQuery := "insert into INT_MOEDALOG "
	cQuery += " (MOE_COLIGADA, MOE_FILIAL, MOE_MOEDA, MOE_SIMBOLO, MOE_SIMBOLOANTERIOR, MOE_DESCRICAO, MOE_DECIMAL, MOE_TIPO, MOE_DATAGRAVA, MOE_HORAGRAVA, MOE_STATUSIMPORT, MOE_OBSIMPORT, MOE_USUGRAVA, MOE_ROTIMPORT, MOE_ROTGRAVA, MOE_PROCIMPORT)"
	cQuery += " values ("+cEmp+", '"+cFil+"', '"+cMoeda+"', '"+cSimbNew+"', '"+cSimbOld+"', '"+cDescricao+"', "+alltrim(str(nDecimal))+", '"+cTipo+"', "+cDtGrava+", '"+Time()+"', '"+cStatusImport+"', '"+cMsgLog+"', '"+cUsuGrava+"', '"+cRotImport+"', '"+cRotGrava+"', '"+cOperacao+"')"
	if TcSqlExec(cQuery) < 0 //Verifica se ocorreu erro
		conout( STR0018+" INT_MOEDALOG: "+Chr(10)+Chr(10)+alltrim(TcSqlError())) //"Ocorreu o seguinte erro ao tentar incluir o registro na tabela"
		MsgStop(STR0018+" INT_MOEDALOG: "+Chr(10)+Chr(10)+alltrim(TcSqlError())) //"Ocorreu o seguinte erro ao tentar incluir o registro na tabela"
		lRet := .F.
	else
		TcSqlExec("COMMIT")
	endif
else
	//Atualiza o registro na tabela INT_MOEDALOG informando a inconsistencia ocorrida
	cQuery := "UPDATE INT_MOEDALOG "
	cQuery += " SET MOE_DATAGRAVA = "+cDtGrava+", MOE_HORAGRAVA = '"+Time()+"', MOE_OBSIMPORT = '"+cMsgLog+"'"
	cQuery += " WHERE MOE_ID = "+cIdReg
	if TcSqlExec(cQuery) < 0 //Verifica se ocorreu erro
		conout( STR0020+" INT_MOEDALOG: "+Chr(10)+Chr(10)+alltrim(TcSqlError())) //"Ocorreu o seguinte erro ao tentar atualizar o registro na tabela"
		MsgStop(STR0020+" INT_MOEDALOG: "+Chr(10)+Chr(10)+alltrim(TcSqlError())) //"Ocorreu o seguinte erro ao tentar atualizar o registro na tabela"
		lRet := .F.
	else
		TcSqlExec("COMMIT")
	endif
endif

Return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsF040_OK
Faz Validacao ao clicar no "OK" da tela de inclusao. So chama essa funcao se o 
parametro MV_RMCLASS estiver ativo. Atualiza os campos E1_NUM e E1_IDBOLET em memoria.
Busca o proximo numero sequencial do Numero do titulo e do IDBOLET.

@author  Alberto Deviciente
@version P10
@since 	 31/03/09
@return  .T. = Executado com Sucesso / .F. = Ocorreu algum erro
/*/
//-------------------------------------------------------------------------------------
Function ClsF040_OK()
Local lRet := .T.
Local nPos := 0
Local lParcZero := .T.

//Busca o codigo sequencial p/ o No. Titulo utilizando a tabela de controle do RM Classis Net para que nao seja gerado codigo duplicado entre os sistemas.
//Neste caso nao sera considerado o controle de numeracao para o titulo utilizando o SXE e SXF e sim a tabela GAUTOINC do RM Classis Net
if (val(M->E1_PARCELA) <> 0 .OR. M->E1_NUM == Replicate("0",TamSX3("E1_NUM")[1]))
	M->E1_NUM := F040GetNTi()
else
	for nPos:=1 to TamSX3("E1_PARCELA")[1]
		if SubStr(alltrim(M->E1_PARCELA),nPos,1) <> "0"
			lParcZero := .F.
		endif
	next nPos

	if lParcZero .and. M->E1_NUM == Replicate("0",TamSX3("E1_NUM")[1])
		MsgAlert(STR0001+M->E1_NUM+". "+STR0002) //"O número do título não pode ser "###"Informe um número."
		lRet := .F.
	endif
endif

if lRet
	//Busca o proximo numero do campo IDBOLET
	M->E1_IDBOLET := F040RelIdB()
endif

Return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsF040IdB
Esta funcao tem por objetivo buscar o codigo sequencial p/ o Id. Boleto utilizando 
a tabela de controle do RM Classis Net para que nao seja gerado codigo duplicado 
entre os sistemas. Neste caso nao sera considerado o controle de numeracao para o titulo 
utilizando o SXE e SXF e sim a tabela do CLASSIS.NET

@author  Cesar A. Bianchi
@version P10
@since 	 06/03/09
@return  nIdBolet - Proximo codigo de IDBOLET disponivel para uso
/*/
//-------------------------------------------------------------------------------------
Function ClsF040IdB()
Local lOk   		:= .T.
Local nIdBolet 		:= 0
Local cIdBolet  	:= Space(TamSX3("E1_IDBOLET")[1])
Local cAlias 		:= GetNextAlias()
Local cQuery 		:= ""
Local aArea 		:= getArea()
Local nAmbTOP		:= 0
Local nAmbCLASSIS 	:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta as conexoes com as bases de dados Protheus e CorporeRm via TopConnect³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lLinkOk := _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)

if lLinkOk
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Alterna o TOP para o ambiente do RM Classis Net (RM Sistemas) ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
	TCSetConn( nAmbCLASSIS )
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se existe no banco de dados a tabela GAUTOINC. ³
	//³Se Existir, coleta o valor atual e soma 1 no final.     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if TCCanOpen("GAUTOINC")
		cQuery := "SELECT VALAUTOINC "
		cQuery += "  FROM GAUTOINC "
		cQuery += " WHERE CODCOLIGADA = " + substr(SM0->M0_CODIGO,2,1)		
		cQuery += "   AND CODSISTEMA = 'F'"
		cQuery += "   AND CODAUTOINC = 'IDBOLETO'"
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias, .F., .T.)
		nIdBolet := (cAlias)->VALAUTOINC+1
		cIdBolet := StrZero(nIdBolet,TamSX3("E1_IDBOLET")[1])
		(cAlias)->(dbCloseArea())		

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Alterna o TOP para o ambiente padrao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TCSetConn(nAmbTOP)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se ja existe titulos na SE1 com o IdBoleto retornado, sem considerar FILIAL³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
		cQuery := "SELECT COUNT(*) AS QTD "
		cQuery += "  FROM " + RetSQLName("SE1")
		cQuery += "  WHERE E1_IDBOLET = '" +cIdBolet+ "'"
		cQuery += " 	AND D_E_L_E_T_ = ' ' "
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias, .F., .T.)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se ja existe, entao coleta qual o maior IdBoleto da SE1 para atualizar a GAUTOINC³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
		if (cAlias)->QTD > 0				
			cQuery := "SELECT MAX(E1_IDBOLET) AS MAXNUM "
			cQuery += "  FROM " + RetSQLName("SE1")
			cQuery += " WHERE D_E_L_E_T_ = ' ' "
			cQuery := ChangeQuery(cQuery)
			iif(Select(cAlias)>0,(cAlias)->( dbCloseArea()),Nil)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias, .F., .T.)
			nIdBolet := (cAlias)->MAXNUM + 1
			cIdBolet := StrZero(nIdBolet,TamSX3("E1_IDBOLET")[1])
		endif
		iif(Select(cAlias)>0,(cAlias)->( dbCloseArea()),Nil)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Alterna o TOP para o ambiente do RM Classis Net (RM Sistemas)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TCSetConn( nAmbCLASSIS )
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se o registro realmente existe (controle erro de count = 0)³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
		cQuery := "SELECT COUNT(VALAUTOINC) AS QTD FROM GAUTOINC"
		cQuery += " WHERE CODCOLIGADA = " + substr(SM0->M0_CODIGO,2,1)		
		cQuery += " 	AND CODSISTEMA = 'F' "  
		cQuery += " 	AND CODAUTOINC = 'IDBOLETO' "
		cQuery := ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias, .F., .T.)

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se ja existir o registro somente atualiza, senao insere o registro³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ			
		if (cAlias)->QTD > 0
			cQuery := "UPDATE GAUTOINC SET VALAUTOINC = "+ allTrim(Str(nIdBolet))
			cQuery += " WHERE CODCOLIGADA = " + substr(SM0->M0_CODIGO,2,1) 			
			cQuery += "   AND CODSISTEMA = 'F'"
			cQuery += "   AND CODAUTOINC = 'IDBOLETO'"
		else
			cQuery := "INSERT INTO GAUTOINC "
			cQuery += " (CODCOLIGADA, CODSISTEMA, CODAUTOINC, VALAUTOINC)			
			cQuery += " VALUES( "+substr(SM0->M0_CODIGO,2,1)+", 'F', 'IDBOLETO', "+AllTrim(Str(nIdBolet))+")"
		endif
		iif(Select(cAlias)>0,(cAlias)->( dbCloseArea()),Nil)			
		TcSqlExec(cQuery)
		TcSqlExec("COMMIT")
	
	else
		MsgSTop(STR0003+Chr(13)+Chr(10)+Chr(13)+Chr(10)+STR0004) //"Não foi possível gerar o IdBoleto."###"Não foi encontrada a tabela [GAUTOINC] na base de dados do RM Classis Net."
		lOk := .F.
	endif	
endif

if lLinkOk
	TCUNLINK(nAmbCLASSIS) //Finaliza a conexao com o ambiente RM Clasis Net (Base do sistema RM Classis Net)
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Alterna o TOP para o ambiente padrao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TCSetConn(nAmbTOP)

RestArea(aArea)
Return nIdBolet 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsF060IdB
Atualiza a SE1 com o IDBOLETO passado como parametro.

@param 	cPrefixo - Prefixo do titulo a ser atualizado.
		cNum - Numero do titulo a ser atualizado.
		cParcela - Parcela do titulo a ser atualizado.
		cTipo - Tipo do titulo a ser atualizado.
		cIdLan - IdLan a ser gravado no titulo procurado.

@author  Cesar A. Bianchi
@version P10
@since 	 06/03/09
@return  .T. = Executado com Sucesso / .F. = Ocorreu algum erro
/*/
//-------------------------------------------------------------------------------------
Function ClsF060IdB(cPrefixo,cNum,cParcela,cTipo,cIdLan)
Local lRet 		:= .F.
Local aArea		:= getArea()
Local nAmbClassis	:= 0
Local nAmbTop		:= 0
Local nNewIdBol	:= 0
Local cIDConvenio	:= ""
Local cQuery 		:= ""
Local cCodCXA		:= ""
local cRMver		:= ClsVerBsRM()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Pega um novo codigo de IdBoleto³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nNewIdBol := ClsF040IdB(.F.)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Grava o novo IdBoleto³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if nNewIdBol > 0
	
	//cria uma novo registro na fboleto para o titulo
	if cRMver > "11.82.01"
		//Insere o registro na tabela FBOLETO()
		
		lOk := _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)
		
		if lOk
			TCSetConn(nAmbTOP)
			
			cCodCXA := ClsSa6par(SE1->E1_PORTADO,SE1->E1_AGEDEP,SE1->E1_CONTA)[3]
			
			TCSetConn(nAmbCLASSIS)
			
			//Busca o Numero correto da Conta no Classis
			cQuery := "SELECT CONVENIO,IDCONVENIO FROM FCONVENIO"
			cQuery += " WHERE CODCOLIGADA = " + FWCodEmp()
			cQuery += " 	AND CODCXA = '" + cCodCXA + "'"
			cQuery += "   AND FDEFAULT = 1"
			cQuery := ChangeQuery(cQuery)
			iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQ", .F., .T.)
			cIDConvenio := TCQ-> IDCONVENIO
			
			cQuery := " INSERT INTO FBOLETO "
			cQuery += " (CODCOLIGADA,IDBOLETO,IDCONVENIO,TIPO,CODCOLSACADO,SACADO,VENCIMENTO) "
			cQuery += " VALUES (" + FWCodEmp() + "," + alltrim(str(nNewIdBol)) + "," +alltrim(str(cIDCONVENIO)) + ", 2" 
			cQuery += "," + alltrim(str(val(FWCodEmp()))) + ",'" + SE1->E1_CLIENTE + "'," + ClsQryDat(SE1->E1_VENCREA,.F.) + ")"
			iif(TcSqlExec(cQuery)<0,Conout(TcSqlError()),TcSqlExec("COMMIT"))
		
			//Insere o registro na tabela FLANBOLETO()
			cQuery := " INSERT INTO FLANBOLETO "
			cQuery += " (CODCOLIGADA,IDBOLETO ,IDLAN) "
			cQuery += " VALUES (" + FWCodEmp() + "," + alltrim(str(nNewIdBol))+ "," + alltrim(str(cIdLan)) + ")"
			iif(TcSqlExec(cQuery)<0,Conout(TcSqlError()),TcSqlExec("COMMIT"))
			
			TCSetConn(nAmbTOP)
		endif
	EndIf

	RecLock('SE1',.F.)
	SE1->E1_IDBOLET := nNewIdBol
	SE1->(msUnlock())
	lRet := .T.
endif

RestArea(aArea)
Return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsF280InT
Inclui o titulo na SE1. Solucao alternativa ao ExecAuto pois em alguns casos este 
apresenta incompatibilidade com a integracao Protheus x Classis

@param 	aTitulo - Array com o campo,dado a ser gravado na SE1 (Semelhante ao array de dados do ExecAuto)
@author  Cesar A. Bianchi
@version P10
@since 	 08/05/09
@return  .T. = Executado com Sucesso / .F. = Ocorreu algum erro
/*/
//-------------------------------------------------------------------------------------
Function ClsF280InT(aTitulo)
Local nX 	 :=  0
Local lErro	 := .T.
Default aTitulo := {}

if len(aTitulo) > 0  
	RecLock('SE1',.T.)
	For nX := 1 to len(aTitulo)
		SE1->( FieldPut( FieldPos(alltrim(aTitulo[nX,1])),aTitulo[nX,2]))
		lErro := .F.
	Next nX
	SE1->(msUnLock())
endif	

Return lErro 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsF280Inc
Replica a inclusao de um titulo realizada pelo "Faturas a Receber" para as tabelas do CorporeRm

@param 	nSE1REC - Recno da SE1 do titulo a ser replicado para o CorpoeRM
@author  Cesar A. Bianchi
@version P10
@since 	 07/05/09
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Function ClsF280Inc(nSE1REC)
Local aAreaSE1 	:= SE1->(getArea())
Local aArea		:= getArea()
Default nSE1REC := 0
             
if GetNewPar("MV_RMCLASS",.F.) .and. nSE1REC > 0
	ClsTitInc(nSE1REC,'0','FIN280')
endif

RestArea(aAreaSE1)
RestArea(aArea)
Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsParBols
Coleta os parametros do curso de acordo de com um lancamento do RmClassis pertencente a este curso

@param 	cCodEMP - Codigo da empresa
		cCodFil - Codigo de Filial
		nTipCur - Tipo de Curso pesquisado

@author  Cesar A. Bianchi
@version P10
@since 	 15/07/09
@return  aRet - Array com os parametros 
/*/
//-------------------------------------------------------------------------------------
Function ClsParBols(cCodEmp,cCodFil,nTipCur)
Local aRet 			:= {.F.,.F.,'',''}
Local nAmbClassis 	:= 0
Local nAmbTop		:= 0
Default cCodEmp		:= alltrim(str(val(SM0->M0_CODIGO)))
Default cCodFil		:= alltrim(str(val(SM0->M0_CODFIL)))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca a conexao com a base do Corpore³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)
	
	//Seta a conexao do TOP com a base do Corpore
	TCSetConn(nAmbCLASSIS)
	
	//Consulta se permite agrupar titulos de diferentes matrizes aplicadas
	cQuery := " SELECT TEXTO FROM SPARAM 
	cQuery += " WHERE CODCOLIGADA = " + cCodEmp 
	cQuery += " 	AND CODTIPOCURSO = " + alltrim(str(nTipCur))
	cQuery += " 	AND CODFILIAL = " + cCodFil
	cQuery += " 	AND ID = 'ACORDOCONTRATOSDIF' "
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'TCQ', .F., .T.)
	aRet[1] := alltrim(TCQ->TEXTO) == 'S'
	
	//Consulta se permite agrupar titulos de servicos com tratamento diferente de inadimplencia
	cQuery := " SELECT TEXTO FROM SPARAM 
	cQuery += " WHERE CODCOLIGADA = " + cCodEmp 
	cQuery += " 	AND CODTIPOCURSO = " + alltrim(str(nTipCur))
	cQuery += " 	AND CODFILIAL = " + cCodFil
	cQuery += " 	AND ID = 'ACORDOSERVICOINADDIF' "
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'TCQ', .F., .T.)
	aRet[2] := alltrim(TCQ->TEXTO) == 'S'
	
	//Fecha a conexao com o ambiente classis
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	TCSetConn(nAmbTop)
	TCUnLink(nAmbClassis)	
endif
	
Return aRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsRenegOk
Realiza as validacoes da negociacao de titulos nativos do RM ClassisNet de modo a verificar
se o titulo passado como parametro pode ser negociado.

@param 	nRecnoSE1 - Recno do registro referente ao titulo a ser pesquisado
		lRet - (REFERENCIA) - .T. para titulo passivel de negociacao 
							  .F. para titulo impedido de negociacao

@author  Cesar A. Bianchi
@version P10
@since 	 15/07/09
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Function ClsRenegOk(nRecSE1,lRet)
Local aAreaSE1		:= SE1->(getArea())
Local aArea			:= getArea()
Local cCodEmp		:= alltrim(str(val(SM0->M0_CODIGO)))
Local cCodFil		:= alltrim(str(val(SM0->M0_CODFIL)))
Local aParTit		:= {}
Local aParamRM		:= {}
Local lMatAplDif	:= .F.
Local lAgrDifIna	:= .F.
Local nI			:= 1
Local aLanca		:= {}
Local cNumRa		:= ""
Local nAmbClassis 	:= 0
Local nAmbTop		:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Adiciona todos os titulos marcados num Array, coletando dados adicionais da INT_TITULO³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRet := .T.
dbSelectArea('TRB')
TRB->(dbGoTop())
While TRB->(!Eof())
	If TRB->MARCA == cMarca
		If SE1->(MsSeek(TRB->CHAVE))			
			aParTit := ClsIdPerio(SE1->E1_IDLAN)
		  //aAdd(aLanca,{/*FILIAL*/,     /*PREFIXO*/    ,/*NUMERO*/  ,/*PARCELA*/    ,/*TIPO*/    ,/*IDLAN*/     ,/*IDHABILIFILIAL*/,/*TIPOCUR*/,/*SERVICO*/,/*RECNOE1*/})
			aAdd(aLanca,{SE1->E1_FILIAL,SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_IDLAN,aParTit[1],aParTit[3],aParTit[4],SE1->(Recno())})
			cNumRa := SE1->E1_NUMRA
		Endif
	Endif
	TRB->(dbSkip())
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca a conexao com a base do Corpore³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If len(aLanca) >= 1
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³1ñ Valida se todos os titulos marcados pertecem ao mesmo "TipoDeCurso"³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI := 2 to len(aLanca)
		If aLanca[1,8] != aLanca[nI,8]
			Aviso(STR0022,  STR0023 +; 				//"Os titulos selecionados são nativos do RM Classis Net e pertencem a diferentes 'Tipos de Curso'. "
							STR0024 ,{STR0025}) 	//"Somente lançamentos de mesmo Tipo de Curso podem ser liquidados. "									
			lRet := .F.
			Return		
		endif
	Next nI

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ 2ñ Valida se permite agrupar titulos de diferentes matrizes aplicadas³
	//³    Se nao permite, entao analisa todos os titulos que foram marcados.³
	//³    Verificando se pertencem todos a mesma Matriz Aplicada.			 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
    //Consulta os parametos do RM Classis Net
    aParamRM 	:= ClsParBols(cCodEmp,cCodFil,aParTit[3])
	lMatAplDif	:= aParamRM[1]
	lAgrDifIna	:= aParamRM[2]
	   
	if !lMatAplDif
		//Verifica se possuem a mesma Matriz Aplicada.
		For nI := 1 to len(aLanca)
			if aLanca[1,7] != aLanca[nI,7]
				Aviso(STR0022,STR0026   +; 	//"Os titulos selecionados para negociacao são nativos do RM Classis Net e pertencem a diferentes 'Matrizes Aplicadas.' "
								STR0027 +; //"A parametrização do ClassisNet não permite que laçamentos de diferentes matrizes aplicas sejam negociados. " 
								STR0028 ,{STR0025})
				lRet := .F.
				Return		
			endif
			cMatApl := alltrim(str(aLanca[1,7]))
		Next nI
	else
		//Se permite, entao a matriz aplicada do novo contrato sera vazio
		cMatApl := ' NULL '
	endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³3ñ Coleta qual sera o codigo de servico utilizado no novo contrato³
	//³a ser gerado, de acordo com o parametro MV_FINSERC                ³
	//³																	 ³
	//³OBS: A Integracao NAO esta trabalhando o padrao do ClassisNet, ana³
	//³   lisando os parametros "Permite agrupar lancamentos de servicos ³
	//³   com tratamento diferente de inadimplencia". 					 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    nCodSer := GetNewPar("MV_FINSERC",aLanca[1,9])
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³4ñ Valida se o codigo de MV_FINSERC existe na SSERVICO³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)	
		//Seta a conexao do TOP com a base do Corpore
		TCSetConn(nAmbCLASSIS)
		
		cQuery := "SELECT COUNT(*) TOTAL FROM SSERVICO WHERE CODCOLIGADA = " +  cCodEmp + " AND CODSERVICO = " + iif(ValType(nCodSer) == "N",alltrim(str(nCodSer)),nCodSer)
		iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'TCQ', .F., .T.)
		if TCQ->TOTAL == 0
			Aviso(STR0022,STR0029,{STR0025}) //"O código de serviço para renegociação presente no parametro MV_FINSERC não existe no cadastro de serviços do RM Classis Net."
			lRet := .F.
		endif
		//Fecha a conexao com o ambiente classis
		iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
		TCSetConn(nAmbTop)
		TCUnLink(nAmbClassis)			
	endif
    
else
	lRet := .F.
	Aviso(STR0030,STR0031 + STR0032,{STR0033}) //"Não foi possível realizar as consultas necessárias na base de dados do CorporeRM. "
endif	

RestArea(aAreaSE1)
RestArea(aArea)
Return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsVTitNeg
Verifica se todos os itens marcados pertencem ao mesmo RA ou se todos estao com o E1_NUMRA em branco

@param 	cMarca - (Mark utilizado na MsSelect

@author  Cesar A. Bianchi
@version P10
@since 	 14/05/09
@return  lRet  - .T. - todos os titulos pertencem a mesmo RA
				 .F. - Titulos marcados pertencem a RA's diferentes.
/*/
//-------------------------------------------------------------------------------------
Function ClsVTitNeg(cMarca)
Local aAreaTRB  := TRB->(getArea())
Local aAreaSE1 	:= SE1->(getArea())
Local aArea 	:= getArea()
Local lRet 		:= .T.
Local cRa		:= ""
Local cPeriodo	:= ""

dbSelectArea("TRB")
dbSelectArea("SE1")

//Pega o RA da posicao marcada
SE1->(dbSetOrder(1))
if SE1->(MsSeek(TRB->CHAVE))
	cRa := alltrim(SE1->E1_NUMRA)
endif

//Pega o periodo da posicao marcada
if !Empty(SE1->E1_NUMRA)
	cPeriodo := ClsIdPerio(SE1->E1_IDLAN)[2]
endif

//Verifica se todos os RA's e Periodos são iguais ao marcado
TRB->(dbGoTop())
While TRB->(!Eof())
	if TRB->MARCA == cMarca
		if SE1->(MsSeek(TRB->CHAVE))
			if alltrim(SE1->E1_NUMRA) != cRa
				//Ra's diferentes
				Aviso(STR0034,STR0035,{STR0025}) //"É permitido renegociar apenas títulos que pertençam a um mesmo número de RA"
				lRet := .F.
				exit			
			elseif empty(SE1->E1_NUMRA)
				lRet := .T.
				exit			
			elseif cPeriodo != ClsIdPerio(SE1->E1_IDLAN)[2] .and. !Empty(SE1->E1_NUMRA)
				//Mesmo Ra e periodo letivo diferente - esta validacao desconsidera E1_RA em branco (validou acima)
				Aviso(STR0034,STR0036,{STR0025}) //"É permitido renegociar apenas títulos que pertençam a um mesmo Período Letivo"
				lRet := .F.
				exit			
			endif
		endif		
	endif
	TRB->(dbSkip())
EndDo

//Restaura AreasAbertas
RestArea(aAreaTRB)
RestArea(aAreaSE1)
RestArea(aArea)
Return lRet   

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} PxCConstr
Habilita ou Desabilita as CONSTRAINS de uma ou mais tabelas passadas atraves do parametro aTables.

@param 	lEnable: .T. - Ativa a Constraint. / .F. - Desativa a Constraint.
		aTables: Array com o nome das tabelas a habili/desabilitar (unidimensional)

@author  Cesar A. Bianchi
@version P10
@since 	 17/02/09
@return  lRet - .T. - Funcao executada com sucesso.
				.F. - Funcao encontrou falhas durante o processamento.
/*/
//-------------------------------------------------------------------------------------
Function PxCConstr(lEnable,aTables,nAmbCLASSIS,nAmbTop)
Local nI		:= 0 
Local lRet		:= .F.
Local cQuery 	:= ""
Local lOracle	:= "ORACLE" $ Upper(TCGetDB())
Default aTables := {}
Default lEnable := .T.


For nI := 1 to len(aTables)
	if TcCanOpen(aTables[nI])
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se a operacao eh de ativacao ou desativacao da constraint³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		if lEnable
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Habilita as contraints³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			if lOracle
				cQuery := "ALTER TABLE " + aTables[nI] + " ENABLE ALL CONSTRAINT "
			else
			    cQuery := "ALTER TABLE " + aTables[nI] + " CHECK CONSTRAINT ALL "
			endif
		else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Desabilita as contraints³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			if lOracle
			    cQuery := "ALTER TABLE " + aTables[nI] + " DISABLE ALL CONSTRAINT "
			else
				cQuery := "ALTER TABLE " + aTables[nI] + " NOCHECK CONSTRAINT ALL "
			endif				
		endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Ativa a conexao do top com o banco Corpore³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		TCSetConn(nAmbCLASSIS)	
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Executa no banco³
	 	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if !Empty(cQuery) .and. TcCanOpen(aTables[nI])
			TcSqlExec(cQuery)
			lRet := .T.
		else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Em caso de erro aborta a operacao para controle do lRet³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Return .F.
		endif
	endif
Next nI

Return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsRaTit
Busca os RA's dos titulos baixados em uma operacao do caixa-tesouraria, passado como parametro.
Faz a busca em recursividade, pois pode haver uma baixa de titulo de cheque com um novo cheque, 
por n vezes, atraves do caixa-tesouraria (FINA220)

@param 	cCodLot - Lote do Caixa-Tesouraria a ser pesquisado.
		nOper - Nro Operacao do Caixa-Tesouraria a ser pesquisado.
		nTipoRet - Tipo de retorno desejado: 
			'1' - Apenas RA's.
			'2' - RA's + Informacoes do titulo

@author  Cesar A. Bianchi
@version P10
@since 	 17/02/09
@return  aRet - Array com os RA's da operacao
/*/
//-------------------------------------------------------------------------------------

Function ClsRaTit(cCodLote,nOper,nTipoRet)
Local aRet 			:= {}
Local aArea 		:= GetArea()
Local nI			:= 0
Local cQuery		:= ""
Local lContinue 	:= .T.
Local aDet			:= {}
Local cPrTpNat		:= ""
Local cAux			:= ""
Local cPref 		:= ""
Local cTipo 		:= ""
Local cNatureza 	:= ""
Default cCodLote 	:= ""
Default nOper 		:= 0	
Default nTipoRet  	:= 1	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Coleta o Prefixo, Tipo e Natureza dos titulos de cheque ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cPrTpNat := getNewPar("MV_CHEPRE",'CH |CH |MENSALIDAD')
For nI := 1 to len(cPrTpNat)
	if substr(cPrTpNat,nI,1) != "|" .and. nI < len(cPrTpNat)
		cAux += substr(cPrTpNat,nI,1)	
	elseif nI == len(cPrTpNat)
		cAux += substr(cPrTpNat,nI,1)
		aAdd(aDet,cAux)
		cAux := ""		
	else
		aAdd(aDet,cAux)
		cAux := ""
	endif
Next nI	
cPref := alltrim(aDet[1])
cTipo := alltrim(aDet[2]) 
cNatureza := alltrim(aDet[3])

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca pelos RA's envolvidos na operacao inicial³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While lContinue
	cQuery := " SELECT SE1.E1_PREFIXO PREFIXO, SE1.E1_NUM NUM, SE1.E1_PARCELA PARCELA, SE1.E1_TIPO TIPO, "
	cQuery += " SE1.E1_NUMRA NUMRA, SE1.E1_IDLAN IDLAN, SE1.E1_LTCXA CODLOTE, SE1.E1_NOPER NOPER "
	cQuery += " FROM " + RetSqlName('SE1') + " SE1 "
	cQuery += " WHERE SE1.E1_FILIAL = '" + xFilial('SE1') + "'"
	cQuery += " 	AND SE1.E1_LTCXA = '" + cCodLote + "'"
	cQuery += " 	AND SE1.E1_NOPER = " + alltrim(str(nOper)) 
	cQuery += " 	AND SE1.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	Iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'TCQ', .F., .T.)
	
	If !TCQ->(Eof())
		//Verifica se eh um titulo de cheque
		If alltrim(TCQ->PREFIXO) == cPref .and. alltrim(TCQ->TIPO) == cTipo		
		
			//Se for do tipo cheque, entao busca na SEF qual lote + nro operacao originou-o e continua a busca
			cQuery := " SELECT SEF.EF_LTCXA CODLOTE, SEF.EF_NOPER NOPER FROM " + RetSqlName('SEF') + " SEF "
			cQuery += " WHERE SEF.EF_FILIAL = '" + xFilial('SEF') + "'"
			cQuery += " 	AND SEF.EF_PREFIXO = '" + TCQ->PREFIXO + "'"
			cQuery += " 	AND SEF.EF_TITULO = '" + TCQ->NUM + "'"
			cQuery += " 	AND SEF.EF_PARCELA = '" + TCQ->PARCELA + "'"
			cQuery += " 	AND SEF.EF_TIPO = '" + TCQ->TIPO + "'"
			cQuery += " 	AND SEF.D_E_L_E_T_ = ' ' "
			cQuery := ChangeQuery(cQuery)
			Iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
			dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),'QRY', .F., .T.)
			cCodLote := QRY->CODLOTE
			nOper :=  QRY->NOPER
			QRY->(dbCloseArea())		
		    lContinue := .T.
		
		//Se nao eh titulo de cheque, entao verifica se existe numero de RA
		ElseIf !Empty(TCQ->NUMRA)

		    //Coleta todos os RA's dos titulos selecionados
		    While TCQ->(!Eof())
				if nTipoRet == 1
				    if aScan(aRet,TCQ->NUMRA) <= 0
				     	aAdd(aRet,TCQ->NUMRA)
				    endif	
				else
					If Ascan(aRet, { |X| X[1] == TCQ->NUMRA}) <= 0
						aAdd(aRet,{TCQ->NUMRA,TCQ->PREFIXO,TCQ->NUM,TCQ->PARCELA,TCQ->TIPO,TCQ->IDLAN})
					Endif
				endif				
				TCQ->(dbSkip())
		    EndDo
		    lContinue := .F.
		
		//Se nao eh titulo de cheque e nem possui RA, entao eh um titulo que nao foi gerado pelo caixa-tesouraria e nao pertence a integracao.
		Else
			MsgStop(STR0039) //"Nao foram encontrados alunos para realizar o registro de ocorrencias a partir da devolucao deste cheque."
			lContinue := .F.
		endif
	else
		lContinue := .F.	
	endif
	TCQ->(dbCloseArea())
EndDo

RestArea(aArea)
Return aRet 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsProcOco
Dispara o processamento do Registro de Ocorrencias Financeiras, replicando as mesmas para 
o CorporeRM, exibindo a mensagem do tipo "Processando"

@param 	aAlunos - Array com os RAs a serem inseridas ocorrencias
			Layout
				aAlunos[x,1] - Numero do RA
				aAlunos[x,2] - Prefixo do Titulo - E1_PREFIXO
				aAlunos[x,3] - Numero do Titulo  - E1_NUM
				aAlunos[x,4] - Parcela do Titulo - E1_PARCELA
				aAlunos[x,5] - Tipo do Titulo    - E1_TIPO
				aAlunos[x,6] - IdLan (RM)        - E1_IDLAN
		
		cObs - Observacao a ser inserida na ocorrencia
		cIdOcorPr - Id da Ocorrencia no protheus      
		
@author  Cesar A. Bianchi
@version P10
@since 	 13/07/10
@return  lRet - .T. para operacao com sucesso.
/*/
//-------------------------------------------------------------------------------------
Function ClsProcOco(aAlunos,cObs,cIdOcorPr)
Local lRet := .F.

MsgRun(STR0005,STR0006,{|| lRet := ClsRegOcor(aAlunos,cObs,cIdOcorPr) })  //"Replicando dados da integração Protheus x Corpore"

Return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsRegOcor
Registra uma ocorrencia de pendencia financeira na base de dados do CorporeRM e 
cadastra sua amarracao na tabela intermediaria INT_IDOCORRENCIA.
OBS: A tabela INT_IDOCORRENCIA so existe para os clientes que utilizam a melhoria de caixa-tesouraria U_UPDF030


@param 	aAlunos - Array com os RAs a serem inseridas ocorrencias
			Layout
				aAlunos[x,1] - Numero do RA
				aAlunos[x,2] - Prefixo do Titulo - E1_PREFIXO
				aAlunos[x,3] - Numero do Titulo  - E1_NUM
				aAlunos[x,4] - Parcela do Titulo - E1_PARCELA
				aAlunos[x,5] - Tipo do Titulo    - E1_TIPO
				aAlunos[x,6] - IdLan (RM)        - E1_IDLAN
		
		cObs - Observacao a ser inserida na ocorrencia
		cIdOcorPr - Id da Ocorrencia no protheus      
		
@author  Cesar A. Bianchi
@version P10
@since 	 13/07/10
@return  lRet - .T. para operacao com sucesso.
/*/
//-------------------------------------------------------------------------------------
Function ClsRegOcor(aAlunos,cObs,cIdOcorPr)
Local aArea 	:= getArea()
Local cIdPerlet := ""
Local cIdOcorRm := ""
Local nSeqOcrPr := 0
Local nI		:= 0
Local cGrpOco	:= GetNewPar("MV_FINGRPO","")
Local cTpOco	:= GetNewPar("MV_FINTPOC","")
Local lRet		:= .T.
Local cQuery 	:= ""
Local aDados	:= {}
Local cMsg		:= ""
Local nAmbTop 		:= 0
Local nAmbClassis 	:= 0
Local aAreaPE	:= {}
Local cPulaLin	:= Chr(13) + Chr(10)
Default cObs 	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se possui o Grupo e Tipo de Ocorrencia do CorporeRM³
//³registrado nos paramtros MV do Protheus e se ambos existem  ³
//³na base do CorporeRM										   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
CursorWait()
If !Empty(cGrpOco) .and. !Empty(cTpOco) .and. ClsOcorOk(cGrpOco,cTpOco)
    	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Registra uma ocorrencia para cada RA presente no array³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI := 1 to len(aAlunos)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Busca qual o IDPerlet do titulo devido³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cIdPerlet := alltrim(str( ClsIdPerio(aAlunos[nI,6])[2]  ))
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Monta a mensagem de observacao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Select('SEF') > 0
			cMsg := STR0040 + DTOC(SEF->EF_DTALIN1) + cPulaLin   		//"Ocorrencia de cheque devolvido em: " 
			cMsg += STR0041 + alltrim(SEF->EF_BANCO) + cPulaLin 		// "Banco: " 
			cMsg += STR0042 + alltrim(SEF->EF_AGENCIA) + cPulaLin 		//"Agencia: "
			cMsg += STR0043 + alltrim(SEF->EF_CONTA) + cPulaLin		//"Conta: "
			cMsg += STR0044 + alltrim(SEF->EF_NUM) + cPulaLin			//"Número: "
			cMsg += STR0045 + alltrim(Transform(SEF->EF_VALOR,"@E 999,999,999.99")) + cPulaLin //"Valor: R$ "
			If !Empty(cObs)
				cMsg += chr(13) + chr(10)
				cMsg += STR0046 + chr(13) + chr(10) //"Informações adicionais: "
				cMsg += alltrim(cObs) 
			Endif
		Endif
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Busca qual o proximo ID de ocorrencia por aluno disponivel ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)
			//Seta a conexao do TOP com a base do Corpore
			TCSetConn(nAmbClassis)
	        
	        cQuery := "SELECT MAX(IDOCORALUNO)+1 IDOCOCORP FROM SOCORRENCIAALUNO "
	        cQuery += " WHERE CODCOLIGADA = " + alltrim(str(val(SM0->M0_CODIGO)))
	        //cQuery += " 	AND RA = '" + aAlunos[nI,1] + "'"
           	cQuery := ChangeQuery(cQuery)
			iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
			dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),'TCQ', .F., .T.)	
			cIdOcorRm := alltrim(str(TCQ->IDOCOCORP))
			TCQ->(dbCloseArea())		
						
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Insere a ocorrencia na SOCORRENCIAALUNO³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aDados := {}
			aAdd(aDados,{"CODCOLIGADA"			, alltrim(str(val(SM0->M0_CODIGO)))	})
			aAdd(aDados,{"IDOCORALUNO"			, alltrim(cIdOcorRm)					}) 
			aAdd(aDados,{"RA"					, "'" + alltrim(aAlunos[nI,1]) + "'"	})
			aAdd(aDados,{"CODOCORRENCIAGRUPO"	, alltrim(cGrpOco)						})
			aAdd(aDados,{"CODOCORRENCIATIPO"	, alltrim(cTpOco)						})
			aAdd(aDados,{"IDPERLET"				, alltrim(cIdPerlet)					})
			aAdd(aDados,{"OBSERVACOES"			,"'" + alltrim(cMsg) + "'"				})
			aAdd(aDados,{"DATAOCORRENCIA"		,ClsQryDat(Date(),.F.)		   			})
			aAdd(aDados,{"DISPONIVELWEB"		,"'1'"						   			})
			cQuery := ClsQryIns(aDados,"SOCORRENCIAALUNO")
			if TcSqlExec(cQuery)<0
				Conout(TcSqlError())
				lRet := .F.
			else
	   			//Seta a conexao do TOP com a base do Corpore
				TcSqlExec("COMMIT")		
				TCSetConn(nAmbTOP)
	            
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Busca a proxima sequencia da ocorrencia da INT_IDOCORRENCIA³
				//³conforme o ID passado como parametro                       ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cQuery := "SELECT MAX(OCO_SEQ) SEQ FROM INT_IDOCORRENCIA "
				cQuery += " WHERE OCO_COLIGADA = " + alltrim(str(val(SM0->M0_CODIGO)))
				cQuery += " 	AND OCO_FILIAL = '" + xFilial('SE1') + "'"
				cQuery += " 	AND OCO_IDOCORPROTHEUS = '" + cIdOcorPr + "'"
				iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
				dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),'TCQ', .F., .T.)	
				nSeqOcrPr := alltrim(str(TCQ->SEQ + 1))
				TCQ->(dbCloseArea())
	            
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Insere a ocorrencia na INT_IDOCORRENCIA, ³
				//³amarrando-a a ocorrencia do Corpore      ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
				aDados := {}
				aAdd(aDados,{"OCO_COLIGADA"     	, alltrim(str(val(SM0->M0_CODIGO)))	})
				aAdd(aDados,{"OCO_FILIAL"     		, "'" + xFilial('SE1') + "'"			})
				aAdd(aDados,{"OCO_IDOCORPROTHEUS" 	, "'" + cIdOcorPr + "'"					})
				aAdd(aDados,{"OCO_SEQ"				, nSeqOcrPr								})
				aAdd(aDados,{"OCO_NUMRA"			, "'" + aAlunos[nI,1] + "'"				})
				aAdd(aDados,{"OCO_OBSERVACOES"		, "'" + alltrim(cObs) + "'"				})
				aAdd(aDados,{"OCO_IDOCORCORPORE"	, cIdOcorRm								})
				cQuery := ClsQryIns(aDados,"INT_IDOCORRENCIA")
				If TcSqlExec(cQuery)<0
					Conout(TcSqlError())
					lRet := .F.
				Else
				  	TcSqlExec("COMMIT")	
				  	lRet := .T.

					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³Ponto de Entrada executado a cada inclusao de Ocorrencia³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					if ExistBlock("ClsIncOco")
						aAreaPe := getArea()
						ExecBlock("ClsIncOco", .F., .F.,{__cUserID,aAlunos[nI,1],cIdOcorPr,nSeqOcrPr,cIdOcorRm,alltrim(cObs)})
						RestArea(aAreaPe)
					endif
				EndIf
			EndIf
            
			//Fecha a conexao com a base do Corpore
			TCSetConn(nAmbTOP)
			TcUnLink(nAmbClassis)	
	    Else
	      	lRet := .F.
	    EndIf
	Next nI
else
	Aviso(STR0037,STR0038,{STR0025}) //O Grupo de Ocorrencia (MV_FINGRPO) ou Tipo de Ocorrencia (MV_FINTPOC) estão em branco ou não foram localizados na base do CorporeRM.
	lRet := .F.
endif
CursorArrow()

RestArea(aArea)
Return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsOcorOk
Verifica se o Grupo de Ocorrencias e o Tipo de Ocorrencia passado como parametro 
existem na base de dados do CorporeRM

@param  cGrpOco - Codigo do grupo de ocorrencia a ser pesquisado
		cTpOco - Tipo de ocorrencia a ser pesquisada
		
@author  Cesar A. Bianchi
@version P10
@since 	 14/07/10
@return  lRet - .T. Para ocorrencia existente / .F. Para ocorrencia inexistente
/*/
//-------------------------------------------------------------------------------------
Function ClsOcorOk(cGrpOco,cTpOco)
Local lRet 			:= .F.
Local cQuery 		:= ""
Local aArea	 		:= getArea()
Local nAmbTop 		:= 0
Local nAmbClassis 	:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca a conexao com a base do Corpore³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
If _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)
	
	//Seta a conexao do TOP com a base do Corpore
	TCSetConn(nAmbClassis)
	
	//Verifica se o grupo de ocorrencias existe
	cQuery := "SELECT COUNT(*) TOTAL FROM SOCORRENCIAGRUPO "
	cQuery += " WHERE CODCOLIGADA = " + alltrim(str(val(SM0->M0_CODIGO))) 
	cQuery += " AND CODOCORRENCIAGRUPO = " + cGrpOco 
	cQuery := ChangeQuery(cQuery)
	iif(Select('TPA')>0,TPA->(dbCloseArea()),Nil)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),'TPA', .F., .T.)	
	
	If TPA->TOTAL > 0
		//Verifica se existe o tipo de ocorrencia existe
		cQuery := " SELECT COUNT(*) TOTAL FROM SOCORRENCIATIPO "
		cQuery += " WHERE CODCOLIGADA = " + alltrim(str(val(SM0->M0_CODIGO)))
		cQuery += " AND CODOCORRENCIAGRUPO = " + cGrpOco    
		cQuery += " AND CODOCORRENCIATIPO = " + cTpOco
		cQuery := ChangeQuery(cQuery)
		iif(Select('TPA')>0,TPA->(dbCloseArea()),Nil)
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),'TPA', .F., .T.)	
		
		If TPA->TOTAL > 0
			lRet := .T.	
		else
			lRet := .F.
		endif
	else
		lRet := .F.
	endif
	iif(Select('TPA')>0,TPA->(dbCloseArea()),Nil)
	
	//Fecha a conexao com o banco do corpore
	iif(Select('TPA')>0,TPA->(dbCloseArea()),Nil)
	TCSetConn(nAmbTOP)
	TcUnLink(nAmbClassis)
Endif

RestArea(aArea)
Return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsOcorOk
Busca o proximo codigo de ocorrencia da INT_IDOCORRENCIA disponivel para uso
	
@author  Cesar A. Bianchi
@version P10
@since 	 14/07/10
@return  cCod - .T. Código de ocorrencia da INT_IDOCORRENCIA disponivel para uso
/*/
//-------------------------------------------------------------------------------------
Function ClsNxtOcPr()
Local cCod 	:= ""
Local cQuery := ""

cQuery := "SELECT MAX(OCO_IDOCORPROTHEUS) ID FROM INT_IDOCORRENCIA "
cQuery += " WHERE OCO_COLIGADA = " + alltrim(str(val(SM0->M0_CODIGO)))
cQuery += " 	AND OCO_FILIAL = '" + xFilial('SE1') + "'"
cQuery := ChangeQuery(cQuery)
iif(Select('TPA')>0,TPA->(dbCloseArea()),Nil)
dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),'TPA', .F., .T.)	
cCod := Soma1(TPA->ID)
TPA->(dbCloseArea())

Return cCod

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsPrcEstO
Realiza o estorno do registro de ocorrencias. Para tal, utiliza o Id da ocorrencia 
em INT_IDOCORRENCIA e busca as amarracoes presentes. Exibe mensagem do tipo "Processando"

@param	cIdOcoPr - ID da Ocorrencia a ser estornada
@author  Cesar A. Bianchi
@version P10
@since 	 14/07/10
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Function ClsPrcEstO(cIdOcoPr)

MsgRun(STR0005,STR0006,{|| ClsEstOco(cIdOcoPr) })  //"Replicando dados da integração Protheus x Corpore"

Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsEstOco
Realiza o estorno do registro de ocorrencias. Para tal, utiliza o Id da ocorrencia em 
INT_IDOCORRENCIA e busca as amarracoes presentes. 

@param	cIdOcoPr - ID da Ocorrencia a ser estornada
@author  Cesar A. Bianchi
@version P10
@since 	 14/07/10
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Function ClsEstOco(cIdOcoPr)
Local aArea 	:= GetArea()
Local cQuery 	:= ""
Local aIdRM		:= {}
Local nI		:= 1
Local nAmbTop 		:= 0
Local nAmbClassis 	:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca todas as ocorrencias existentes no RM, ³
//³de acordo com Id passado como parametro      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := " SELECT OCO_IDOCORCORPORE IDCORP, OCO_NUMRA NUMRA FROM INT_IDOCORRENCIA "
cQuery += " WHERE OCO_COLIGADA = " + alltrim(str(val(SM0->M0_CODIGO)))
cQuery += " 	AND OCO_FILIAL = '" + xFilial('SE1') + "'"
cQuery += " 	AND OCO_IDOCORPROTHEUS = '" + cIdOcoPr + "'"
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),'TCQ', .F., .T.)	
While TCQ->(!Eof())
	aAdd(aIdRm,{TCQ->IDCORP,TCQ->NUMRA})
	TCQ->(dbSkip())
EndDo
TCQ->(dbCloseArea())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Deleta todos os registros da INT_IDOCORRENCIA³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cQuery := " DELETE FROM INT_IDOCORRENCIA "
cQuery += " WHERE OCO_COLIGADA = " + alltrim(str(val(SM0->M0_CODIGO)))
cQuery += " 	AND OCO_FILIAL = '" + xFilial('SE1') + "'"
cQuery += " 	AND OCO_IDOCORPROTHEUS = '" + cIdOcoPr + "'"
If TcSqlExec(cQuery)<0
	Conout(TcSqlError())
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca a conexao com a base do Corpore e ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)
	TCSetConn(nAmbClassis)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Deleta todas as ocorrencias do CorporeRM³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI := 1 to len(aIdRM)
		cQuery := " DELETE FROM SOCORRENCIAALUNO "
		cQuery += " WHERE CODCOLIGADA = " + alltrim(str(val(SM0->M0_CODIGO)))
		cQuery += " 	AND IDOCORALUNO = " + alltrim(str(aIdRM[nI,1]))
		cQuery += " 	AND RA = '" + aIdRM[nI,2] + "'"
		cQuery += "     AND CODOCORRENCIAGRUPO = " + GetNewPar("MV_FINGRPO","") 
		cQuery += "		AND CODOCORRENCIATIPO = " + GetNewPar("MV_FINTPOC","") 
		If TcSqlExec(cQuery)<0
			Conout(TcSqlError())
		else
			TcSqlExec('COMMIT')
		EndIf
	Next nI
	
	//Fecha a conexao com o banco do corpore
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	TCSetConn(nAmbTOP)
	TcUnLink(nAmbClassis)
	
	//Limpa o EF_IDOCPR
	cQuery := " SELECT SEF.R_E_C_N_O_ RECN FROM " + RetSqlName('SEF') + " SEF "
	cQuery += " WHERE SEF.EF_FILIAL = '" +  xFilial('SEF') + "'"
	cQuery += " 	AND SEF.EF_IDOCPR = '" + cIdOcoPr + "'"
	cQuery += " 	AND SEF.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),'TCQ', .F., .T.)		
	dbSelectArea('SEF')
	SEF->(dbSetOrder(1))
	SEF->(dbGoTo(TCQ->RECN))
	RecLock('SEF',.F.)
	SEF->EF_IDOCPR := ""
	SEF->(msUnLock())
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ponto de entrada Executado a cada exclusao de ocorrencia³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if ExistBlock("ClsIncOco")
		aAreaPe := getArea()
		ExecBlock("ClsIncOco", .F., .F.,{__cUserID,aIdRM[nI,2],cIdOcoPr,aIdRM[nI,1],{SEF->EF_BANCO,SEF->EF_AGENCIA,SEF->EF_CONTA,SEF->EF_NUM}})
		RestArea(aAreaPe)
	endif
endif

RestArea(aArea)
Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsPrcEstO
Chama a funcao de estorno de ocorrencias associadas ao titulo passado como parametro.

@param	nRecnoSE1 - Recno da SE1 referente ao titulo o qual possui ocorrencias associadas
@author  Cesar A. Bianchi
@version P10
@since 	 14/07/10
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Function ClsEliOco(nRecnoSE1)
Local aArea  := GetArea()
Local cQuery := ""


If nRecnoSE1 > 0
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Coleta qual a ID de ocorrencia do Protheus³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	dbSelectArea('SE1')
	SE1->(dbSetOrder(1))
	SE1->(dbGoTo(nRecnoSE1))
	
	cQuery := " SELECT SEF.EF_BANCO, SEF.EF_AGENCIA, SEF.EF_CONTA, SEF.EF_NUM, SEF.EF_IDOCPR IDOCOR " 
	cQuery += " FROM " + retsqlname('SEF') + " SEF "
	cQuery += " WHERE SEF.EF_FILIAL = '" + xFilial('SEF') + "'"
	cQuery += " 	AND SEF.EF_PREFIXO = '" + SE1->E1_PREFIXO + "'"
	cQuery += " 	AND SEF.EF_TITULO = '" + SE1->E1_NUM + "'"
	cQuery += " 	AND SEF.EF_PARCELA = '" + SE1->E1_PARCELA + "'"
	cQuery += "		AND SEF.EF_TIPO = '" + SE1->E1_TIPO + "'"
	//cQuery += "		AND SEF.EF_NUM = '" + SE1->E1_NUM + "'"
	cQuery += " 	AND SEF.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	iif(Select('TPB')>0,TPB->(dbCloseArea()),Nil)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),'TPB', .F., .T.)	
    
	//Estorna as ocorrencias associadas ao Cheque
	If !Empty(TPB->IDOCOR)
		ClsPrcEstO(TPB->IDOCOR)
	endif
	iif(Select('TPB')>0,TPB->(dbCloseArea()),Nil)	
	
EndIf
RestArea(aArea)
Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsPrcEstO
Verifica se um titulo passado como parametro eh titulo de cheque e se foi originado 
pela rotina de Caixa Tesouraria (FINA220)

@param	nRecnoSE1 - Recno da SE1 referente ao titulo a ser pesquisado
@author  Cesar A. Bianchi
@version P10
@since 	 14/07/10
@return  lRet - .T. Para titulo de cheque nativo do FINA220 / .F. para titulo nao nativo da FINA220
/*/
//-------------------------------------------------------------------------------------
Function ClsIsCheq(nRecno)
Local aArea 	:= GetArea()
Local lRet 		:= .F.
Local cPrTpNat	:= ""
Local cAux		:= ""
Local aDet		:= {}
Local nI		:= 0
Local cPref 	:= ""
Local cTipo 	:= ""
Local cNatureza := ""

if nRecno > 0
	dbSelectArea('SE1')
	SE1->(dbSetOrder(1))
	SE1->(dbGoTo(nRecno))

	//Verifica se eh nativo do Fina220
	If alltrim(upper(SE1->E1_ORIGEM)) == "FIN220"

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Coleta o Prefixo, Tipo e Natureza dos titulos de cheque ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cPrTpNat := getNewPar("MV_CHEPRE",'CH |CH |MENSALIDAD')
		For nI := 1 to len(cPrTpNat)
			if substr(cPrTpNat,nI,1) != "|" .and. nI < len(cPrTpNat)
				cAux += substr(cPrTpNat,nI,1)	
			elseif nI == len(cPrTpNat)
				cAux += substr(cPrTpNat,nI,1)
				aAdd(aDet,cAux)
				cAux := ""		
			else
				aAdd(aDet,cAux)
				cAux := ""
			endif
		Next nI	
		cPref := alltrim(aDet[1])
		cTipo := alltrim(aDet[2]) 
		cNatureza := alltrim(aDet[3])
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Verifica se eh titulo de cheque³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If alltrim(SE1->E1_PREFIXO) == cPref .and. alltrim(SE1->E1_TIPO) == cTipo
			lRet := .T.
		Else
			lRet := .F.		
		Endif
	Else
		lRet := .F.
	Endif
	
Endif

RestArea(aArea)
Return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsPrcEstO
Retorna as parcelas de um plano de pgto do CorporeRM 

@param	cIdPerlet - Id Perlet do Plano de pagamento a ser pesquisado
		cCodPln	- Codigo do plano de pagamento a ser pesquisado
@author  Cesar A. Bianchi
@version P10
@since 	 11/08/10
@return  aParcelas - Array com as parcelas do plano pesquisado.
/*/
//-------------------------------------------------------------------------------------
Function ClsParcRM(cIdPerlet,cCodPln)
Local aParcelas := {}
Local nAmbTOP
Local nAmbCLASSIS
Local lMsSql		:= "MSSQL" $ Upper(TCGetDB())

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Conecta na base da RM³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)
	aArea	:= getArea()
	TCSetConn(nAmbCLASSIS)
    If lMsSql
	    cQuery := " SELECT  PARCELA, convert(varchar(10),DTVENCIMENTO,103)  DTVENCIMENTO, VALOR, CODSERVICO FROM SPARCPLANO "
	    cQuery += " WHERE CODCOLIGADA  = " + alltrim(str(val(SM0->M0_CODIGO)))
	    cQuery += " 	AND IDPERLET = " + alltrim(cIdPerlet)
	    cQuery += " 	AND CODPLANOPGTO = '" + alltrim(cCodPln) + "'" 
	    cQuery += " ORDER BY PARCELA ASC "
	Else
	    cQuery := " SELECT  PARCELA, TO_CHAR(DTVENCIMENTO,'DD/MM/YYYY') DTVENCIMENTO, VALOR, CODSERVICO FROM SPARCPLANO "
	    cQuery += " WHERE CODCOLIGADA  = " + alltrim(str(val(SM0->M0_CODIGO)))
	    cQuery += " 	AND IDPERLET = " + alltrim(cIdPerlet)
	    cQuery += " 	AND CODPLANOPGTO = '" + alltrim(cCodPln) + "'"
	    cQuery += " ORDER BY PARCELA ASC "	
	EndIf
	cQuery := ChangeQuery(cQuery)
	Iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "QRY", .F., .T.)
	
	While QRY->(!Eof())
		aAdd(aParcelas,{alltrim(str(QRY->PARCELA)),QRY->VALOR,CtoD(QRY->DTVENCIMENTO)})
		QRY->(dbSkip())	
	EndDo

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Fecha a area³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÙ
	QRY->(dbCloseArea())
    TcSetConn(nAmbTop)                                                                             		
   	TcUnLink(nAmbCLASSIS)
EndIF

Return aParcelas

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºClasse	 ³ClsIntSxb ºAutor  ³Cesar A. Bianchi    º Data ³  03/08/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Interface padrao para elaboracao de consultas padrao de tabeº±±
±±º          ³las que intermediarias da integracao Protheus x Classis. Tamº±±
±±º          ³bem se aplica a tabelas do banco de dados do CorporeRM      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºPremissas ³1 - Chaves utilizadas nao podem conter campos numericos.    º±±
±±º          ³2 - aHeader deve estar no mesmo layout do padrao microsiga. º±±
±±º          ³3 - Layout de aIndexes deve ser {x1 - Chave, x2 - Descricao}º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Integracao Microsiga Protheus x Rm ClassisNet               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Class ClsIntSxb
	Data oDlg	   			//Formulario "Dialog" principal
	Data oCmbIndP			//ComboBox de Indices exibidos
	Data oBtnPsq			//Botao Pesquisar
	Data oGetDds			//GetDados com os itens da consulta
	Data oGetExp			//Get com a expressao a ser buscada
	Data cTitle				//Titulo da consulta Padrao
	Data cQuery				//Query dos itens a buscar
	Data lDataBaseRM		//Consulta eh feita no banco da RM - Default .F.
    Data aHeader			//Header da grid da consulta padrao	
    Data aIndex				//Indices da consulta {x1= Chave,x2=Descricao}
	Data aReturn			//Campos a serem retornados pela consulta
 	Data cIndPesq			//RESERVADO - Indice utilizado na pesquisa
    Data cExpres			//RESERVADO - Expressao a ser buscada
    Data aCols				//RESERVADO - Itens da getDados buscada
	Data aRetSXB			//RESERVADO - Retorno definido 
	
	Method New() CONSTRUCTOR	
	Method LoadData()
	Method ReLoadData()
	Method LoadInterface()
	Method Search()
	Method Show()
	Method setReturn()
	
EndClass

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ºMethod:      |New 										º
ºAuthor:      |Cesar A. Bianchi							º
ºDate:        |03/08/10   								º
ºDescription: |Metodo Construtor da classe ClsIntSxb	º
ºAplication:  |Integracao Protheus x RMClassis			º
ºÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Method New() Class ClsIntSxb

	::oDlg	   		:= Nil
	::oCmbIndP		:= Nil
	::oBtnPsq		:= Nil
	::oGetDds		:= Nil
	::cTitle		:= ""	
	::cQuery		:= ""
	::lDataBaseRM	:= .F.
	::aRetSXB		:= {}
	::aReturn		:= {}
	::aHeader		:= {}
	::aCols			:= {}
	::aIndex		:= {}
	::cIndPesq		:= ""
	::cExpres		:= Space(300)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ºMethod:      |Show										º
ºAuthor:      |Cesar A. Bianchi							º
ºDate:        |03/08/10   								º
ºDescription: |Exibe a Consulta Padrao 					º
ºAplication:  |Integracao Protheus x RMClassis			º
ºÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Method Show() class ClsIntSxb
	If ::oDlg == Nil
		::LoadInterface()	     	
	Endif

	If Select('TRQ') <= 0
		::LoadData()		
	Endif

	::oDlg:Activate()	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ºMethod:      |LoadData									º
ºAuthor:      |Cesar A. Bianchi							º
ºDate:        |04/08/10   								º
ºDescription: |Executa a query e grava na aCols			º
ºAplication:  |Integracao Protheus x RMClassis			º
ºÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Method LoadData() class ClsIntSxb
Local aStruct := {}
Local nI := 0
Local nJ := 0
Local cMacro := ""
Local nAmbTOP,nAmbCLASSIS
Local cIndSel := ::aIndex[::oCmbIndP:nAt,1]
Local cQryAux := ""
Private aColsAux := {}

	If !Empty(::cQuery)
 
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Adiciona a ordenacao de acordo com o indice escolhido³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ! "ORDER BY" $ upper(::cQuery)
			cQryAux += ::cQuery + " ORDER BY "
			For nI:= 1 to len(cIndSel)
				If substr(cIndSel,nI,1) != "+" 
					cQryAux += substr(cIndSel,nI,1)
				else
					cQryAux += ","				
				endif
			Next nI
		EndIf

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Executa a query³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cQryAux := ChangeQuery(cQryAux)	
		if ::lDataBaseRM
			If _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)
				TCSetConn(nAmbClassis)
			Endif
		endif
		iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQryAux),'QRY', .F., .T.)	    
		dbSelectArea('QRY')
	    
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Obtem a estrutura da tabela³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aStruct := QRY->(dbStruct())
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Adiciona os registros na aCols Auxiliar³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aColsAux := {}
		nI := 1
		While QRY->(!Eof()) 	
			cMacro := "aAdd(aColsAux,{"

	        //Adiciona cada campo da query
			For ni := 1 to len(aStruct)			    
				cMacro += "QRY->" + alltrim(aStruct[nI,1])				

				//Adiciona a virgula ou fecha o bloco se for ultimo campo
				if nI < len(aStruct)
					cMacro += ","			
				else
					cMacro += ",.F.})"
				endif
			Next nI
			
			//Executa a macro montada, (adiciona na aCols Auxiliar)
			&(cMacro)
			
			QRY->(dbSkip())	
		EndDo	
		QRY->(dbCloseArea())
		
		//Copia a aCols auxiliar para a aCols da classe ClsIntSxb
		::aCols := aClone(aColsAux)
		::oGetDds:aCols := aClone(aColsAux)
		::oGetDds:Refresh() 
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Se for base da RM, fecha a conexao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		if ::lDataBaseRM
			TCSetConn(nAmbTOP)
			TcUnLink(nAmbClassis)
		endif
	Else
		MsgStop(STR0049) //'Consulta Padrao Especifica inválida. Entre em contato com o suporte TOTVS'
	EndIf
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ºMethod:      |ReLoadData 								º
ºAuthor:      |Cesar A. Bianchi							º
ºDate:        |03/08/10   								º
ºDescription: |Recarrega os dados de acordo com o indiceº
ºAplication:  |Integracao Protheus x RMClassis			º
ºÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Method ReloadData() class ClsIntSxb
	if ValType(::oGetDds) == "O"
		::LoadData()
	EndIf
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ºMethod:      |LoadInterface							º
ºAuthor:      |Cesar A. Bianchi							º
ºDate:        |03/08/10   								º
ºDescription: |Realiza a pintura da dialog da consulta	º
ºAplication:  |Integracao Protheus x RMClassis			º
ºÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Method LoadInterface() class ClsIntSxb
Local aIndAux := {}
Local nI := 0
Local lOk := .F.

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Adiciona os indices na variavel auxiliar³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    For nI := 1 to len(::aIndex)
		aAdd(aIndAux,::aIndex[nI,2])
    Next nI

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a tela da consulta³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	::oDlg:= MSDIALOG():Create()
	::oDlg:cName     := "oDlg"
	::oDlg:cCaption  := STR0047 + ::cTitle 
	::oDlg:nLeft     := 0
	::oDlg:nTop      := 10
	::oDlg:nWidth    := 507
	::oDlg:nHeight   := 440
	::oDlg:lShowHint := .F.
	::oDlg:lCentered := .T.
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a Combo "Indice"		       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	::oCmbIndP:= TCOMBOBOX():Create(::oDlg)
	::oCmbIndP:cName 	  	  	:= "oCmbIndP"
	::oCmbIndP:nLeft 	  	  	:= 10
	::oCmbIndP:nTop 	  		:= 8
	::oCmbIndP:nWidth 	  		:= 380
	::oCmbIndP:nHeight   		:= 22
	::oCmbIndP:lShowHint 		:= .F.
	::oCmbIndP:lReadOnly 		:= .F.
	::oCmbIndP:Align 	  		:= 0
	::oCmbIndP:cVariable 		:= "::cIndPesq"
	::oCmbIndP:bSetGet   		:= {|u| If(PCount()>0,::cIndPesq:=u,::cIndPesq)}
	::oCmbIndP:lVisibleControl 	:= .T.
	::oCmbIndP:aItems    		:= aIndAux
	::oCmbIndP:bWhen     		:= {|| .T.} 
	::oCmbIndP:bChange			:= {|| ::ReLoadData() }
	::oCmbIndP:nAt				:= 1
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta o Get "Expressao"³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	::oGetExp:= TGET():Create(::oDlg)
	::oGetExp:cName 	 		:= "oGetExp"
	::oGetExp:nLeft 	 		:= 10
	::oGetExp:nTop 	 	   		:= 35
	::oGetExp:nWidth 	 		:= 380 
	::oGetExp:nHeight 	 		:= 22
	::oGetExp:lShowHint 		:= .F.
	::oGetExp:lReadOnly 		:= .F.
	::oGetExp:Align 	 		:= 0
	::oGetExp:lVisibleControl 	:= .T. 
	::oGetExp:lPassword 		:= .F.
	::oGetExp:lHasButton		:= .F. 
	::oGetExp:cVariable 		:= "::cExpres"
	::oGetExp:bSetGet 	 		:= {|u| If(PCount()>0,::cExpres:=u,::cExpres)}
	::oGetExp:Picture   		:= "@!"
	::oGetExp:bWhen     		:= {|| .T.}
	::oGetExp:bChange			:= {|| .T.}  
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta o botao Pesquisar ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
	::oBtnPsq:= TButton():Create(::oDlg)
	::oBtnPsq:cName 		:= "oBtnPsq"
	::oBtnPsq:cCaption 		:= "Pesquisar"
	::oBtnPsq:nLeft 		:= 400
	::oBtnPsq:nTop  		:= 8
	::oBtnPsq:nWidth    	:= 90
	::oBtnPsq:nHeight 		:= 22
	::oBtnPsq:lShowHint 	:= .F.
	::oBtnPsq:lReadOnly 	:= .F.
	::oBtnPsq:Align 		:= 0
	::oBtnPsq:bAction 		:= {|| ::Search() }   

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a getDados Alunos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	::oGetDds:= MsNewGetDados():New( 33, 5, 185, 244 ,GD_UPDATE, /*cLinhaOk*/, /*cTudoOk*/,/*incremento*/,/*aAltera*/,/*lVazio*/,999,/*cCampoOk*/,/*Superdel*/,/*cApagaOk*/,::oDlg,::aHeader,::aCols)	
	::oGetDds:oBrowse:bLdblClick := {||  ::oDlg:End(), ::setReturn() } 
	 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta o botao Cancel³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
	oBtnCancel := SButton():Create(::oDlg)
	oBtnCancel:cName	:= "oBtnCancel"
	oBtnCancel:nLeft	:= 75
	oBtnCancel:nTop		:= 380
	oBtnCancel:nWidth	:= 30
	oBtnCancel:nHeight	:= 24
	oBtnCancel:nType	:= 02
	oBtnCancel:bAction	:= {|| ::oDlg:End() }
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta o botao OK³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
	oBtnOK := SButton():Create(::oDlg)
	oBtnOK:cName	:= "oBtnOk"
	oBtnOK:nLeft	:= 13
	oBtnOK:nTop		:= 380
	oBtnOK:nWidth	:= 30
	oBtnOK:nHeight	:= 24
	oBtnOK:nType	:= 01
	oBtnOk:bAction	:= {|| ::oDlg:End(), ::setReturn() }

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ºMethod:      |Search									º
ºAuthor:      |Cesar A. Bianchi							º
ºDate:        |04/08/10   								º
ºDescription: |Busca por um registro na getDados de acorº
º             |com a expressao informada. (Busca do SXB)º
ºAplication:  |Integracao Protheus x RMClassis			º
ºÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Method Search() class ClsIntSxb
Local nI 		:= 0
Local nJ		:= 0
Local cIndSel 	:= ::aIndex[::oCmbIndP:nAt,1]
Local aCmpInd 	:= {}
Local aPosicoes := {}
Local cAux 		:= ""

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Coleta todos os campos do indice escolhido³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI := 1 to len(cIndSel)
		if substr(cIndSel,nI,1) != "+"
			cAux += substr(cIndSel,nI,1)
		else
			aAdd(aCmpInd,alltrim(cAux))
			cAux := ""
		endif
	Next ni
	aAdd(aCmpInd,alltrim(cAux))
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Coleta as posicoes dos campos do indice escolhido dentro da aHeader³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI := 1 to len(aCmpInd)
		For nJ := 1 to len(::aHeader)
			If alltrim(upper(::aHeader[nJ,2])) == alltrim(upper(aCmpInd[nI]))
				aAdd(aPosicoes,nJ)
				exit
			EndIf
		Next nJ
	Next nI
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a expressao a partir das posicoes coletadas e compara com a expressao do usuario³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cAux := ""
	For nI := 1 to len(::oGetDds:aCols)
		//Coleta o valor da linha, somando somente os campos que compoe o indice
		For nJ := 1 to len(aPosicoes)
			cAux += ::oGetDds:aCols[nI,aPosicoes[nJ]]
		Next
		
		If rtrim(::cExpres) $ cAux
			::oGetDds:oBrowse:nAt := nI
			exit
		Else
		 	cAux := ""
		Endif
	Next nI

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ºMethod:      |setReturn								º
ºAuthor:      |Cesar A. Bianchi							º
ºDate:        |04/08/10   								º
ºDescription: |Define o conteudo de retorno da consulta º
º             |padrao personalidada (integracao)        º
ºAplication:  |Integracao Protheus x RMClassis			º
ºÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Method setReturn() class ClsIntSxb
Local nPosCmp	:= 0
Local nI		:= 0
Local nJ		:= 0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Coleta a posicao do campo de retorno³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(::aReturn) > 0
		For nI := 1 to len(::aReturn)
			For nJ := 1 to len(::aHeader)
				If alltrim(upper(::aReturn[nI])) == alltrim(upper(::aHeader[nJ,2]))
					nPosCmp := nJ
					exit
				EndIf
			Next nJ  
			                                                                               
			If nPosCmp > 0
				aAdd(::aRetSXB,::oGetDds:aCols[::oGetDds:oBrowse:nAt,nPosCmp])
			EndIf
			nPosCmp := 0
		Next nI
	Else
		MsgStop(STR0048) //'Retorno da consulta padrao nao definido. (Atributo :aReturn). Contate o Suporte TOTVS'
	EndIF

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºClasse	 ³ClsMod3   ºAutor  ³Cesar A. Bianchi    º Data ³  03/08/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Monta uma interface do tipo Modelo3, comumente utilizada no º±±
±±º          ³Microsiga Protheus. Esta classe foi desenvolvida para contemº±±
±±º          ³plar a utilizacao de tabelas do CorporeRM como header/itens º±±
±±º          ³de qualquer outra tabela que nao esteja presente no diciona-º±±
±±º          ³rio de dados do Protheus. (Tabelas do CorporeRM por exemplo)º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Integracao Microsiga Protheus x Rm ClassisNet               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Class ClsMod3
    Data oDlg			//Dialog apresentado.
    Data oGetD			//GetDados Apresentada    
   	Data oEnchoice	    //Enchoice (Header) do modelo 3
	Data cTitle			//Titulo	
	Data cAliasHead		//Alias da Header
	Data cAliasGrid		//Alias da Grid
	Data nOpcHead		//nOpc da Header
	Data nOpcGetD		//nOpc da getDados
	Data cLinOk			//Funcao do tipo "Linha OK"
	Data cFieldOk		//Funcao do tipo "Field OK"
	Data cTudoOk		//Funcao do tipo "Tudo OK"
	Data aHeader		//Header da GetDados
	Data aAltGet		//Campos da getDados que podem ser alterados
	Data aButtons		//Botes da enchoiceButtons
	Data aCols			//aCols utilizada na GetDados
	Data bAction		//Bloco executado quando clicado em OK
	Data bEnd			//Bloco executado quando clicado em Cancelar
	Data lRMHead		//Indica se o alias da Enchoice pertence ao dataBase da RM
	Data lRMGetD		//Indica se o alias da GetDados pertence ao dataBase da RM
	Data nSizeHeader	//Tamanho da Enchoice
    Data aCord			//Coordenadas de usuario
    Data nResHor		//Resolucao Horizontal da estacao utilizada
	Data nResVer		//Resolucao Vertical da estacao utilizada
	Data nReg			//Registro do alias selecionado
    	    
	Method New() CONSTRUCTOR
	Method ConvertRes(nPerc,lWidth)
	Method LoadInterface()
	Method Show()
	Method Refresh()
	Method Close()
EndClass
      
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ºMethod:      |New()									º
ºAuthor:      |Cesar A. Bianchi							º
ºDate:        |06/08/10   								º
ºDescription: |Metodo construtor da classe ClsMod3		º
ºAplication:  |Integracao Protheus x RMClassis			º
ºÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Method New() class ClsMod3

	::oDlg  		:= Nil
	::oGetD			:= Nil
	::oEnchoice		:= Nil
	::cTitle 		:= ""
	::cAliasHead 	:= ""	
	::cAliasGrid	:= ""
	::nOpcHead		:= 0
	::nOpcGetD		:= 0
	::cLinOk 		:= "AlwaysTrue()"
	::cFieldOk		:= "AlwaysTrue()"
	::cTudoOk		:= "AlwaysTrue()"
	::aAltGet		:= {}
	::aButtons		:= {}
	::bAction		:= {|| }
	::bEnd			:= {|| }
	::lRMHead		:= .F.
	::lRMGetD		:= .F.
	::nSizeHeader	:= 110
	::aCord			:= {}
	::nResHor		:= GetScreenRes()[1] 					//Tamanho resolucao de video horizontal
	::nResVer 		:= GetScreenRes()[2] 					//Tamanho resolucao de video vertical
	::aCols			:= {}
	::aHeader		:= {}
	::nReg			:= 0
	
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ºMethod:      |ConvertRes()								º
ºAuthor:      |Cesar A. Bianchi							º
ºDate:        |06/08/10   								º
ºDescription: |Converte um tamanho de percentual da telaº
º             |em pixels.                               º
ºAplication:  |Integracao Protheus x RMClassis			º
ºÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Method ConvertRes(nPerc,lWidth) class ClsMod3
Local nRet 

	if lWidth
		nRet := nPerc * ::nResHor / 100
	else
		nRet := nPerc * ::nResVer / 100
	endif

Return nRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ºMethod:      |Show()									º
ºAuthor:      |Cesar A. Bianchi							º
ºDate:        |06/08/10   								º
ºDescription: |Exibe a interface grafica da consulta	º
ºAplication:  |Integracao Protheus x RMClassis			º
ºÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Method Show() class ClsMod3
	If ValType(::oDlg) != "O"
		::LoadInterface()	
	Endif
	::oDlg:Activate()
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ºMethod:      |LoadInterface()							º
ºAuthor:      |Cesar A. Bianchi							º
ºDate:        |06/08/10   								º
ºDescription: |Carrega a interface grafica da consulta	º
ºAplication:  |Integracao Protheus x RMClassis			º
ºÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Method LoadInterface() class ClsMod3
Local nDlgTop	:= 0
Local nDlgLeft	:= 0
Local nDlgHeight:= 0
Local nDlgWidth	:= 0
Local aPos := {13,1,(::nSizeHeader/2)+13,::ConvertRes(49.5,.T.)}
    


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Define o tamanho do formulario³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(::aCord) <= 0
		nDlgTop		:= ::ConvertRes(0,.F.)
		nDlgLeft	:= ::ConvertRes(0,.T.)
		nDlgHeight	:= ::ConvertRes(78,.F.)
		nDlgWidth	:= ::ConvertRes(100,.T.)
	else
		nDlgTop		:= ::aCord[1]
		nDlgLeft	:= ::aCord[2]
		nDlgHeight	:= ::aCord[3]
		nDlgWidth	:= ::aCord[4]
	endif
			
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a dialog³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	::oDlg:= MSDIALOG():Create()
	::oDlg:cName     := "oDlg"
	::oDlg:cCaption  := ::cTitle
	::oDlg:nLeft     := nDlgLeft
	::oDlg:nTop      := nDlgTop
	::oDlg:nWidth    := nDlgWidth
	::oDlg:nHeight   := nDlgHeight
	::oDlg:lShowHint := .F.	
	::oDlg:lCentered := .T.
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria a Enchoice (Header)³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//::oEnchoice := Enchoice(::cAliasHead,::nReg,::nOpcHead,/*aCRA*/,/*cLetras*/,/*cTexto*/,/*aField*/,aPos,/*::aAltEnchoice*/,1,/*nColMens*/,/*cMensagem*/,::cTudoOk,::oDlg) 
    ::oEnchoice := MsmGet():New(::cAliasHead,,::nOpcHead,,,,/*aAcho*/,aPos,/*aCpos*/,1,,,,::oDlg,.F.,.F.,.F.,,,,,,,,)  
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria a GetDados³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	::oGetD := MsNewGetDados():New((::nSizeHeader/2)+14,nDlgLeft+2,::ConvertRes(37.5,.F.),::ConvertRes(49.5,.T.),::nOpcGetD, ::cLinOk,::cTudoOk,/*incremento*/,::aAltGet,/*lVazio*/,999,::cFieldOk,/*Superdel*/,/*cApagaOk*/,::oDlg,::aHeader,::aCols)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Cria a EnchoiceButtons³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	::oDlg:bInit := EnchoiceBar(::oDlg,::bAction,::bEnd,,::aButtons)
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ºMethod:      |Refresh()								º
ºAuthor:      |Cesar A. Bianchi							º
ºDate:        |06/08/10   								º
ºDescription: |Executa o refresh dos objetos graficos   º
ºAplication:  |Integracao Protheus x RMClassis			º
ºÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Method Refresh() class ClsMod3
	//Atualiza a GetDados
	::oGetD:aCols := aClone(::aCols)
	::oGetD:Refresh()
	::oGetD:oBrowse:Refresh()
Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ºMethod:      |Close()									º
ºAuthor:      |Cesar A. Bianchi							º
ºDate:        |06/08/10   								º
ºDescription: |Fecha a tela de manutencao 				º
ºAplication:  |Integracao Protheus x RMClassis			º
ºÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ*/
Method Close() class ClsMod3
	::oDlg:End()
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} ClsUpdNN
Realiza a alimentacao do campo de usuario "NossoNumero" (NOSSONUMERO)
presente na tabela FLAN_COMPL (Banco de Dados do CorporeRM)

Esta funcao deve ser utilizada apenas por clientes que fazem uso da
integracao Microsiga Protheus x TOTVS Educacional e possuem o codigo
do nosso numero customizado 

@author Cesar A. Bianchi
@since 13/12/2010
@version P10
@return Logico (.T. Atualizado com sucesso. / .F. Erro durante atualizacao)
@sample lUpd := ClsUpdNN(cIdLan,cNossoNumero,lJob)
/*/
//-------------------------------------------------------------------
Function ClsUpdNN(nIdLan,cNossoNumero,lJob)
Local aArea 		:= getArea()
Local lRet  		:= .F.
Local nAmbTOP		:= 0
Local nAmbCLASSIS	:= 0
Local cQuery		:= ""
Default nIdLan 		:= 0
Default cNossoNumero:= ""
Default lJob		:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se possui a integracao Protheus x Classis³
//³Busca e seta a conexao com a base do CorporeRM	 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Empty(nIdLan) .and. !Empty(cNossoNumero)
	If GetNewPar("MV_RMCLASS",.F.)
		If _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)
			TCSetConn(nAmbClassis)
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se o campo NOSSONUMERO existe na FLANCOMPL³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ClsFieldPos('NOSSONUMERO','FLANCOMPL') 
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Atualiza a FLANCOMPL³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				cQuery := "UPDATE FLANCOMPL SET NOSSONUMERO = '" + cNossoNumero + "' WHERE IDLAN = " + alltrim(str(nIdLan))
				If TcSqlExec(cQuery)<0					
					If lJob
						Conout(STR0054) //"ClsUpdNN: Erro ao atualizar FLANCOMPL"
					Else
						Conout(STR0054 + chr(13) + chr(10) + chr(13) + chr(10) + STR0055) //"ClsUpdNN: Erro ao atualizar FLANCOMPL" - " Consulte o console.log"
					EndIf
					Conout(TcSqlError())
				else
					TcSqlExec('COMMIT')
					lRet := .T.
				EndIf
			Else		
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Erro tabela nao possui o campo NOSSONUMERO³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	            If lJob
	                Conout(STR0053)		//"ClsUpdNN: Este ambiente nao possui o campo NOSSONUMERO na tabela FLANCOMPL. Processo abortado"
	            Else
		            MsgStop(STR0053)	//"ClsUpdNN: Este ambiente nao possui o campo NOSSONUMERO na tabela FLANCOMPL. Processo abortado"
	            EndIF
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Fecha a conexao com a base da RM ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			TCSetConn(nAmbTOP)
			TcUnLink(nAmbClassis)
			
		Else
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Erro durante conexao com a base da RM. Exibe alerta³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lJob
				Conout(STR0050)  //"Erro durante conexão com a Base da RM. Verifique as configurações do TOPConnect e tente novamente."
			Else
				MsgStop(STR0050) //"Erro durante conexão com a Base da RM. Verifique as configurações do TOPConnect e tente novamente."
			EndIf
		EndIf
	Else	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Erro ambiente nao preparado³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lJob
			Conout(STR0052)	 //"ClsUpdNN: Este ambiente nao possui a integração Protheus x TOTVS Educacional Ativa"
		Else
			MsgStop(STR0052) //"ClsUpdNN: Este ambiente nao possui a integração Protheus x TOTVS Educacional Ativa"
		EndIf
	EndIf
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Erro Parametros Invalidos ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lJob
		Conout(STR0051)	 //"ClsUpdNN: Parametros Invalidos"
	Else
		MsgStop(STR0051) //"ClsUpdNN: Parametros Invalidos"
	EndIf
EndIf

RestArea(aArea)
Return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsGetServ
Retorna o servico associado a um titulo passado como parametro

@param nIdLan - Nro IdLan (CorporeRM) do titulo a ser pesquisado
@author  Cesar A. Bianchi
@version P10
@since 	 14/12/2010 
@return cCodSer - Codigo de Servico associado ao titulo
/*/
//-------------------------------------------------------------------------------------
Function ClsGetServ(nIdLan)
Local cCodServ 		:= ""
Local cQuery		:= ""
Local aArea			:= getArea()
Local nAmbTOP		:= 0
Local nAmbCLASSIS	:= 0
Local cEmp			:= substr(SM0->M0_CODIGO,2,1)
Default nIdLan 		:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³- Verifica se possui a integracao Protheus x TOTVS Educacional³
//³- Busca conexao com a base da RM                              ³
//³- Seta o TopConnect com a base da RM                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If GetNewPar("MV_RMCLASS",.F.)
	If _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)
		TCSetConn(nAmbClassis)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Monta a query para retornar o codigo de servico³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        cQuery := " SELECT CODSERVICO FROM SLAN, SPARCELA "
        cQuery += " WHERE SLAN.CODCOLIGADA = " + cEmp 
        cQuery += " 	AND SPARCELA. CODCOLIGADA = " + cEmp 
        cQuery += " 	AND SLAN.IDLAN = " + alltrim(str(nIdLan))
        cQuery += " 	AND SLAN.IDPARCELA = SPARCELA.IDPARCELA "
		cQuery := ChangeQuery(cQuery)
		iif(Select('QRYCC')>0,QRYCC->(dbCloseArea()),Nil)
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),'QRYCC', .F., .T.)
		
		cCodServ := QRYCC->CODSERVICO
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Fecha a conexao com a base da RM ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		QRYCC->(dbCloseArea())
		TCSetConn(nAmbTOP)
		TcUnLink(nAmbClassis)
	EndIf
EndIf

RestArea(aArea)
Return cCodServ

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsServName
Retorna o nome do serviço a partir do código informado.
@param nServico Código do Serviço.  

@author    3174 - Valdiney V GOMES
@version   P10
@since     15/12/2010
@return	   Descricao do servico
/*/
//------------------------------------------------------------------------------------- 
Function ClsServName(nServico)  
	Local aArea			:= getArea()   
	Local nAmbTOP		:= 0
	Local nAmbCLASSIS	:= 0
	Local cEmp			:= substr(SM0->M0_CODIGO,2,1)  
	Local cNomeServ 	:= ""    
	Local cQuery		:= ""   
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³- Verifica se possui a integracao Protheus x TOTVS Educacional³
	//³- Busca conexao com a base da RM                              ³
	//³- Seta o TopConnect com a base da RM                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If GetNewPar("MV_RMCLASS",.F.)
		If _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)
			TCSetConn(nAmbClassis)
			  
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Monta a query para retornar o nome de servico  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ   
			cQuery := " SELECT "
			cQuery += " SERVICO.NOME NOME " 
			cQuery += " FROM " 
			cQuery += " SSERVICO SERVICO "
			cQuery += " WHERE "
			cQuery += " SERVICO.CODSERVICO = '" + nServico + "'"	
			cQuery += " AND "			
			cQuery += " SERVICO.CODCOLIGADA = '" + cEmp + "'"
	          	
	
			cQuery := ChangeQuery(cQuery)
			iif(Select('QRYCC')>0,QRYCC->(dbCloseArea()),Nil)
			dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),'QRYCC', .F., .T.)
			
			cNomeServ := QRYCC->NOME
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Fecha a conexao com a base da RM ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			QRYCC->(dbCloseArea())
			TCSetConn(nAmbTOP)
			TcUnLink(nAmbClassis)
		EndIf
	EndIf     
	RestArea(aArea)
Return cNomeServ

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsValTes
Valida se a TES passada como parametro pode ser utilizada em uma NF-e Educacional (FINI020)

@param cCodTES - Codigo de TES passado para validacao	   	
@author  Cesar A. Bianchi
@version P10
@since 	 03/01/2011
@return lRet - True para Codigo OK, False para codigo Invalido
/*/
//-------------------------------------------------------------------------------------
Function ClsValTes(cCodTES)
Local lRet 		:= .T.
Local aArea		:= getArea()
Default cCodTES := ""

dbSelectArea('SF4')
SF4->(dbSetOrder(1))
If !Empty(cCodTES) .and. SF4->(dbSeek(xFilial('SF4')+cCodTES))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³                                                Validacoes para NF MEXICO                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cPaisLoc == "MEX"
		//1* Verifica se o campo "Atu.Estoque" esta como "Nao"
		If lRet .and. alltrim(SF4->F4_ESTOQUE) != "N"
			lRet := .F.
		EndIf

		//2* Verifica se o campo "Gera Dupl" esta como "Não"
		If lRet .and. alltrim(SF4->F4_DUPLIC) != "N"
			lRet := .F.
		EndIf

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³                                                Validacoes para NF BRASIL                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Else //"BRA", "PTG" e "COL"
		//1* Verifica se o campo "Atu.Estoque" esta como "Nao"
		If lRet .and. alltrim(SF4->F4_ESTOQUE) != "N"
			lRet := .F.
		EndIf
				
		If lRet .And. (alltrim(SF4->F4_LFISS) != "I" .OR. alltrim(SF4->F4_ISS) != "N")		
			//2* Verifica se o campo "Calculo ISS" esta como "Sim" 
			If lRet .and. alltrim(SF4->F4_ISS) != "S"
				lRet := .F.	
			EndIf
	
			//3* Verifica se o campo "L.Fiscal ISS" esta como "Tributado"
			If lRet .and. alltrim(SF4->F4_LFISS) != "T"
				lRet := .F.
			EndIf
		EndIf

		//4* Verifica se o campo "Gera Dupl" esta como "Não"
		If lRet .and. alltrim(SF4->F4_DUPLIC) != "N"
			lRet := .F.
		EndIf
	EndIf
EndIf

RestArea(aArea)
Return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} aValorBaixa
Retorna os valor envolvidos na baixa de um título. 

@author    3174 - Valdiney V GOMES
@version   P10
@since     15/12/2010
/*/
//------------------------------------------------------------------------------------- 
Function aValorBaixa(cPrefixo, cNum, cParcela, cTipo )
    Local nDesconto		:= 0
	Local nMultaPaga   	:= 0
	Local nJurosPago	:= 0
	Local nValorPago 	:= 0
	Local dBaixa       	:= 0
	Local nJuros       	:= 0
	Local nMulta       	:= 0
	Local aArea 		:= GetArea()   
	/*BEGINDOC
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄü!Jü!Jˆ¿
	//³Cálculo de Juros e Multas, conforme regra do controle  ³
	//³de Lojas, caso o financeiro esteja habilitado para esta³
	//³funcionalidade                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ˜TC@Ë>¬Ù
	ENDDOC*/    
	Local cMVJurTipo := GetMV("MV_JURTIPO")
	Local lLojxRMul  := FindFunction("LojxRMul") 
	

    dbSelectArea('SE1')
    SE1->(dbSetOrder(1)) 
    
	If SE1->( dbSeek(xFilial('SE1') + cPrefixo + cNum + cParcela + cTipo) )

		DBSelectArea("SE5")
		SE5->( DBSetOrder(7) )
		SE5->( DBSeek(xFilial("SE5")+ cPrefixo + cNum + cParcela) )
		
		While !Eof() .and. xFilial() + cPrefixo + cNum + cParcela == SE5->E5_FILIAL + SE5->E5_PREFIXO + SE5->E5_NUMERO + SE5->E5_PARCELA
			
			If ( SE5->E5_CLIENTE == SE1->E1_CLIENTE .And. SE5->E5_SITUACA <> "C" )  			
				
				If ( SE5->E5_TIPODOC == "VL" .or. SE5->E5_TIPODOC == "CP" .or. SE5->E5_TIPODOC == "BA" )   
					nDesconto 	+= SE5->E5_VLDESCO 
					nMultaPaga	+= SE5->E5_VLMULTA
					nJurosPago	+= SE5->E5_VLJUROS
					nValorPago	+= SE5->E5_VALOR 
				
				ElseIf SE5->E5_TIPODOC == "ES"
					nDesconto	:= nDesconto	-	SE5->E5_VLDESCO
					nMultaPaga 	:= nMultaPaga	-	SE5->E5_VLMULTA
					nJurosPago  := nJurosPago	-	SE5->E5_VLJUROS
					nValorPago 	:= nValorPago	-	SE5->E5_VALOR
				EndIf
			EndIf
			
			SE5->(dbskip())
		End
	
	    If ( nJurosPago > 0 )  
	    	nJuros := nJurosPago
	    Else    
	    	dBaixa 	:= If( Empty( SE1->E1_BAIXA ), dDataBase, SE1->E1_BAIXA )
	     	nJuros 	:= faJuros( SE1->E1_VALOR,SE1->E1_SALDO, SE1->E1_VENCTO, SE1->E1_JUROS, SE1->E1_PORCJUR, SE1->E1_MOEDA , SE1->E1_EMISSAO , dBaixa, If( cPaisLoc == "MEX", 0, SE1->E1_TXMOEDA), SE1->E1_BAIXA ,,"SE1")
		EndIf            
	
		If ( If( Empty( SE1->E1_BAIXA ), dDataBase, SE1->E1_BAIXA ) > SE1->E1_VENCREA )
			
			If cMvJurTipo == "L" .and. lLojxRMul .and. Empty( SE1->E1_BAIXA )  .and. nMultaPaga == 0
				
				/*BEGINDOC
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³So calcula o valor da multa, caso não tenha havido multa paga     ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				ENDDOC*/
				
			    nMulta :=  LojxRMul( , , ,SE1->E1_SALDO, SE1->E1_ACRESC, SE1->E1_VENCREA, dBaixa , , SE1->E1_MULTA, ,;
		  					 SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA, SE1->E1_TIPO, SE1->E1_CLIENTE, SE1->E1_LOJA, "SE1" )   
			Else
				nMulta := if( !Empty( SE1->E1_BAIXA ) .and. !Empty(nMultaPaga), nMultaPaga, SE1->E1_MULTA )
			EndIf
		Else
			nMulta := nMultaPaga
		EndIf 
    EndIf  
    
    RestArea(aArea)	
    
Return  {nValorPago, nDesconto, nMulta, nJuros}

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsUpdImp
Funcao generica responsavel por atualizar os campos de impostos de um titulo a partir
de uma NF emitida. Para isto, utiliza-se das funcoes de calculo de impostos padrao do
modulo Fiscal (Localizado)

@param cDoc - Nro Documento Fiscal
	   cSerie = Serie do Documento Fiscal
	   	
@author  Cesar A. Bianchi
@version P10
@since 	 14/01/2011
@return Nil
/*/
//-------------------------------------------------------------------------------------
Function ClsUpdImp(cDoc,cSerie)
Local aArea 	:= getArea()
Local cQuery	:= ""
Local aTotais	:= Array(6)
//Local aBases	:= Array(6)
Local cCondF	:= ClsCondNF()
Local nVlrTit	:= 0
Local nVlrIte	:= 0
Default cDoc 	:= ""
Default cSerie  := ""

BeginTran()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona os titulos que estao associados a NF gerada,³
//³Buscando pelos respectivos itens da FRK               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF !Empty(cDoc) .and. !Empty(cSerie)
	cQuery := " SELECT DISTINCT FRK.FRK_NOTA, FRK.FRK_SERIE, FRK.FRK_NUMPRO, FRK.FRK_NFITEM, "
	cQuery += " SE1.E1_PREFIXO, SE1.E1_NUM, SE1.E1_TIPO, SE1.E1_PARCELA, "
	cQuery += " SD2.R_E_C_N_O_ RECSD2 "
	cQuery += " FROM "
	cQuery += RetSqlName('FRK') + " FRK, " + RetSqlName('SE1') + " SE1, " + RetSqlName('SD2') + " SD2 "
	cQuery += " WHERE SE1.E1_FILIAL = '" + xFilial('SE1') + "'"
	cQuery += " 	AND FRK.FRK_FILIAL = '" + xFilial('FRK') + "'"
	cQuery += " 	AND SD2.D2_FILIAL = '" + xFilial('SD2') + "'"
	cQuery += " 	AND SD2.D2_DOC = '" + cDoc + "'"
	cQuery += " 	AND SD2.D2_SERIE = '" + cSerie + "'"
	cQuery += " 	AND FRK.FRK_NOTA = SD2.D2_DOC "
	cQuery += " 	AND FRK.FRK_SERIE = SD2.D2_SERIE "
	cQuery += " 	AND FRK.FRK_NFITEM = SD2.D2_ITEM "
	cQuery += " 	AND SE1.E1_NUMPRO = FRK.FRK_NUMPRO "
   	cQuery += " 	AND SE1.E1_ITEPRO = FRK.FRK_ITEM "
   	cQuery += " 	AND SD2.D_E_L_E_T_ = ' ' "
   	cQuery += " 	AND FRK.D_E_L_E_T_ = ' ' "
   	cQuery += " 	AND SE1.D_E_L_E_T_ = ' ' "
   	cQuery := ChangeQuery(cQuery)
	iif(Select('QRYNF')>0,QRYNF->(dbCloseArea()),Nil)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),'QRYNF', .F., .T.)
   	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Para cada titulo localizado, posiciona na SD2 correspondente,³
	//³executa a funcao que busca os valores de impostos            ³
	//³e em seguida atualiza                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea('SD2')
	SD2->(dbSetOrder(1))
	dbSelectArea('SE1')
	SE1->(dbSetOrder(1))
	dbSelectArea('SF3')
	SF3->(dbSetOrder(6))
	SF3->(dbSeek(xFilial('SF3')+cDoc+cSerie))
	While QRYNF->(!Eof())
        
		//Posiciona na SD2
		SD2->(dbGoTo(QRYNF->(RECSD2)))
		
		//Coleta os valores de impostos da SD2 corrente
		aTotais[1] := Condicao(SD2->D2_VALIMP1,cCondF)
		aTotais[2] := Condicao(SD2->D2_VALIMP2,cCondF)
		aTotais[3] := Condicao(SD2->D2_VALIMP3,cCondF)
		aTotais[4] := Condicao(SD2->D2_VALIMP4,cCondF)
		aTotais[5] := Condicao(SD2->D2_VALIMP5,cCondF)
		aTotais[6] := Condicao(SD2->D2_VALIMP6,cCondF)
	    //Coleta os valores de base de impostos da SD2 corrente                        
		//aBases[1] := Condicao(SD2->D2_BASIMP1,cCondF)
		//aBases[2] := Condicao(SD2->D2_BASIMP2,cCondF)
		//aBases[3] := Condicao(SD2->D2_BASIMP3,cCondF)
		//aBases[4] := Condicao(SD2->D2_BASIMP4,cCondF)
		//aBases[5] := Condicao(SD2->D2_BASIMP5,cCondF)
		//aBases[6] := Condicao(SD2->D2_BASIMP6,cCondF)
		

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza os campos na SE1 com o valor proporcional ao titulo³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If SE1->(dbSeek(xFilial('SE1') + QRYNF->E1_PREFIXO + QRYNF->E1_NUM + QRYNF->E1_PARCELA + QRYNF->E1_TIPO ))
			//Obtem o valor do titulo abatendo os descontos. (Na hora de gravar sempre abate percentual do imposto pois titulo eh gerado com valor cheio SEMPRE)
			nVlrTit := SE1->E1_VALOR - SE1->E1_DESCONT - SE1->E1_DECRESC - SE1->E1_VLBOLSA - SE1->E1_VLFIES - SE1->E1_VLBOLP	
            
            //Obtem valor do item
            nVlrIte := SD2->D2_TOTAL
			RecLock("SE1",.F.)
						
			//ÚÄÄÄÄÄÄÄÄ¿
			//³Campo 01³
			//ÀÄÄÄÄÄÄÄÄÙ
			If SE1->(FieldPos("E1_VALIMP1")) > 0
				If Len(aTotais[1]) > 0
					SE1->E1_VALIMP1 := ClsCalcPro(nVlrIte,nVlrTit,aTotais[1,1,2]) 
					If SE1->(FieldPos("E1_BASIMP1")) > 0 .and. SE1->(FieldPos("E1_ALQIMP1")) > 0
						SE1->E1_BASIMP1 := nVlrTit - (nVlrTit * SF3->F3_ALQIMP1 / 100)
						SE1->E1_ALQIMP1 := SF3->F3_ALQIMP1
					EndIf	
				Endif
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄ¿
			//³Campo 02³
			//ÀÄÄÄÄÄÄÄÄÙ
			If SE1->(FieldPos("E1_VALIMP2")) > 0
				If Len(aTotais[2]) > 0
					SE1->E1_VALIMP2 := ClsCalcPro(nVlrIte,nVlrTit,aTotais[2,1,2]) 
					If SE1->(FieldPos("E1_BASIMP2")) > 0 .and. SE1->(FieldPos("E1_ALQIMP2")) > 0
						SE1->E1_BASIMP2 := nVlrTit - (nVlrTit * SF3->F3_ALQIMP2 / 100)
						SE1->E1_ALQIMP2 := SF3->F3_ALQIMP2
					EndIf	
				Endif
			EndIf

			//ÚÄÄÄÄÄÄÄÄ¿
			//³Campo 03³
			//ÀÄÄÄÄÄÄÄÄÙ
			If SE1->(FieldPos("E1_VALIMP3")) > 0
				If Len(aTotais[3]) > 0
					SE1->E1_VALIMP3 := ClsCalcPro(nVlrIte,nVlrTit,aTotais[3,1,2]) 
					If SE1->(FieldPos("E1_BASIMP3")) > 0 .and. SE1->(FieldPos("E1_ALQIMP3")) > 0
						SE1->E1_BASIMP3 := nVlrTit  - (nVlrTit * SF3->F3_ALQIMP3 / 100)
						SE1->E1_ALQIMP3 := SF3->F3_ALQIMP3
					EndIf	
				Endif
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄ¿
			//³Campo 04³
			//ÀÄÄÄÄÄÄÄÄÙ
			If SE1->(FieldPos("E1_VALIMP4")) > 0
				If Len(aTotais[4]) > 0
					SE1->E1_VALIMP4 := ClsCalcPro(nVlrIte,nVlrTit,aTotais[4,1,2]) 
					If SE1->(FieldPos("E1_BASIMP4")) > 0 .and. SE1->(FieldPos("E1_ALQIMP4")) > 0
						SE1->E1_BASIMP4 := nVlrTit - (nVlrTit * SF3->F3_ALQIMP4 / 100)
						SE1->E1_ALQIMP4 := SF3->F3_ALQIMP4
					EndIf	
				Endif
			EndIf
            
			//ÚÄÄÄÄÄÄÄÄ¿
			//³Campo 05³
			//ÀÄÄÄÄÄÄÄÄÙ
			If SE1->(FieldPos("E1_VALIMP5")) > 0
				If Len(aTotais[5]) > 0
					SE1->E1_VALIMP5 := ClsCalcPro(nVlrIte,nVlrTit,aTotais[5,1,2])  
					If SE1->(FieldPos("E1_BASIMP5")) > 0 .and. SE1->(FieldPos("E1_ALQIMP5")) > 0
						SE1->E1_BASIMP5 := nVlrTit - (nVlrTit * SF3->F3_ALQIMP5 / 100)
						SE1->E1_ALQIMP5 := SF3->F3_ALQIMP5
					EndIf	
				Endif
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄ¿
			//³Campo 06³
			//ÀÄÄÄÄÄÄÄÄÙ
			If SE1->(FieldPos("E1_VALIMP6")) > 0
				If Len(aTotais[6]) > 0
					SE1->E1_VALIMP6 := ClsCalcPro(nVlrIte,nVlrTit,aTotais[6,1,2]) 
					If SE1->(FieldPos("E1_BASIMP6")) > 0 .and. SE1->(FieldPos("E1_ALQIMP6")) > 0
						SE1->E1_BASIMP6 := nVlrTit - (nVlrTit * SF3->F3_ALQIMP6 / 100)
						SE1->E1_ALQIMP6 := SF3->F3_ALQIMP6
					EndIf
				EndIf
			EndIf
		EndIf
		
		SE1->(msUnlock())
		QRYNF->(dbSkip())
	EndDo
Else

EndIf
EndTran()
RestArea(aArea)
Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsCalcPro
Retorna qual o valor proporcional de imposto de um titulo, em relacao ao valor total de
imposto de um item de nota fiscal. (Apenas faz o calculo de proporcao, a partir do 
Valor Total do Item de NF, Valor do Titulo e Valor Total de Imposto do Item.
	   	
@author  Cesar A. Bianchi
@version P10
@since 	 18/01/2011
@return nPrcImp - Valor proporcional de imposto
/*/
//-------------------------------------------------------------------------------------
Static Function ClsCalcPro(nVlrItem,nVlrTit,nTotImp)
Local nPerc 		:= 0
Local nPrcImp 		:= 0
Default nVlrItem 	:= 0
Default nVlrTit 	:= 0
Default nTotImp 	:= 0

If nVlrItem > 0 .and. nVlrTit > 0 .and. nTotImp > 0
	If nVlrItem >= nVlrTit
		//Obtem qual o percentual do valor do titulo em relacao ao valor do item de NF
		nPerc := Round(nVlrTit*100/nVlrItem,2)
		
		//Obtem qual valor de imposto do titulo, em relacao ao percentual obtido.
		nPrcImp := Round(nTotImp * nPerc / 100,2)	
	EndIf
EndIf

Return nPrcImp


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsCondNF
Funcao generica que retorna qual a condicacao financeira "A Vista" do Educacional, criada
atraves da inicializacao da rotina Fini020 (MEX)
	   	
@author  Cesar A. Bianchi
@version P10
@since 	 17/01/2011
@return cCondFin - Codigo da condicao Financeira
/*/
//-------------------------------------------------------------------------------------
Function ClsCondNF()
Local cQuery := ""
Local aArea  := getArea()
Local cAlias := GetNextAlias()
Local cRet   := ""
Local lRetOk := .F.

While !lRetOk
	cQuery := "SELECT E4_CODIGO COD FROM " + RetSqlName("SE4") + " SE4 "
	cQuery += " WHERE SE4.E4_FILIAL = '" + xFilial('SE4') + "'"
	cQuery += " 	AND SE4.E4_COND = '00' "
	cQuery += " 	AND SE4.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	iif(Select(cAlias)>0,(cAlias)->(dbCloseArea()),Nil)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),cAlias, .F., .T.)
	
	cRet := (cAlias)->COD
	If Empty(cRet)
		Fi020CPag()
		Loop	
	Else
		lRetOk := .T.	
	EndIf
EndDo
	
RestArea(aArea)
Return cRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsPadr
Funcao generica que formata uma string no tamanho maximo do campo associado, para uso em 
tabelas que nao possuam dicionario de dados ou que estao alojadas em databases de outros 
sistemas. (Integracao Protheus x CorporeRM)
	   	
@author  Cesar A. Bianchi
@param	 cString - String a ser formatada
		 cField - Nome do campo que se deseja identificar o tamanho.
		 cTable - Nome da tabela associada ao campo pesquisado.
		 lRMDatabase - Indica se o campo pertence a base do CorporeRM
@version P10
@since 	 26/01/2011
@return  cString - String no tamanho definido.
/*/
//-------------------------------------------------------------------------------------
Function ClsPadr(cString,cTable,cField,lRmDataBase)
Local cRet	 := ""
Local aArea	 := getArea()
Local nAmbTOP := 0
Local nAmbCLASSIS := 0
Local nTam	 := 0
Default cString	:= ""
Default cField	:= ""
Default cTable	:= ""
Default lRmDataBase := .F.

If !Empty(cString) .and. !Empty(cField) .and. !Empty(cTable)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o campo/tabela pertencem a tabela do CorporeRM.³
	//³Se sim, entao ativa a conexao do Top com a Base da RM      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if lRmDataBase
		if _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)
			TCSetConn(nAmbCLASSIS)	
		Else
			Conout('WARNING: Error on connect RmDatabase. ClsPadr Function')
			Return ' '	
		EndIf
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Coleta o tamanho do campo de acordo com o definido no SGDB³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nTam := ClsTamCmp(cField,cTable)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Faz o Padr com o tamanho localizado³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cRet := Substr(cString,1,nTam)
	
	If lRmDataBase
		TCSetConn(nAmbTOP) 			//Seta a conexao do TOP com a base da Protheus
		TcUnLink(nAmbCLASSIS) 		//Finaliza a conexao do TOP com a base do Sistema RM
	EndIf
Else
	Return ' '
EndIf

RestArea(aArea)
Return alltrim(cRet)
                      
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsFieldPos
Funcao Generica responsavel por validar se um campo existe na tabela passada como parametro.
Esta funcao deve ser utilizada unica e exclusivamente nos fontes da integracao Protheus x Classis,
para validar se os campos existem em tabelas intermediarias (sem dicionario de dados) ou em tabelas
do banco de dados do CorporeRM (sem dicionario de dados)

@param  cTableName	Nome da tabela a ser pesquisado o campo
		cFieldName	Nome do campo a ser validado
	   
@author  Cesar A. Bianchi
@version P10
@since 	 17/02/11
@return  lRet - .T. Para campo existe / .F. para campo inexistente
/*/
//-------------------------------------------------------------------------------------
Function ClsFieldPos(cTable,cField)
Local aArea 	:= getArea()
Local cAlias 	:= getNextAlias()
Local cQuery 	:= ""
Local lMsSql  	:= "MSSQL"$Upper(TCGetDB())
Local lRet		:= .F.
Default cTable	:= ""
Default cField	:= ""

If lMsSql .and. !Empty(cTable) .and. !Empty(cField)
	cQuery := "SELECT COUNT(*) QTD FROM dbo.syscolumns campos, dbo.sysobjects tabelas "
	cQuery += " WHERE campos.name = '" + cField + "' AND tabelas.name = '" + cTable + "' "
	cQuery += " AND campos.id = tabelas.id "
Else
	cQuery := " SELECT COUNT(*) QTD FROM ALL_TAB_COLUMNS WHERE TABLE_NAME = '" + cTable + "' AND COLUMN_NAME = '" + cField + "' "
EndIf
iif(Select(cAlias)>0,(cAlias)->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), cAlias , .F., .F.)

lRet := (cAlias)->QTD > 0
(cAlias)->(dbCloseArea())

RestArea(aArea)
Return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsIsDev
Retorna TRUE caso o ambiente em execucao seja um ambiente de programacao. 
(Que possui a chave Encrypted definida no appserver.ini)

@protected   	
@author  Cesar A. Bianchi
@version P10
@since 	 02/02/2011
@return  lRet - .T. para ambiente de desenvolvimento, .F. para ambiente de cliente
/*/
//-------------------------------------------------------------------------------------
Function ClsIsDev()
Local lRet := .F.

lRet := GetSrvProfString("Encrypted","") == cSenhaEnc

Return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsVersion
Verifica se um campo de tabela intermediaria da integracao Protheus x TOTVS Educacional
esta apto para uso de acordo com a sua versao minima exigida na tabela INT_VERSION e a 
versao instalada do CorporeRM, alem do pais disponibilizado para utilizacao. 

Obs. Se a funcao for utilizada dentro do update U_UPDF011, entao faz a utilizacao de um 
"cache" para evitar problemas de performance (varias consultas consecutivas no BD da RM)
	   	
@author  Cesar A. Bianchi
@param	 cField - Nome do campo pesquisado
@version P10
@since 	 31/01/2011
@return  lRet - .T. para campo apto para uso, .F. para campo nao apto para uso.
/*/
//-------------------------------------------------------------------------------------
Function ClsVersion(cField)
Local lRet 	:= .F.
Local aArea := GetArea()
Local cVerRm:= ""
Local cVerMin:=""
Local cQuery:= ""
Local nAmbTop:= 0
Local nAmbClassis:= 0
Local cAlias := GetNextAlias()
Local lAmbDev:=	ClsIsDev()
Local lIsUpdF11 := alltrim(upper(FunName())) == "RPC"
Local nPos := 0
Local cPaisOri 	:= ""
Default cField 	:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Se esta executando via update, entao faz a consulta primeiro buscando no cache³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lIsUpdF11 .and. ValType(aVerCache) == "A"
	nPos := aScan(aVerCache,{|x| Alltrim(x[1] ) == cField})
	If nPos > 0
		cVerRm	:= aVerCache[nPos,2]
		cVerMin	:= aVerCache[nPos,3]
		cPaisOri:= aVerCache[nPos,4]
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca as versoes na base da RM (se for cache e nao encontrou entao tambem busca)³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nPos <= 0 .and. _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS) 
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem a versao instalada do corporeRM³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	if !lAmbDev .or. Empty(GetSrvProfString("VerMinRM",""))
		TCSetConn(nAmbCLASSIS)
		cQuery := "SELECT VERSAOMINIMA FROM GSISTEMA WHERE CODSISTCOMERCIAL = 'CN'"
		Iif(Select(cAlias)>0,(cAlias)->(dbCloseArea()),Nil)
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),cAlias, .F., .T.)
		cVerRM := substr((cAlias)->VERSAOMINIMA,1,5)
		(cAlias)->(dbCloseArea())
		TCSetConn(nAmbTOP)
		TcUnLink(nAmbCLASSIS)
	Else
	    /*Se for ambiente de desenvolvimento, pega a versao presente no ini do server.
	    Este tratamento eh uma alternativa aos programadores que necessitarem realizar debug
	    em um ambiente com versao X sem a necessidade de ter uma base do corpore nesta versao.*/
	    conout("  ")
	    conout("  ")
   	    conout("           ***********************************   ")
   	    conout("           *  WARNING: SISTEMA EM MODO DEBUG *   ")
   	    conout("           *  PARAMETRO 'VER_MIN_RM' LIGADO  *   ")
   	    conout("           *     CONTATE O SUPORTE TOTVS     *   ")
   	    conout("           ***********************************   ")
   	    conout("  ")
	    cVerRM := substr(GetSrvProfString("VerMinRM",""),1,5)
	    TCSetConn(nAmbTOP)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Obtem a versao minima do Campo na INT_VERSION³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    cQuery := "SELECT VER_MINIMA, VER_PAIS FROM INT_VERSION "
    cQuery += " WHERE VER_FIELDNAME = '" + cField + "'"
    cQuery += " AND (VER_PAIS = 'ALL' OR VER_PAIS = '" + cPaisLoc + "') "
	Iif(Select(cAlias)>0,(cAlias)->(dbCloseArea()),Nil)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),cAlias, .F., .T.)
	cVerMin  := substr((cAlias)->VER_MINIMA,1,5)
	cPaisOri := alltrim(upper((cAlias)->VER_PAIS))
	(cAlias)->(dbCloseArea())
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Se a consulta veio do update, entao grava o item buscado no array de cache³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lIsUpdF11 .and. ValType(aVerCache) == "A"
		aAdd(aVerCache,{cField,cVerRm,cVerMin,cPaisOri})
	EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz a comparacao DA VERSAO³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRet := cVerRM >= cVerMin

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Faz a comparacao DO PAIS³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRet
	lRet := iif(cPaisOri=="ALL",.T.,cPaisLoc == cPaisOri)
EndIf

RestArea(aArea)
Return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsRetAluName
Retorna o nome de um aluno passado como parametro o RA
	   	
@author  Cesar A. Bianchi
@param	 cNumRa - Registro Academico do Aluno
@version P10
@since 	 31/01/2011
@return  cRet - Nome do Aluno
/*/
//-------------------------------------------------------------------------------------
Function ClsRetAluName(cNumRa)
Local aArea 	:= GetArea()
Local cQuery	:= "" 
Local cAlias	:= getNextAlias()
Default cNumRa	:= ""

If alltrim(cNumRa) == "0"
	Return "Processo Seletivo"
EndIf

If !Empty(cNumRa)
	cQuery := " SELECT ALU_NOME FROM INT_ALUNO "
	cQuery += " WHERE ALU_COLIGADA = " + alltrim(Str(val(SM0->M0_CODIGO)))
	cQuery += " 	AND ALU_NUMRA = '" + cNumRa + "'"
	iif(Select(cAlias)>0,(cAlias)->(dbCloseArea()),Nil)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),cAlias, .F., .T.)
	cRet := alltrim((cAlias)->ALU_NOME)
	iif(Select(cAlias)>0,(cAlias)->(dbCloseArea()),Nil)
EndIf

RestArea(aArea)
Return cRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsAlqIss
Retorna a aliquota de ISS definida no parametro MV_ALIQISS
	   	
@author  Cesar A. Bianchi
@param	 Nil
@version P10
@since 	 18/07/2011
@return  nRet - Aliquota definida no SX6
/*/
//-------------------------------------------------------------------------------------
Function ClsAlqIss()
Local nRet 		:= 0
Local aArea 	:= getArea()

If !GetNewPar("MV_RMCLASS",.F.)
    //Se nao possui a integracao ligada, volta o proprio campo.
    Return M->ED_INTISS
Else
	If (cPaisLoc == "BRA" .Or. cPaisLoc == "PTG" .Or. cPaisLoc == "COL") .and. SED->(FieldPos('ED_INTISS')) > 0 //.and. alltrim(SED->ED_CALCISS) == "S"
	    nRet := GetNewPar("MV_ALIQISS",0)
    EndIf
EndIf

RestArea(aArea)
Return nRet


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} PxCUpdSED
Atualiza a SED com os conteudos da MV_ALIQISS
@param   Nil
@author  Cesar A. Bianchi
@param	 cField - Nome do campo pesquisado
@version P10
@since 	 18/07/2011
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Function ClsUpdSED()
Local cQuery := ""
Local aArea  := getArea()


If Select('SED')>0
	SED->(dbCloseArea())
EndIf
X31UpdTable('SED')
Sleep(2000)
dbSelectArea('SED')
SED->(dbSetOrder(1))
If SED->(FieldPos('ED_INTISS')) > 0
	cQuery := " UPDATE " + RetSqlName('SED') + " SET ED_INTISS = " + alltrim(str(GetNewPar("MV_ALIQISS",0))) 
	cQuery += " WHERE ED_FILIAL = '" + xFilial('SED') + "' "
	cQuery += " 	AND ED_CALCISS = 'S' "
	cQuery += " 	AND D_E_L_E_T_ = ' ' "
	If TcSqlExec(cQuery)<0
		Conout(TcSqlError())
	Else
		TcSqlExec("COMMIT")	
	EndIf
EndIf

RestArea(aArea)
Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsProcUpdParam
Dispara a funcao ClsUpdParam via mensagem "MsgRun"

@param   Nil
@author  Cesar A. Bianchi
@version P10
@since 	 16/08/2011
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Function ClsProcUpdParam()
	
MsgRun(STR0005,STR0006,{|| ClsUpdParam() })  //"Replicando dados da integração Protheus x Corpore"

If FunName() == "FINA010" .and. ValType(oDlg) == "O"
	oDlg:End()
	ClsViewPar('IMP')
EndIf

Return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsViewPar
Exibe a interface para visualizacao dos parametros de Impostos da integracao

@param   Nil
@author  Cesar A. Bianchi
@version P10
@since 	 16/08/2011
@return  Nil
/*/
//-------------------------------------------------------------------------------------
Function ClsViewPar(cType)
Local cQuery	:= ""
Local aArea 	:= getArea()
Local cAlias	:= getNextAlias()
Local aButtons	:= {}
Local cCmd		:= ""
Local cParName	:= ""
Local nLin		:= 25
Local nColSay	:= 08
Local nColGet	:= 50
Default cType 	:= "" 


If GetNewPar("MV_RMCLASS",.F.) .and. TcCanOpen('INT_PARAM')
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Define os botoes da EnchoiceButtons³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aAdd(aButtons,{'ENGRENAGEM', {|| ClsProcUpdParam() } ,  "Parametrização Int. Protheus x RM Classis"  ,  "Parametrização Int. Protheus x RM Classis"  }) // "Parametrização Int. Protheus x RM Classis" 
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a dialog³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oDlg:= MSDIALOG():Create()
	oDlg:cName     		:= "oDlg"
	oDlg:cCaption  		:= "Parametrização Int. Protheus x RM Classis"
	oDlg:nLeft     		:= 20
	oDlg:nTop      		:= 05
	oDlg:nWidth    		:= 300
	oDlg:nHeight   		:= 500
	oDlg:lShowHint 		:= .F.
	oDlg:lCentered 		:= .T.
	oDlg:bInit 			:= {|| EnchoiceBar(oDlg, {||( oDlg:End() )} , {||( oDlg:End() )} ,, aButtons ) }
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Busca os campos e legendas a serem exibidos³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If cType == "IMP"
		//Seleciona apenas parametros de impostos
		cQuery := "SELECT PAR_NOME, PAR_CONTENT, PAR_DESCRICAO, PAR_VALTYPE "
		cQuery += " FROM INT_PARAM "
		cQuery += " WHERE PAR_EMP = '" + alltrim(SM0->M0_CODIGO) + "'"
		cQuery += " AND PAR_TIPO = 'IMPOSTO' "
		iif(Select(cAlias)>0,(cAlias)->(dbCloseArea()),Nil)
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery),cAlias, .F., .T.)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Monta os objetos encontrados³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While (cAlias)->(!Eof())
			//Nome do Parametro
			cParName := alltrim((cAlias)->PAR_NOME )
			
			//Say 
			cCmd := "ClsPaintDlg(" + alltrim(str(nLin)) + "," + alltrim(str(nColSay)) + ",'SAY'" + ",'" + alltrim((cAlias)->PAR_DESCRICAO) + "','C')"
			&(cCmd)
			
			//Get
			cCmd := "ClsPaintDlg(" + alltrim(str(nLin-2)) + "," + alltrim(str(nColGet)) + ",'GET'" + ",'" + alltrim((cAlias)->PAR_CONTENT) + "','" + alltrim((cAlias)->PAR_VALTYPE) + "')"
			&(cCmd)
						
			//Proximo ITem			
			nLin += 20
			(cAlias)->(dbSkip())
		EndDo		
	EndIF
	
	oDlg:Activate()
Elseif GetNewPar("MV_RMCLASS",.F.) .and. !TcCanOpen('INT_PARAM')
	Aviso('Tabela não localizada','A tabela intermediaria de integração INT_PARAM não foi localizada neste ambiente. Execute o update de integração U_UPDF011 e tente novamente.',{'Voltar'})
EndIf

Return 

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsPaintDlg
Funcao que executa a pintura de uma Dialog de acordo com os parametros recebidos. Funcao
eh uma solucao paliativa pois a Macro execucao nao permite conteudos do tipo "@ 10,20 SAY 'AAA' OF oDLG)

@param   Nil
@author  Cesar A. Bianchi
@version P10
@since 	 16/08/2011
@return  Nil
@protected
/*/
//-------------------------------------------------------------------------------------
Function ClsPaintDlg(nLin,nCol,cType,cContent,nTypeCont)
Default cType := ""
Default nLin := 0
Default nCol := 0
Default cContent := ""

If !Empty(cType)
	If "SAY" $ cType
		@ nLin,nCol SAY alltrim(cContent) OF oDlg PIXEL
	Elseif "GET" $ cType
		If nTypeCont == "N"
			cContent := val(cContent)
		EndIf
		@ nLin,nCol MSGET oGet VAR cContent Of oDlg PIXEL READONLY WHEN .F.
	EndIF
EndIf

Return
       
//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsEncData(cOper)
Encrypita/Decripta um conteudo do LOG de updates

@param   Nil
@author  Cesar A. Bianchi
@version P10
@since 	 05/02/2012
@return  Nil
@protected
/*/
//-------------------------------------------------------------------------------------
Function ClsEncData(cString,cOper)
Local cRet := ''
Local nI := 1
Local nMax := 5
Default cString := ''
Default cOper := 'E'

cRet := cString
If !Empty(cString) .and. upper(substr(cOper,1,1)) == 'E'
	//Encrypta dados.
	cRet := Encode64(cRet)
	For nI:= 1 to nMax
		cRet := Embaralha(cRet,0)
	Next nI
Elseif !Empty(cString) .and. upper(substr(cOper,1,1)) == 'D'
	//Decrypta dados.
	For nI:= 1 to nMax
		cRet := Embaralha(cRet,1)
	Next nI
	cRet := Decode64(cRet)
EndIf

Return cRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsAvalLog
Avalia um arquivo de log enviado por cliente.

@param   Nil
@author  Cesar A. Bianchi
@version P10
@since 	 05/02/2012
@return  Nil
@protected
/*/
//-------------------------------------------------------------------------------------
User Function ClsAvalLog()
Local cPath := Space(300)	
Local aCores := UdpF011LegCo()
Local lOnlyErr
Local cDirDest := GetTempPath() + 'U_ClsAvalLog\'
Local aItens := {}
Local aFiles := {}
Local nOpc := 1
Local nI	:= 1
Local nTry := 0
Private aCmpBrw := {}
Private aCmpTRB := {}
//Compatibilidade
Private lCriouArea := .F. 
Private cArqTRB 	:= ""
Private cIndTRB1	:= ""
Private cIndTRB2	:= ""
Private oMark


	If ClsIsDev() .and. MyOpenSm0Ex()
		
		RpcSetType(3) 
		RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
		lMsFinalAuto := .F.
		
		//Sobe um novo arquivo de apoio.
		UpdF11TRB()
		dbSelectArea('TRB')
		TRB->(dbSetOrder(1))
		
		//Dialog
		oDlgLOG:= MSDIALOG():Create()
		oDlgLOG:cName     		:= "ODlgLOG"
		oDlgLOG:cCaption  		:= STR0056 //"Integracao Protheus x RM Classis - Event Update Log"
		oDlgLOG:nLeft     		:= 0
		oDlgLOG:nTop      		:= 0
		oDlgLOG:nWidth    		:= 1200
		oDlgLOG:nHeight   		:= 850
		oDlgLOG:lShowHint 		:= .F.
		oDlgLOG:lCentered 		:= .T. 
		
		//Arquivo de LOG
		oBoxPar:= TGROUP():Create(oDlgLOG)
		oBoxPar:cName 	   		:= "oBoxPar"
		oBoxPar:cCaption  		:= STR0057 //"Arquivo de Log"
		oBoxPar:nLeft 	   		:= 7
		oBoxPar:nTop  	   		:= 7
		oBoxPar:nWidth 	   		:= 800
		oBoxPar:nHeight 		:= 45
		oBoxPar:lShowHint   	:= .F.
		oBoxPar:lReadOnly    	:= .F.
		oBoxPar:Align        	:= 0
		oBoxPar:lVisibleControl := .T.
        
	    aItens := {STR0058,STR0059} /*'Eventos de Erro','Todos os Eventos'*/
    	oRadio := TRadMenu():New (08,500,aItens,,oDlgLOG,,,,,,,,70,12,,,,.T.) 
	    oRadio:bSetGet := {|u|Iif (PCount()==0,nOpc,nOpc:=u)}

		//Get Arquivo de Log
		oGetPath:= TGET():Create(oDlgLOG)
		oGetPath:cName 	 		:= "oGetPath"
		oGetPath:nLeft 	 		:= oBoxPar:nLeft + 20
		oGetPath:nTop 		 	:= oBoxPar:nTop + 15
		oGetPath:nWidth 	 	:= oBoxPar:nWidth - 40
		oGetPath:nHeight 	 	:= 20
		oGetPath:lShowHint 		:= .F.
		oGetPath:lReadOnly 		:= .F.
		oGetPath:Align 	 		:= 0
		oGetPath:lVisibleControl:= .T.
		oGetPath:lPassword 		:= .F.
		oGetPath:lHasButton		:= .F. 
		oGetPath:cVariable 		:= "cPath"
		oGetPath:bSetGet 	 	:= {|u| If(PCount()>0,cPath:=u,cPath)}
		oGetPath:Picture   		:= "@!"
		oGetPath:bWhen     		:= {|| .T.}
		oGetPath:bChange		:= {|| .T.}
		
		//Procurar
		oBtnSeek:= TButton():Create(oDlgLOG)
		oBtnSeek:cName 		:= "oBtnSeek"
		oBtnSeek:cCaption 	:= "Procurar"
		oBtnSeek:nLeft 		:= oBoxPar:nLeft  + oBoxPar:nWidth + 15
		oBtnSeek:nTop  		:= oBoxPar:nTop + 5
		oBtnSeek:nWidth    	:= 80
		oBtnSeek:nHeight 	:= 40
		oBtnSeek:lShowHint 	:= .F.
		oBtnSeek:lReadOnly 	:= .F.
		oBtnSeek:Align 		:= 0
		oBtnSeek:bAction 	:= {|| cPath := cGetFile('Protheus ZIP (*.mzp)|*.MZP|CodeBase (*.dbf)|*.DBF|Ctree (*.dtc)|*.DTC',STR0060,,,.T.,GETF_ONLYSERVER)}
		
		//Processar
		oBtnImp:= TButton():Create(oDlgLOG)
		oBtnImp:cName 		:= "oBtnImp"
		oBtnImp:cCaption 	:= STR0061 //"Importar"
		oBtnImp:nLeft 		:= oBtnSeek:nLeft + oBtnSeek:nWidth + 15
		oBtnImp:nTop  		:= oBtnSeek:nTop
		oBtnImp:nWidth    	:= 80
		oBtnImp:nHeight 	:= 40
		oBtnImp:lShowHint 	:= .F.
		oBtnImp:lReadOnly 	:= .F.
		oBtnImp:Align 		:= 0
		oBtnImp:bAction 	:= {|| iif(!Empty(cPath),MsgRun(STR0062,STR0063,{|| ClsLoadLog(cPath,nOpc=1,cDirDest) }),NIl)  } //"Aguarde ... Convertendo arquivo de LOGs."
        
		//Monta a GetDados
		oMark := MsSelect():New("TRB",,,aCmpBrw,,/*cMarca*/,{30,02,400,590},,,oDlgLOG,,aCores)
		oMark:oBrowse:bldblclick := {|| OpenFiles(cDirDest) }
		
		//Monta a GetDados
		oDlgLOG:Activate()
		
		//Mata o arquivo de apoio
		UpdF11DelTRB()
		
		//Mata arquivos gerados.
		aFiles := Directory(cDirDest+'*.*',"HSD")
		
		For nI := 1 to len(aFiles)
			For nTry := 1 to 3
				If FErase(cDirDest+aFiles[nI,1]) == -1
					exit
				EndIf			
			Next nTry		
		Next nI
		
		
	Else
		Final("Invalid Protected Call.") 
	EndIf	
	
Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsLoadLog
Abre o arquivo de log do cliente, decodifica o script executado  e o transforma em arquivos .sql e .txt, 
carregado a MsSelect da ClsAvalLog

@param   Nil
@author  Cesar A. Bianchi
@version P10
@since 	 05/02/2012
@return  Nil
@protected
/*/
//-------------------------------------------------------------------------------------
Static Function ClsLoadLog(cPath,lOnlyErr,cDir)
Local cFileName := ""
Local lIsMzp	:= .F.
Local cDecomMZP	:= GetSrvProfString("StartPath","") 
Local aAux		:= {}
Local nI		:= 1
Default cPath := ""
Default lOnlyErr := .F.
    
    //Se for arquivo MZP, descomprime e salva na system
	lIsMzp := upper(substr(cPath,len(cPath)-3,4)) = ".MZP"
	If lIsMzp
		cDecomMZP += iif(substr(cDecomMZP,len(cDecomMZP),1)="\","","\") + 'UPDFIN11_MZP\' 	//Monta diretorio de descompactacao
		MakeDir(cDecomMZP)																	 	//Cria diretorio de descompactacao		
		Sleep(500)                                                                             	//Aguarda criar o diretorio
		If MsDecomp(cPath,cDecomMZP,"SILVANA")											 		//Descompacta	
			aAux := Directory(cDecomMZP+"*.*")												 	//Coleta o conteudo descompactado
			For nI := 1 to len(aAux)													 		//Busca pelo dbf/dtc descompactado
				If ".DTC" $ alltrim(Upper(aAux[nI,1])) .or. ".DBF" $ alltrim(Upper(aAux[nI,1]))
					cPath := cDecomMZP + alltrim(aAux[nI,1])
					exit
				EndIf
			Next nI
		Else
			MsgStop(STR0064) //'Erro no interpretador MZP.'
		EndIf
	EndIf


	If Select('TRB')>0 .and. ClsIsDev() .and. !Empty(cPath)    
	    CursorWait()
		//Abre o arquivo de apoio definido no path
		If ".DTC" $ alltrim(upper(cPath)) .or. ".DBF" $ alltrim(upper(cPath))
			If Select('TRC') > 0
				TRC->(dbCloseArea())			
			EndIf
			
			dbUseArea(.T.,,alltrim(cPath),"TRC",.F.)
			dbSelectArea('TRC')
			TRC->(dbGoTop())
			While !TRC->(Eof())
				If !("*" $ alltrim(TRC->TRB_OBJ)) .or. "INFO" $ alltrim(TRB->TRB_OPER)
					If lOnlyErr .and. alltrim(TRC->TRB_STATUS) != '2'
						TRC->(dbSkip())
						loop					
					EndIf
					
					//Nao gera em disco arquivo referente a transcaoes "INFO"
					cFileName := alltrim(TRC->TRB_OBJ)+"_"+alltrim(TRC->TRB_OPER)+"_"+alltrim(str(Randomize(1,500)))
					RecLock('TRB',.T.)
					TRB->TRB_EMP	:= TRC->TRB_EMP
					TRB->TRB_FIL	:= TRC->TRB_FIL
					TRB->TRB_STATUS	:= TRC->TRB_STATUS
					TRB->TRB_OBJ	:= TRC->TRB_OBJ
					TRB->TRB_OPER	:= TRC->TRB_OPER
					TRB->TRB_MSGLOG	:= TRC->TRB_MSGLOG
					TRB->TRB_SCRIPT	:= alltrim(TRC->TRB_SCRIPT) 	//ClsFileSql(TRC->TRB_COD,ClsEncData(TRC->TRB_SCRIPT,'D'),cFileName+"_Script.sql",cDir)
					TRB->TRB_SQLERR	:= alltrim(TRC->TRB_SQLERR)	//ClsFileSql(TRC->TRB_COD,ClsEncData(TRC->TRB_SQLERR,'D'),cFileName+"_TopRet.txt",cDir)
					TRB->TRB_COD	:= TRC->TRB_COD
					TRB->TRB_DATA	:= TRC->TRB_DATA
					TRB->TRB_HORA	:= TRC->TRB_HORA					
					TRB->TRB_SQLVRS := TRC->TRB_SQLVRS
					TRB->TRB_INTVRS := TRC->TRB_INTVRS					
					TRB->(msUnlock())
				EndIF
				TRC->(dbSkip())
			EndDo
			TRB->(dbGoTop())
			oMark:oBrowse:Refresh()
		Else
			MsgStop(STR0065) //'Extensao de arquivo invalida. Utilize arquivos DBF/DTC'
		EndIf
		CursorArrow()			
	EndIF
	
	//Se foi arquivo MZP, mata o diretorio compactado
	If lIsMzp
		If Select('TRC') > 0
			TRC->(dbCloseArea())
		EndIf
		aAux := Directory(cDecomMZP+"*.*")												 	//Coleta o conteudo descompactado
		For nI := 1 to len(aAux)													 		//Busca pelo dbf/dtc descompactado
			FErase(cDecomMZP+aAux[nI,1])
		Next nI
	EndIf
Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsFileSql
Gera um arquivo .sql ou .txt de acordo com os parametros recebidos

@param   Nil
@author  Cesar A. Bianchi
@version P10
@since 	 05/02/2012
@return  Nil
@protected
/*/
//-------------------------------------------------------------------------------------
Static Function ClsFileSql(cOperCod,cTexto,cFileDest,cDir)
Local nHandle := 0
Default cFileDest := ""
Default cDir := ""

	If !Empty(cFileDest)
		
		//Cria o diretorio de destino(se nao existir)
		If !ExistDir(cDir)
			MakeDir(cDir)
		EndIf
		
		//Verifica se o arquivo de destino existe. Caso positivo, entao apaga-o
		If File(cDir+cFileDest)
			FErase(cDir+cFileDest)
			Sleep(1000)
		EndIf

		nHandle := FCREATE(cDir+cFileDest)
	   	Sleep(300)
		If nHandle = -1
		   conout(STR0066 + " ("+cDir+cFileDest+" - " + Str(Ferror())) //"Erro ao criar arquivo"
		Else
		   FWrite(nHandle,cTexto)
		   Sleep(300)
		   FClose(nHandle)
		   Sleep(300)
		EndIF
	EndIF
Return cDir+cFileDest

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} MyOpenSM0Ex
Abre o arquivo SMO em modo exclusivo

@param   Nil
@author  Desconhecido
@version P10
@since 	 05/02/2012
@return  Nil
@protected
/*/
//-------------------------------------------------------------------------------------
Static Function MyOpenSM0Ex() 

Local lOpen := .F. 
Local nLoop := 0 

For nLoop := 1 To 20  
	dbUseArea(.T.,, "sigamat.emp", "SM0", .F., .F. ) 	
	If !Empty(Select("SM0" ) ) 
		lOpen := .T. 
		dbSetIndex("sigamat.ind") 
		Exit	
	EndIf
	Sleep(500) 
Next nLoop

If !lOpen
	Aviso(STR0067) //"Nao foi possivel a abertura da tabela de empresas de forma exclusiva !"
EndIf

Return(lOpen)

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} OpenFiles()
Abre um arquivo passado como parametro

@param   Nil
@author  Desconhecido
@version P10
@since 	 05/02/2012
@return  Nil
@protected
/*/
//-------------------------------------------------------------------------------------
Static Function OpenFiles(cDir)
Local cFileScrpt:= ""
Local cFileTop	:= ""
Local cFileName := ""
    
	//Monta o nome random para o arquivo
	cFileName := alltrim(TRB->TRB_OBJ)+"_"+alltrim(TRB->TRB_OPER)+"_"+alltrim(str(Randomize(1,500)))
    
	If MsgYesNo(STR0068) //'Deseja visualizar o retorno enviado pelo TopConnect'
		cFileTop := ClsFileSql(TRB->TRB_COD,ClsEncData(TRB->TRB_SQLERR,'D'),cFileName+"_TopRet.txt",cDir)
		shellExecute("Open",cFileTop," /k dir", "C:\", 1 )
	EndIf
   
	If MsgYesNo(STR0069) //'Deseja abrir o script SQL de integração executado no cliente'
		cFileScrpt := ClsFileSql(TRB->TRB_COD,ClsEncData(TRB->TRB_SCRIPT,'D'),cFileName+"_Script.sql",cDir)	
		shellExecute("Open",cFileScrpt," /k dir", "C:\", 1 )
	EndIf

Return

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsTamX3
Retorna uma String com o tamanho de um determinado campo da SX3

@param cFieldName
@author  TOTVS
@version P11
@since 	 21/03/2013
@return cTam
/*/
//-------------------------------------------------------------------------------------
Function ClsTamX3(cFieldName,cDefaultLen)
Local cRet := ""
Default cFieldName := ""
Default cDefaultLen := "1"

cRet := cDefaultLen
If !Empty(cFieldName)
	cRet := alltrim(str(TamSx3(cFieldName)[1]))
EndIf

Return cRet



//-------------------------------------------------------------------------------------
/*/{Protheus.doc} CNTCXARM
Busca a conta caixa padrão como esta configurada no RM

@param cNumLiq - valor do titulo original na liquidação
@author  TOTVS
@version P11
@since 	 21/03/2013
@return cCntCxa - Conta Caixa
/*/
//-------------------------------------------------------------------------------------
Function CNTCXARM(cNumLiq)
Local cTitOrig	:= ""
Local cPreOrig	:= ""
Local cParOrig	:= ""
Local cTipOrig	:= ""
Local cTexto		:= ""
Local cCtaCxa		:= ""
Local cNRDOC		:= ""
Local cColig		:= ""
Local cIDhab		:= ""
Local cCodCli		:= ""
Local cCodServ	:= ""
Local cIdLan		:= ""
Local nAmbTop 	:= 0
Local nAmbCLASSIS	:= 0
Local lOk			:= .F.
Local aTipCurs	:= {}

Local aArea		:= getArea()

lOk := _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)

	if lOk	
		//Seta a conexao do TOP com a base do Corpore
		TCSetConn(nAmbTOP)
		
		//Localizando o titulo original
		dbSelectArea('SE5')
		SE5->(dbSetOrder(10))//E5_FILIAL+E5_DOCUMEN
		If SE5->(dbSeek(xFilial('SE5')+cNumLiq))
			cTitOrig := SE5->E5_NUMERO
			cPreOrig := SE5->E5_PREFIXO
			cParOrig := SE5->E5_PARCELA
			cTipOrig := SE5->E5_TIPO
		EndIf
		
		//Localizando o numero do documento
		/*dbSelectArea('SE1')
		SE1->(dbSetOrder(1))//E1_FILIAL+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
		If SE1->(dbSeek(xFilial('SE1')+cPreOrig+cTitOrig+cParOrig+cTipOrig))
			cNRDOC := SE1->E1_NRDOC
		
		EndIf*/
		
		TCSetConn(nAmbTOP)
		
		TcUnLink(nAmbCLASSIS)
		
		aTipCurs := CLSTIPCUR(cPreOrig,cTitOrig,cParOrig,cTipOrig)
		cNRDOC := aTipCurs [1]
		cColig := aTipCurs [2]
		cIDhab := aTipCurs [3]
		cCodCli := aTipCurs [4]
		cCodServ := aTipCurs [5]
		cIdLan := aTipCurs [6]
		cCodFil := aTipCurs [7]
		CTipCurs := aTipCurs [8]
					
		lOk := _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)
						
		TCSetConn(nAmbCLASSIS)
		
		
		TCSetConn(nAmbCLASSIS)
		
		//Verificando o conteudo do parametro
		cQuery := "SELECT TEXTO FROM SPARAM "
		cQuery += "WHERE CODCOLIGADA = " + str(cColig) + " "
		cQuery += "AND CODFILIAL = " + str(cCodFil) + " "
		cQuery += "AND CODTIPOCURSO = " + str(CTipCurs) + " "
		cQuery += "AND ID = 'TIPOCXA' " 
		iif(Select('TCQLIQ')>0,TCQLIQ->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQLIQ", .F., .T.)
		cTexto := alltrim(TCQLIQ->TEXTO)
		
		//Pegando o valor da conta caixa de acordo com o parametro configurado na RM
		Do Case
		Case cTexto == "D"
			cQuery := "SELECT TEXTO FROM SPARAM "
			cQuery += "WHERE CODCOLIGADA = " + str(cColig) + " " 
			cQuery += "AND CODFILIAL = " + str(cCodFil) + " "
			cQuery += "AND CODTIPOCURSO = " + str(CTipCurs) + " "
			cQuery += "AND ID = 'CODCXA'"
			iif(Select('TCQLIQ')>0,TCQLIQ->(dbCloseArea()),Nil)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQLIQ", .F., .T.)
			cCtaCxa := TCQLIQ->TEXTO
			 
		Case cTexto == "R"
			cQuery := "SELECT FCFODEF.CODCOLCXA, FCFODEF.CODCXA FROM FCFO, FCFODEF " 
			cQuery += "WHERE FCFODEF.CODCOLCFO = FCFO.CODCOLIGADA " 
  			cQuery += "AND FCFODEF.CODCFO = FCFO.CODCFO " 
  			cQuery += "AND FCFO.CODCOLIGADA = " + str(cColig) + " "
  			cQuery += "AND FCFO.CODCFO = '" + cCodCli + "'"
			iif(Select('TCQLIQ')>0,TCQLIQ->(dbCloseArea()),Nil)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQLIQ", .F., .T.)
			cCtaCxa := TCQLIQ->CODCXA
		
		Case cTexto == "S"
			cQuery := "SELECT CODCOLCXA, CODCXA FROM SSERVICO "
			cQuery += "WHERE CODCOLIGADA = " + str(cColig) + " "
			cQuery += "AND CODSERVICO = '" + cCodServ + "' "
			iif(Select('TCQLIQ')>0,TCQLIQ->(dbCloseArea()),Nil)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQLIQ", .F., .T.)
			cCtaCxa := TCQLIQ->CODCXA
			
		Case cTexto == "P"
			cQuery := "SELECT SHABILITACAOFILIALPL.CODCOLCXA, SHABILITACAOFILIALPL.CODCXA FROM FLAN, SLAN, SPARCELA, SCONTRATO, SHABILITACAOFILIALPL "
			cQuery += "WHERE FLAN.CODCOLIGADA = " + str(cColig) + " "
  			cQuery += "AND FLAN.IDLAN = '" + cIdLan + "' "
  			cQuery += "AND SLAN.CODCOLIGADA = FLAN.CODCOLIGADA "
  			cQuery += "AND SLAN.IDLAN = FLAN.IDLAN "
  			cQuery += "AND SPARCELA.CODCOLIGADA = SLAN.CODCOLIGADA "
  			cQuery += "AND SPARCELA.IDPARCELA = SLAN.IDPARCELA "
  			cQuery += "AND SCONTRATO.CODCOLIGADA = SLAN.CODCOLIGADA "
  			cQuery += "AND SCONTRATO.RA = SPARCELA.RA "
  			cQuery += "AND SCONTRATO.CODCONTRATO = SPARCELA.CODCONTRATO "
  			cQuery += "AND SCONTRATO.IDPERLET = SPARCELA.IDPERLET "
  			cQuery += "AND SHABILITACAOFILIALPL.CODCOLIGADA = SCONTRATO.CODCOLIGADA "
  			cQuery += "AND SHABILITACAOFILIALPL.IDPERLET = SCONTRATO.IDPERLET "
  			cQuery += "AND SHABILITACAOFILIALPL.IDHABILITACAOFILIAL = SCONTRATO.IDHABILITACAOFILIAL "
		  	iif(Select('TCQLIQ')>0,TCQLIQ->(dbCloseArea()),Nil)
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQLIQ", .F., .T.)
			cCtaCxa := TCQLIQ->CODCXA
			
		EndCase
	EndIf
	
	iif(Select('TCQLIQ')>0,TCQLIQ->(dbCloseArea()),Nil)
	
	TCSetConn(nAmbTOP)
	
RestArea(aArea)
Return cCtaCxa


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} CLSTIPCUR
Busca o codigo da filial e o tipo do curso relacionados ao titulos do RM

@param cNumLiq - valor do titulo original na liquidação
@author  TOTVS
@version P11
@since 	 21/03/2013
@return cCntCxa - Conta Caixa
/*/
//-------------------------------------------------------------------------------------
Function CLSTIPCUR(cPreOrig,cTitOrig,cParOrig,cTipOrig)
Local cNRDOC		:= ""
Local cColig		:= ""
Local cIDhab		:= ""
Local cCodCli		:= ""
Local cCodServ	:= ""
Local cIdLan		:= ""
Local cIdParc		:= ""
Local cCodCont	:= ""
Local cCodBols	:= ""
Local nAmbTop 	:= 0
Local nAmbCLASSIS	:= 0
Local lOk			:= .F.

	lOk := _IntRMTpCon(@nAmbTOP,@nAmbCLASSIS)

	if lOk
		
		TCSetConn(nAmbTOP)
		
		cQuery := "SELECT E1_NRDOC FROM " + retsqlname('SE1') + " SE1 "
		cQuery += "WHERE E1_FILIAL = '" + xFilial('SE1') + "' "
		cQuery += "AND E1_PREFIXO = '" + cPreOrig + "' "
		cQuery += "AND E1_NUM = '" + cTitOrig + "' "
		cQuery += "AND E1_PARCELA = '" + cParOrig + "' "
		cQuery += "AND E1_TIPO = '" + cTipOrig + "' "
		cQuery := ChangeQuery(cQuery)
		iif(Select('TCQLIQ')>0,TCQLIQ->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQLIQ", .F., .T.)
		cNRDOC := TCQLIQ->E1_NRDOC
			
		//localizando os valores da coligada e IDHABILITACAOFILIAL
		cQuery := "SELECT TIT_COLIGADA,TIT_IDHABILITACAOFILIAL,TIT_CLIENTE,TIT_SERVICO,TIT_IDLAN,TIT_IDPARCELA FROM INT_TITULO "
		cQuery += "WHERE TIT_NRDOC = '" + alltrim(cNRDOC) + "' "  
		cQuery += "AND TIT_PREFIXO = '" + alltrim(cPreOrig) + "' "
		cQuery += "AND TIT_PARCELA = '" + alltrim(cParOrig) + "' "
		cQuery += "AND TIT_TIPO = '" + alltrim(cTipOrig) + "' "
		cQuery := ChangeQuery(cQuery)
		iif(Select('TCQLIQ')>0,TCQLIQ->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQLIQ", .F., .T.)
		cColig 	:= TCQLIQ->TIT_COLIGADA
		cIDhab 	:= TCQLIQ->TIT_IDHABILITACAOFILIAL
		cCodCli	:= TCQLIQ->TIT_CLIENTE
		cCodServ	:= TCQLIQ->TIT_SERVICO
		cIdLan		:= TCQLIQ->TIT_IDLAN
		cIdParc		:= TCQLIQ->TIT_IDPARCELA
		
		TCSetConn(nAmbCLASSIS)
		
		//Verificando o tipo do curso
		cQuery := "SELECT CODFILIAL, CODTIPOCURSO FROM SHABILITACAOFILIAL "
		cQuery += "WHERE CODCOLIGADA = " + str(cColig) + " "
		cQuery += "AND IDHABILITACAOFILIAL = " + str(cIDhab) + " "
		cQuery := ChangeQuery(cQuery)
		iif(Select('TCQLIQ')>0,TCQLIQ->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQLIQ", .F., .T.)
		cCodFil := TCQLIQ->CODFILIAL
		CTipCurs := TCQLIQ->CODTIPOCURSO
		
		//verificando se o Aluno possui bolsa relacionada a este contrato
		cQuery := "SELECT CODCONTRATO FROM SPARCELA "
		cQuery += "WHERE CODCOLIGADA = " + str(cColig) + " "
		cQuery += "AND IDPARCELA = " + str(cIdParc)
		iif(Select('TCQLIQ')>0,TCQLIQ->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQLIQ", .F., .T.)
		cCodCont := TCQLIQ->CODCONTRATO
		
		
		cQuery := "SELECT CODBOLSA FROM SBOLSAALUNO "
		cQuery += "WHERE CODCOLIGADA = " + str(cColig) + " "
		cQuery += "AND CODCONTRATO = '" + cCodCont + "'"
		iif(Select('TCQLIQ')>0,TCQLIQ->(dbCloseArea()),Nil)
		dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQLIQ", .F., .T.)
		cCodBols := TCQLIQ->CODBOLSA
		
		
	EndIf 
	
	iif(Select('TCQLIQ')>0,TCQLIQ->(dbCloseArea()),Nil)
	
	TCSetConn(nAmbTOP)
	
	TcUnLink(nAmbCLASSIS)
		
return {cNRDOC,cColig,cIDhab,cCodCli,cCodServ,cIdLan,cCodFil,CTipCurs,cCodBols}

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} CLSBOLVAL
Busca busca os valores da bolsa em tabelas da RM

@param cNumLiq - valor do titulo original na liquidação
@author  TOTVS
@version P11
@since   16/06/2014
@return cCntCxa - Conta Caixa
/*/
//-------------------------------------------------------------------------------------
Function CLSBOLVAL(cColigada,cIdLan)
Local cIDPARCELA 			:= ""
Local cVALIDADELIMITADA 	:= ""
Local cIDPERLET 			:= ""
Local cCODBOLSA 			:= ""
Local cVALOR 				:= ""
Local cVALORBAIXA 		:= ""
Local cVRTOTALBOLSAVALIDADELIM := ""


	cQuery := "SELECT SBOLSALAN.IDPARCELA cIDPARCELA, SBOLSA.VALIDADELIMITADA cVALIDADELIMITADA,SBOLSALAN.IDPERLET cIDPERLET,"
	cQuery += "SBOLSALAN.CODBOLSA cCODBOLSA,SBOLSALAN.VALOR cVALOR, SBOLSALAN.VALORBAIXA cVALORBAIXA,"
		cQuery += " (SELECT SUM(VALOR) FROM SBOLSALAN (NOLOCK)"
			cQuery += " WHERE SBOLSALAN.CODCOLIGADA = SBOLSA.CODCOLIGADA"
			cQuery += " AND SBOLSALAN.CODBOLSA = SBOLSA.CODBOLSA"
			cQuery += " AND SBOLSALAN.CODCOLIGADA = " + cCOLIGADA
			cQuery += " AND SBOLSALAN.IDLAN = " + cIDLAN
			cQuery += " AND SBOLSA.VALIDADELIMITADA = 0) VRTOTALBOLSAVALIDADELIM"
		cQuery += " FROM SBOLSA (NOLOCK), SBOLSALAN (NOLOCK)"
		cQuery += " WHERE SBOLSA.CODCOLIGADA = SBOLSALAN.CODCOLIGADA"
		cQuery += " AND SBOLSA.CODBOLSA = SBOLSALAN.CODBOLSA"
		cQuery += " AND SBOLSALAN.CODCOLIGADA = " + cCOLIGADA
		cQuery += " AND SBOLSALAN.IDLAN  = " + cIDLAN
		cQuery += " ORDER BY SBOLSA.VALIDADELIMITADA, SBOLSA.ORDEMPERDA"
		
	
	iif(Select('TCQBOL')>0,TCQBOL->(dbCloseArea()),Nil)	
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQBOL", .F., .T.)
	
	cIDPARCELA					:= TCQBOL->cIDPARCELA
	cVALIDADELIMITADA 		:= TCQBOL->cVALIDADELIMITADA
	cIDPERLET 					:= TCQBOL->cIDPERLET
	cCODBOLSA 					:= TCQBOL->cCODBOLSA
	cVALOR 					:= TCQBOL->cVALOR
	cVALORBAIXA 				:= TCQBOL->cVALORBAIXA
	cVRTOTALBOLSAVALIDADELIM	:= TCQBOL->VRTOTALBOLSAVALIDADELIM
	
		
		
return {cIDPARCELA,cVALIDADELIMITADA,cIDPERLET,cCODBOLSA,cVALOR,cVALORBAIXA,cVRTOTALBOLSAVALIDADELIM}


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} CLSCLIRM
Verifica se o cliente veio do RM

@param cCliente 	- Codigo do Cliente
		cloja		- loja do Cliente
@author  TOTVS
@version P11
@since   17/06/2014
@return lRet		- se o cliente ?RM
/*/
//-------------------------------------------------------------------------------------
Function CLSCLIRM(cCliente,cLoja)
Local aArea 	:= GetARea()
Local lRet		:= .F.

dbSelectArea("SA1")
dbSetOrder(1)
If DbSeek(FWFilial("SA1")+cCliente+cLoja)
	If AllTrim(SA1->A1_ORIGEM) == "S"
		lRet := .T.
	EndIf
EndIf

RestARea(aArea)
Return lRet


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} CLSCLIOP
Verifica se o cliente ?uma operadora de cartão de credito

@param cCliente 	- Codigo do Cliente
		cloja		- loja do Cliente
@author  TOTVS
@version P11
@since   17/06/2014
@return lRet		- se o cliente ?uma operadora de cartão de credito
/*/
//-------------------------------------------------------------------------------------
Function CLSCLIOP(cCliente,cLoja)

Local aArea		:= GetArea()
Local lRet			:= .F.
Local cCliOperCre	:= SuperGetMV("MV_CLIOPCR",,"") 

If !Empty(cCliOperCre)
	If SA1->(FieldPos(cCliOperCre)) > 0
		DbSelectArea("SA1")
		SA1->(DbGotop())
		SA1->(DbSetOrder(1))
		If SA1->(DbSeek(xFilial("SA1") + cCliente + cLoja))
			If &("SA1->"+AllTrim(cCliOperCre))
				lRet:=.T.
			EndIf
		Endif
	Endif
EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------------------------
/*/{Protheus.doc} CLSFILGES
Busca no DE/para de filiais a coligada e  filial relacionadas 

@param 		cPrFilial - Filial completada do Prohteus (Empresa,Unidade de Negocio, Filial)
			cGrupo - Grupo de empresas do Protheus
@author  	TOTVS
@version 	P11
@since 	 	11/08/2014	
@return 	cColigada - coligada relacionada ao Protheus
			cRmFilial - Filial RM relacionada ao Protheus
/*/
//-------------------------------------------------------------------------------------
Function CLSFILGES (cGrupo,cPrFilial)
local cQuery :=""
Local cColigada:=""
Local cRmFilial:=""

	cQuery := "Select GRP_COLIGADA,GRP_RMFILIAL FROM INT_GRUPOEMPRESA WHERE"
	cQuery += " GRP_GRUPO = '" + cGrupo + "'" 
	cQuery += " AND GRP_PRFILIAL = '" + cPrFilial + "'"
	
	iif(Select('TCQGRP')>0,TCQGRP->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQGRP", .F., .T.)
	cColigada := TCQGRP->GRP_COLIGADA
	cRmFilial := TCQGRP->GRP_RMFILIAL
	
	TCQGRP->(dbCloseArea())


return {cColigada,cRmFilial}


//-------------------------------------------------------------------------------------
/*/{Protheus.doc} ClsRetOrig
Busca no DE/para de filiais a coligada e  filial relacionadas 

@param 		cEntrada - Informação do titulo original a ser liquidado
@author  	TOTVS
@version 	P11
@since 	 	22/09/2014	
@return 	cRet -  a origem do titulo original
/*/
//-------------------------------------------------------------------------------------
function ClsRetOrig (cEntrada)
local cRet	:= ""
Local 	aArea 		:= GetArea()
local cTitulo		:= ''
local cPrefix		:= ''
local cPerc		:= ''
local cTipo		:= ''
local nTemp		:= 0
Local cQuery		:= ''

	nTemp	:= at("-",cEntrada)
	cPrefix := subSTR(cEntrada,0,nTemp-1)
	
	cEntrada:= subSTR(cEntrada,nTemp+1)
	nTemp	:= at("-",cEntrada)
	cTitulo := subSTR(cEntrada,0,nTemp-1)
	
	cEntrada:= subSTR(cEntrada,nTemp+1)
	nTemp	:= at("-",cEntrada)
	cPerc := subSTR(cEntrada,0,nTemp-1)
	
	cTipo:= subSTR(cEntrada,nTemp+1)

	cQuery := " SELECT E1_ORIGEM FROM " + retsqlname('SE1')
	cQuery += " WHERE E1_PREFIXO = '" + cPrefix + "'" 
	cQuery += " and E1_NUM ='" + cTitulo + "'" 
	cQuery += " and E1_PARCELA = '" + cPerc + "'"
	cQuery += " and E1_TIPO = '" + cTipo + "'"
	cQuery += " and D_E_L_E_T_ = ' '"
	
	iif(Select('TCQORI')>0,TCQGRP->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery), "TCQORI", .F., .T.)
	
	cRet := TCQORI ->E1_ORIGEM
	
	TCQORI->(dbCloseArea())

RestArea( aArea )
return cRet