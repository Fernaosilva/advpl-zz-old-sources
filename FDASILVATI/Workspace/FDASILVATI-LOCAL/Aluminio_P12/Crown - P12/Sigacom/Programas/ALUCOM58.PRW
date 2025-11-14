#INCLUDE "PROTHEUS.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "TBICONN.CH"
 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ALUCOM58   ³AUTOR: ³Alex Borges (MRC)      ³DATA: ³ 17/07/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Rotina que verifica ausencia de aprovadores e altera as    ³±±
±±³          ³ alcadas. Projeto SEA II.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   ³17/07/14³ Chamado 301935                               ³±± 
±±³ Alex Borges   ³31/12/14³ Chamado 312259 Correção do Error Log quando a³±± 
±±³               ³        ³ tabela não possui registros.                 ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   ³22/12/15³ Chamado 336501. Para o aprovador Substituto  ³±± 
±±³               ³        ³ não permitir alterar seus grupos aprovacao   ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   ³22/01/16³ Chamado 339460. Ao transferir alçada não subs³±± 
±±³               ³        ³tituir alçada mas sim somar.                  ³±± 
±±³               ³        ³Do aprovador não excluir o saldo mensal ao    ³±± 
±±³               ³        ³entrar na ausencia.                           ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Ricardo Lima  ³22/12/16³ Chamado 353527. Ao transferir alçada deverá  ³±± 
±±³               ³        ³substituir a alçada e não somar.              ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Alex Borges   ³12/01/18³ Chamado 362811. Protheus 12. Gravação perfil ³±± 
±±³               ³        ³ de aprovação do aprovador substituto.        ³±± 
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


User Function ALUCOM58()  

Private aEmpresas := {} 

lAuto    := IIF(Select("SM0") > 0, .F., .T.)

IF lAuto
	CONOUT("INICIO EXECUCAO ALUCOM58 "+ Dtoc(MsDate())+" "+Time()) 
	// Busca o parametro para saber quais empresas irao ser processadas
	RpcSetType(03)
	RpcSetEnv("01","01") 
	aEmpresas   := CTBSplit(GETMV("CE_EMPRAUS"), ",")
	RpcClearEnv()	
Else
	aEmpresas     := CTBSplit(GETMV("CE_EMPRAUS"), ",")
	cEmprAnterior := cEmpAnt
	cFilAnterior  := cFilAnt
	_aArea        := GetArea()
EndIf	

For i:= 1 To Len(aEmpresas)
	cEmpr := aEmpresas[i]
	RpcSetType(03) // Nao consome licenca
	RpcSetEnv(cEmpr,"01") // Prepara ambiente
	Processa( { || 	ProcAusenc() } , "Verificando ausencia de todos os aprovadores...") // Para cada empresa processa a ausencia
   	RpcClearEnv() // Fecha Ambiente
Next i

if lAuto
	CONOUT("FIM EXECUCAO ALUCOM58 "+ Dtoc(MsDate())+" "+Time())   
Else
	RestArea(_aArea)
	RpcSetEnv(cEmprAnterior,cFilAnterior) //Restaura o ambiente do usuario
EndIf

Return

Static Function ProcAusenc()

// Processa Saida por ausencia
Processa( { || u_AusenSai() } )
                                
// Processa Volta por ausencia
Processa( { || u_AusenVol() } ) 

// Atualiza o Status da tabela PCG
Processa( { || u_AtuPCG() } ) 

Return


User Function AusenSai()

IncProc("Processando Aprovadores Ausentes - Alterando alçada e Limite...") 

_cQuery := "SELECT * "
_cQuery += "  FROM "+RetSqlName("PCD")
_cQuery += " WHERE '"+DtoS(Date())+"' BETWEEN PCD_DTINIC AND PCD_DTFIM "
_cQuery += "   AND PCD_STATUS = '1' "
_cQuery += "   AND D_E_L_E_T_ <> '*' "

_cQuery  := ChangeQuery(_cQuery)
DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBPCD", .F., .F. )

