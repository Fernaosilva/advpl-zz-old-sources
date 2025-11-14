#INCLUDE "TMKA380D.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "TMKDEF.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³TMKA380D  ºAutor  ³Microsiga 			 º Data ³  01/12/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Agenda do operador. Marketing Ativo.                        º±±
±±º          ³Funcoes sem tela utilizadas pela agenda do operador.        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Call Center                                                º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³TK380Leg  ºAutor  ³Microsiga           º Data ³  12/09/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para retorno da Legenda das atividades               º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpC1: Status para retorno do bmp                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ MP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Tk380Leg(cStatus)
Local oNova        	:= LoadBitmap( GetResources(), "br_vermelho" )
Local oTrabalhada  	:= LoadBitmap( GetResources(), "br_azul" )
Local oLegenda		:= LoadBitmap( GetResources(), "br_verde" )

If cStatus == "1"
	oLegenda := oNova
ElseIf cStatus =="3"
	oLegenda := oTrabalhada          
Else
	oLegenda := LoadBitmap( GetResources(), "br_verde" )	
EndIf

Return(oLegenda)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Tk380PDetalhes ºAutor  ³Microsiga			 ºData³12/17/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza painel de detalhes da agenda do operador.          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpA1: Array com as informacoes do painel 1 de detalhes.    º±±
±±º          ³ExpA2: Vetor com a atividade selecionada na agenda.         º±± 
±±º          ³ExpO1: Objeto do painel de pendecia.                        º±± 
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Tk380PDetalhes(aDet_Panel,	aItemSel,	oPDetalhes)
Local x := 0 // Contador para FOR
Local aTipo    := Tk380Box("U4_TIPO")    	//Retorna array do combo box
Local aTele    := Tk380Box("U4_TELE")    	//Retorna array do combo box
Local aForma   := Tk380Box("U4_FORMA")   	//Retorna array do combo box
Local aTipoTel := Tk380Box("U4_TIPOTEL") 	//Retorna array do combo box
Local aTipoEnd := Tk380Box("U4_TIPOEND") 	//Retorna array do combo box
Local nTipo	   := 0						 	//Valor informado na lista de contatos.
Local nTele    := 0						 	//Valor informado na lista de contatos.
Local nForma   := 0						 	//Valor informado na lista de contatos.
Local nTipoTel := 0						 	//Valor informado na lista de contatos.
Local nTipoEnd := 0						 	//Valor informado na lista de contatos.


DbSelectArea("SU4")
DbSetOrder(1)

