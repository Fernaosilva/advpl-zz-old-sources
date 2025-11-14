#INCLUDE "PROTHEUS.CH"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "FWBROWSE.CH"
#include "TBICONN.CH"

//-------------------------------------------------------------------
/*/{Protheus.doc} ESTA008
Inventário automático

@author José Eulálio
@since 24/02/2016
@version P11
/*/
//-------------------------------------------------------------------
Function ESTA008(cEmpCod	,cFilCod)
Local cEmpCod		:= ""
Local cFilCod		:= ""
Local lFail 		:= .F.

If GetRemoteType() == -1//Execucao por JOB
	
	//Tratamento para verificar os codigos de empresa e filial
	If ValType(cCodEmp) == "A"
		cEmpCod := cCodEmp[1]
		cFilCod := cCodEmp[2]
	Endif
	
	If !Empty(cEmpCod) .And. !Empty(cFilCod)
		cCodEmp := cEmpCod
		cCodFil := cFilCod
	Endif
	
	While !KillApp() .And. !lFail
		RpcSetType ( 3 )
		PREPARE ENVIRONMENT EMPRESA cCodEmp FILIAL cCodFil MODULO "EST"
		lFail := Est08Proc(.T.)
		RESET ENVIRONMENT
		Sleep(30000)
	EndDo
	
Else
	Processa( {||Est08Proc(.F.)} )
EndIf

Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} Est08Proc
Processa o Inventário automático