Do While TRBPCD->(!Eof())
	lRet := .T.
	
	IncProc("Processando Aprovadores Ausentes - Alterando alçada e Limite...") 
	
	Begin Transaction
	
	// INICIO - Alçada e Limite
	//Altera as alçadas e limite do aprovador substituto e do aprovador substituido.
	dbSelectArea("SAK")
	dbSetOrder(1)
	SAK->(DbGotop())
	//Busca informações do substituido
	If dbSeek(TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV)
		nAlcApr  := SAK->AK_LIMMAX 
		nLimApr  := SAK->AK_LIMITE
		cHierApr := SAK->AK_A_HIERA
		cSupApr  := SAK->AK_APROSUP
	EndIf
	dbSelectArea("SAK")
	SAK->(DbGotop())
	
	If dbSeek(TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV1)
		
		//Busca informações do substituto
		nAlcSub  := SAK->AK_LIMMAX 
		nLimSub  := SAK->AK_LIMITE
		cHierSub := SAK->AK_A_HIERA
		cSupSub  := SAK->AK_APROSUP
		
		//Atualiza o limite do aprovador
		RecLock("SAK",.F.)	
		/*SAK->AK_LIMMAX  := nAlcApr
		SAK->AK_LIMITE  := nLimApr*/ //Alex Borges - 22/01/16 - Chamado 339460
		//SAK->AK_LIMMAX  := SAK->AK_LIMMAX + nAlcApr // Ricardo Lima - 22/12/16 - Chamado 353527
		SAK->AK_LIMMAX  := nAlcApr
		SAK->AK_LIMITE  := SAK->AK_LIMITE + nLimApr
		SAK->AK_A_HIERA := cHierApr
		SAK->AK_APROSUP := cSupApr
			
		MsUnlock()
	
		nSCSSaldo := 0
		dDatRef := CTOD('01' + '/' + Str(MONTH(Date())) + '/' + Str(YEAR(Date())))
		cDatRef := DTOS(dDatRef)
				
		dbSelectArea("PCD")
		dbSetOrder(1)
		If dbSeek(TRBPCD->PCD_FILIAL+TRBPCD->PCD_DTINIC+TRBPCD->PCD_DTFIM+TRBPCD->PCD_APROV)
				
			DbSelectArea("SCS")
			SCS->(DbSetOrder(2))
			SCS->(DbGotop())
			// Busca o saldo de aprovacao do substituto
			If DbSeek(TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV1+cDatRef)
				nSCSSaldo := SCS->CS_SALDO // Saldo do substituto
				
				// Atualiza o Saldo do substituto com o saldo do Aprovador
				_aAreaSCS := SCS->(GetArea())
				dbSelectArea("SCS")
	  			SCS->(DbSetOrder(2))
	 			SCS->(DbGotop())
				If DbSeek(TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV+cDatRef)
					nSaldoAprv := SCS->CS_SALDO 
					/*SCS->(RecLock("SCS",.F.))
			  		SCS->(dbDelete())
			   		SCS->(MsUnlock())*/ //Alex Borges - 22/01/16 - Chamado 339460
				Else
					nSaldoAprv := nLimApr           
				EndIf
				RestArea(_aAreaSCS)
				
				SCS->(RecLock("SCS",.F.))	
				//SCS->CS_SALDO := nSaldoAprv  //Alex Borges - 22/01/16 - Chamado 339460
				//SCS->CS_SALDO := SCS->CS_SALDO+ nSaldoAprv 
				SCS->CS_SALDO := nSaldoAprv // Ricardo Lima - 22/12/16 - Chamado 353527
				SCS->(MsUnlock()) 
				
			Else
				dbSelectArea("SCS")
	  			SCS->(DbSetOrder(2))
	 			SCS->(DbGotop())
				If DbSeek(TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV+cDatRef)
					nSaldoAprv := SCS->CS_SALDO 
			   		//MaSalAlc(TRBPCD->PCD_APROV1,dDatRef,.t.) //Alex Borges - 22/01/16 - Chamado 339460
			   		//Atualiza as informações do aprovador	
					dbSelectArea("SCS")
					dbSetOrder(2)
					SCS->(DbGotop())
					If DbSeek(TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV1+cDatRef)  
						SCS->(RecLock("SCS",.F.))	
						//SCS->CS_SALDO := nSaldoAprv //Alex Borges - 22/01/16 - Chamado 339460
						//SCS->CS_SALDO := SCS->CS_SALDO+ nSaldoAprv // Ricardo Lima - 22/12/16 - Chamado 353527
						SCS->CS_SALDO := nSaldoAprv
						SCS->(MsUnlock()) 
					Else
						//Alex Borges - 22/01/16 - Chamado 339460
						SCS->(RecLock("SCS",.T.))	
						SCS->CS_FILIAL := TRBPCD->PCD_FILIAL
						SCS->CS_COD    := POSICIONE("SAK",1,TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV1,"AK_USER")
						SCS->CS_DATA   := dDatRef
						SCS->CS_MOEDA  := POSICIONE("SAK",1,TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV1,"AK_MOEDA")
						SCS->CS_SALDO  := nSaldoAprv
						SCS->CS_APROV  := TRBPCD->PCD_APROV1
				   		SCS->(MsUnlock())	
					EndIf
				Else
					//Alex Borges - 22/01/16 - Chamado 339460
					SCS->(RecLock("SCS",.T.))	
					SCS->CS_FILIAL := TRBPCD->PCD_FILIAL
					SCS->CS_COD    := POSICIONE("SAK",1,TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV1,"AK_USER")
					SCS->CS_DATA   := dDatRef
					SCS->CS_MOEDA  := POSICIONE("SAK",1,TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV1,"AK_MOEDA")
					SCS->CS_SALDO  := SAK->AK_LIMITE
					SCS->CS_APROV  := TRBPCD->PCD_APROV1
				   	SCS->(MsUnlock())	                                               
				EndIf
				nSCSSaldo := nLimSub
			EndIf
			PCD->(RecLock("PCD",.F.))	
			PCD->PCD_ALCADA := nAlcSub
			PCD->PCD_LIMITE := nLimSub
			PCD->PCD_SALDO  := nSCSSaldo
			PCD->PCD_HIESUB := cHierSub
			PCD->PCD_SUPAPR := cSupSub
			PCD->(MsUnlock())
		Else
			lRet := .F.
		EndIf
		
		If lRet
			dbSelectArea("SAK")
			dbSetOrder(1)
			SAK->(DbGotop())
			//Busca informações do substituto
			If dbSeek(TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV)
			    /*RecLock("SAK",.F.)
				SAK->AK_LIMMAX := 0
				SAK->AK_LIMITE := 0
				MsUnlock()*/ // Alex Borges - 29/10/2014 - Chamado 301935 //Permanece como está para continuar gerando SCR
				
				//Atualiza as informações do aprovador	
				dbSelectArea("SCS")
				dbSetOrder(2)
				SCS->(DbGotop())
				If DbSeek(TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV+cDatRef)
					nSaldoAprv := SCS->CS_SALDO 
					/*SCS->(RecLock("SCS",.F.))	
					SCS->(dbDelete())
					SCS->(MsUnlock()) */ //Alex Borges - 22/01/16 - Chamado 339460
				EndIf
			EndIf
		EndIf
	EndIf	
	// FIM - Alçada e Limite  
	
	//INICIO - Alteração dos superiores
	If lRet
		
		/*cNivel := ""
		_cQuery := "SELECT DISTINCT AL_NIVEL "
		_cQuery += "  FROM "+RetSqlName("SAL")
		_cQuery += " WHERE AL_APROV = '"+TRBPCD->PCD_APROV+"' "
		_cQuery += "   AND AL_FILIAL = '"+TRBPCD->PCD_FILIAL+"' "
		_cQuery += "   AND D_E_L_E_T_ <> '*' "
		_cQuery += " ORDER BY AL_NIVEL "
			
		_cQuery  := ChangeQuery(_cQuery)
		DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBSAL", .F., .F. )
			
		Do While TRBSAL->(!Eof())
			cNivel := TRBSAL->AL_NIVEL
			TRBSAL->(dBskip())	 
		EndDo 
		TRBSAL->(dbCloseArea())        
		
		O nivel do aprovador já tem no cadastro de aprovadores não precisa mais da query
		//Alex Borges - 22/01/16 - Chamado 339460*/ 
		 
        cNivel := POSICIONE("SAK",1,TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV,"AK_A_NIVEL")
        
        If cNivel = "02"
        	
        	//Busca todos os aprovadores que o aprovador é superior
        	_cUpdate := "UPDATE "+RetSqlName('SAK')+" SET AK_APROSUP = '"+TRBPCD->PCD_APROV1+"' , AK_A_FLGSU = 'S' "
			_cUpdate += " WHERE AK_APROSUP = '"+TRBPCD->PCD_APROV+"' "
			_cUpdate += "   AND AK_FILIAL = '"+TRBPCD->PCD_FILIAL+"' "
			_cUpdate += "   AND D_E_L_E_T_ <> '*' " //Alex Borges - 22/01/16 - Chamado 339460
			_cUpdate += "   AND AK_MSBLQL <> '1' " //Alex Borges - 22/01/16 - Chamado 339460
			
			If TCSQLExec(_cUpdate) != 0
				Aadd(aErro,{Len(aErro)+1,"Erro ao atualizar o campo aprovador superior na Tabela SAK. '"+TCSQLERROR()})
				lRet := .F.
			Else
				TcSqlExec( "COMMIT" )
			EndIf			
        		
        EndIf	

	EndIf
	//FIM - Alteração dos superiores
	
	If lRet
		//Alteração dos Grupos de Aprovacao
		If AltGRP("S")
			If CpySCR("S") // Alex Borges - 04/02/2016 - chamado 339460
			    // Altera o Status da vigencia
			    dbSelectArea("PCD")
				PCD->(RecLock("PCD",.F.))	
				PCD->PCD_STATUS := "2" // Vigente
				PCD->(MsUnlock())
			EndIf	
		    
		    // Alteração do aprovador de pedidos de compras pendentes para aprovacao
			/*If AltPc("S")
				// Altera o Status da vigencia
				dbSelectArea("PCD")
				RecLock("PCD",.F.)	
				PCD->PCD_STATUS := "2" // Vigente
				MsUnlock()
			EndIf*/ // Alex Borges 22/10/2014 - Chamado 301935
			
	    EndIf
    EndIf
	TRBPCD->(dbSkip()) 
	
	End Transaction
	