If DbSeek(xFilial("SU4")+aItemSel[1])// Codigo da lista.

	nTipo   := Iif(val(SU4->U4_TIPO)=0    ,Len(aTipo)    ,val(SU4->U4_TIPO)     )
	nTele   := Iif(val(SU4->U4_TELE)=0    ,Len(aTele)    ,val(SU4->U4_TELE)     )
	nForma  := Iif(val(SU4->U4_FORMA)=0   ,Len(aForma)   ,val(SU4->U4_FORMA)    )
	nTipoTel:= Iif(val(SU4->U4_TIPOTEL)=0 ,Len(aTipoTel) ,val(SU4->U4_TIPOTEL)  )
	nTipoEnd:= Iif(val(SU4->U4_TIPOEND)=0 ,Len(aTipoEnd) ,val(SU4->U4_TIPOEND)  )

	aDet_Panel[01,1]:=STR0001 + AllTrim(Upper(aTipo[nTipo])) //"Lista de "
	aDet_Panel[02,1]:=STR0002 +AllTrim(Posicione("SX2",1,Posicione("SU6",1,xFilial("SU6")+SU4->U4_LISTA,"U6_ENTIDA") ,"X2NOME()")) //"Entidade: "
	aDet_Panel[03,1]:=STR0003 + AllTrim(Upper(aTele[nTele])) //"Rotina: "
	aDet_Panel[04,1]:=STR0004 + AllTrim(Upper(Posicione("SUO",1,xFilial("SUO")+SU4->U4_CODCAMP,"UO_DESC"))) //"Campanha: "
	aDet_Panel[05,1]:=STR0005 + AllTrim(Upper(Posicione("SUZ",1,xFilial("SUZ")+SU4->U4_SCRIPT,"UZ_DESC"))) //"Script: "
	aDet_Panel[06,1]:=STR0006 + AllTrim(Upper(Posicione("ACD",1,xFilial("ACD")+SU4->U4_EVENTO,"ACD_DESC"))) //"Evento: "
	aDet_Panel[07,1]:=STR0007 + AllTrim(Upper(aForma[nForma])) //"Meio de Interação: "
	aDet_Panel[08,1]:=STR0008 + AllTrim(Upper(aTipotel[nTipoTel])) //"Tipo de Telefone: "
	aDet_Panel[09,1]:=STR0009 + AllTrim(Upper(aTipoEnd[nTipoEnd])) //"Tipo de Endereço: "
	aDet_Panel[10,1]:=STR0010 + Alltrim(Upper(SU4->U4_ASSUNTO)) //"Assunto do E-mail: "

Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicializa informacoes do painel de detalhes.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aDet_Panel[01,1]:=STR0001 //"Lista de "
	aDet_Panel[02,1]:=STR0002 //"Entidade: "
	aDet_Panel[03,1]:=STR0003 //"Rotina: "
	aDet_Panel[04,1]:=STR0004 //"Campanha: "
	aDet_Panel[05,1]:=STR0005 //"Script: "
	aDet_Panel[06,1]:=STR0006 //"Evento: "
	aDet_Panel[07,1]:=STR0007 //"Meio de Interação: "
	aDet_Panel[08,1]:=STR0008 //"Tipo de Telefone: "
	aDet_Panel[09,1]:=STR0009 //"Tipo de Endereço: "
	aDet_Panel[10,1]:=STR0010 //"Assunto do E-mail: "
	
EndIf	
	
For x := 1 To Len(aDet_Panel)
	aDet_Panel[x][2]:Refresh() 
Next x

oPDetalhes:Refresh()


Return Nil 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Tk380PPendenciaºAutor  ³Microsiga			 ºData³12/17/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza painel de pendencias da agenda do operador.        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpA1: Array com as informacoes do painel 1 de pendencias.  º±±
±±º          ³ExpA2: Vetor com a atividade selecionada na agenda.         º±± 
±±º          ³ExpO1: Objeto do painel de pendecia.                        º±± 
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Tk380PPendencia(aPend_Panel,	aItemSel,	oPPendencia)
Local x 		:= 0 // Contador para FOR

