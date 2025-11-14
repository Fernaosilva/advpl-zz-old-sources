#include 'protheus.ch'
#include 'parmtype.ch'
#Include "TopConn.ch"



user function MT650ALT()
	
	Local cOP := ParamIXB[1]
	Local lRet:= .F.//Customizações do usuário
	Local aItem     := {}	
	Local cDoc :=''
	Local cFrom :=''
	Local cWhere :=''
	Local cQuery := ''
	Local cFilant := xFilial("SC2")
	Local cOPA := M->C2_NUM
	Local aAuto := {}
	Local nX := 0
	
	MsgAlert(ParamIXB[1] + "Achamos você!")
	//alufatb1 - atualização de tabela de preços
	


// Proximo numero de transferencia
	cDoc     := GetSxENum("SD3","D3_DOC",1)

	cQuery := "SELECT * FROM SD4990 WHERE"
	cQuery += " D4_FILIAL = '" + cFilAnt + "' AND"
	cQuery += " SUBSTRING(D4_OP,1,6) = '" +cOPA+"' AND"
	cQuery += " D_E_L_E_T_ <> '*'"
	cQuery += "ORDER BY D4_OP"
	cQuery := ChangeQuery(cQuery)


	TCQUERY cQuery NEW ALIAS "TRB"

	If         ! USED()
		//MsgBox(cQuery + ". Query errada","Erro!!!","STOP") 
		MessageBox(cQuery + ". Query errada","Erro!!!","STOP")
		EndIf

		DbSelectArea("TRB")
		TRB->(DbGoTop())

//Cabecalho a Incluir
		aadd(aAuto,{GetSxeNum("SD3","D3_DOC"),dDataBase}) //Cabecalho

//Itens a Incluir
		aItem := {}
		nItem:=1

		dbSelectArea("SB1")
		DbSetOrder()
		
		While TRB->( ! Eof() )
			aLinha := {}

            //Origem
			aadd(aLinha,{"ITEM",'00'+cvaltochar(nX),Nil})

			dbSeek(xFilial("SB1")+SD4->D4_COD)

			aadd(aLinha,{"D3_COD", SD4->D4_COD, Nil}) //Cod Produto origem
			aadd(aLinha,{"D3_DESCRI", SB1->B1_DESC, Nil}) //descr produto origem
			aadd(aLinha,{"D3_UM", SB1->B1_UM, Nil}) //unidade medida origem
			aadd(aLinha,{"D3_LOCAL", B1->B1_LOCPAD, Nil}) //armazem origem
			//aadd(aLinha,{"D3_LOCALIZ", PadR("01", tamsx3('D3_LOCALIZ') [1]),Nil}) //Informar endereço origem

            //Destino
			aadd(aLinha,{"D3_COD", SB1->B1_COD, Nil}) //cod produto destino
			aadd(aLinha,{"D3_DESCRI", SB1->B1_DESC, Nil}) //descr produto destino
			aadd(aLinha,{"D3_UM", SB1->B1_UM, Nil}) //unidade medida destino
			aadd(aLinha,{"D3_LOCAL","03", Nil}) //armazem destino
			//aadd(aLinha,{"D3_LOCALIZ", PadR("03", tamsx3('D3_LOCALIZ') [1]),Nil}) //Informar endereço destino

			aadd(aLinha,{"D3_QUANT", SD4->D4_QUANT, Nil}) //Quantidade
			//aadd(aLinha,{"D3_QUANT", SD4->D4_QTBX, Nil}) //Quantidade
			aadd(aLinha,{"D3_ESTORNO", "", Nil}) //Estorno
			aadd(aLinha,{"D3_OBS", "EM PROC. OP: "+cOPA, Nil}) //Estorno
			aadd(aLinha,{"D3_NUMSEQ", "", Nil}) // Numero sequencia D3_NUMSEQ

			aAdd(aAuto,aLinha)
			TRB->(DbSkip())
		End

		dbCloseArea("SB1")

		MSExecAuto({|x,y| mata261(x,y)},aAuto,3)

		/*If !lMsErroAuto
			ConOut("Incluido com sucesso! " + cDoc) Else
			ConOut("Erro na inclusao!")
			MostraErro()
		EndIf*/
		if lMsErroAuto
    MostraErro()
    lContinua := .F.
else
    //
    conout("Inclusão de movimentação multipla efetuada com sucesso")
    lContinua := .T.
EndIf

conout("Finalizado a inclusão de movimentação multipla")

	
		
Return