EndDo

TRBPCD->(dbCloseArea())

Return



User Function AusenVol(cRecno)

cPerfilAprov  := " "
cPerfilAprov1 := " "

IncProc("Processando Retorno de Aprovadores Ausentes - Alterando alçada e Limite...")

_cQuery := "SELECT * "
_cQuery += "  FROM "+RetSqlName("PCD")
_cQuery += " WHERE 
If cRecno = NIL
	_cQuery += "   PCD_DTFIM < '"+DtoS(Date())+"' "
Else
	_cQuery += "   PCD_IDPCG = '"+cRecno+"' "
EndIf
_cQuery += "   AND PCD_STATUS = '2' "
_cQuery += "   AND D_E_L_E_T_ <> '*' "

_cQuery  := ChangeQuery(_cQuery)
DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBPCD", .F., .F. )

Do While TRBPCD->(!Eof())
	lRet := .T.
	
	IncProc("Processando Retorno de Aprovadores Ausentes - Alterando alçada e Limite...")
	
	Begin Transaction
	
	// INICIO - Alçada e Limite
	//Altera as alçadas e limite do aprovador substituto e do aprovador substituido.
	dbSelectArea("SAK")
	dbSetOrder(1)
	SAK->(DbGotop())
	//Busca informações do substituto
	If dbSeek(TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV1)
		nAlcSub := SAK->AK_LIMMAX 
		nLimSub := SAK->AK_LIMITE
		cSupSub := SAK->AK_APROSUP
	Else
		lRet := .F.
	EndIf
	
	If lRet
		dbSelectArea("SAK")
		SAK->(DbGotop())
		If dbSeek(TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV)
			
			//Atualiza o limite do aprovador
			/*RecLock("SAK",.F.)	
			SAK->AK_LIMMAX  := nAlcSub
			SAK->AK_LIMITE  := nLimSub 
			SAK->AK_APROSUP := cSupSub
			MsUnlock()*/
				
			dbSelectArea("SAK")
			dbSetOrder(1)
			SAK->(DbGotop())
			//Busca informações do substituto
			If dbSeek(TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV1)
			    SAK->(RecLock("SAK",.F.))
				SAK->AK_LIMMAX  := TRBPCD->PCD_ALCADA
				SAK->AK_LIMITE  := TRBPCD->PCD_LIMITE
				SAK->AK_A_HIERA := TRBPCD->PCD_HIESUB
				SAK->AK_APROSUP := TRBPCD->PCD_SUPAPR
				SAK->(MsUnlock())
			EndIf
			
			dDatRef := CTOD('01' + '/' + Str(MONTH(Date())) + '/' + Str(YEAR(Date())))
			cDatRef := DTOS(dDatRef)
			
			DbSelectArea("SCS")
			SCS->(DbSetOrder(2))
			SCS->(DbGotop())
			//Verifica se o substituto possui saldo
			If DbSeek(TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV1+cDatRef)
				
				nSaldo := SCS->CS_SALDO //Saldo para voltar ao aprovador
				
				If (nSaldo = 0 ) .OR. (nSaldo = nLimSub)
					// Exclui o saldo para gerar um novo
					/*SCS->(RecLock("SCS",.F.))	
					SCS->(dbDelete())
					SCS->(MsUnlock()) */ //Alex Borges - 22/01/16 - Chamado 339460
					
					SCS->(RecLock("SCS",.F.))	
					SCS->CS_SALDO := TRBPCD->PCD_LIMITE 
				   	SCS->(MsUnlock()) 
					//MaSalAlc(TRBPCD->PCD_APROV1,dDatRef,.t.) Alex Borges 12/11/14 - Chamado 301935
					
					//Volta o saldo do aprovador
			    	DbSelectArea("SCS")
					SCS->(DbSetOrder(2))
					SCS->(DbGotop())
					If DbSeek(TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV+cDatRef)
						//Atualiza o saldo
						SCS->(RecLock("SCS",.F.))	
						SCS->CS_SALDO := nSaldo - TRBPCD->PCD_LIMITE
				   		SCS->(MsUnlock()) 
					Else
						//MaSalAlc(TRBPCD->PCD_APROV,dDatRef,.t.) Alex Borges - 12/11/2014 - Chamado 301935
						// Não foi possivel utilizar a função MaSalAlc pois ela é executada com a filial corrente
						SCS->(RecLock("SCS",.T.))	
						SCS->CS_FILIAL := TRBPCD->PCD_FILIAL
						SCS->CS_COD    := POSICIONE("SAK",1,TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV,"AK_USER")
						SCS->CS_DATA   := dDatRef
						SCS->CS_MOEDA  := POSICIONE("SAK",1,TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV,"AK_MOEDA")
						SCS->CS_SALDO  := nSaldo - TRBPCD->PCD_LIMITE
						SCS->CS_APROV  := TRBPCD->PCD_APROV
				   		SCS->(MsUnlock())	
					EndIf
				Else    	
			    	// Caso a vigencia teve mudanca de mes, elimina o saldo do aprovador substituto.
			    	If (Str(MONTH(Date())) <> Str(MONTH(stod(TRBPCD->PCD_DTINIC)))) .OR. (Str(MONTH(Date())) <> Str(MONTH(stod(TRBPCD->PCD_DTFIM))))
						SCS->(RecLock("SCS",.F.))	
						SCS->(dbDelete())
					   	SCS->(MsUnlock())
					Else
				 		If SCS->CS_SALDO - TRBPCD->PCD_SALDO >= 0
					    	SCS->(RecLock("SCS",.F.))	
							SCS->CS_SALDO := TRBPCD->PCD_SALDO
						   	SCS->(MsUnlock())
						End
					EndIf 
			    	
			    	//Volta o saldo do aprovador
			    	DbSelectArea("SCS")
					SCS->(DbSetOrder(2))
					SCS->(DbGotop())
					If DbSeek(TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV+cDatRef)
						//Atualiza o saldo
						SCS->(RecLock("SCS",.F.))	
						SCS->CS_SALDO := nSaldo 
				   		SCS->(MsUnlock()) 
					Else
						SCS->(RecLock("SCS",.T.))	
						SCS->CS_FILIAL := TRBPCD->PCD_FILIAL
						SCS->CS_COD    := POSICIONE("SAK",1,TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV,"AK_USER")
						SCS->CS_DATA   := dDatRef
						SCS->CS_MOEDA  := POSICIONE("SAK",1,TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV,"AK_MOEDA")
						SCS->CS_SALDO  := nSaldo
						SCS->CS_APROV  := TRBPCD->PCD_APROV
				   		SCS->(MsUnlock())
						
						//MaSalAlc(TRBPCD->PCD_APROV,dDatRef,.t.) Alex Borges - 12/11/2014 - Chamado 301935
						/*DbSelectArea("SCS")
						SCS->(DbSetOrder(2))
						SCS->(DbGotop())
						If DbSeek(TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV+cDatRef)
							SCS->(RecLock("SCS",.F.))	
							SCS->CS_SALDO := nSaldo 
					   		SCS->(MsUnlock()) 	
						Else
							SCS->(RecLock("SCS",.T.))	
							SCS->CS_FILIAL := TRBPCD->PCD_FILIAL
							SCS->CS_COD    := POSICIONE("SAK",1,TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV,"AK_USER")
							SCS->CS_DATA   := dDatRef
							SCS->CS_MOEDA  := POSICIONE("SAK",1,TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV,"AK_MOEDA")
							SCS->CS_SALDO  := nSaldo
							SCS->CS_APROV  := TRBPCD->PCD_APROV
					   		SCS->(MsUnlock())	
						EndIf  */ //Alex Borges - 22/01/16 - Chamado 339460
						
					EndIf
				EndIf
			Else
				//MaSalAlc(TRBPCD->PCD_APROV,dDatRef,.t.) Alex Borges - 12/11/2014 - Chamado 301935
				//Volta o saldo do aprovador
				DbSelectArea("SCS")
				SCS->(DbSetOrder(2))
				SCS->(DbGotop())
				If DbSeek(TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV+cDatRef)
					//Atualiza o saldo
					/*SCS->(RecLock("SCS",.F.))	
					SCS->CS_SALDO := nLimSub 
				   	SCS->(MsUnlock()) */ //Alex Borges - 22/01/16 - Chamado 339460
				Else
					//MaSalAlc(TRBPCD->PCD_APROV,dDatRef,.t.) Alex Borges - 12/11/2014 - Chamado 301935	
					SCS->(RecLock("SCS",.T.))	
					SCS->CS_FILIAL := TRBPCD->PCD_FILIAL
					SCS->CS_COD    := POSICIONE("SAK",1,TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV,"AK_USER")
					SCS->CS_DATA   := dDatRef
					SCS->CS_MOEDA  := POSICIONE("SAK",1,TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV,"AK_MOEDA")
					SCS->CS_SALDO  := nLimSub
					SCS->CS_APROV  := TRBPCD->PCD_APROV
			   		MsUnlock()
				EndIf	
			EndIf
		Else
			lRet := .F.
		EndIf
	EndIf
	// FIM - Alçada e Limite 
	
	//INICIO - Alteração dos superiores
	If lRet
		
		/*cNivel := ""
		_cQuery := "SELECT DISTINCT AL_NIVEL "
		_cQuery += "  FROM "+RetSqlName("SAL")
		_cQuery += " WHERE AL_APROV = '"+TRBPCD->PCD_APROV1+"' "
		_cQuery += "   AND AL_FILIAL = '"+TRBPCD->PCD_FILIAL+"' "
		_cQuery += "   AND D_E_L_E_T_ <> '*' "
		_cQuery += " ORDER BY AL_NIVEL "
			
		_cQuery  := ChangeQuery(_cQuery)
		DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBSAL", .F., .F. )
			
		Do While TRBSAL->(!Eof())
			cNivel := TRBSAL->AL_NIVEL
			TRBSAL->(dBskip())	 
		EndDo 
		TRBSAL->(dbCloseArea())        
		
		Na tabela SAK existe o nível do usuário não é necessário ajustar
		//Alex Borges - 22/01/16 - Chamado 339460
		*/                                       
		cNivel := POSICIONE("SAK",1,TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV1,"AK_A_NIVEL")
        
        If cNivel = "02"
        	
        	//Busca todos os aprovadores que o aprovador é superior     
        	_cUpdate := "UPDATE "+RetSqlName('SAK')+" SET AK_APROSUP = '"+TRBPCD->PCD_APROV+"', AK_A_FLGSU = ' ' "
			_cUpdate += " WHERE AK_APROSUP = '"+TRBPCD->PCD_APROV1+"' "
			_cUpdate += "   AND AK_FILIAL = '"+TRBPCD->PCD_FILIAL+"' "
			_cUpdate += "   AND AK_A_FLGSU = 'S' "
			_cUpdate += "   AND D_E_L_E_T_ <> '*' " //Alex Borges - 22/01/16 - Chamado 339460
			_cUpdate += "   AND AK_MSBLQL <> '1' " //Alex Borges - 22/01/16 - Chamado 339460
			          
			If TCSQLExec(_cUpdate) != 0
				Aadd(aErro,{Len(aErro)+1,"Erro ao atualizar o campo aprovador superior na Tabela SAK. '"+TCSQLERROR()})
				lRet := .F.
			Else
				TcSqlExec( "COMMIT" )
			EndIf			
        		
        EndIf	

	EndIf
	//FIM - Alteração dos superiores
	
	If lRet
		//Alteração dos Grupos de Aprovacao
		If AltGRP("V")
		    // Altera o Status da vigencia
			dbSelectArea("PCD")
			DbGoTo(TRBPCD->R_E_C_N_O_)
			PCD->(RecLock("PCD",.F.))	
			PCD->PCD_STATUS := "3" // Concluido
			PCD->(MsUnlock())
			
			/*If dbSeek(TRBPCD->PCD_FILIAL+TRBPCD->PCD_DTINIC+TRBPCD->PCD_DTFIM+TRBPCD->PCD_APROV)
				While PCD->(!Eof())
					If TRBPCD->PCD_FILIAL = PCD_FILIAL .AND. STOD(TRBPCD->PCD_DTINIC) = PCD->PCD_DTINIC .AND. ;
						STOD(TRBPCD->PCD_DTFIM) = PCD->PCD_DTFIM .AND. TRBPCD->PCD_APROV = PCD->PCD_APROV .AND. PCD->PCD_STATUS = '2'						
						RecLock("PCD",.F.)	
						PCD->PCD_STATUS := "3" // Concluido
						MsUnlock()
					Endif
					PCD->(dbSkip())
				EndDo
			EndIf*/
		    
		    // Alteração do aprovador de pedidos de compras pendentes para aprovacao
			/*If AltPc("V")
				// Altera o Status da vigencia
				dbSelectArea("PCD")
				If dbSeek(TRBPCD->PCD_FILIAL+TRBPCD->PCD_DTINIC+TRBPCD->PCD_DTFIM+TRBPCD->PCD_APROV)
					RecLock("PCD",.F.)	
					PCD->PCD_STATUS := "3" // Concluido
					MsUnlock()
				EndIf
			EndIf*/ // Alex Borges - 22/10/2014 - Chamado 301935
			
	    EndIf
    EndIf	
	TRBPCD->(dbSkip())
	

	
	End Transaction
	