If VAL(aItemSel[9]) == PENDENCIA // validacao de pendencia
	
	
	DbSelectArea("SU6")
	DbSetOrder(1)
	
	If DbSeek(xFilial("SU6")+aItemSel[1])// Codigo da lista.
	
		DbSelectArea("SU5")
		DbSetOrder(1)
		If DbSeek(xFilial("SU5")+SU6->U6_CONTATO)	
			aPend_Panel[1,1]	:= STR0011 + SU5->U5_CONTAT //"Contato: "
			aPend_Panel[2,1]	:= STR0012 + SU5->U5_MUN  //"Cidade: "
			aPend_Panel[3,1]	:= 	STR0013 + SU5->U5_EST //"Estado: "
		EndIf
	
		If !Empty(aItemSel[7])
			Do Case
				Case aItemSel[7] == "1"	// Telemarketing
						DbSelectArea("SUC")
						DbSetOrder(1)
						If DbSeek(xFilial("SUC") + aItemSel[8])
							aPend_Panel[4,1] := If(AllTrim(SUC->UC_HRPEND)<>":",STR0014,"") + Trim(SUC->UC_HRPEND)	  //"Retorno: "
							aPend_Panel[5,1] := STR0015 + Trim(TkEntidade(SUC->UC_ENTIDAD,Trim(SUC->UC_CHAVE),1))	 //"Empresa: "
	
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Data da execussao da agenda.³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							aPend_Panel[6,1] :=  STR0016 + DTOC(aItemSel[3]) //"Data da Pendência: "
	
						EndIf
		
				Case aItemSel[7] == "2"	// Televendas
						DbSelectArea("SUA")
						DbSetOrder(1)
						If DbSeek(xFilial("SUA") + aItemSel[8])
							aPend_Panel[4,1] := If(AllTrim(SUA->UA_HRPEND)<>":",STR0014,"") + Trim(SUA->UA_HRPEND)	  //"Retorno: "
							If SUA->UA_Prospec
								aPend_Panel[5,1] :=  STR0015 + Trim(Posicione("SUS",1,xFilial("SUS")+SUA->UA_CLIENTE+SUA->UA_LOJA,"SUS->US_NOME")) //"Empresa: "
							Else
								aPend_Panel[5,1] := STR0015 + Trim(Posicione("SA1",1,xFilial("SA1")+SUA->UA_CLIENTE+SUA->UA_LOJA,"SA1->A1_NOME"))	  //"Empresa: "
							EndIf
						
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Data da execussao da agenda.³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							aPend_Panel[6,1] :=  STR0016 + DTOC(aItemSel[3]) //"Data da Pendência: "
						
						EndIf
		
		
				Case aItemSel[7] == "3"	// Telecobranca
						DbSelectArea("ACF")
						DbSetOrder(1)
						If DbSeek(xFilial("ACF") + aItemSel[8])
							aPend_Panel[4,1] := If(AllTrim(ACF->ACF_HRPEND)<>":",STR0014,"") + Trim(ACF->ACF_HRPEND)	  //"Retorno: "
							aPend_Panel[5,1] := STR0015 + Trim(Posicione("SA1",1,xFilial("SA1")+ACF->ACF_CLIENT+ACF->ACF_LOJA,"SA1->A1_NOME"))	  //"Empresa: "
	
							//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
							//³Data da execussao da agenda.³
							//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
							aPend_Panel[6,1] :=  STR0016 + DTOC(aItemSel[3]) //"Data da Pendência: "
						EndIf
				EndCase		
		
			
		EndIf	
		
	Else
		aPend_Panel[1,1]:=STR0011 //"Contato: "
		aPend_Panel[2,1]:=STR0012 //"Cidade: "
		aPend_Panel[3,1]:=STR0013 //"Estado: "
		aPend_Panel[4,1]:=STR0014 //"Retorno: "
		aPend_Panel[5,1]:=STR0015 //"Empresa: "
		aPend_Panel[6,1]:=STR0016 //"Data da Pendência: "
	EndIf
Else
	aPend_Panel[1,1]:=STR0011 //"Contato: "
	aPend_Panel[2,1]:=STR0012 //"Cidade: "
	aPend_Panel[3,1]:=STR0013 //"Estado: "
	aPend_Panel[4,1]:=STR0014 //"Retorno: "
	aPend_Panel[5,1]:=STR0015 //"Empresa: "
	aPend_Panel[6,1]:=STR0016 //"Data da Pendência: "
EndIf

	
For x := 1 To Len(aPend_Panel)
	aPend_Panel[x][2]:Refresh() 
Next x

