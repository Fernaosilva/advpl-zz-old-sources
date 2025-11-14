#INCLUDE "PROTHEUS.CH"
#INCLUDE "ATFA025.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ATFA025   ºAutor  ³Marcos R. Pires     º Data ³  12/07/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Cadastro de Locais                                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAATF                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Atfa025()

Local cAlias  := "SNL"
Local cTitulo := STR0001 		//"Cadastro de Locais"
Local cVldExc := "AF025VldEx()"
Local cVldAlt := "AF025Alt()" 

If AliasInDic( "SNL" )
	dbSelectArea( "SNL" )
	SNL->(dbSetOrder( 1 ))
	
	AxCadastro( cAlias, cTitulo, cVldExc, cVldAlt )
Else
	MsgAlert( STR0003 )	   		//"Tabela de Cadastro de Locais (SNL) não encontrada!"
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF025VldEx ºAutor  ³Marcos R. Pires    º Data ³  12/07/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validacao na exclusao do cadastro de locais.               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAATF                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function AF025VldEx()

Local lRet		:= .T.
Local aSaveArea:= GetArea()
Local aSaveSN1	:= SN1->(GetArea())

dbSelectArea("SN1")
dbSetOrder(1) //N1_FILIAL+N1_CBASE+N1_ITEM
dbSeek(xFilial("SN1"))

While ( SN1->(!Eof()) ) .And. ( SN1->N1_FILIAL == xFilial( "SN1" ) )
	If ( Alltrim(SN1->N1_LOCAL) == Alltrim(SNL->NL_CODIGO) )
		lRet := .F.
		Help( " ", 1, "AF025VldEx", , STR0002, 1, 0 ) 	//"Nao e possivel excluir Local associado a um Bem."
		Exit
	EndIf
	SN1->(dbSkip())
EndDo

RestArea(aSaveSN1)
RestArea(aSaveArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AF025Alt ºAutor  ³André Brito       º Data ³  08/10/13      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validacao na alteração do cadastro de locais.              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAATF                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/ 

Function AF025Alt()

Local lRet      := .T.
Local cQuery 	 := ""
Local cCod      := SNL->NL_CODIGO
Local aSaveArea := GetArea() 

#IFDEF TOP  

	If M->NL_BLOQ == "1"
		cQuery += " UPDATE " +RetSQLName( "SN1" )+ " SET N1_STATUS = 3"                                             
		cQuery += " WHERE  N1_FILIAL = '" + xFilial("SN1") + "'"
		cQuery += " AND N1_LOCAL ='"+ cCod +"'"
		cQuery += " AND D_E_L_E_T_ = ' ' "  
	ElseIf M->NL_BLOQ == "2"
		cQuery += " UPDATE " +RetSQLName( "SN1" )+ " SET N1_STATUS = 1"                                             
		cQuery += " WHERE  N1_FILIAL = '" + xFilial("SN1") +"'"
		cQuery += " AND N1_LOCAL ='"+ cCod +"'"
		cQuery += " AND D_E_L_E_T_ = ' ' "  
	EndIf 

	If (TCSQLExec(cQuery) < 0)
		MsgAlert(STR0004 + TCSQLError())
	EndIf
	
#ELSE

	dbSelectArea("SN1")
	dbSetOrder(1) 
	dbSeek(xFilial("SN1"))       
	
	While ( SN1->(!Eof()) ) .And. ( Alltrim(SN1->N1_LOCAL) == Alltrim(SNL->NL_CODIGO) ).And. ( SN1->N1_FILIAL == xFilial( "SN1" ) )
		If !Empty(SN1->N1_LOCAL) .And. SN1->N1_STATUS != "0"
				dbSelectArea("SNL")
				SNL->(dbSetOrder(1))
				If SNL->(dbSeek( xFilial("SNL") + SN1->N1_LOCAL))
					RecLock("SN1",.F.)                                                     	
					If SNL->NL_BLOQ == "1"
						SN1->N1_STATUS := "3" 
					ElseIf SNL->NL_BLOQ == "2"
						SN1->N1_STATUS := "1"					
					EndIf
					MsUnlock()
				EndIf
		EndIf
		SN1->(dbSkip())
	EndDo
	
#ENDIF 

RestArea(aSaveArea)		
Return lRet