EndDo
TRBPCD->(dbCloseArea())

Return  


Static Function AltGRP(cAcao)
// cAcao := S-SAIDA ; V-Volta

lRet := .T.
cPerfilAprov := ""

If cAcao = 'S
	IncProc("Processando Aprovadores Ausentes - Alterando Grupo de Aprovacao...")
Else
	IncProc("Processando Retorno de Aprovadores Ausentes - Alterando Grupo de Aprovacao...")
EndIf

// Busca os grupo de aprovação do aprovador
_cQuery1 := "SELECT R_E_C_N_O_ REGISTRO
_cQuery1 += "  FROM "+RetSqlName("SAL")
_cQuery1 += " WHERE AL_FILIAL = '"+TRBPCD->PCD_FILIAL+"' "
//_cQuery1 += "   AND AL_APROV = '"+TRBPCD->PCD_APROV+"' " //Alex Borges - 05/02/16 - Chamado 339460
If cAcao = 'S'
 	_cQuery1 += "   AND AL_APROV = '"+TRBPCD->PCD_APROV+"' " 
 	_cQuery1 += "   AND AL_A_SUBST <> 'S' "
Else
	_cQuery1 += "   AND AL_APROV = '"+TRBPCD->PCD_APROV1+"' " 
	_cQuery1 += "   AND AL_A_SUBST = 'S' "