oPPendencia:Refresh()


Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Tk380AtuSaudacaoºAutor ³Microsiga			 ºData³12/17/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza dados do cabecalho da agenda do operador.          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³ExpO1: Objeto do status do SU6                              º±±
±±º          ³ExpO2: Objeto com a meta da campanha.                       º±± 
±±º          ³ExpA1: Vetor com o item selecionado da agenda.              º±± 
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Tk380AtuSaudacao(oU6Status,	oUOMeta,	aItemSel)
Local nExecutado := 0 			// Variavel para armazenar o valor dos itens executados na lista.
Local nPendente  := 0 			// Variavel para armazenar o valor dos itens pendentes na lista.
Local nTotal     := 0  			// Variavel para armazenar o valor Total dos itens da lista.


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua calculo de percentual executado da lista.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SU6")
DbSetOrder(1)
If DbSeek(xFilial("SU6")+aItemSel[1])
//(executado*100) / total = Percentual executado
	While !Eof() .AND. (xFilial("SU6") == SU6->U6_FILIAL) .AND. (aItemSel[1] == SU6->U6_LISTA)
		If SU6->U6_STATUS == '3'
			nExecutado++
		Else
			nPendente++
		EndIf
	
		DbSkip()
	End
                      
	nTotal:= nExecutado+nPendente
	
	oU6Status:cCaption := Transform(((nExecutado*100) / nTotal),"999")+"%" // Percentual executado da lista.
	oU6Status:Refresh()
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Busca informacoes da campanha³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SU4")
DbSetOrder(1)
If DbSeek(xFilial("SU4")+aItemSel[1])
	DbSelectArea("SUO")
	DbSetOrder(1)
	If DbSeek(xFilial("SUO")+SU4->U4_CODCAMP)
	  oUOMeta:cCaption := Transform(SUO->UO_META,PesqPict("SUO","UO_META"))
	  oUOMeta:Refresh()
	EndIf
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFuncao    ³Tk380RetRotºAutor  ³Microsiga           º Data ³  23/12/03  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Retorna a rotina correspondente a lista. Tratamento para   º±±
±±º          ³ conteúdo vazio.                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametro ³ Valor do campo U4_TELE                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP8                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Tk380RetRot(cPar) 
Local aRotina		:= {} 				    	// Array do combobox.
Local cDado			:= ""						// Retorno da funcao.

If !Empty(cPar)
	aRotina := Tk380Box("U4_TELE")
    cDado := Alltrim(aRotina[Val(cPar)])  // aRotina[Val(aAtividades[oLbx:nAt,7])]}},;
EndIf

Return cDado

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Tk380BaixaºAutor  ³Microsiga           º Data ³  10/07/03   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se os titulos da lista de cobranca foram baixadas eº±±
±±º          ³atualiza o status do atendimento como pago e retira da agen-º±±
±±º          ³da caso nao tudo tenha sido pago.                           º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Tk380Baixa(ExpC1)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Codigo da Lista a ser verificada                   ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAnalista  ³ Data/Bops/Ver ³Manutencao Efetuada                   	  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºAndrea F. ³24/04/04³811   ³BOPS 97565 - Passagem de parametro na funcaoº±±
±±º          ³        ³      ³para evitar desposicionamento. Usar o mesmo º±±
±±º          ³        ³      ³metodo que verifica  se o titulo esta pago  º±±
±±º          ³        ³      ³existente nos fontes da telecobranca.       º±±
±±ºAndrea F. ³25/04/06³811   ³BOPS 97587 - Gravar a funcao que encerrou a º±±
±±º          ³        ³      ³pendencia de telecobranca.                  º±±
±±ºMarcelo K.³06/06/02³710   ³Bops 101493 - Correcao da sintaxe do alias  º±±
±±º          ³        ³      ³da tabela SU4                               º±±
±±ºMichel M. ³03/01/07³811   ³Bops 116545 - Otimizando verificacao de tit.º±±
±±º          ³        ³      ³baixados do Telecobranca quando utilizado   º±±
±±º          ³        ³      ³TopConnect.                                 º±±
±±ºMichel M. ³09/01/07³811   ³Bops 117077 - Corrigida nao-conformidade    º±±
±±º          ³        ³      ³ao Abrir mais de 512 consultas.             º±±
±±º          ³        ³      ³                                            º±±
±±º          ³        ³      ³                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Tk380Baixa(cLista)