@author José Eulálio
@since 24/02/2016
@version P11
/*/
//-------------------------------------------------------------------
Function Est08Proc(lJob)
Local lRet			:= .T.
Local cQuery		:= ""
Local cPlano		:= ""
Local cCodInv		:= ""
Local cAliasIN1	:= getNextAlias()
Local cExistInv	:= ""
Local cGetSeq		:= ""
Local cTableIN1 	:= RetSqlName("IN1")
Local cTableINF 	:= RetSqlName("INF")
Local cTableIN5 	:= RetSqlName("IN5")
Local dData   	:= If(lJob,date(),dDataBase) //Data Atual
Local aAreaINF	:= INF->(GetArea())
Local aAreaIN1	:= IN1->(GetArea())

cQuery := " SELECT IN1_CPLANO,IN1_FILIAL FROM " + cTableIN1 + " WHERE IN1_DTEXEP = '" + DtoS(dData) + "' AND D_E_L_E_T_=' ' "
cQuery := ChangeQuery(cQuery)
DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasIN1)

Begin Transaction

While (cAliasIN1)->(!(Eof()))

	cPlano := (cAliasIN1)->(IN1_CPLANO)
	cExistInv	:= getNextAlias()

	cQuery := " SELECT COUNT(*) EXISTINV FROM " + cTableINF + " WHERE INF_CPLANO = '" + cPlano + "' AND INF_DTREFE = '" + DtoS(dData) + "' AND D_E_L_E_T_=' '  "
	cQuery := ChangeQuery(cQuery)
	DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cExistInv)

	If (cExistInv)->EXISTINV == 0
	
		cGetSeq	:= getNextAlias()

		cQuery := " SELECT INF_SEQUEN FROM " + cTableINF + " WHERE INF_CPLANO = '" + cPlano + "' AND D_E_L_E_T_=' '  ORDER BY INF_SEQUEN DESC  "
		cQuery := ChangeQuery(cQuery)
		DbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cGetSeq)
	
		cCodInv := GetSXENum("INF","INF_CODINV")

		cQuery := " INSERT INTO " + cTableINF 
		cQuery += " 	(	INF_FILIAL,INF_CODINV,  "
		cQuery += " 		INF_DTREFE,INF_DTEXEC,  "
		cQuery += " 		INF_SEQUEN,INF_SITUAC,  "
		cQuery += " 		INF_CPLANO ) "
		cQuery += " 	VALUES "
		cQuery += " 	(	'" + (cAliasIN1)->(IN1_FILIAL) + "', '" + cCodInv + "', "
		cQuery += " 		'" + DtoS(dData) + "','" + DtoS(dData) + "',  "
		cQuery += " 		'" + Soma1((cGetSeq)->INF_SEQUEN) + "','02',  "
		cQuery += " 		'" + cPlano + "' ) "
		
		If ( TCSqlExec( cQuery ) < 0)
			FWWriteLog( cTableINF, TCSQLError(), 1, .F.  )
			Conout("Ocorreu um erro na geração dos inventários automáticos")
			lRet:= .F.
			Exit
		EndIf
		
		//Copia IN5 para o novo inventário
		If lRet
			cQuery := " INSERT INTO " + cTableIN5 
			cQuery += " 	(	IN5_FILIAL,IN5_CODINV,  "
			cQuery += " 		IN5_CODUSU,IN5_DESCRI,  "
			cQuery += " 		IN5_LOCAIS,IN5_ESTRUT,  "
			cQuery += " 		IN5_ENDERE,IN5_TIPOEQ,  "
			cQuery += " 		IN5_CPLANO, IN5_DTREFE ) "
			cQuery += " SELECT IN5_FILIAL,'" + cCodInv +"', "
			cQuery += " 		IN5_CODUSU,IN5_DESCRI, "
			cQuery += " 		IN5_LOCAIS,IN5_ESTRUT, "
			cQuery += " 		IN5_ENDERE,IN5_TIPOEQ,  "
			cQuery += " 		IN5_CPLANO,'" + DtoS(dData) + "' "
			cQuery += " FROM "  + cTableIN5
			cQuery += " WHERE IN5_CPLANO = '" + cPlano + "' AND D_E_L_E_T_=' ' " 
		EndIf
		
	
		If ( TCSqlExec( cQuery ) < 0)
			FWWriteLog( cTableIN5, TCSQLError(), 1, .F.  )
			Conout("Ocorreu um erro na gravação da Equipe do inventário")
			lRet:= .F.
			Exit
		EndIf
	Else
		lRet := .F.	
	EndIf
	
	If lRet
		
		//Posiciona Inventário e Plano
		INF->(DbSetOrder(1))
		INF->(DbSeek(xFilial("INF") + cCodInv))
		
		IN1->(DbSetOrder(2))
		IN1->(DbSeek(xFilial("IN1") + cPlano ))
		
		//Avança o inventário para "Em definição de itens"
		A001Sit(Nil,Nil,Nil,.T.,"01",1)
		
		//Avança o inventário para "Em definição de contagem"
		A001Sit(Nil,Nil,Nil,.T.,"02",1)
		
		//Grava status
		/*RecLock("INF",.F.)
		INF->INF_SITUAC:= "02"	
		INF->(MsUnlock())*/
		
		//Função para atualizar IN1_DTEXEP
		Est08PrxEx(dData)
	EndIf
		
	(cAliasIN1)->(DbSkip())
	
EndDo

End Transaction

RestArea(aAreaINF)
RestArea(aAreaIN1)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} Est08PrxEx()
Atualiza data da próxima execução do inventário -  IN1_DTEXEP

@author José Eulálio
@since 26/02/2016
@version P11
/*/
//-------------------------------------------------------------------
Static Function Est08PrxEx(dData)
Local cBase	:= "M"
Local cRecUni	:= IN1->IN1_RECUNI
Local nDias	:= 0
Local nRecPrz	:= IN1->IN1_RECPRZ
Local dDtExeU	:= IN1->IN1_DTEXEU
Local dDtExeP	:= IN1->IN1_DTEXEP

Do Case
	Case cRecUni == "2"
		cBase := "M"
	Case cRecUni == "3"
		cBase := "A"
EndCase
If cRecUni <> "1"
	nDias := EstBissest(nRecPrz,dDtExeU,cBase)
Else
	nDias := nRecPrz
EndIf
dDtExeP := dDtExeU + nDias

RecLock("IN1",.F.)
	IN1->IN1_DTEXEU := dData
	IN1->IN1_DTEXEP := dDtExeP
MsUnlock()

Return NIL