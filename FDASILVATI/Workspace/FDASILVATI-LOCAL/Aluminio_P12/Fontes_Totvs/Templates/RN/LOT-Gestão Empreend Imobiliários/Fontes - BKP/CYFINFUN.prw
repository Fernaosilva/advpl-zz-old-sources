#Include "Rwmake.ch"
#include "TOPCONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CYFINFUN  ºAutor  ³ Marcel Yamamoto    º Data ³  26/05/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rdmake para utilizado quando existem varios pontos de entraº±±
±±º          ³ da com a mesma funcao                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Pto Entrada - FINA110 da rotina FINA110                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Pto Entrada - F200FIM da rotina FINA200                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Pto Entrada - SACI008 da rotina FINA070                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Template Function CYFINFUN()

Local _aArea		:=	GetArea()
Local _nPrxNum		:=	0
Local _lEmpresa		:=	.F.
Local _cPrefixo		:= 	""
Local _cNumTit		:=	""
Local _cParcela   	:=	""

RecLock("SE5",.F.)
SE5->E5_CYACRES	:= (SE5->E5_VLJUROS - SE1->E1_JUROS)
SE5->E5_CYCMP 	:= _nCYCMP
SE5->E5_CYCMJ 	:= _nCYCMJ
SE5->E5_CYCMFP 	:= _nCYCMFP
SE5->E5_CYCMFJ 	:= _nCYCMFJ
SE5->E5_CYCMATR	:= SE1->E1_CYCMATR
SE5->E5_CYPRINC	:= _nCYPRINC
SE5->E5_CYPRICE	:= _nCYPRICE
SE5->(MsUnLock())
                                                       

dbSelectArea("SE1")

_cPrefixo	:= 	SE1->E1_PREFIXO
_cNumTit	:=	SE1->E1_NUM
_cParcela   :=	SE1->E1_PARCELA