Local aArea		:= GetArea()
Local lRet		:= .F.
Local nContACG	:= 0
Local nAltACG	:= 0
Local nContSU6	:= 0
Local nAltSU6	:= 0
Local cTMPU4	:= "SU4" 
Local cFilOrig	:= ""
Local nSE1  	:= 0           	// Contador dos titulos baixados do SE1
Local nSK1		:= 0			// Contador dos titulos baixados do SK1 
Local cAliasSK1 := "SK1"		//Armazena a query para consulta via TOP ou Codebase 
Local cAliasSE1 := "SE1"		//Armazena a query para consulta via TOP ou Codebase   
Local cAliasSU6 := "SU6"		//Armazena a query para consulta via TOP ou Codebase
#IFDEF TOP
	Local cAliasAux := ""			//Armazena temporariamente o alias de um consulta TOP
#ENDIF

DEFAULT cLista	:= (cTMPU4)->U4_LISTA

#IFDEF TOP
	cTMPU4 := "TMPU4"
#ENDIF


#IFDEF TOP 
	cAliasSU6 := GetNextAlias()
	BeginSQL alias cAliasSU6
		SELECT	U6_FILIAL,	U6_LISTA,	U6_CODLIG,	U6_CODENT,
				U6_STATUS,	U6_CODIGO
		FROM 	%table:SU6% SU6
		WHERE 	SU6.U6_FILIAL = %xFilial:SU6% AND 				
				SU6.%notDel% AND
				SU6.U6_LISTA = %exp:cLista% AND
				SU6.U6_STATUS < '3'
		ORDER BY %Order:SU6,1%	
	EndSQL 	
	
#ELSE
	DbSelectArea("SU6")	
	DbSetOrder(1)                 
	DbSeek(xFilial("SU6") + cLista)
#ENDIF    

