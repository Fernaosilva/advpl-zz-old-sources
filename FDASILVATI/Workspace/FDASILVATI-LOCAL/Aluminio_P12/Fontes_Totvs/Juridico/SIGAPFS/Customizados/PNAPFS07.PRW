#include "topconn.ch"
#include "protheus.ch"
#include "fwmvcdef.ch"
#include "parmtype.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ J201CPF  º Autor ³ David Fernandes   º Data ³ 04/02/2013 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Processa as customizações na emissão da pré-fatura          º±±
±±º          ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP10 - Pinheiro Neto Advogados                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function J201CPF()

////////////
//DECLARA VARIAVEL
////////////
Local aRet		:= {.T.,""}
Local aAREATU	:= GetArea()
Local aAreaRD0  := RD0->(GetArea())
Local cCodPre	:= Trim(ParamIXB[1])
Local nIndice	:= 0
Local cCpoPesq	:= ""
Local cChave	:= ""
Local dData		:= CToD( '  /  /  ' )
Local dDataEmi	:= CToD( '  /  /  ' )

	//Replica os dados dos pagadores:
	cChave	:= xFilial("NX0") + cCodPre
	DbSelectArea("NX0")
	
	If (NX0->(DbSeek(cChave)))
		If Empty(NX0->NX0_CFTADC) //Se for fatura adicional, já é vinculada à NXG.
		
			dDataEmi := JurGetDados('NX0',1,xFilial('NX0')+NX0->NX0_COD,'NX0_DTEMI')
		
			If !Empty( NX0->NX0_CJCONT )
				DbSelectArea("NXP")
				nIndice		:= 1
				cCpoPesq	:= NX0->NX0_CJCONT
			ElseIf !Empty( NX0->NX0_CCONTR )
				DbSelectArea("NXP")
				nIndice		:= 2
				cCpoPesq	:= NX0->NX0_CCONTR
			EndIF
			
			DbSelectArea("NXG")
			NXG->(DbSetOrder(2)	)
			NXG->( DbSeek(xFilial("NXG")+cCodPre) )
			
			While NXG->NXG_CPREFT == cCodPre
				
				dData := U_PNAPVENC( NXG->NXG_CCDPGT, dDataEmi, NXG->NXG_CMOE )

				RecLock("NXG", .F.)

				NXG->NXG__DDESC := JurGetDados("NXP", nIndice, xFilial("NXP")+ cCpoPesq + NXG->(NXG_CLIPG+NXG_LOJAPG), "NXP__DDESC")
				NXG->NXG__PVENC := dData
				NXG->(MsUnlock())
				NXG->(DbCommit())

				NXG->(DbSkip())			
			EndDo
		
		EndIF
        
        //Grava o campo customizado tipo de contato do encaminhamento de fatura na pré-fatura. 
		U_EncPreft(NX0->NX0_COD, NX0->NX0_CFTADC, NX0->NX0_CJCONT, NX0->NX0_CCONTR)

		//Grava o campo Tradutor com o codigo do usuario de emissao, se houver		
		If !Empty(NX0->NX0_USUEMI)
			//RD0->(DbOrderNickName('RD0_USER')) ALTERADO PARA VIRADA
			RD0->(DbOrderNickName('RD0_0D'))

			If RD0->(DbSeek(xFilial('RD0') + NX0->NX0_USUEMI))

				RecLock("NX0",.F.)
				NX0->NX0__CPTRD := RD0->RD0_CODIGO
				NX0->(MsUnlock())
				NX0->(DbCommit())
				
			EndIf
		EndIf
	Else
		aRet := {.F., "Pré-Fatura não localizada: " + alltrim(cCodPre) }
	EndIF
	
RD0->(RestArea(aAreaRD0))
RestArea(aAREATU)

Return aRet

User Function PNAPVENC(cCdPGT, dData, cMoeda )
Local cCndPgInt  := SuperGetMv('MV_JCPGINT')    
Local cCndPgNac  := SuperGetMv('MV_JCPGNAC')
Local cMoedaNac  := SuperGetMv('MV_JMOENAC',,01 )
Local dVenc		:= CToD( '  /  /  ' )
Local cPreFt	:= ""
local aVenc		:= {}

