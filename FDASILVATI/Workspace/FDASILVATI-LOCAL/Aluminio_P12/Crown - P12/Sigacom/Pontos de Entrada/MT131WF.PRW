#Include 'Rwmake.ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MT131WF  ºAutor  ³ Alex Borges        º Data ³ 11/08/2017  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Ponto de entrada apos a Geracao da Cotacao. Serve somente  º±±
±±º          ³ para gravar o ID do comprador na sua respectiva cotacao.   º±±
±±º          ³ Projeto Protheus 12. Chamado 362811.                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Crown                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MT131WF()
      
Local _aArea   := GetArea()
Local _cUpdate := ""
Local _C8Num := Paramixb[1]

//Substituição do ponto de entrada MTA131C8
_aAreaC8 := SC8->(GetArea())
dbSelectArea("SC8")
dbSetOrder(1)
If dBSeek(xFilial("SC8")+_C8Num)
	While SC8->(!Eof()) .and. SC8->C8_NUM == _C8Num 
	
		SC8->(RecLock("SC8",.f.))
					   
		DbSelectArea("SC1")
		DbSetOrder(1)
		If DbSeek(xFilial("SC1") + SC8->C8_NUMSC + SC8->C8_ITEMSC)
			If !Empty(SC1->C1_A_ATF)
				If SC1->C1_DATPRF > dDATABASE  //Incluido em 08/10/04 por Ricardo Baldoni a pedido de Roberto Rodrigues
				   SC8->C8_PRAZO := SC1->C1_DATPRF - dDATABASE
				Endif
			EndIf   	
		EndIf   
		                                               ç
		SC8->C8_CRWCOTL := "S"
		SC8->C8_CRWUSUC := "PETR69A.PRX"
		SC8->C8_COMPRAD := Alltrim(cUserName)
		SC8->C8_CRWSOLI := SC1->C1_SOLICIT
		SC8->C8_A_TPCP  := SC1->C1_A_TPCP
		SC8->C8_A_TPTRA := SC1->C1_A_TPTRA
		SC8->C8_A_DTAPR := SC1->C1_A_DTAPR
		SC8->C8_USER    := __cUserId
		
		SC8->(MsUnlock()) 
		SC8->(dbSkip())
	EndDo
EndIf
RestArea(_aAreaC8)

/*_cUpdate += " UPDATE "+RetSqlName('SC8')+" SET C8_USER = '"+__cUserId+"' "
_cUpdate += " WHERE C8_FILIAL = '"+xFilial('SC8')+"' "
_cUpdate += " AND   C8_NUM    = '"+ _C8Num +"' "
_cUpdate += " AND   D_E_L_E_T_ = ' ' "
           
TcSqlExec( _cUpdate )
TcSqlExec( "COMMIT" )*/

//Alex Borges - 27/04/16 - Chamado 346533
/*If !Empty(SC8->C8_CODTAB)
	U_ALUCOM67(SC8->C8_NUM)	
EndIf*/

U_ALUCOM67(_C8Num)	



Return