If !Eof()
	While	!Eof()								.AND.;
			(cAliasSU6)->U6_FILIAL == xFilial("SU6")	.AND.;
			(cAliasSU6)->U6_LISTA == cLista	
		
		nContSU6++
		If !Empty((cAliasSU6)->U6_CODLIG)	// Se a lista possuir um atendimento
			DbSelectArea("ACG")
			DbSetOrder(1)
			If DbSeek(xFilial("ACG") + (cAliasSU6)->U6_CODLIG)
				While	!Eof()								.AND.;
						ACG->ACG_FILIAL == xFilial("ACG")	.AND.;
						ACG->ACG_CODIGO == (cAliasSU6)->U6_CODLIG
					
					nContACG++
	
					If (ACG->(FieldPos("ACG_FILORI")) > 0)
						cFilOrig:= ACG->ACG_FILORI
					Else
						cFilOrig:= xFilial("SE1")	
					Endif
		
					DbSelectArea("SE1")
					DbSetOrder(2)//Filial + Cliente + Loja + Prefixo + Titulo + Parcela + Tipo
					If DbSeek(cFilOrig + AllTrim((cAliasSU6)->U6_CODENT) + ACG->ACG_PREFIX + ACG->ACG_TITULO + ACG->ACG_PARCEL + ACG->ACG_TIPO)
					
						If SE1->E1_SALDO <= 0
							nAltACG++
							DbSelectarea("ACG")
							RecLock("ACG", .F.)
							ACG->ACG_STATUS := "1"
							MsUnLock()
						Endif
					Endif
						
					DbSelectArea("ACG")
					DbSkip()
				End
			End	

			If (nContACG > 0) .AND. (nContACG == nAltACG)
				nAltSU6++  
				#IFDEF TOP
					DbSelectArea("SU6")
					DbSetOrder(1)						
					DbSeek(	(cAliasSU6)->U6_FILIAL + (cAliasSU6)->U6_LISTA + (cAliasSU6)->U6_CODIGO)
					cAliasAux := cAliasSU6 
					cAliasSU6 := "SU6"						
				#ELSE
					DbSelectarea(cAliasSU6)
				#ENDIF					
				RecLock("SU6", .F.)
				(cAliasSU6)->U6_STATUS := "3"
				If (cAliasSU6)->(FieldPos("U6_ROTINA")) > 0
					(cAliasSU6)->U6_ROTINA := "TK380BAIXA"
				Endif	
				MsUnLock() 
				#IFDEF TOP 
					cAliasSU6 := cAliasAux				
				#ENDIF				
			Endif
			nContACG	:= 0
			nAltACG		:= 0
		
		Else 
			cAliasSK1 := "SK1"
			cAliasSE1 := "SE1"
			#IFDEF TOP  
				cAliasSK1		:= GetNextAlias()						// Pega o proximo Alias Disponivel
				cAliasSE1		:= cAliasSK1			
				BeginSQL alias cAliasSK1 
					SELECT 	K1_FILIAL,	K1_CLIENTE,	K1_LOJA,	E1_SALDO,
							K1_FILORIG,	K1_PREFIXO,	K1_NUM,		K1_PARCELA, 
							K1_TIPO,	K1_FILORIG								
					FROM %table:SK1% SK1, %table:SE1% SE1
					WHERE 	SK1.K1_FILIAL = %xFilial:SK1% AND 							
							SK1.%notDel% AND
							SE1.%notDel% AND							
							SK1.K1_CLIENTE = %exp:Substr(AllTrim((cAliasSU6)->U6_CODENT),1,TamSX3("K1_CLIENTE")[1])% AND 
							SK1.K1_LOJA  = %exp:Substr(AllTrim((cAliasSU6)->U6_CODENT),TamSX3("K1_CLIENTE")[1]+1,TamSX3("K1_LOJA")[1])% AND 							
							SE1.E1_FILIAL = SK1.K1_FILORIG AND 
							SE1.E1_CLIENTE = SK1.K1_CLIENTE AND
							SE1.E1_LOJA = SK1.K1_LOJA AND
							SE1.E1_PREFIXO = SK1.K1_PREFIXO AND
							SE1.E1_NUM = SK1.K1_NUM AND
							SE1.E1_PARCELA = SK1.K1_PARCELA AND
							SE1.E1_TIPO = SK1.K1_TIPO
					ORDER BY %Order:SK1,4%			
				EndSql
				cAliasSE1 := cAliasSK1			
			#ELSE  
				DbSelectArea("SK1")
				DbSetOrder(4)	// K1_FILIAL+K1_CLIENTE+K1_LOJA+DTOS(K1_VENCREA)
				DbSeek(xFilial("SK1") + AllTrim((cAliasSU6)->U6_CODENT) )						
			#ENDIF						

			While !Eof()  .AND. (cAliasSK1)->K1_FILIAL == xFilial("SK1") .AND. ;
					   (AllTrim((cAliasSK1)->K1_CLIENTE + (cAliasSK1)->K1_LOJA)) == (AllTrim((cAliasSU6)->U6_CODENT) )
				
				nSK1++
				
				If (cAliasSK1)->(FieldPos("K1_FILORIG") > 0)
					cFilOrig	:= (cAliasSK1)->K1_FILORIG
				Else	
					cFilOrig	:= xFilial("SE1")	
				Endif	
	            
				#IFNDEF TOP
					DbSelectarea("SE1")
					DbSetOrder(2)//Filial + Cliente + Loja + Prefixo + Titulo + Parcela + Tipo
					DbSeek(cFilOrig + AllTrim((cAliasSU6)->U6_CODENT)+ SK1->K1_PREFIXO + SK1->K1_NUM + SK1->K1_PARCELA + SK1->K1_TIPO)
				#ENDIF
				
				If (cAliasSE1)->E1_SALDO <= 0
					nSE1++     
					#IFDEF TOP
						DbSelectArea("SK1")
						DbSetOrder(1)						
						DbSeek(	(cAliasSK1)->K1_FILIAL  + (cAliasSK1)->K1_PREFIXO + (cAliasSK1)->K1_NUM +;
								(cAliasSK1)->K1_PARCELA + (cAliasSK1)->K1_TIPO + (cAliasSK1)->K1_FILORIG)
						cAliasAux := cAliasSK1 
						cAliasSK1 := "SK1"						
					#ELSE
						DbSelectArea(cAliasSK1)						
					#ENDIF										
					RecLock("SK1", .F., .T.)
					DbDelete()
					MsUnLock()
					#IFDEF TOP                  
						cAliasSK1 := cAliasAux			
					#ENDIF
				Endif         
	           
				Dbselectarea(cAliasSK1)
				Dbskip()	
			End
			
			#IFDEF TOP                
				Dbselectarea(cAliasSK1)
				DbCloseArea()
			#ENDIF			
			
			If nSK1 == nSE1      
				#IFDEF TOP
					DbSelectArea("SU6")
					DbSetOrder(1)						
					DbSeek(	(cAliasSU6)->U6_FILIAL + (cAliasSU6)->U6_LISTA + (cAliasSU6)->U6_CODIGO)
					cAliasAux := cAliasSU6 
					cAliasSU6 := "SU6"						
				#ELSE
					DbSelectarea(cAliasSU6)
				#ENDIF					
				RecLock("SU6", .F., .T.)
				(cAliasSU6)->U6_STATUS := "3"
				If (cAliasSU6)->(FieldPos("U6_ROTINA")) > 0
					(cAliasSU6)->U6_ROTINA := "TK380BAIXA"
				Endif	
				MsUnLock()
				nAltSU6++
				#IFDEF TOP 
					cAliasSU6 := cAliasAux				
				#ENDIF
			Endif	
			
			nSK1 := 0
			nSE1 := 0
		Endif
		
		DbSelectArea((cAliasSU6))
		DbSkip()
	End