EndIf
_cQuery1 += "   AND D_E_L_E_T_ <> '*' " 
_cQuery1 += "   AND AL_COD NOT IN (SELECT AL_COD " 
_cQuery1 += "                       FROM "+RetSqlName("SAL") 
_cQuery1 += "                      WHERE AL_FILIAL = '"+TRBPCD->PCD_FILIAL+"' "     
//_cQuery1 += "                        AND AL_APROV = '"+TRBPCD->PCD_APROV1+"' " //Alex Borges - 05/02/16 - Chamado 339460   
If cAcao = 'S'
   	_cQuery1 += "                    AND AL_APROV = '"+TRBPCD->PCD_APROV1+"' "    
   	_cQuery1 += "                    AND AL_A_SUBST <> 'S' "    
Else
  	_cQuery1 += "                    AND AL_APROV = '"+TRBPCD->PCD_APROV+"' "    
  	//_cQuery1 += "                    AND AL_A_SUBST = 'S' "    
EndIf
_cQuery1 += "                        AND D_E_L_E_T_ <> '*' ) " 

_cQuery1  := ChangeQuery(_cQuery1)
DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery1), "TRBSAL", .F., .F. )
    
Do While TRBSAL->(!Eof())
	
	If cAcao = 'S
		IncProc("Processando Aprovadores Ausentes - Alterando Grupo de Aprovacao...")
	Else
		IncProc("Processando Retorno de Aprovadores Ausentes - Alterando Grupo de Aprovacao...")
	EndIf
	 
	dbSelectArea("SAL")
	DbGoTo(TRBSAL->REGISTRO)
	// Altera o grupo de aprovação do aprovador para o substituto
	SAL->(RecLock("SAL",.F.))
	/*SAL->AL_APROV   := TRBPCD->PCD_APROV1
	SAL->AL_USER    := POSICIONE("SAK",1,TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV1,"AK_USER")
	SAL->AL_NOME    := POSICIONE("SAK",1,TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV1,"AK_NOME")*/  //Alex Borges - 22/01/16 - Chamado 339460
	If cAcao = 'S'
		SAL->AL_A_SUBST := "S"  
		//Alex Borges - 22/01/16 - Chamado 339460
		SAL->AL_APROV   := TRBPCD->PCD_APROV1
		SAL->AL_USER    := POSICIONE("SAK",1,TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV1,"AK_USER")
		SAL->AL_NOME    := POSICIONE("SAK",1,TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV1,"AK_NOME")
	Else
		SAL->AL_A_SUBST := " "                   
		//Alex Borges - 22/01/16 - Chamado 339460
		SAL->AL_APROV   := TRBPCD->PCD_APROV
		SAL->AL_USER    := POSICIONE("SAK",1,TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV,"AK_USER")
		SAL->AL_NOME    := POSICIONE("SAK",1,TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV,"AK_NOME")
	EndIf
	SAL->(MsUnlock())	
	TRBSAL->(dbSkip())
	
