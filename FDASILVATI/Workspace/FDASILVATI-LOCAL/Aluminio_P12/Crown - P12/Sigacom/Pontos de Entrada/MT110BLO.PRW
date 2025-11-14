#include "rwmake.ch"

User Function MT110BLO()

SetPrvt("NCRWFLAG")

/*/
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
|| FUNCAO....: MT110BLO | AUTOR.: Felipe Geraldo               |DATA.: 23/03/05  ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
|| DESCRICAO.: P.E. na aprovacao, bloqueio ou rejeicao da SC.                    ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||                            ULTIMAS ALTERACOES                                 ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||  DATA  ||ALTERADO POR||                MOTIVO/DESCRICAO                       ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||22.02.06||  Felipe    || Tratamento do patametro mv_par02 quando for lib. por  ||
||        ||            || SC gravar os campos em todos os itens da SC.          ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||22.02.06||  Felipe    || Gravacao da area e rest. da mesma ao final da rotina  ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||22.08.08|| Luiz Cesar || Gravacao flg C1_WF = '2' - Nao gerado pelo workflow   ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
||22.08.08|| Luiz Cesar || Troca de cusuario por cusername                       ||
||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||| 
||13.08.12|| Cristiane  || Nao permitir quem inclui SC aprovar Chamado 246607    ||
||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||| 
||23.10.12|| Felipe MRC || PROJETO A019/09 - CHAMADO 254830 - Exibe mensagem com ||
||        ||            || os valores da SC, perguntando se realmente deseja que ||
||        ||            || a SC seja aprovada								     ||
|||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||||
/*/

cCRWUser := "__CUSERID"
_cAlias  := GetArea()  //Felipe em 22/02/06
_cFilial := xFilial()
_cNumSc  := SC1->C1_NUM  
_cItemSc := SC1->C1_ITEM

//Felipe - 23/10/12 - Itens que exibem o valor na tela
_nValTotSC := 0
_cMoeda    := ""
_cImport   := ""

//Valida o Usuario
VERUSU()

If nCRWFlag == 0
	If ParamIXB[1] = 1  //Liberacao
		If MV_PAR02 = 2 //Felipe em 22/02/06
			
			//Felipe - 23/10/12 - Soma os valores de todos os itens
			Processa( { || MT110SUM() } , "Verificando os itens da SC... Aguarde" ) 
			
			//Felipe - 23/10/12 - Se ha valor na SC, mostra o valor e pergunta se realmente deseja aprovar
			If _nValTotSC > 0
  				If _cImport == "S" //Se a SC esta cadastrada como importada
					If _cMoeda == "D" //Se o ultimo pedido do item for em dolar
						If !MsgYesNo("O Valor estimado da SC é US$ " + Alltrim( Transform ( _nValTotSC , "@E 99,999,999.99" ) ) + " EXWORKS. Deseja realmente liberar?" ,"AVISO")
							RestArea(_cAlias)
							Return .f.
						EndIf
					Else //Se o ultimo pedido do item nao foi em dolar 
						If !MsgYesNo("O Valor estimado da SC é R$ " + Alltrim( Transform ( _nValTotSC , "@E 99,999,999.99" ) ) + ". Deseja realmente liberar?" ,"AVISO")
							RestArea(_cAlias)
							Return .f.
						EndIf
					EndIf
				Else //Se a SC esta cadastrada como nacional
					If _cMoeda == "D" //Se o ultimo pedido do item for em dolar
						If !MsgYesNo("O Valor estimado da SC é US$ " + Alltrim( Transform ( _nValTotSC , "@E 99,999,999.99" ) ) + ". Deseja realmente liberar?" ,"AVISO")
							RestArea(_cAlias)
							Return .f.
						EndIf
					Else //Se o ultimo pedido do item nao foi em dolar 
						If !MsgYesNo("O Valor estimado da SC é R$ " + Alltrim( Transform ( _nValTotSC , "@E 99,999,999.99" ) ) + ". Deseja realmente liberar?" ,"AVISO")
							RestArea(_cAlias)
							Return .f.
						EndIf
					EndIf				
				EndIf
			EndIf
			
			While _cNumSc = SC1->C1_NUM .AND. _cFilial = SC1->C1_FILIAL
				RecLock("SC1",.F.)
				SC1->C1_WF      := "2"
				SC1->C1_LIBERAD := "S"
				SC1->C1_CRWUSUL := cUsername
				SC1->C1_CRWCOTL := "S"
				SC1->C1_DATALIB := dDatabase
				SC1->(MsUnlock())
				SC1->(DbSkip())
			End
		Else
			RecLock("SC1",.f.)
			SC1->C1_WF      := "2"
			SC1->C1_LIBERAD := "S"
   		    SC1->C1_CRWUSUL := cUsername
			SC1->C1_CRWCOTL := "S"
			SC1->C1_DATALIB := dDatabase
			SC1->(MsUnlock())
		EndIf

		Aviso( "Aprovado" , "Solicitação aprovada com sucesso!!" , {"&Ok"} )
	
	ElseIf ParamIXB[1] = 3 //Bloqueio
		If Mv_Par02 = 2    //Felipe em 22/02/06
			While _cNumSc = SC1->C1_NUM .AND. _cFilial = SC1->C1_FILIAL
				RecLock("SC1",.f.)
                SC1->C1_WF      := ""
				SC1->C1_LIBERAD := ""
				SC1->C1_CRWUSUL := ""
				SC1->C1_CRWCOTL := ""
				SC1->C1_DATALIB := CTOD("")
				SC1->(MsUnlock())
				SC1->(DbSkip())
			End
		Else
			RecLock("SC1",.f.)       
			SC1->C1_WF      := ""
			SC1->C1_LIBERAD := ""
			SC1->C1_CRWUSUL := ""
			SC1->C1_CRWCOTL := ""
			SC1->C1_DATALIB := CTOD("")
			SC1->(MsUnlock())
		EndIf

		Aviso( "Bloqueado" , "Solicitação foi bloqueada!!" , {"&Ok"} )
	
	ElseIf ParamIXB[1] = 2	//Rejeicao
		If Mv_Par02 = 2     //Felipe em 22/02/06
			While _cNumSc = SC1->C1_NUM .AND. _cFilial = SC1->C1_FILIAL
				RecLock("SC1",.f.)
				SC1->C1_WF      := ""
				SC1->C1_LIBERAD := ""
				SC1->C1_CRWUSUL := ""
				SC1->C1_CRWCOTL := ""
				SC1->C1_DATALIB := CTOD("")
				SC1->(MsUnlock())
				SC1->(DbSkip())
			End
		Else
			RecLock("SC1",.f.)       
			SC1->C1_WF      := ""
			SC1->C1_LIBERAD := ""
			SC1->C1_CRWUSUL := ""
			SC1->C1_CRWCOTL := ""
			SC1->C1_DATALIB := CTOD("")
			SC1->(MsUnlock())
		EndIf

		Aviso( "Rejeitado" , "Solicitação foi rejeitada!!" , {"&Ok"} )
	EndIf
	
	RestArea(_cAlias)
	Return .t.
