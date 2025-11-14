#INCLUDE "RWMAKE.CH"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CYINVA13  ºAutor  ³Microsiga           º Data ³  08/08/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Cadastro de indices. Substitue a rotina padrao TECA140.     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CYINVA13()

ChkTemplate("LOT")

Private cCadastro := "Cadastro de taxas de indices"
Private aRotina   := { {"Pesquisar","AxPesqui",0,1} ,;
{"Visualizar","AxVisual",0,2} ,;
{"Incluir","T_AIncTaxa",0,3} ,;
{"Alterar","AxAltera",0,4} ,;
{"Excluir","AxDeleta",0,5}}

Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecTemplate

dbSelectArea("AAE")
dbSetOrder(1)
mBrowse( 6,1,22,75,"AAE" )

Return

Template Function AIncTaxa(cAlias,nReg,nOpc)
Local nOpca

nOpca := AxInclui(cAlias,nReg,nOpc,,,,"T_TudOkTax()")
dbSelectArea(cAlias)

Return nOpca

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TudOkTax  ºAutor  ³Microsiga           º Data ³  08/08/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Se o indice cadastrado for mensal e existir indice acumuladoº±±
±±º          ³associado calcula o acumulado conforme periodicidade do indice±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP7                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function TudOkTax()
Local _dBase := M->AAE_DATA, _aArea := GetArea(), _nIndAcum := 0, _nIndice := 0, _lAcum := .T.
Local _i := 0

AAD->(DbSetOrder(1))
If AAD->(Dbseek(xFilial("AAD")+M->AAE_CODIND))
	If AAD->AAD_CYPERI == 1 .and. !Empty(AAD->AAD_CYINDA)  // indice mensal com indice acumulador relacionado
		If AAD->(Dbseek(xFilial("AAD")+AAD->AAD_CYINDA))  // achou o indice relacionado
			AAE->(DbSetOrder(1))
			_nIndAcum := (1 + ((M->AAE_INDICE*Iif(M->AAE_SINAL == "1",1,-1))/100))
			For _i := 1 to (AAD->AAD_CYPERI-1)
				_dBase  := LastDay((_dBase - 31)) // ULTIMO DIA UTIL DO MES
				If AAE->(Dbseek(xFilial("AAE")+M->AAE_CODIND+Dtos(_dBase)))
					_nIndice  := (1 + ((AAE->AAE_INDICE*Iif(AAE->AAE_SINAL == "1",1,-1))/100))
					_nIndAcum := (_nIndAcum * _nIndice)
				Else
					Alert("O "+M->AAE_CODIND+" do dia "+dtoc(_dBase)+" nao foi localizado na tabela de indices")
					_lAcum := .F.
				Endif
			Next
			
			If _lAcum  // Grava o indice acumulado relacionado
				If AAE->(Dbseek(xFilial("AAE")+AAD->AAD_CODIND+Dtos(M->AAE_DATA)))
					RecLock("AAE",.F.)
					AAE->AAE_INDICE := (_nIndAcum-1)*100
					AAE->AAE_SINAL  := Iif(_nIndAcum < 0,"2","1")
				Else
					RecLock("AAE",.T.)
					AAE->AAE_FILIAL := xFilial("AAE")
					AAE->AAE_CODIND := AAD->AAD_CODIND
					AAE->AAE_DATA   := M->AAE_DATA
					AAE->AAE_INDICE := (_nIndAcum-1)*100
					AAE->AAE_SINAL  := Iif(_nIndAcum < 0,"2","1")
				Endif
				AAE->(MsunLock())
			Endif
		Endif
	Endif
Endif
RestArea(_aArea)
Return .T.