EndDo
TRBSAL->(dbCloseArea())

/*
// Busca os grupo de aprovação do substituto
_cQuery1 := "SELECT R_E_C_N_O_ REGISTRO
_cQuery1 += "  FROM "+RetSqlName("SAL")
_cQuery1 += " WHERE AL_FILIAL = '"+TRBPCD->PCD_FILIAL+"' "
_cQuery1 += "   AND AL_APROV = '"+TRBPCD->PCD_APROV1+"' " 
If cAcao = 'S'
	_cQuery1 += "   AND AL_A_SUBST <> 'S' "
Else
	_cQuery1 += "   AND AL_A_SUBST = 'S' "
EndIf
_cQuery1 += "   AND D_E_L_E_T_ <> '*' "
_cQuery1 += "   AND AL_COD NOT IN (SELECT AL_COD " 
_cQuery1 += "                       FROM "+RetSqlName("SAL") 
_cQuery1 += "                      WHERE AL_FILIAL = '"+TRBPCD->PCD_FILIAL+"' "    
_cQuery1 += "                        AND AL_APROV = '"+TRBPCD->PCD_APROV+"' "    
If cAcao = 'S'
   	_cQuery1 += "                    AND AL_A_SUBST <> 'S' "    
Else
  	_cQuery1 += "                    AND AL_A_SUBST = 'S' "    
EndIf  
_cQuery1 += "                        AND D_E_L_E_T_ <> '*' ) " 
_cQuery1  := ChangeQuery(_cQuery1)
DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery1), "TRBSAL", .F., .F. )
    
Do While TRBSAL->(!Eof())
	
	If cAcao = 'S
		IncProc("Processando Aprovadores Ausentes - Alterando Grupo de Aprovacao...")
	Else
		IncProc("Processando Retorno de Aprovadores Ausentes - Alterando Grupo de Aprovacao...")
	EndIf
	 
	dbSelectArea("SAL")
	DbGoTo(TRBSAL->REGISTRO)
	// Altera o grupo de aprovação do substituto para o aprovador
	SAL->(RecLock("SAL",.F.))
	SAL->AL_APROV   := TRBPCD->PCD_APROV
	SAL->AL_USER    := POSICIONE("SAK",1,TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV,"AK_USER")
	SAL->AL_NOME    := POSICIONE("SAK",1,TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV,"AK_NOME")
	If cAcao = 'S'
		SAL->AL_A_SUBST := "S"
	Else
		SAL->AL_A_SUBST := " "
	EndIf
	SAL->(MsUnlock())	
	
	TRBSAL->(dbSkip())
EndDo
TRBSAL->(dbCloseArea()) 

// Não trocar os grupos de aprovação dos grupos de aprovação onde somente o substituto possui
// Alex Borges 22/12/2015 - Chamado Chamado 336501
*/  

//Quando o substituto e o aprovador estão no mesmo grupo
_cQuery1 := "SELECT A.AL_COD GRUPO 
_cQuery1 += "  FROM "+RetSqlName("SAL") +" A,"
_cQuery1 += "       "+RetSqlName("SAL") +" B " 
_cQuery1 += " WHERE A.AL_FILIAL  = B.AL_FILIAL "
_cQuery1 += "   AND A.AL_COD     = B.AL_COD "
_cQuery1 += "   AND A.AL_FILIAL  = '"+TRBPCD->PCD_FILIAL+"' "     
_cQuery1 += "   AND A.AL_APROV   = '"+TRBPCD->PCD_APROV+"' "
_cQuery1 += "   AND B.AL_APROV   = '"+TRBPCD->PCD_APROV1+"' "  
If cAcao = 'S'
	_cQuery1 += "   AND A.AL_A_SUBST <> 'S' "
Else
	_cQuery1 += "   AND A.AL_A_SUBST = 'S' "
EndIf  
_cQuery1 += "   AND A.D_E_L_E_T_ <> '*' "
_cQuery1 += "   AND B.D_E_L_E_T_ <> '*' "
    
_cQuery1  := ChangeQuery(_cQuery1)
DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery1), "TRBSAL1", .F., .F. )
    
