#INCLUDE "PROTHEUS.CH"
#include 'parmtype.ch'
#include 'topconn.ch'
#INCLUDE "TBICONN.CH"

User Function PCPADDTAGS()   

Local cRet := ""
Local cTransac 	:= PARAMIXB[1] // Transação que está sendo trafegada. Ex: Item.
Local cEvent 	:= PARAMIXB[2] // Evento da transação. upsert/delete.
Local cPont 	:= PARAMIXB[3] // Ponteiro para recuperar as informações da transação. Ex: &(cPont+"B1_COD") -> retorna o código do produto.

If UPPER(AllTrim(cTransac)) == "ITEM" //Trafegando a mensagem de Produtos.
	If UPPER(AllTrim(cEvent)) == "UPSERT" //Atualizando ou Incluindo um produto.
		cRet := "<XDESCRIC>" + xEncDesc(&(cPont+"B1_ALERGE2")) + "</XDESCRIC>"
		cRet += "<XALERGMP>" + xEncAlerg(&(cPont+"B1_COD")) + "</XALERGMP>"
	EndIf
ElseIf UPPER(alltrim(cTransac)) == "PRODUCTIONORDER"
	If UPPER(AllTrim(cEvent)) == "UPSERT"
		
		cRet := "<XSUGESLT>" + &(cPont+"->C2_SUGESLT") + "</XSUGESLT>"
		cRet += xTagTol()
	EndIf
EndIF

Return( cRet )

Static Function xEncDesc(cProd)

	Local aArea := GetArea()
	Local cRet 	:= posicione("SX5", 1,xFilial("SX5") + "Z2" + cProd, "X5_DESCRI") 

	RestArea(aArea)
	
Return cRet

Static Function xEncAlerg(cProd)
	
	Local aArea 	:= GetArea()
	Local aAreaSZR 	:= SZR->(GetArea())
	Local cRet		:= ""	
	
	dbSelectArea("SZR")
	SZR->(dbSetOrder(1))//ZR_FILIAL + ZR_COD
	
	If SZR->(dbSeek(xFilial("SZR") + cProd))
		cRet := SZR->ZR_ALERGMP
	EndIf
	
	RestArea(aAreaSZR)
	RestArea(aArea)	
	
return cRet

Static Function xTagTol()
	
	Local cAliasSD4   := ""
	Local cQuery	  := ""
	Local cRet		  := ""
	Local nToler	  := 0
	Local cPont 	:= PARAMIXB[3] // Ponteiro para recuperar as informações da transação. Ex: &(cPont+"B1_COD") -> retorna o código do produto.
	
    cAliasSD4 := GetNextAlias()

    cQuery := " SELECT SD4.D4_TRT, "
    cQuery +=        " SD4.D4_COD "
    cQuery +=   " FROM " + RetSqlName("SD4") + " SD4 "
    cQuery +=  " WHERE SD4.D4_FILIAL  = '" + xFilial("SD4") + "' "
    cQuery +=    " AND SD4.D_E_L_E_T_ = ' ' "
    cQuery +=    " AND SD4.D4_OP = '" + AllTrim(&(cPont+'->(C2_NUM+C2_ITEM+C2_SEQUEN)')) + "' "
    cQuery +=  " ORDER BY 1 "

    cQuery := ChangeQuery(cQuery)

    dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQuery),cAliasSD4,.T.,.T.)	
	
   If (cAliasSD4)->(!Eof())
       cRet := "<CustomInfoProd>"
       While !(cAliasSD4)->(Eof())

              cCodProd  :=	&(cPont+'->(C2_PRODUTO)')
              nToler    :=	POSICIONE("SG1",1,xFilial("SG1")+cCodProd+(cAliasSD4)->(D4_COD),"G1_TORLPES")

              cRet     +=	"<XTOL>" + AllTrim(&(cPont+'->(C2_NUM+C2_ITEM+C2_SEQUEN)')) + "|" + xEncOp(cCodProd , AllTrim(&(cPont+'->C2_ROTEIRO')))   + "|" + AllTrim((cAliasSD4)->(D4_COD)) + "|" + Alltrim(cValToChar(nToler)) +  "</XTOL>"
              (cAliasSD4)->(dbSkip())
       Enddo

       (cAliasSD4)->(dbCloseArea())
   		cRet +=  "</CustomInfoProd>"
   Endif

  // cRet +=  "</CustomInfoProd>"
	
return cRet

Static Function xEncOp(cProd,cRot)
	
	Local aArea   	:= GetArea()
	Local aAreaSG2	:= SG2->(GetArea())
	Local cRet	  := ""
	Local cChvSG2 := xFilial("SG2") + cProd + cRot 
	
	dbSelectArea("SG2")
	SG2->(dbSetOrder(1))//G2_FILIAL+G2_PRODUTO+G2_CODIGO+G2_OPERAC
	If SG2->(dbSeek(cChvSG2 ))
		While SG2->(!Eof()) .and. cChvSG2 == SG2->(G2_FILIAL + G2_PRODUTO + G2_CODIGO)   
			cRet := SG2->G2_OPERAC
			SG2->(dbSkip())
		EndDo
	Endif
	
	RestArea(aAreaSG2)
	RestArea(aArea)
	
Return cRet