Endif

#IFDEF TOP  
	DbSelectArea((cAliasSU6))
	DbCloseArea()
#ENDIF
	
If (nContSU6 > 0) .AND. (nContSU6 == nAltSU6)
	DbSelectarea("SU4")
	DbSetOrder(1)
	DbSeek(xFilial("SU4") + (cTMPU4)->U4_LISTA)
	RecLock("SU4", .F.)
	SU4->U4_STATUS := "2"
	If SU4->(FieldPos("U4_ROTINA")) > 0
		SU4->U4_ROTINA := "TK380BAIXA"
	Endif	
	MsUnLock()
	lRet := .T.
Endif

RestArea(aArea)

Return(lRet)

//------------------------------------------------------------------------------
/*/	{Protheus.doc} Tk380AtuPercent

Verifica a execução da lista de contatos

@sample	Tk380AtuPercent(cLista)

@param		ExpC1 - Codigo da lista a ser verificado

@return	ExpN - Porcentagem de execução da lista

@author	Serviços
@since		07/04/2016
@version	11
/*/
//------------------------------------------------------------------------------
Function Tk380AtuPercent(cLista)

Local nExecutado 	:= 0 			// Variavel para armazenar o valor dos itens executados na lista.
Local nPendente  	:= 0 			// Variavel para armazenar o valor dos itens pendentes na lista.
Local nTotal     	:= 0  			// Variavel para armazenar o valor Total dos itens da lista.
Local aAreaSU6		:= SU6->(GetArea())

//Efetua calculo de percentual executado da lista.
DbSelectArea("SU6")
DbSetOrder(1)
If DbSeek(xFilial("SU6")+cLista)
//(executado*100) / total = Percentual executado
	While !Eof() .AND. (xFilial("SU6") == SU6->U6_FILIAL) .AND. (cLista == SU6->U6_LISTA)
		If SU6->U6_STATUS == '3'
			nExecutado++
		Else
			nPendente++
		EndIf
	
		DbSkip()
	End
                      
	nTotal:= nExecutado+nPendente
	nTotal := ((nExecutado*100) / nTotal)
EndIf

RestArea(aAreaSU6)

Return nTotal