Do While TRBSAL1->(!Eof())
	
	If cAcao = 'S
		IncProc("Processando Aprovadores Ausentes - Alterando Grupo de Aprovacao...")
	Else
		IncProc("Processando Retorno de Aprovadores Ausentes - Alterando Grupo de Aprovacao...")
	EndIf
	 
	_cQuery2 := " SELECT R_E_C_N_O_ REGISTRO, AL_APROV, AL_NIVEL, AL_A_PRIOR, AL_A_PESUB "
    _cQuery2 += "   FROM "+RetSqlName("SAL") 
    _cQuery2 += "  WHERE AL_FILIAL = '"+TRBPCD->PCD_FILIAL+"' "    
    _cQuery2 += "    AND (AL_APROV = '"+TRBPCD->PCD_APROV+"' OR AL_APROV = '"+TRBPCD->PCD_APROV1+"' )   
    If cAcao = 'S'
	 	_cQuery2 += "   AND AL_A_SUBST <> 'S' "
	Else
		_cQuery2 += "   AND AL_A_SUBST = 'S' "
	EndIf
    _cQuery2 += "    AND D_E_L_E_T_ <> '*'
    _cQuery2 += "    AND AL_COD = '"+TRBSAL1->GRUPO+"'

	_cQuery2  := ChangeQuery(_cQuery2)
	DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery2), "TRBX", .F., .F. )
	
	Do While TRBX->(!Eof())
		// Busca informações do aprovador e do substituto para trocar as posições
		If TRBX->AL_APROV = TRBPCD->PCD_APROV
			nRecnoApr     := TRBX->REGISTRO
			cNivelApr     := TRBX->AL_NIVEL
			cPriorApr     := TRBX->AL_A_PRIOR
			cPerfilAprov  := TRBX->AL_A_PESUB
		Else
			nRecnoApr1     := TRBX->REGISTRO
			cNivelApr1     := TRBX->AL_NIVEL
			cPriorApr1     := TRBX->AL_A_PRIOR  
			cPerfilAprov1  := TRBX->AL_A_PESUB
		EndIf
		
		TRBX->(dbSkip())
	EndDo
	TRBX->(dbCloseArea())
	
	// Altera as informações do aprovador
	dbSelectArea("SAL")
	DbGoTo(nRecnoApr)
	SAL->(RecLock("SAL",.F.))
	SAL->AL_NIVEL    := cNivelApr1
	If cAcao = 'S'
		SAL->AL_A_SUBST  := "S"
		SAL->AL_A_PRISU  := SAL->AL_A_PRIOR
		SAL->AL_A_PRIOR  := 99 // Define como ultimo da lista 
	Else
		SAL->AL_A_PRIOR  := SAL->AL_A_PRISU // Retorna a prioridade anterior
		SAL->AL_A_SUBST  := " "
		SAL->AL_A_PRISU  := 0
	EndIf
	SAL->(MsUnlock())	
	
	// Altera as informações do substituto
	dbSelectArea("SAL")
	DbGoTo(nRecnoApr1)
	SAL->(RecLock("SAL",.F.))
	SAL->AL_NIVEL    := cNivelApr
	If cAcao = 'S'
		SAL->AL_A_SUBST  := "S"   
		SAL->AL_A_PRISU  := SAL->AL_A_PRIOR
		SAL->AL_A_PRIOR  := cPriorApr
		SAL->AL_A_PESUB  := SAL->AL_PERFIL
		SAL->AL_PERFIL   := cPerfilAprov
	Else
		SAL->AL_A_PRIOR  := SAL->AL_A_PRISU // Retorna a prioridade anterior
		SAL->AL_A_SUBST  := " "
		SAL->AL_A_PRISU  := 0 
		SAL->AL_PERFIL   := SAL->AL_A_PESUB
		SAL->AL_A_PESUB  := "  "
	EndIf
	SAL->(MsUnlock())	
	
	TRBSAL1->(dbSkip())
EndDo
TRBSAL1->(dbCloseArea())
    
Return lRet


Static Function AltPc(cAcao)
// cAcao := S-SAIDA ; V-Volta

lRet := .T.

If cAcao = 'S
	IncProc("Processando Aprovadores Ausentes - Alterando Pedidos de Compra...")
Else
	IncProc("Processando Retorno de Aprovadores Ausentes - Alterando Pedidos de Compra...")
EndIf

If cAcao = "S"
	//Exclui as aprovacoes pendentes do substituto
	_cQuery1 := "UPDATE "+RetSqlName("SCR")
	_cQuery1 += "   SET D_E_L_E_T_   = '*'
	_cQuery1 += " WHERE CR_FILIAL    = '"+TRBPCD->PCD_FILIAL+"'
	_cQuery1 += "   AND CR_STATUS    IN ('01','02')
	_cQuery1 += "   AND CR_APROV     = '"+TRBPCD->PCD_APROV1+"' "
	_cQuery1 += "   AND D_E_L_E_T_   <> '*' 
	
	If TCSQLExec(_cQuery1) != 0
		Alert("Erro ao atualizar alterar o aprovador dos pedidos de compra. '"+TCSQLERROR())
		CONOUT("Erro ao atualizar alterar o aprovador dos pedidos de compra. '"+TCSQLERROR())
		lRet := .F.
		Return lRet
	Else
		TcSqlExec( "COMMIT" )
	EndIf	
EndIF

If cAcao = "S"
	cAprov  := TRBPCD->PCD_APROV
	cAprov1 := TRBPCD->PCD_APROV1 
Else
	cAprov  := TRBPCD->PCD_APROV1
	cAprov1 := TRBPCD->PCD_APROV 
EndIf

cUsrApr := POSICIONE("SAK",1,TRBPCD->PCD_FILIAL+cAprov1,"AK_USER") 

