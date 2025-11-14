#include "rwmake.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ MT240TOK ³Autor  ³Felipe Geraldo                              ³ Data ³19/03/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Ponto de Entrada para avisar e não permitir que requisição                      ³±±
±±³          ³ seja realizada se a etiqueta não for valida.                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Ponto de entrada no MATA240  (Internos).           		                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos - Crown Tampas                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.	                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR³  DATA  ³CHAMADO³        ALTERACAO OCORRIDA 			                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  ALEX BORGES³30/12/15³ Chamado 335694. Melhoria sobre requisição de                        ³±±
±±³             ³        ³ peças ao almoxarifado.                                              ³±±
±±³  ALEX BORGES³18/03/16³ Chamado 335694. Retirada a validação da qtd                         ³±±
±±³             ³        ³ de tikets.                                                          ³±±
±±³  ALEX BORGES³11/05/16³ Chamado 335694. Criado parametro p/ habilitar                       ³±±
±±³             ³        ³ a filial para obrigar a utilizar tickets.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima ³03/01/17³357963 ³Para os movimentos 501 e 002 do range de Produtos de         ³±±
±±³             ³        ³       ³060000000000000 ao 069999999999999 para os armazens 01,02,03 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

User Function MT240TOK()

_cArea := GetArea()

_lUsaTicket := GetMv("CE_USATCKT")

If _lUsaTicket
	If Alltrim(M->D3_TM) $ GETMV("CE_MOVALMO")   //ALEX BORGES - 30/12/15 - Chamado 335694
		If Substr(M->D3_COD,1,2) $ GETMV("CE_PRODALM")
			If M->D3_A_TICKE = 0
				MsgAlert("O Campo 'Ticket' precisa ser preenchido")
				Restarea(_cArea)
				Return .F.
			/*Else
				//Caso o ticket possuir mais de "x" vezes não permite inclusão
				nQtd := 0
				
				_cQuery  := "SELECT Count(*) QTD " 
				_cQuery  += "  FROM " + RetSqlName("SD3") 
				_cQuery  += " WHERE D3_FILIAL = '"+xFilial("SD3")+"' " 
				_cQuery  += "   AND D3_A_TICKE = '"+Str(M->D3_A_TICKE)+"' " 
				_cQuery  += "   AND D3_ESTORNO <> 'S' " 
				_cQuery  += "   AND D_E_L_E_T_ <> '*' "
				
				_cQuery  := ChangeQuery(_cQuery)
		      	DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBD3", .F., .F. )
		
		      	DbSelectArea("TRBD3")
		      	While TRBD3->(!Eof())
		        	nQtd := TRBD3->QTD 
		        	TRBD3->(dBSkip()) 	
			    EndDo
			    TRBD3->(dBCloseArea())
			    	
			    If nQtd >= GETMV("CE_QTDTICK")
			    	MsgAlert("O Ticket '"+Alltrim(Str(M->D3_A_TICKE))+"' ja foi utilizado "+Alltrim(Str(nQtd))+" vezes, favor informar outro Ticket!")
					Restarea(_cArea)
					Return .F.
			    EndIf*/
			    
			EndIf
			
			If Empty(M->D3_A_SOLTK)
				MsgAlert("O Campo 'Solicitante' precisa ser preenchido")
				Restarea(_cArea)
				Return .F.
			EndIf
			
		EndIf
	EndIf
EndIf

IF SM0->M0_CODIGO+SM0->M0_CODFIL <> "0103" 
	// Ricardo Lima - 03/01/17
	IF M->D3_TM = '501' .OR. M->D3_TM = '002'
		IF M->D3_LOCAL  = '01' .OR. M->D3_LOCAL = '02' .OR. M->D3_LOCAL = '03'
			IF M->D3_COD >= '060000000000000' .AND. M->D3_COD <= '069999999999999'
				IF EMPTY( M->D3_CRWMAQ )
					MsgBox("Para Concluir essa lançamento Você precisa preencher o campo Maquina.", "Movimento de Requisição", "STOP")
					Restarea(_cArea)	
	                Return .F.
				ELSE
				 Restarea(_cArea)	
	             Return .T.
				ENDIF
			ELSE
			 Restarea(_cArea)	
	         Return .T.
			ENDIF
		ELSE
		 Restarea(_cArea)	
	     Return .T.
		ENDIF
	ELSE
	 Restarea(_cArea)	
	 Return .T.
	ENDIF			
Endif

If !Empty(ALLTRIM(M->D3_ORIGEM))
	
	If M->D3_TM = "510"
		
		DbSelectArea("SB1")
		DbSetOrder(1)
		DbSeek(xFilial("SB1")+M->D3_COD)
		
		If SB1->B1_TIPO $ "PI"
			dbSelectArea("SD3")
			dbSetOrder(2)
			If dbSeek(xFilial()+ALLTRIM(M->D3_ORIGEM))
				If SD3->D3_OKETQ == 'N' .or. !Empty(SD3->D3_EMBARCA) .or. Substr(SD3->D3_CF,1,2) <> "PR" .or. SD3->D3_ESTORNO == "S"
					_cMens  := If(SD3->D3_ESTORNO=="S","A Etiqueta requisitada foi Estornada!",If(!Empty(SD3->D3_EMBARCA),"Esta Etiqueta ja foi Requisitada!","Esta etiqueta nao e uma producao!"))
					_cMens  := If(SD3->D3_OKETQ=='N',"A Etiqueta requisitada nao foi impressa corretamente",_cMens)
					Alert(_cMens)
					Restarea(_cArea)
					Return .F.
				Else
					If Left(M->D3_COD,9) == Left(SD3->D3_COD,9)
						dbSelectArea("SD3")
						dbSetOrder(2)
						If dbSeek(xFilial()+ALLTRIM(M->D3_ORIGEM))
							RecLock('SD3',.f.)
							Replace D3_EMBARCA with "S"
							MsUnlock()
							Restarea(_cArea)
							Return .t.
						Else
							Alert ("Problema ao gravar etiqueta requisitada ou etiqueta nao digitada. Processo Cancelado!")
							Restarea(_cArea)
							Return .f.
						EndIf
					Else
						Alert("Etiqueta com produto diferente!")
						Restarea(_cArea)
						Return .F.
					EndIf
				EndIf
			Else
				Alert ("Etiqueta nao encontrada. Favor verificar")
				Restarea(_cArea)
				Return .F.
			EndIf
		Else
			Alert ("A etiqueta nao e de um PI. Favor verificar")
			Restarea(_cArea)
			Return .F.
		EndIf
	Else
		Alert ("Para requisitar uma etiqueta de tampa basica deve-se usar o TM 510!!")
		Restarea(_cArea)
		Return .F.
	EndIf
ElseIf M->D3_TM = "510"
	Alert ("Para fazer requisicao do tipo 510 voce deve digitar o numero de uma etiqueta de tampa basica a ser requisitada!!")
	Restarea(_cArea)
	Return .F.
Else
	Restarea(_cArea)
	Return .T.
EndIf
