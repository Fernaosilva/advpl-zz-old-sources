#INCLUDE "rwmake.ch"
#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณXGFEA065  บ Autor ณ Alberto            บ Data ณ  02/10/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Ponto de entrada na geracao do documento de frete.         บฑฑ
ฑฑบ          ณ tratamento para frete inbound                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP6 IDE                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

User Function GFEA065()


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

Local aParam     := PARAMIXB
Local xRet       := .T.
Local oObj       := ''
Local cIdPonto   := ''
Local cIdModel   := ''
Local lIsGrid    := .F.

Local nLinha     := 0
Local nQtdLinhas := 0
Local cMsg       := ''


If aParam <> NIL
	
	oObj       := aParam[1]
	cIdPonto   := aParam[2]
	cIdModel   := aParam[3]
	lIsGrid    := ( Len( aParam ) > 3 )
	/*/
	If lIsGrid
		nQtdLinhas := oObj:GetQtdLine()
		nLinha     := oObj:nLine
	EndIf
	/*/
	
	If cIdPonto == 'MODELCOMMITTTS'
		_noperacao := oobj:noperation
		If GW3->GW3_SITFIS <>'4' .AND. GW3->GW3_SITREC <>'4' .AND. GW3->GW3_SIT $ ('3,4') .and. (_noperacao = 3 )
//			_cTomador:=  GetAdvFVal("GXG","GXG_A_TOMA",XFILIAL("GXG")+GW3->GW3_CTE,5,"")
         //Verifica se jah existe o documento de entrada
         Dbselectarea("SF1")
         Dbsetorder(8)
         If Dbseek(XFILIAL("SF1")+GW3->GW3_CTE)
			   ApMsgInfo('Documento de frete '+ALLTRIM(GW3->GW3_NRDF)+' ja tem documento de entrada gerado no modulo de compras. O documento de frete nao serแ gerado.')
				RecLock("GW3",.F.)
				DbDelete()
				MsUnLock()

				RecLock("GXG",.F.)
				GXG->GXG_EDISIT :='3'
				MsUnLock()

	            Dbselectarea("GW4")
    	        Dbsetorder(1)
        	    If Dbseek(XFILIAL("GW4")+GW3->GW3_EMISDF+"CTE  "+GW3->GW3_SERDF+GW3->GW3_NRDF)
	               While !eof() .AND.  GW4->GW4_NRDF+GW4->GW4_SERDF+GW4->GW4_EMISDF = GW3->GW3_NRDF+GW3->GW3_SERDF+GW3->GW3_EMISDF   
						RecLock("GW4",.F.)
						DbDelete()
						MsUnLock()
						dbskip()
				   Enddo
                Endif
         Else 
				_cTomador :=GXG->GXG_A_TOMA
				If _cTomador = '0' //Tomador eh o remetente
					_cCodToma := GW3->GW3_CDREM
				Elseif _cTomador = '1' //Tomador eh o expedidor
					_cCodToma := GW3->GW3_EMISDF
				Elseif _cTomador = '2' //Tomador eh o recebedor
					_cCodToma := GW3->GW3_CDDEST
				Elseif _cTomador = '3' //Tomador eh o destinatario
					_cCodToma := GW3->GW3_CDDEST
				Endif
				_cCNPJToma:= GetAdvFVal("GU3","GU3_IDFED",XFILIAL("GU3")+_cCodToma,1,"")
			
				_cEmisDC  :=  GetAdvFVal("GW4","GW4_EMISDC",XFILIAL("GW4")+GW3->GW3_EMISDF+GW3->GW3_CDESP+GW3->GW3_SERDF+GW3->GW3_NRDF,1,"")
				_cCNPJEmis:= GetAdvFVal("GU3","GU3_IDFED",XFILIAL("GU3")+_cEmisDC,1,"")
			
				If _cCNPJToma = _cCNPJEmis
					_cSitFis ='1'
					_cSitRec ='6'
				Elseif _cCNPJToma <> _cCNPJEmis
					_cSitFis ='6'
					_cSitRec ='1'
				Endif
				RecLock("GW3",.F.)
				GW3->GW3_SITFIS := _cSitFis
				GW3->GW3_SITREC := _cSitRec
				MsUnlock()
         Endif 
			
			
			
		Endif
		/*/
		If     cIdPonto == 'MODELPOS'
			cMsg := 'Chamada na valida็ใo total do modelo.' + CRLF
			cMsg += 'ID ' + cIdModel + CRLF
			
			xRet := ApMsgYesNo( cMsg + 'Continua ?' )
			
		ElseIf cIdPonto == 'FORMPOS'
			cMsg := 'Chamada na valida็ใo total do formulแrio.' + CRLF
			cMsg += 'ID ' + cIdModel + CRLF
			
			If      lIsGrid
				cMsg += 'ษ um FORMGRID com ' + Alltrim( Str( nQtdLinhas ) ) + ' linha(s).' + CRLF
				cMsg += 'Posicionado na linha ' + Alltrim( Str( nLinha     ) ) + CRLF
			Else
				cMsg += 'ษ um FORMFIELD' + CRLF
			EndIf
			
			xRet := ApMsgYesNo( cMsg + 'Continua ?' )
			
		ElseIf cIdPonto == 'FORMLINEPRE'
			If aParam[5] == 'DELETE'
				cMsg := 'Chamada na pre valida็ใo da linha do formulแrio. ' + CRLF
				cMsg += 'Onde esta se tentando deletar a linha' + CRLF
				cMsg += 'ID ' + cIdModel + CRLF
				cMsg += 'ษ um FORMGRID com ' + Alltrim( Str( nQtdLinhas ) ) + ' linha(s).' + CRLF
				cMsg += 'Posicionado na linha ' + Alltrim( Str( nLinha     ) ) + CRLF
				xRet := ApMsgYesNo( cMsg + 'Continua ?' )
			EndIf
			
		ElseIf cIdPonto == 'FORMLINEPOS'
			cMsg := 'Chamada na valida็ใo da linha do formulแrio.' + CRLF
			cMsg += 'ID ' + cIdModel + CRLF
			cMsg += 'ษ um FORMGRID com ' + Alltrim( Str( nQtdLinhas ) ) + ' linha(s).' + CRLF
			cMsg += 'Posicionado na linha ' + Alltrim( Str( nLinha     ) ) + CRLF
			xRet := ApMsgYesNo( cMsg + 'Continua ?' )
			
		ElseIf cIdPonto == 'MODELCOMMITTTS'
			ApMsgInfo('Chamada apos a grava็ใo total do modelo e dentro da transa็ใo.')
			
		ElseIf cIdPonto == 'MODELCOMMITNTTS'
			ApMsgInfo('Chamada apos a grava็ใo total do modelo e fora da transa็ใo.')
			
		ElseIf cIdPonto == 'FORMCOMMITTTSPOS'
			ApMsgInfo('Chamada apos a grava็ใo da tabela do formulแrio.')
			
		ElseIf cIdPonto == 'MODELCANCEL'
			cMsg := 'Deseja Realmente Sair ?'
			xRet := ApMsgYesNo( cMsg )
			
		ElseIf cIdPonto == 'BUTTONBAR'
			xRet := { {'Salvar', 'SALVAR', { || Alert( 'Salvou' ) } } }
			
		EndIf
		/*/
	EndIf
Endif	
Return xRet
	