If !Empty(cUsrApr)

	If cAcao = 'S
		IncProc("Processando Aprovadores Ausentes - Alterando Pedidos de Compra...")
	Else
		IncProc("Processando Retorno de Aprovadores Ausentes - Alterando Pedidos de Compra...")
	EndIf
	
	//Altera o aprovador dos pedidos de compra pendentes para aprovacao
	_cQuery := " UPDATE "+RetSqlName("SCR")
	_cQuery += "   SET CR_USER    = '"+cUsrApr+"', CR_APROV = '"+cAprov1+"' 
	_cQuery += " WHERE CR_FILIAL  = '"+TRBPCD->PCD_FILIAL+"'
	_cQuery += "   AND CR_STATUS  IN ('01','02')
	_cQuery += "   AND CR_APROV   = '"+cAprov+"'
	_cQuery += "   AND D_E_L_E_T_ <> '*' 
	
	If TCSQLExec(_cQuery) != 0
		Alert("Erro ao alterar o aprovador dos pedidos de compra. '"+TCSQLERROR())
		CONOUT("Erro ao alterar o aprovador dos pedidos de compra. '"+TCSQLERROR())
		lRet := .F.
		Return lRet
	Else
		TcSqlExec( "COMMIT" )
	EndIf			
Else
	Alert("Nao existe usuario cadastrado para o aprovador substituto "+TRBPCD->PCD_APROV1)
	CONOUT("Nao existe usuario cadastrado para o aprovador substituto "+TRBPCD->PCD_APROV1)
	lRet := .F.
	Return lRet
EndIf

Return lRet

User Function AtuPCG

cQuery := " SELECT DISTINCT PCD_IDPCG , PCD_STATUS 
cQuery += "   FROM "+RetSqlName("PCD")+" CD,"
cQuery += "        "+RetSqlName("PCG")+" CG "
//cQuery += " WHERE PCD_IDPCG = CG.R_E_C_N_O_  - Alex Borges - 31/12/14 - Chamado 312259
cQuery += " WHERE Trim(PCD_IDPCG) = Trim(To_Char(CG.R_E_C_N_O_))
cQuery += "   AND CD.PCD_STATUS <> CG.PCG_STATUS
cQuery += "   AND CD.D_E_L_E_T_ <> '*'
cQuery += "   AND CG.D_E_L_E_T_ <> '*' 
    
cQuery  := ChangeQuery(cQuery)
DbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TRB", .F., .F. )
	
Do While TRB->(!Eof())

	//Altera o aprovador dos pedidos de compra pendentes para aprovacao
	_cQuery1 := " UPDATE "+RetSqlName("PCG")
	_cQuery1 += "   SET PCG_STATUS    = '"+TRB->PCD_STATUS+"' 
	_cQuery1 += " WHERE R_E_C_N_O_ = '"+TRB->PCD_IDPCG+"'
	_cQuery1 += "   AND D_E_L_E_T_ <> '*' 
	
	If TCSQLExec(_cQuery1) != 0
		Alert("Erro ao atualizar o status do aprovador na tabela PCG. '"+TCSQLERROR())
		CONOUT("Erro ao atualizar o status do aprovador na tabela PCG. '"+TCSQLERROR())
	Else
		TcSqlExec( "COMMIT" )
	EndIf			
    
	TRB->(dbSkip())
EndDo
TRB->(dbCloseArea())

Return
         

Static Function CpySCR(cAcao)  //Alex Borges 04/02/2016 - Chamado 339460
// cAcao := S-SAIDA ; V-Volta

lRet      := .T.
lExisteCR := .F.

If cAcao = "S"
	
	IncProc("Processando Aprovadores Ausentes - Alterando aprovacao de Pedidos de Compra...")

	cQuery := " SELECT R_E_C_N_O_ REGISTRO, CR_FILIAL, CR_NUM, CR_NIVEL "
	cQuery += "  FROM "+RetSqlName("SCR")+"  
	cQuery += " WHERE CR_FILIAL = '"+TRBPCD->PCD_FILIAL+"' "
	cQuery += "   AND CR_APROV = '"+TRBPCD->PCD_APROV+"' "
	cQuery += "   AND CR_STATUS IN ('01','02') "
	cQuery += "   AND D_E_L_E_T_ <> '*' "
	
	cQuery  := ChangeQuery(cQuery)
	DbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TRBSCR", .F., .F. )
		
	Do While TRBSCR->(!Eof())
	
		lExisteCR := .F.
		
		// Para cada pedido de compra pendente do aprovador irá verificar se o substituto já está cadastrado no SCR
		cQuery1 := "SELECT R_E_C_N_O_ REGISTRO " 
		cQuery1 += "  FROM "+RetSqlName("SCR")+" 
		cQuery1 += " WHERE CR_FILIAL = '"+TRBPCD->PCD_FILIAL+"' "
		cQuery1 += "   AND CR_NUM  = '"+TRBSCR->CR_NUM+"'
		cQuery1 += "   AND CR_APROV = '"+TRBPCD->PCD_APROV1+"' "
		cQuery1 += "   AND CR_STATUS IN ('01','02') " 
		cQuery1 += "   AND CR_NIVEL = '"+TRBSCR->CR_NIVEL+"' " 
		cQuery1 += "   AND D_E_L_E_T_ <> '*' " 
		
		cQuery1  := ChangeQuery(cQuery1)
		DbUseArea( .T., "TopConn", TCGenQry(,,cQuery1), "TRBSCR1", .F., .F. )
			
		Do While TRBSCR1->(!Eof()) 
			lExisteCR := .T.
			TRBSCR1->(DbSkip())
		EndDo
		TRBSCR1->(dbCloseArea())
		
		//Caso não existir cria registro no SCR com dados do substituto
		If !lExisteCR
		
			DbSelectArea("SCR")
			DbGoTo(TRBSCR->REGISTRO)
			
			_aRegSCR := {}
			For _i := 1 To FCount()
			 aAdd(_aRegSCR,FieldGet(_i))
			Next
			aAreaSCR := SCR->(getArea())				
				
			If SCR->(RecLock("SCR",.T.))
				For _i := 1 to FCount()
					FieldPut(_i,_aRegSCR[_i])
				Next
				SCR->CR_USER  := GetAdvFVal("SAK","AK_USER",TRBPCD->PCD_FILIAL+TRBPCD->PCD_APROV1,1,"")
				SCR->CR_APROV := TRBPCD->PCD_APROV1
						
				SCR->(MsUnLock())
				RestArea (_aRegSCR)
			EndIf 			
		EndIf
		TRBSCR->(DbSkip())  
	
	EndDo
	TRBSCR->(dbCloseArea())
EndIf
	
Return lRet

