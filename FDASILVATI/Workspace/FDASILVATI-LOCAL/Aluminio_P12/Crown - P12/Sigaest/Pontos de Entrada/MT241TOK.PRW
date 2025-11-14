#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ MT241TOK  ºAutor  ³Alex Borges         º Data ³ 30/12/2015 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Ponto de Entrada de validação do movimento interno         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Ponto de entrada no MATA241  (Internos Mod. 2).            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.	          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 			              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³  ALEX BORGES  ³22/03/16³ Chamado 335694. Retirada a validação da qtd  ³±±
±±³               ³        ³ de tikets.                                   ³±±
±±³  ALEX BORGES  ³11/05/16³ Chamado 335694. Criado parametro p/ habilitar³±±
±±³               ³        ³ a filial para obrigar a utilizar tickets.    ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

User Function MT241TOK()

_cArea := GetArea()

_nTM    := Ascan(aHeader, {|x| alltrim(x[2])=="D3_TM"      })
_nCOD   := Ascan(aHeader, {|x| alltrim(x[2])=="D3_COD"     })
_nTckt  := Ascan(aHeader, {|x| alltrim(x[2])=="D3_A_TICKE" })
_nSol   := Ascan(aHeader, {|x| alltrim(x[2])=="D3_A_SOLTK" })

_aTckt  := {}

_lUsaTicket := GetMv("CE_USATCKT")

If _lUsaTicket
	For n:=1 To Len(Acols)
		lExiste := .f.
		If len(_aTckt) = 0
			aadd(_aTckt, {Acols[n,_nTckt],1} )	
		Else
			For y:=1 To len(_aTckt)
			    If _aTckt[y][1] = Acols[n,_nTckt]
			   		_aTckt[y][2] := _aTckt[y][2] + 1
			   		lExiste := .T.
			   	EndIf
			Next y
			If !lExiste
				aadd(_aTckt, {Acols[n,_nTckt],1} )	    	
			EndIf 
		EndIf
	Next n
	
	
	For n:=1 To Len(Acols)
	
		If Alltrim(cTM) $ GETMV("CE_MOVALMO")
			If Substr(Acols[n,_nCOD],1,2) $ GETMV("CE_PRODALM")
				If Empty(Acols[n,_nSol])
					MsgAlert("O Campo 'Solicitante' precisa ser preenchido na linha '"+Alltrim(Str(n))+"'")
					Restarea(_cArea)
					Return .F.
				EndIf
				
				If Acols[n,_nTckt] = 0
					MsgAlert("O Campo 'Ticket' precisa ser preenchido na linha '"+Alltrim(Str(n))+"'")
					Restarea(_cArea)
					Return .F.
				/*Else
					nQtdBD := 0	
					
					_cQuery  := "SELECT Count(*) QTD " 
					_cQuery  += "  FROM " + RetSqlName("SD3") 
					_cQuery  += " WHERE D3_FILIAL = '"+xFilial("SD3")+"' " 
					_cQuery  += "   AND D3_A_TICKE = '"+Alltrim(Str(Acols[n,_nTckt]))+"' " 
					_cQuery  += "   AND D3_ESTORNO <> 'S' " 
					_cQuery  += "   AND D_E_L_E_T_ <> '*' "
					
					_cQuery  := ChangeQuery(_cQuery)
			      	DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBD3", .F., .F. )
			
			      	DbSelectArea("TRBD3")
			      	While TRBD3->(!Eof())
			        	nQtdBD := TRBD3->QTD 
			        	TRBD3->(dBSkip()) 	
				    EndDo
				    TRBD3->(dBCloseArea())
				    	
				    If nQtdBD >= GETMV("CE_QTDTICK")
				    	MsgAlert("O Ticket '"+Alltrim(Str(Acols[n,_nTckt]))+"' ja foi utilizado "+Alltrim(Str(nQtdBD))+" vezes em outras requisições, precisa informar outro Ticket!")
						Restarea(_cArea)
						Return .F.
				    Else
				    	For y:=1 To len(_aTckt)
						    If _aTckt[y][1] = Acols[n,_nTckt]
						   		If (nQtdBD + _aTckt[y][2]) >= GETMV("CE_QTDTICK")
							    	MsgAlert("O Ticket '"+Alltrim(Str(Acols[n,_nTckt]))+"' ja foi utilizado "+Alltrim(Str(nQtdBD))+" vezes em outras requisições, e nesta requisição foi informado "+Alltrim(Str(_aTckt[y][2]))+" vezes, o máximo é "+Alltrim(Str(GETMV("CE_QTDTICK")))+" por Ticket!")
									Restarea(_cArea)
									Return .F.
								EndIf
						   	EndIf
						Next y	
				    EndIf*/
				EndIf			
			EndIf
		EndIf
	Next  
EndIf
		
Return .T.