If !Empty(E1_CYPART)  // Verificar se sera esse campo para verificar se eh ou nao contrato de venda
	
	dbSelectArea("LEB")  // CONTRATOS - CABECALHO
	dbSetOrder(2)
	dbSeek(xFilial("LEB") + _cNumTit )
	
	dbSelectArea("LEC") // CONTRATO - ITENS
	dbSetOrder(1)
	dbSeek(xFilial("LEC") + LEB->LEB_PROPOS )
	Do While LEB->LEB_PROPOS == LEC->LEC_PROPOS
		
		_cCod	:=	LEC->LEC_IMOVEL
		_nValor	:=	SE1->E1_VALLIQ  * ( LEC->LEC_PESO / 100 )
		
		dbSelectArea("LE8")    // IMOVEIS
		dbSetOrder(1)
		dbSeek(xFilial("LE8") + _cCod )
		
		dbSelectArea("LE7")    // Participantes.
		dbSeek(xFilial("LE7") + LE8->LE8_PARTRE )
		Do While LE8->LE8_PARTRE == LE7->LE7_GRUPO
			_nValRat	:=	_nValor * (LE7->LE7_PARTIC / 100 )
			_lEmpresa	:=	.F.
			
			If !Empty(LE7->LE7_EMPRES)  // O Participante eh uma Empresa do Sistema
				
				_lEmpresa	:=	.T.
				_cEmpAtu	:=	SM0->M0_CODIGO
				_cFilAtu	:=	SM0->M0_CODFIL
				
				OpenSM0(LE7->LE7_EMPRES,LE7->LE7_EMPFIL)
				
				_cEmpDest	:=	SM0->M0_CODIGO
				_cFilDest	:=	SM0->M0_CODFIL
				_cNome		:=	Alltrim(SM0->M0_NOMECOM)
				_cNReduz	:=	Alltrim(SM0->M0_NOME)
				_cEnd		:=	Alltrim(SM0->M0_ENDENT) + " " + Alltrim(SM0->M0_COMPENT)
				_cMun		:=	Alltrim(SM0->M0_CIDENT)
				_cEst		:=	Alltrim(SM0->M0_ESTENT)
				_cCep		:=	Alltrim(SM0->M0_CEPENT)
				_cCGC		:=	Alltrim(SM0->M0_CGC)
				_cInsc		:=	Alltrim(SM0->M0_INSC)
				_cTel		:=	Alltrim(SM0->M0_TEL)
				_cFax		:=	Alltrim(SM0->M0_FAX)
				_cBairro	:=	Alltrim(SM0->M0_BAIRENT)
				_cNatureza	:=	""
				_cCContab	:=	""
				
				OpenSM0(_cEmpAtu, _cFilAtu)
				
				dbSelectArea("LFF")
				dbSetOrder(1)
				
				If dbSeek(xFilial("LFF") + LE7->LE7_EMPRES + LE7->LE7_EMPFIL )
					_nNumTit	:= Val(LFF->LFF_NUMTIT)
					_nPrxNum	:= Val(LFF->LFF_NUMTIT) + 1
					RecLock("LFF",.F.)
					LFF->LFF_NUMTIT	:=	Strzero(_nPrxNum,6)
					MsUnLock()
					
				Else
					RecLock("LFF",.T.)
					LFF->LFF_FILIAL		:=	xFilial("LFF")
					LFF->LFF_EMPRES	:=	LE7->LE7_EMPRES
					LFF->LFF_FILEMP		:=	LE7->LE7_EMPFIL
					LFF->LFF_NUMTIT		:=	"000001"
					MsUnLock()
					_nNumTit				:= Val(LFF->LFF_NUMTIT)
				EndIf
				
			Else	// Participantes sao da Empresa corrente.
				dbSelectArea("LFF")
				dbSetOrder(1)
				If dbSeek(xFilial("LFF") + SM0->M0_CODIGO + SM0->M0_CODFIL )
					_nNumTit	:= Val(LFF->LFF_NUMTIT)
					_nPrxNum	:= Val(LFF->LFF_NUMTIT) + 1
					RecLock("LFF",.F.)
					LFF->LFF_NUMTIT	:=	Strzero(_nPrxNum,6)
					MsUnLock()
					
				Else
					RecLock("LFF",.T.)
					LFF->LFF_FILIAL		:=	xFilial("LFF")
					LFF->LFF_EMPRES	:=	SM0->M0_CODIGO
					LFF->LFF_FILEMP		:=	SM0->M0_CODFIL
					LFF->LFF_NUMTIT		:=	"000001"
					MsUnLock()
					_nNumTit	:= Val(LFF->LFF_NUMTIT)
				EndIf
			EndIf
			
			dbSelectArea("SA2")   // Cadastro de Fornecedores.
			dbSetOrder(1)
			dbSeek(xFilial("SA2") + LE7->LE7_COD + LE7->LE7_LOJA )
			_cNome		:=	SA2->A2_NOME
			_cNomCli	:=	SA2->A2_NREDUZ
			_cNReduz	:=	SA2->A2_NREDUZ
			_cCGC		:=	SA2->A2_CGC
			_cInsc		:=	SA2->A2_INSCR
			_cCep       :=	SA2->A2_CEP
			_cEnd		:=	SA2->A2_END
			_cBairro	:=	SA2->A2_BAIRRO
			_cMun		:=	SA2->A2_MUN
			_cEst		:=	SA2->A2_EST
			_cTel		:=	SA2->A2_TEL
			_cFax		:=	SA2->A2_FAX
			_cPessoa	:=	"J"
			_cTipo		:=	SA2->A2_TIPO
			_cCond		:=	SA2->A2_COND
			_cNatureza	:=	SA2->A2_NATUREZ
			_cCContab	:=	SA2->A2_CONTA
			aParcela	:=	{}
			aParcela	:=	Condicao(_nValRat,_cCond,,dDataBase)
			
			// BUSCA A ULTIMA PARCELA
			_cQry := "SELECT MAX(E2_PARCELA) NPARC"
			_cQry += " FROM "+RetSqlName("SE2")+" E2"
			_cQry += " WHERE E2.E2_PREFIXO = '"+SE1->E1_PREFIXO+"'"
			_cQry += " AND E2.E2_NUM = '"+_cNumTit+"'"
			_cQry += " AND E2.D_E_L_E_T_ <> '*' AND E2.E2_MSFIL = '"+xFilial("LEB")+"'"
			dbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQry), "TRB2", .F., .T.)
			TRB2->(DbGoTop())
			_nNewParc := Strzero((Val(TRB2->NPARC)+1),3)
			TRB2->(DbCloseArea())
			
			lMsErroAuto := .F.
			
			// VERIFICA SE EXISTE O TIPO DE TITULO
			SX5->(DbSetOrder(1))	
			if !SX5->(DbSeek(xfilial("SX5")+"05"+SE1->E1_TIPO))		
				_cX5_DESCRI := "A DEFINIR"
		
				SX5->(DbSetOrder(1))	
				if SX5->(DbSeek(xfilial("SX5")+"24"+SE1->E1_TIPO))
			          _cX5_DESCRI := SX5->X5_DESCRI
				EndIf
		
			    Reclock("SX5",.T.)
			    SX5->X5_FILIAL := xfilial("SX5")
				SX5->X5_TABELA := "05"
				SX5->X5_CHAVE  := SE1->E1_TIPO
				SX5->X5_DESCRI := _cX5_DESCRI
				SX5->(MsUnlock())
			EndIf			
				
			aCampos := {}
			
			aCampos := {{"E2_FILIAL" 	,xFilial("SE2")		,Nil},;
						{"E2_PREFIXO"	,SE1->E1_PREFIXO	,Nil},;
						{"E2_NUM"		,_cNumTit			,Nil},;
						{"E2_PARCELA"	,_nNewParc			,Nil},;
						{"E2_TIPO"		,SE1->E1_TIPO		,Nil},;
						{"E2_NATUREZ"	,SE1->E1_NATUREZ	,Nil},;
						{"E2_FORNECE"	,LE7->LE7_COD		,Nil},;
						{"E2_LOJA"		,LE7->LE7_LOJA		,Nil},;
						{"E2_NOMFOR"	,SA2->A2_NREDUZ		,Nil},;	
						{"E2_EMISSAO"	,dDataBase			,Nil},;
						{"E2_VENCTO"	,aParcela[1,1]		,Nil},;
						{"E2_VENCREA"	,DataValida(aParcela[1,1]),Nil},;
						{"E2_VALOR"		,aParcela[1,2]		,Nil},;
						{"E2_HIST"		,SE1->E1_PREFIXO+" "+ SE1->E1_NUM+" "+ SE1->E1_PARCELA,Nil},;
						{"E2_CYNUM"		,SE1->E1_NUM		,Nil},;
						{"E2_CYPARC"	,SE1->E1_PARCELA	,Nil},;
						{"E2_CYSEQUE"	,SE5->E5_SEQ		,Nil}}
			
			MsExecAuto({|x,y|FINA050(x,y)},aCampos,3)
			
			SE2->(MsUnLock())
			
			if lMsErroAuto 
				Alert("Erro ao Gerar parcela no Contas a Pagar! (Pref/Num/Parc: " + SE1->E1_PREFIXO + "/" + _cNumTit + "/" + _nNewParc + ")") 	
				MostraErro()
			EndIf
			
			If _lEmpresa = .T.  // Grava no Contas a Receber na empresa participante.
				
				// Verifica se o cliente existe no destino
				cQry := "SELECT A1_CGC CGC, A1_COD CODCLI, A1_NREDUZ NREDUZ"
				cQry += " FROM "+"SA1"+LE7->LE7_EMPRES+"0"
				cQry += " WHERE D_E_L_E_T_ <> '*'"
				cQry += " AND A1_CGC = '"+_cCGC+"' "
				dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), "TRB_SA1", .T., .T.)
				_cCodCli	:=	TRB_SA1->CODCLI
				_cNomCli	:=	TRB_SA1->NREDUZ
				
				
				If TRB_SA1->(EOF()) .AND. TRB_SA1->(BOF())  // Nao existe o cliente cadastrado
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Pega o No. do Ultimo Recno do SA1³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					TRB_SA1->(dbCloseArea())
					cQry := "SELECT MAX(R_E_C_N_O_) ULTREG"
					cQry += " FROM "+"SA1"+LE7->LE7_EMPRES+"0"
					cQry += " WHERE D_E_L_E_T_ <> '*'"
					dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), "TRB_SA1", .F., .T.)
					nReg_SA1 := TRB_SA1->ULTREG + 1  // Soma 1 no ultimo recno
					TRB_SA1->(dbCloseArea())
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Pega o No. do Ultimo Codigo do SA1	  ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					TRB_SA1->(dbCloseArea())
					cQry := "SELECT MAX(A1_COD) ULTCOD"
					cQry += " FROM "+"SA1"+LE7->LE7_EMPRES+"0"
					cQry += " WHERE D_E_L_E_T_ <> '*'"
					dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), "TRB_SA1", .F., .T.)
					nCod_SA1 := Val(TRB_SA1->ULTCOD) + 1  // Soma 1 no ultimo codigo
					
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Insere o Registro no SA1 - Cadastro de Clientes³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					_cCodCli	:=	StrZero(nCod_SA1,6)
					cQry := "INSERT INTO "+"SA1"+LE7->LE7_EMPRES+"0"
					cQry += " ( A1_FILIAL, A1_COD, A1_LOJA, A1_NOME, A1_NREDUZ, A1_PESSOA, A1_TIPO, A1_CGC, A1_INSCR, A1_CEP, A1_END, A1_BAIRRO, A1_MUN, A1_EST, A1_TEL, A1_FAX, A1_COND, A1_NATUREZ, A1_CONTA, "
					cQry += " R_E_C_N_O_ ) "
					cQry += " VALUES ('  ', '"+_cCodCli+"', '01','"+_cNome+"', '"+_cNReduz+"','J','F', '"+_cCGC+"', '"+_cInsc+"', '"+_cCep+"', '"+_cEnd+"', '"+_cBairro+"' , '"+_cMun+"','"+_cEst+"', '"+_cTel+"','"+_cFax+"', '"+_cCond+"', '"+_cNatureza+"', '"+_cCContab+"',"
					cQry += " "+TRANSFORM(nReg_SA1,"9999999999")+" )"
					_cNomCli	:=	_cNReduz
					_cQuery	:= FCreate("QrySA1.Txt")
					FWrite(_cQuery,cQry)
					FClose(_cQuery)
					TCSQLExec(cQry)
					TCSQLEXEC("commit")
					SA1->(MsUnLock())
				EndIf
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Pega o No. do Ultimo Recno do SE1  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				TRB_SA1->(dbCloseArea())
				cQry := "SELECT MAX(R_E_C_N_O_) ULTREG"
				cQry += " FROM "+"SE1"+LE7->LE7_EMPRES+"0"
				cQry += " WHERE D_E_L_E_T_ <> '*'"
				dbUseArea(.T., "TOPCONN", TCGENQRY(,,cQry), "TRB_SE1", .F., .T.)
				nReg_SE1 := TRB_SE1->ULTREG + 1  // Soma 1 no ultimo recno
				TRB_SA1->(DbCloseArea())
				
				cQry := "INSERT INTO "+"SE1"+LE7->LE7_EMPRES+"0"
				cQry += " ( E1_FILIAL, E1_PREFIXO, E1_NUM, E1_PARCELA, E1_TIPO, E1_NATUREZ, E1_CLIENTE, E1_LOJA, E1_NOMCLI, E1_EMISSAO, E1_VENCTO, E1_VENCREA, E1_VALOR, E1_SALDO, E1_EMIS1, E1_SITUACA, E1_VENCORI, E1_MOEDA, E1_OCORREN, E1_STATUS, E1_FLUXO, E1_FILORIG, E1_MSEMP , E1_MSFIL, E1_VLCRUZ, E1_CYSEQUE, "
				cQry += " R_E_C_N_O_ ) "
				cQry += " VALUES ('  ', '"+SE1->E1_PREFIXO+"','"+"S"+StrZero(_nNumTit,5)+"','"+SE1->E1_PARCELA+"', '"+SE1->E1_TIPO+"','"+SE1->E1_NATUREZ+"', '"+_cCodCli+"', '01', '"+_cNomCli+"',"
				cQry += " '"+Dtos(dDataBase)+"',"
				cPict := "99999999999999.99"
				cQry += " '"+Dtos(aParcela[1,1])+"', "					// Vencimento
				cQry += " '"+Dtos(DataValida(aParcela[1,1]))+"', "		// Vencimento Real
				cQry += " "+TRANSFORM(aParcela[1,2],cPict)+", "		// Valor
				cQry += " "+TRANSFORM(aParcela[1,2],cPict)+", "		// Saldo
				cQry += " '"+Dtos(dDataBase)+"',"						// E1_Emiss1
				cQry += " '0','"+Dtos(aParcela[1,1])+"',"				// Situacao + VencOri
				cQry += " '1','0','A','S','01',"						// Moeda + Ocorrencia + Status + Fluxo + FilOrig
				cQry += " '"+_cEmpDest+"','"+_cFilDest+"',"      	    // MsFil + MsEmp
				cQry += " "+TRANSFORM(aParcela[1,2],cPict)+", "		// VlCruz
				cQry += " '"+SE5->E5_SEQ+"', "							// Sequencia Baixa
				cQry += " "+TRANSFORM(nReg_SE1,"9999999999")+" )"		// R_E_C_N_O
				_cQuery	:= FCreate("QrySE1.Txt")
				FWrite(_cQuery,cQry)
				FClose(_cQuery)
				TCSQLExec(cQry)
				TCSQLEXEC("commit")
				SE1->(MsUnLock())				
			Endif
			
			dbSelectArea("LE7")
			dbSkip()
		EndDo
		
		dbSelectArea("LEC")
		dbSkip()
	EndDo
	RestArea(_aArea)
	RecLock("SE1",.F.)
	SE1->E1_CYSEQUE	:=	SE2->E2_CYSEQUE
	MsUnLock()
//Else
//	Exit
EndIf

// Verifica se n existem mais parcelas em aberto para encerrar o contrato
// ou gerar parcela de residuo
        
dbSelectArea("LEB")  // CONTRATOS - CABECALHO
dbSetOrder(2)
dbSeek(xFilial("LEB") + _cNumTit )

// Beraldo 14/10/03
// Atualiza Status do Z7
dbSelectArea("LF7")  // PARCELAS DO CONTRATO 
dbSetOrder(2)
if dbSeek(xFilial("LF7") + _cPrefixo + LEB->LEB_PROPOS + _cParcela)
	if LF7->LF7_STATUS <> "R" .AND. LF7->LF7_STATUS <> "FR" .AND. LF7->LF7_STATUS <> "D" .AND. LF7->LF7_STATUS <> "FD"
		RecLock("LF7",.F.)
		LF7->LF7_STATUS := "F"
		LF7->(MsUnLock())
	EndIf
EndIf

If T_FlagFecha(LEB->LEB_PROPOS, LEB->LEB_CONTRA, .T.)
   T_StatusProposta(LEB->LEB_PROPOS,"5")
Endif   

Return()
