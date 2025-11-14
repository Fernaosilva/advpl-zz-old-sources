#include "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±³ExecBlock ³ ALUATF05 ³ Autor ³ Marion                ³ Data ³ 28/11/2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡Æo ³Este programa altera o codigo base e o item do ativo fixo.    ³±±
±±³          ³Disparado por gatilho no campo N1_GRUPO seq 001 e 002         ³±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/     

User Function ALUATF05() 

Local _aArea  := GetArea()
Local _cQuery := ""
Local _cRet   := ""
Local _lFind  := .F.

If Alltrim(SX7->X7_CDOMIN) == 'N1_CBASE'
  _cRet := Alltrim(N1_CBASE)
ElseIf Alltrim(SX7->X7_CDOMIN) == 'N1_ITEM'
  _cRet  := Alltrim(N1_ITEM)
Endif   

DbSelectArea("SD1")
DbSetOrder(1)
DbSeek(xFilial("SD1") + N1_NFISCAL + N1_NSERIE + N1_FORNEC + N1_LOJA)
Do While !Eof() .and. N1_NFISCAL == SD1->D1_DOC ;
                .and.  N1_NSERIE == SD1->D1_SERIE ; 
                .and. N1_FORNEC == SD1->D1_FORNECE ;
                .and. N1_LOJA == SD1->D1_LOJA
	
	If Alltrim(SX7->X7_CDOMIN) == 'N1_CBASE'
		//If Alltrim(SD1->D1_CBASEAF) == Alltrim(N1_A_CBASE)
		If Alltrim(SD1->D1_CBASEAF) == Alltrim(N1_CBASE) + Alltrim(N1_ITEM)
			SN1->(Reclock("SN1",.F.))
			SN1->N1_A_CBASE := Substr(SD1->D1_CBASEAF,1,10)
			SN1->(msUnlock())
			_lFind := .T.
			Exit
		Endif   
	Else
		If Substr(SD1->D1_CBASEAF,1,10) == Alltrim(N1_A_CBASE)
			_lFind := .T.
			Exit
		EndIf
	EndIf

	DbSelectArea("SD1")
	DbSkip()

Enddo   

If _lFind

	DbSelectArea("SC7")
	DbSetOrder(1)
	DbSeek(xFilial("SC7") + SD1->D1_PEDIDO + SD1->D1_ITEMPC)
	
	DbSelectArea("SC1")
	DbSetOrder(1)
	DbSeek(xFilial("SC1") + SC7->C7_NUMSC + SC7->C7_ITEMSC)
	If !Empty(SC1->C1_A_ATF)
	
	   DbSelectArea("PB9")
	   DbSetOrder(1)
	   DbSeek(xFilial("PB9") + SC1->C1_A_ATF)
	
	   If PB9->PB9_GERAFI = 'N'
	      _cQuery  := "SELECT MAX(N1_CBASE) PROXNUM FROM " + RetSqlName("SN1") 
	      _cQuery  += " WHERE N1_FILIAL = '" + xFilial("PB9") + "'"
	      _cQuery  += " AND   SUBSTR(N1_CBASE,1,7) = '" + SubStr(SC1->C1_A_ATF,1,7) + "'"
	      _cQuery  += " AND   D_E_L_E_T_ = ' '"
	      _cQuery  := ChangeQuery(_cQuery)
	      DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBSN1", .F., .F. )
	
	      DbSelectArea("TRBSN1")
	      Do While !Eof()
	         If Alltrim(SX7->X7_CDOMIN) == 'N1_CBASE'
	            //_cRet := SubStr(SC1->C1_A_ATF,1,7) + If(SubStr(TRBSN1->PROXNUM,8,3)=='000','001',StrZero(Val(SubStr(TRBSN1->PROXNUM,8,3))+1,3)) 
	            _cRet := SubStr(SC1->C1_A_ATF,1,7) + If(SubStr(TRBSN1->PROXNUM,8,3)=='000','001',Soma1(SubStr(TRBSN1->PROXNUM,8,3)))
	         ElseIf Alltrim(SX7->X7_CDOMIN) == 'N1_ITEM'
	            _cRet  := '0000'
	         Endif   
	         Exit
	      Enddo
	      DbCloseArea()
	   Else
	      _cQuery  := "SELECT MAX(N1_ITEM) PROXNUM FROM " + RetSqlName("SN1") 
	      _cQuery  += " WHERE N1_FILIAL = '" + xFilial("PB9") + "'"
	      _cQuery  += " AND   N1_CBASE = '" + SC1->C1_A_ATF + "'"
	      _cQuery  += " AND   D_E_L_E_T_ = ' '"
	      _cQuery  := ChangeQuery(_cQuery)
	      DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBSN1", .F., .F. )
	      DbSelectArea("TRBSN1")
	      Do While !Eof()
	         If Alltrim(SX7->X7_CDOMIN) == 'N1_CBASE'
	            _cRet := SC1->C1_A_ATF
	         ElseIf Alltrim(SX7->X7_CDOMIN) == 'N1_ITEM'
	            If Empty(TRBSN1->PROXNUM)
	               _cRet := '0000'
	            Else
	               //_cRet  := StrZero(Val(TRBSN1->PROXNUM)+1,4) 
	               _cRet  := Soma1(TRBSN1->PROXNUM)
	            Endif   
	         Endif   
	         Exit
	      Enddo
	      DbCloseArea()
	   Endif
	Else
		Alert("Codificacao de Ativos nao foi informada na SC.")
	Endif      

Else
	Alert("Não foi localizado o item da NF com o codigo do bem informado!!!")
EndIf

RestArea(_aArea)

Return(_cRet)