Default cCdPGT := ""
Default dData		:= CToD( '  /  /  ' )
Default cMoeda		:= ""
                         
	If Empty(cCdPGT) .AND. Empty(dData).AND. Empty(cMoeda)
		If IsInCallStac("JURA202")
			cCdPGT	:= FwFldGet('NXG_CCDPGT')
			cMoeda		:= FwFldGet('NXG_CMOE')
			dData 	:= FwFldGet('NX0_DTEMI')
		ElseIf IsInCallStac("JURA203")
			cCdPGT	:= FwFldGet('NXG_CCDPGT')
			cMoeda		:= FwFldGet('NXG_CMOE')
			cPreFt	:= NX5->NX5_CPREFT
			dData 	:= JurGetDados('NX0',1,xFilial('NX0')+cPreFt,'NX0_DTEMI')
		Else
			dData	:= Date()
			cMoeda	:= NXG->NXG_CMOE
			cCdPGT 	:= NXG->NXG_CCDPGT
		EndIF
	EndIF
	
	If Empty(cCdPGT)
		If cMoeda	== cMoedaNac
			cCdPGT := cCndPgNac
		Else
			cCdPGT := cCndPgInt
		EndIF
	
	EndIF
	
	aVenc := Condicao( 1 , cCdPGT,, dData ) 
	If !Empty(aVenc)
		dVenc := aVenc[1][1]
	Else
		dVenc := stod('  /  /    ')
	EndIf

Return dVenc 



//-------------------------------------------------------------------
/*/{Protheus.doc}  EncPreft(cCodPre, cNVVCOD, cNW2COD, cNT0COD)	

Rotina para gravar o campo tipo de contato no encaminhamento de fatura da pré-fatura.


@Obs O acesso a tabela foi feito em duas querys para contornar o problema de indices duplicados na base do cliente.

@author TOTVS
@since 22/09/16
@version 1.0
/*/
//-------------------------------------------------------------------
User Function EncPreft(cCodPre, cNVVCOD, cNW2COD, cNT0COD)
Local aArea     := GetArea()
Local aAreaNVN  := NVN->(GetArea())
Local cQuery 	:= ""
Local cQuery2 	:= ""
Local cQryRes	:= ""  
Local cQryRes2	:= "" 

If NVN->(FieldPos('NVN_CPREFT')) > 0 .and. NVN->(FieldPos('NVN__TPCON')) > 0
	
	cQuery	:= " SELECT NVN.NVN_CCONT, NVN.NVN__TPCON, NVN.NVN_CLIPG, NVN.NVN_LOJPG   " + CRLF
	cQuery	+=  " FROM " + RetSqlName("NVN") +  " NVN " + CRLF
	cQuery	+=           " WHERE NVN.NVN_FILIAL = '"+ xFilial("NVN") +"'  " + CRLF 
	If Empty(cNVVCOD)
		If !Empty(cNW2COD)
			cQuery +=      " AND NVN.NVN_CJCONT = '"+ cNW2COD +"' " + CRLF
		Else
			If !Empty(cNT0COD)
				cQuery  += " AND NVN.NVN_CCONTR = '"+ cNT0COD +"' " + CRLF
			EndIf
		EndIf
	Else
		cQuery +=          " AND NVN.NVN_CFATAD = '"+ cNVVCOD +"' " + CRLF
	EndIf        
	cQuery +=              " AND NVN.D_E_L_E_T_ = ' ' " + CRLF

	
	cQuery  := ChangeQuery(cQuery, .F.)
	cQryRes	:= GetNextAlias()
	dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery ), cQryRes, .T., .F. )
	
	While !(cQryRes)->(EOF())
		
		cQuery2 := " SELECT R_E_C_N_O_ RECNONVN " + CRLF
		cQuery2 +=  " FROM " + RetSqlName("NVN") + " NVN " + CRLF
		cQuery2 +=       " WHERE NVN.NVN_FILIAL = '"+ xFilial("NVN") +"' " + CRLF 
		cQuery2 +=         " AND NVN.NVN_CPREFT = '"+ cCodPre +"' " + CRLF
		cQuery2 +=         " AND NVN.NVN_CCONT = '"+ (cQryRes)->NVN_CCONT +"' " + CRLF 
		cQuery2 +=         " AND NVN.NVN_CLIPG = '"+ (cQryRes)->NVN_CLIPG +"' " + CRLF
		cQuery2 +=         " AND NVN.NVN_LOJPG = '"+ (cQryRes)->NVN_LOJPG +"' " + CRLF 
		cQuery2 +=         " AND NVN.D_E_L_E_T_ = ' ' " + CRLF
		       
		cQuery2  := ChangeQuery(cQuery2, .F.)
		cQryRes2 := GetNextAlias()
		dbUseArea( .T., 'TOPCONN', TcGenQry( ,, cQuery2 ), cQryRes2, .T., .F. )
		
		NVN->(DbGoto((cQryRes2)->RECNONVN))
		RecLock("NVN", .F.)
		NVN->NVN__TPCON := (cQryRes)->NVN__TPCON
		NVN->(MsUnlock())
		NVN->(DbCommit())
		
		(cQryRes2)->(dbCloseArea())
		
		(cQryRes)->(DBSkip())
	EndDo
	
	(cQryRes)->(dbCloseArea())
	
EndIf

RestArea( aAreaNVN )
RestArea( aArea )

Return()

