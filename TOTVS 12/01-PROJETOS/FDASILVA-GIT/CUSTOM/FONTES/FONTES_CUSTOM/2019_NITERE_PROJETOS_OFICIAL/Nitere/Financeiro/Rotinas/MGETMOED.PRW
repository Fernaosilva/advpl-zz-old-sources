#include 'rwmake.ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MGetMoed º Autor ³ Emerson D Batista  º Data ³  13/04/2004  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Programa para Atualizacao do Dolar (ou qualquer outra moeda)º±±
±±º          ³ apos as cotacoes do dia (normalmente apos as 17h30).        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Rodar a partir do Menu ou via JOB agendado todo dia depois  º±±
±±º          ³ das 18h00 para ser apos o fechamento do dolar do dia.       º±±
±±º          ³ Pode-se usar a mesma rotina para atualizar quaisquer moedas º±±
±±º          ³ que possuam cotacao oficial no site do Banco Central.       º±±
±±º          ³ Caso o Banco Central mude o endereço do arquivo CSV, altere º±±
±±º          ³ no fonte ou crie um parametro.                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDATA      ³ ANALISTA ³  MOTIVO                                          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          ³          ³                                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User Function MGetMoed()
Private	cFile,;
		cTexto,;
		nLinhas,;
		j,;
		lAuto := .F.

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Testa se esta sendo rodado do menu³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If	Select('SX2') == 0
			RpcSetEnv('01','01',,,,'JOB',{'SM2'})
			Qout('JOB - Atualizacao de Moedas...')
			lAuto := .T.
		EndIf
		
		If	( ! lAuto )
			LjMsgRun(OemToAnsi('Atualizando Moedas on-line pelo Banco Central'),,{|| xExecMoeda()} )
		Else
			xExecMoeda()
		EndIf

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³xExecMoedaºAutor ³Luis Henrique Robustoº Data ³  18/03/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Executa a verificacao da Moeda.                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Funcao Principal                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDATA      ³ ANALISTA ³  MOTIVO                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º          ³          ³                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function xExecMoeda()

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Refaz dos ultimos 6 dias para o caso de algum dia a conexao ter falhado³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For nPass := 6 to 0 step -1 

			dDataRef := dDataBase - nPass

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se for domingo³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If	( Dow(dDataRef) == 1 )
				cFile := Dtos(dDataRef - 2)+'.csv'
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se for sabado³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ElseIf	Dow(dDataBase) == 7
				cFile := Dtos(dDataRef - 1)+'.csv'
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Se for dia normal³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			Else
				cFile := DTOS(dDataRef)+'.csv'
			EndIf
	
			//cTexto  := HttpGet('http://www5.bcb.gov.br/Download/'+cFile)
			cTexto  := HttpGet('http://www4.bcb.gov.br/Download/fechamento/'+cFile)
			//
			if alltrim(cTexto) == ''
				MSGALERT('Sem dados de moeda.')
				return
			endif
			//
			nLinhas := MLCount(cTexto, 81)
			
			For j:=1 to nLinhas
				cLinha := Memoline(cTexto,81,j)
				cData  := Substr(cLinha,1,10)
				cCompra := StrTran(Substr(cLinha,18,10),',','.')
				cVenda  := StrTran(Substr(cLinha,18+15,10),',','.')
				If	( Subst(cLinha,12,3)=='220' ) // Dolar Americano
					DbSelectArea('SM2')
					SM2->(DbSetOrder(1))
					dData := Ctod(cData)
					For m:=1 To 15 	// Projeta para 15 dias.
						dData++
						If	SM2->(DbSeek(Dtos(dData)))
							Reclock('SM2',.F.)
						Else
							Reclock('SM2',.T.)
							Replace SM2->M2_DATA   With dData
						EndIf
						Replace SM2->M2_MOEDA2	With Val(cVenda)
						Replace SM2->M2_INFORM	With 'S'
						MsUnlock()
					Next
				EndIf
				If	( Subst(cLinha,12,3)=='978' ) // Euro (Comunidade Europeia)
					DbSelectArea('SM2')
					SM2->(DbSetOrder(1))
					dData := Ctod(cData)
					For m:=1 To 15 	// Projeta para 15 dias.
						dData++
						If	SM2->(DbSeek(Dtos(dData)))
							Reclock('SM2',.F.)
						Else
							Reclock('SM2',.T.)
							Replace SM2->M2_DATA   With dData
						EndIf
						Replace SM2->M2_MOEDA4	With Val(cVenda)
						Replace SM2->M2_INFORM	With 'S'
						MsUnlock()
					Next
				EndIf
			Next
		Next

		If	( lAuto )
			RpcClearEnv()
			Qout('FIM - JOB - Atualizacao do Dolar.')
		EndIf

Return