Else
	Alert ("Solicitação não pode ser aprovada!!")
	RestArea(_cAlias)
	Return .f.
EndIf

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³  VERUSU  ³ Autor ³ Felipe Geraldo        ³ Data ³ 23.03.05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Valida o usuario											  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static FUNCTION VERUSU()

Local _cSolicitante	:=""
nCRWFlag := 1
_cSolicitante:=alltrim(SC1->C1_SOLICIT)
_cCodUser:=alltrim(SC1->C1_USER)     

If ALLTRIM(SUBSTR(cusername,1,10)) == _cSolicitante .or. __cuserid == _cCodUser    
	Alert(" Usuario sem permissao de aprovar a SC que inclui. ")
	nCRWFlag := 1
Else
	If UPPER(ALLTRIM(CUSERNAME)) == "ADMINISTRADOR"
		nCRWFlag := 0
	Else
		DbSelectArea("SAK")
		DbSetOrder(2)
		If DbSeek(xFilial("SAK") + &cCRWUser)
			If UPPER(ALLTRIM(SC1->C1_SOLICIT)) $ UPPER(SAK->AK_CRWSTR) .or. (AllTrim(SAK->AK_CRWSTR) == "**")
				nCRWFlag := 0
			Else
				cCRWMens := "Usuario <" + UPPER(AllTrim(CUSERNAME)) + "> sem permissao para liberar SC solicitadas por <" + UPPER(ALLTRIM(SC1->C1_SOLICIT)) + "> . Favor verificar."
				Alert(cCRWMens)
				nCRWFlag := 1
			Endif
		Else
			cCRWMens := "Usuario <" + UPPER(AllTrim(CUSERNAME)) + "> nao cadastrado como Aprovador. Favor verificar."
			Alert(cCRWMens)
			nCRWFlag := 1
		Endif
	Endif
EndIf  

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ MT110SUM ³ Autor ³ Felipe Geraldo        ³ Data ³ 23.10.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Soma os valores de todos os itens da SC					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MT110SUM()

//Variaveis Locais
Local _aAreaAtu := GetArea()
Local _aAreaSC1 := SC1->(GetArea())
Local _cCodDe   := "012"
Local _cCodAte  := "075"
Local _cImpAux  := ""
Local _nCount   := 0

//Verifica todos os itens da SC
dbSelectArea("SC1")
dbSetOrder(1)
dbSeek( xFilial("SC1") + _cNumSc )
While SC1->(!Eof()) .AND. SC1->C1_FILIAL == xFilial("SC1") .AND. SC1->C1_NUM == _cNumSc
    
	//Valida se o produto eh um item de estoque pelo range de codigos
	If Substr(SC1->C1_PRODUTO,1,3) >= _cCodDe .AND. Substr(SC1->C1_PRODUTO,1,3) <= _cCodAte
        
		//Variavel auxiliar para comparar se todos os itens sao importados ou nacionais
		_cImpAux := Iif(Empty(SC1->C1_IMPORT),"N",SC1->C1_IMPORT)
        
		//Valida se ha itens da SC com valores de moedas diferentes
		If _nCount = 0
			_nCount  := 1
			_cMoeda  := SC1->C1_A_MOEDA
			_cImport := _cImpAux
		Else
			If _cMoeda <> SC1->C1_A_MOEDA //Se os itens da SC estao com moedas diferentes
				_nValTotSC := 0 //Valor total fica 0 para nao apresentar a mensagem, pois ha inconsistencia
				Aviso( "Inconsistência" , "O valor estimado da SC não pode ser apresentado pois existem moedas diferentes entre os itens!!" , {"&Ok"} )
				Exit
			EndIf
			If _cImport <> _cImpAux //Se ha itens nacionais e itens importadas na mesma SC 
				_nValTotSC := 0 //Valor total fica 0 para nao apresentar a mensagem, pois ha inconsistencia
				Aviso( "Inconsistência" , "O valor estimado não pode ser apresentado pois existem itens importados e nacionais na SC!!" , {"&Ok"} )
				Exit
			EndIf
		EndIf
		
		//Soma o valor total de cada item da SC
		_nValTotSC := _nValTotSC + SC1->C1_VLTOT

	EndIf

	//Posiciona no proximo item
	SC1->(dbSkip())

End

//Restaura areas
RestArea(_aAreaSC1)
RestArea(_aAreaAtu)

Return