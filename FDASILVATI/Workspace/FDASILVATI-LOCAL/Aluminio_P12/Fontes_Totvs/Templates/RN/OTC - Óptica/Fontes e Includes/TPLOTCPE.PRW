#INCLUDE "PROTHEUS.ch" 
#INCLUDE "RWMAKE.ch"
#INCLUDE "TPLOTCPE.ch"

STATIC cCodigo  := "" // codigo do produto do tipo LG
STATIC cCodGen  := "" // codigo do produto do tipo LP,BL
STATIC lHasTplOTC	:= HasTemplate("OTC")	// Verifica se existe o template e evita que as funcoes sejam executadas quando desnecessario 
                                                   
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณTPLOTCPE  บ Autor ณ Pricila Premici    บ Data ณ  08/10/04   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Funcao auxiliar para inclusao de Pontos de Entrada.        บฑฑ
ฑฑบ          ณ Pontos de Entrada descritos nessa rotina:                  บฑฑ
ฑฑบ          ณ MT103IPC / LJ140CAN / LJ140EXC / FA60BDE / FA60TRAN / 	    บฑฑ
ฑฑบ          ณ FA60CAN2 / LJPRDRES	/ LJ7001 / LJ7002 / LJ7003 / LJ7016 /  บฑฑ
ฑฑบ          ณ LJ7025 / LJ7030 / LJKEYF6 / LJ010BU4 / TLSP001 / SACI001 / บฑฑ
ฑฑบ          ณ VABE001 / LJ010EVALI								           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Template de Optica                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออหออออออออออออหอออออออหอออออออออออออออออออหออออออหออออออออออปฑฑ
ฑฑบ Programa  บ Mt103Ipc   บ Autor บ Pricila Premici   บ Data บ OUT/2002 บฑฑ
ฑฑฬอออออออออออฬออออออออออออสอออออออสอออออออออออออออออออสออออออสออออออออออนฑฑ
ฑฑบ Descricao บ PE para atualizar dados dos itens de um recebimento      บฑฑ
ฑฑบ           บ de mercadoria na associacao de um pedido de compra.      บฑฑ
ฑฑฬอออออออออออฬออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso       บ Template de Oticas                                       บฑฑ
ฑฑศอออออออออออสออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function Mt103Ipc()

Local _aArea	:=	GetArea()
Local _nI		:= 0
Local nPosCod 	:= AScan(aHeader,{ |x| UPPer(alltrim(x[2]))=="D1_COD" } )
Local nPosRef 	:= AScan(aHeader,{ |x| UPPer(alltrim(x[2]))=="D1_REFER" } )
Local nPosMod 	:= AScan(aHeader,{ |x| UPPer(alltrim(x[2]))=="D1_MODELO" } )
Local nPosCor 	:= AScan(aHeader,{ |x| UPPer(alltrim(x[2]))=="D1_COR" } )
Local nPosTam 	:= AScan(aHeader,{ |x| UPPer(alltrim(x[2]))=="D1_TAM" } )

If lHasTplOTC

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Validacao a Autorizacao de Uso de Template                          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	CHKTEMPLATE("OTC")

	DbSelectArea("SB1")
	DbSetOrder(1)
	For _nI := 1 to Len(aCols)
		If DbSeek(xFilial("SB1")+aCols[_nI][nPosCod])
			aCols[_nI][nPosRef] := SB1->B1_REFER
			aCols[_nI][nPosMod] := SB1->B1_MODELO
			aCols[_nI][nPosCor] := SB1->B1_COR
			aCols[_nI][nPosTam] := SB1->B1_TAM
		EndIf
	Next _nI

RestArea(_aArea)
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLJ140Can  บAutor  ณ Fernando Salvatori บ Data ณ 31/05/2006  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Ponto de entrada executado antes da confirmacao da exclusaoบฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Template de Oticas                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function LJ140Can()
Local lRet     := .T.					//Retorno da Funcao
Local aArea    := GetArea()				//Area do sistema
Local aAreaLF5 := {}
Local aAreaL2  := SL2->( GetArea() )	//Area da tabela de Itens do orcamento
                       
If lHasTplOTC
	
	aAreaLF5 := LF5->( GetArea() )	//Area da tabela de CV	
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Validacao a Autorizacao de Uso de Template                          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	ChkTemplate("OTC")

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณCaso nao seja uma vEnda finalizada, verIficar se o status ณ
	//ณdo CV estแ dIferente de "Em Aberto", caso esteja, a rotinaณ
	//ณirแ travar a exclusao do Orcamento para evitar problemas  ณ
	//ณno Laborat๓rio.                                           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If Empty( SL1->L1_DOC )                   
		DbSelectArea("LF5")
		DbSetOrder(9)

		DbSelectArea("SL2")
		DbSetOrder(1)
		If DbSeek( xFilial("SL2") + SL1->L1_NUM )
	
			While !Eof() .AND. xFilial("SL2") + SL1->L1_NUM == L2_FILIAL + L2_NUM
		
				If LF5->( DbSeek( cFilAnt + SL2->L2_NUM + SL2->L2_ITEM ) )
					If LF5->LF5_TM <> SuperGetMv( "MV_TM001" )  
						MsgStop( STR0027, STR0026 )//"Aten็ใo"// "A Exclusao do Orcamento nใo serแ possํvel, pois existe um C.V. em andamento ou encontra-se baixado. Solicite ao laborat๓rio a abertura do C.V. e tente novamente."
						lRet := .F. 
						Exit
					EndIf
				EndIf
	
			DbSkip()
			End
		EndIf
	EndIf

	RestArea(aAreaLF5)
	RestArea(aAreaL2)
	RestArea(aArea)
EndIf
	
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออหออออออออออออหอออออออหอออออออออออออออออออหออออออหออออออออออปฑฑ
ฑฑบ Programa  บ Lj140Exc   บ Autor บ Pricila Premici   บ Data บ JAN/2002 บฑฑ
ฑฑฬอออออออออออฬออออออออออออสอออออออสอออออออออออออออออออสออออออสออออออออออนฑฑ
ฑฑบ Descricao บ Ponto de entrada executado apos a exclusao da vEnda      บฑฑ
ฑฑฬอออออออออออฬออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso       บ Template de Oticas                                       บฑฑ 
ฑฑฬอออออออออออฬออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Chamda    บ Programa LOJA140.prx - Funcao lj140Exc                   บฑฑ 
ฑฑฬอออออออออออฬออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Progr.    บ Data     BOPS   Descricao								 บฑฑ
ฑฑฬอออออออออออฬออออออออหออออออหออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบThiago H.  บ16/11/06บ100513บEfetuar a atualizacao do campo B2_RESERVA บฑฑ
ฑฑบ           บ        บ      บapos a exclusao da NF/Orc/Ped.            บฑฑ
ฑฑศอออออออออออสออออออออสออออออสออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function Lj140Exc()
Local _aArea	:=	GetArea()
Local _cFilial  := ""
Local lRet 		:= .T.
Local lVEndido  := ( ! Empty( SL1->L1_DOC ) )
Local aAreaL2   := SL2->(GetArea())
Local cFilbkp   := cFilAnt
Local aAreaM0   := SM0->( GetArea() )

If lHasTplOTC
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Validacao a Autorizacao de Uso de Template                          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	CHKTEMPLATE("OTC")    
                              
	If lVEndido
		// Gravar o retorno de lentes em movimentacoes internas - LF5
		If SL2->(DbSeek(xFilial("SL1")+SL1->L1_NUM))
			While !SL2->(EOF()) .AND. SL2->L2_NUM == SL1->L1_NUM
				_cFilial := T_GetDepPad(cFilAnt)
				If Empty(_cFilial)
					lRet := .F.
				EndIf
		
				If lRet 
					DbSelectArea("LF5")
					DbSetOrder(9)
					If DbSeek( cFilAnt + SL1->L1_NUM + SL2->L2_ITEM )
						RecLock("LF5",.F.)
						LF5->LF5_DOC := ""
						MsUnlock()
					EndIf
			
					DbSelectArea("LF5")
			
					SL2->(DbSkip())
				EndIf
			End
		EndIf
	Else

	If FWModeAccess("LF5",3) == "E"
			_cFilial := T_GetDepPad(SM0->M0_CODFIL)
		Else
		_cFilial := xFilial("LF5")
		EndIf
	
		DbSelectArea("LF5")
		DbSetOrder(9)
		If DbSeek( cFilAnt + SL1->L1_NUM )
			While !EOF() .AND. LF5->LF5_MSFIL+Substr(LF5->LF5_NUMITE,1,6) == cFilAnt+SL1->L1_NUM
				If LF5->LF5_TM <> SuperGetMv("MV_TM001")
					_lDeleta := .F.
					MsgBox(STR0011 + LF5->LF5_CV + STR0012 ) //'Ordem de Servi็o: ' nใo se encontra em status aberto, portanto or็amento nใo serแ excluํdo. Entre em contato com o laborat๓rio ! ! ! '
				Else     
		
					SL2->( DbSetOrder(1) )
					If SL2->( DbSeek( LF5->LF5_MSFIL + LF5->LF5_NUMITE ) )
                                     
						If !Empty( SL2->L2_RESERVA ) .AND. Posicione("SB1",1,xFilial("SB1")+SL2->L2_PRODUTO,"B1_TIPO") $ (If(ExistBlock("OTCPE01"),ExecBlock("OTCPE01",.F.,.F.),"LG/LP/BL"))
				
							SX2->( DbSetOrder(1) )
							SX2->( DbSeek( "SC0") )
							If SX2->X2_MODO == "E"
								cFilAnt := T_GetDepPad( cFilAnt )
								SM0->( DbSetOrder(1) )
								SM0->( DbSeek( cEmpAnt + cFilAnt ))
							EndIf
					
							SC0->( DbSetOrder(1) )
							SC0->( DbSeek( xFilial("SC0") + SL2->L2_RESERVA ) )

							SLJ->( DbSetOrder(3) )
				   			SLJ->( DbSeek( xFilial("SLJ") + cEmpAnt + ALLTRIM( cFilAnt ) ) )
					
							//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
							//|Chama a funcao de cancelamento da         |
							//|reservar p/ o item que estah sEndo trocado|
							//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
							a430Reserv({3,"LJ","",cUserName,cFilAnt},;
							SL2->L2_RESERVA,LF5->LF5_COD,LF5->LF5_LOCAL,LF5->LF5_QUANT,;
								{LF5->LF5_COD,LF5->LF5_LOTECT,LF5->LF5_LOCALI,LF5->LF5_NUMSER},{},{})
	                
							RecLock("SL2",.F.)
							SL2->L2_RESERVA := Space(TamSX3("L2_RESERVA")[1])
							MsUnlock()
									
							cFilAnt := cFilBkp
							RestArea(aAreaM0)
	
                		EndIf
					EndIf
					RecLock("LF5",.F.,.T.)
					Dbdelete()
					MsUnlock()
				EndIf
				DbSelectArea("LF5")
			DbSkip()
			End	
		EndIf
	EndIf
	                               
RestArea(aAreaL2)
RestArea(_aArea)

EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออหออออออออออออหอออออออหอออออออออออออออออออหออออออหออออออออออปฑฑ
ฑฑบ Programa  บ Fa60Bde    บ Autor บ Pricila Premici   บ Data บ AGO/2002 บฑฑ
ฑฑฬอออออออออออฬออออออออออออสอออออออสอออออออออออออออออออสออออออสออออออออออนฑฑ
ฑฑบ Descricao บ Ponto de entrada executado na transferencia de um titulo บฑฑ
ฑฑบ           บ para um cobrador atraves de um bordero, gravando as      บฑฑ
ฑฑบ           บ informacoes do seu respectivo codigo de vEndedor.        บฑฑ
ฑฑฬอออออออออออฬออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso       บ Template de Oticas                                       บฑฑ
ฑฑศอออออออออออสออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function Fa60Bde()

Local _aArea := GetArea()

If lHasTplOTC
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Validacao a Autorizacao de Uso de Template                          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	CHKTEMPLATE("OTC")

	// Titulo esta sEndo transferido para um cobrador
	DbSelectArea("SA3")
	DbSetOrder(1)
	If Alltrim(SE1->E1_PORTADO)<>""
		If DbSeek(xFilial("SA3")+SA6->A6_CODVEnd)
			RecLock("SE1",.F.)
			SE1->E1_VEnd2   := SA6->A6_CODVEnd
			SE1->E1_COMIS2  := SA3->A3_COMIS
			SE1->E1_BASCOM2 :=	SE1->E1_SALDO
			MsUnlock()
		EndIf
	EndIf

	RestArea(_aArea)
EndIf	

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออหออออออออออออหอออออออหอออออออออออออออออออหออออออหออออออออออปฑฑ
ฑฑบ Programa  บ Fa60Tran   บ Autor บ Pricila Premici   บ Data บ AGO/2002 บฑฑ
ฑฑฬอออออออออออฬออออออออออออสอออออออสอออออออออออออออออออสออออออสออออออออออนฑฑ
ฑฑบ Descricao บ Ponto de entrada executado na transferencia de um titulo บฑฑ
ฑฑบ           บ para carteira ou portador para gravar o codigo do        บฑฑ
ฑฑบ           บ vEndedor e comissao correspondente ao cobrador.          บฑฑ
ฑฑฬอออออออออออฬออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso       บ Template de Oticas                                       บฑฑ
ฑฑศอออออออออออสออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function Fa60Tran()

Local _aArea := GetArea()

If lHasTplOTC
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Validacao a Autorizacao de Uso de Template                          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	CHKTEMPLATE("OTC")

	If Alltrim(SE1->E1_PORTADO) <> ""
		// Titulo esta sEndo transferido para um cobrador (portador)
		DbSelectArea("SA3")
		DbSetOrder(1)
		If DbSeek(xFilial("SA3")+SA6->A6_CODVEnd)
			RecLock( "SE1", .F. )
			SE1->E1_VEnd2   := SA6->A6_CODVEnd
			SE1->E1_COMIS2  := SA3->A3_COMIS
			SE1->E1_BASCOM2 :=	SE1->E1_SALDO
			MsUnlock()
		EndIf
	Else
		// Titulo esta voltando para a carteira
		RecLock( "SE1", .F. )
		SE1->E1_VEnd2   := ""
		SE1->E1_COMIS2  := 0
		SE1->E1_BASCOM2 := 0
		MsUnlock()
	EndIf

	RestArea(_aArea)
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออหออออออออออออหอออออออหอออออออออออออออออออหออออออหออออออออออปฑฑ
ฑฑบ Programa  บ Fa60Can2   บ Autor บ Pricila Premici   บ Data บ AGO/2002 บฑฑ
ฑฑฬอออออออออออฬออออออออออออสอออออออสอออออออออออออออออออสออออออสออออออออออนฑฑ
ฑฑบ Descricao บ Ponto de entrada executado na transferencia de um titulo บฑฑ
ฑฑบ           บ de volta para a carteira para desfazer a gravacao feita  บฑฑ
ฑฑบ           บ por Fa60Tran.                                            บฑฑ
ฑฑฬอออออออออออฬออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso       บ Template de Oticas                                       บฑฑ
ฑฑศอออออออออออสออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function Fa60Can2()

Local _aArea := GetArea()


If lHasTplOTC
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Validacao a Autorizacao de Uso de Template                          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	CHKTEMPLATE("OTC")

	If Alltrim( SE1->E1_PORTADO ) == ""
		RecLock( "SE1", .F. )
		SE1->E1_VEnd2   := ""
		SE1->E1_COMIS2  := 0
		SE1->E1_BASCOM2 := 0
		MsUnlock()
	EndIf

	RestArea( _aArea )
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออปฑฑ
ฑฑบ VEndA ASSISTIDA 			                                         บฑฑ
ฑฑศออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออหออออออออออออหอออออออหอออออออออออออออออออหออออออหออออออออออปฑฑ
ฑฑบ Programa  บ LJ7001     บ Autor บ PRICILA PREMICI   บ Data บ MAI/2004 บฑฑ
ฑฑฬอออออออออออฬออออออออออออสอออออออสอออออออออออออออออออสออออออสออออออออออนฑฑ
ฑฑบ Descricao บ Ponto de entrada utilizado para substituir a funcao do   บฑฑ
ฑฑบ           บ PE - TLSP001, na rotina de VEnda Assistida.              บฑฑ
ฑฑฬอออออออออออฬออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso       บ Template de Oticas                                       บฑฑ
ฑฑศอออออออออออสออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿      
Progama Criado que Substituiu o SACI001   
*/
Template Function LJ7001()
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Declaracao de Variaveis                                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local _lExec    := .F.               
Local _lGrava   := .T.               
Local _aArea    := GetArea()         
Local _cFilial  := ""               
Local _nReg     := Recno()
Local _cCodigo  := ""
Local _lRet 	:= .T.             
Local nX        := 0                
Local cFilDep   := ""
Local cFilBkp   := cFilAnt
Local aAreaM0   := SM0->( GetArea() )
Local cProdRes  := ""  
Local cNumItem  :=""   // Numero do numite do LF5 
Local cCodPro   :=""   // Codigo do Produto do SB1 quando tipo for generico.  
Local cTipoProd :=""   // Guarda i topo do produto
Local nCount    :=""   // contador do for  
Local cTipo     :=""   // cTipo do Produto generico ou lente pronta    
Local cCliPad	:= Padr(SuperGetmv("MV_CLIPAD"),TamSx3("A1_COD")[1])+SuperGetmv("MV_LOJAPAD") //Cliente Padrao
      

Local nPosRes   := AScan(aHeaderDet,{ |x| Alltrim(UPPer(x[2]))=="LR_RESERVA" } )     
Local nPosLoc   := AScan(aHeaderDet,{ |x| Alltrim(UPPer(x[2]))=="LR_LOCAL" } )     
Local nPosQua   := AScan(aHeader,{ |x| Alltrim(UPPer(x[2]))=="LR_QUANT" } )     
Local nPosLot   := AScan(aHeader,{ |x| Alltrim(UPPer(x[2]))=="LR_RECEITA" } )     
Local nLotCtl   := AScan(aHeader,{ |x| Alltrim(UPPer(x[2]))=="LR_CODGENE" } )     
local nLocaIZ   := AScan(aHeaderDet,{ |x| Alltrim(UPPer(x[2]))=="LR_LOCALIZ" } )     
Local nNSerie   := AScan(aHeaderDet,{ |x| Alltrim(UPPer(x[2]))=="LR_NSERIE" } ) 
Local nProduto  := AScan(aHeaderDet,{ |x| Alltrim(UPPer(x[2]))=="LR_PRODUTO" } )  
 

Local nParamTipo    := ParamIxb[1]
Local aDocDev       := ParamIxb[2]
Local nDocSai       := ParamIxb[3]   
Local nOpc          := ParamIxb[4]    
Local nY            := 0   
Local aOtcTroca     := If (Len(aDocDev) > 6 ,aDocDev[7], {}) //Guarda os dados para os itens de troca  

Local lExecOs		:= .T.                                  
Local lPaf			:=  SuperGetMv("MV_LJPAFEC",.F.,.F.)      // Verifica se esta Utilizando PAF
Local lNoVendAvu	:= .F.									   // Verifica se e venda avulsa
Local nVendAvu  	:= AScan(aHeader,{ |x| Alltrim(UPPer(x[2]))=="LR_VENDAVU" } )  // Recebe a Posicao do campo Venda Avulsa  

Static lMvLjPdvPa   := FindFunction("LjxBGetPaf") .AND. LjxBGetPaf()[2]
 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Validacao para o uso de PAF ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู             
If lPaf
	If !lMvLjPdvPa
     	lExecOs := .F.
	EndIf
EndIf 

If lHasTplOTC .AND. lExecOs

	_cCodigo  := Criavar("L1_NROPCLI",.T.) 
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Validacao a Autorizacao de Uso de Template                          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

	CHKTEMPLATE("OTC")  
	If SuperGetmv("MV_RESESPE") == "1"
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณVerifica se o cliente e cliente padrao, se nao efetua a reserva. e nใo apresenta msg ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If SA1->A1_COD+SA1->A1_LOJA <> cCliPad
			Lj7BtnRes( 1 ) 
		Else                 
			MsgStop(STR0030) //"Nใo ้ permitido fazer reserva para o cliente padrใo."
			_lRet := .F.
		EndIf		    
	ElseIf SuperGetmv("MV_RESESPE") == "2"
		_lRet := T_ReservVA()
	EndIf

	If _lRet
		DbSelectArea("SX2")
		DbSetOrder(1)
		If DbSeek("LF5")
			If SX2->X2_MODO = "E"
				_cFilial := T_GetDepPad(SM0->M0_CODFIL)
			Else
				_cFilial := xFilial("LF5")
			EndIf
		EndIf 
			
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Delete os registros do LF5.                                         ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 		DbSelectArea("LF5")
		DbSetOrder(9)
		DbSeek( _cFilial +  M->LQ_NUM, .T. )
		While !Eof() .AND. LF5->LF5_MSFIL + SUBSTR(LF5->LF5_NUMITE,1,6) == _cFilial + SL1->L1_NUM
			If LF5->LF5_TM == SuperGetmv("MV_TM001")
				LF5->(RecLock("LF5",.F.,.T.))
				LF5->(Dbdelete())
				LF5->(MsUnlock())
			EndIf
			DbSkip()
		End    
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Contedudo do Array - Posicao 1 - CODPRO        Posicao 2 - SERORI   ณ
		//ณ                      Posicao 3 - NFORI         Posicao 4 - CODGEN   ณ
		//ณ Itens Carregados da TaBela Temporaria TRB                           ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If Len(aOtcTroca) > 0     
			For nY := 1 to Len(aOtcTroca)    
	    		DbSelectArea("SB1")
		     	DbSetOrder(1)     
		     	If DbSeek(xFilial("SB1") + aOtcTroca[ny][1] )                
	    	    	cTipo   := SB1->B1_TIPO
	     		EndIf   
		        DbSelectArea("SL2")
		        DbSetOrder(3)
	    	    If DbSeek (xFilial("SL2") + aOtcTroca[ny][2] + aOtcTroca[ny][3])
		    		While SL2->(!EOF()) .AND. SL2->L2_FILIAL+SL2->L2_SERIE+SL2->L2_DOC == xFilial("SL2") + aOtcTroca[nY][2] + aOtcTroca[nY][3]
			    		cNumItem := SL2->L2_NUM + SL2->L2_ITEM
			        	If cTipo  == "LG" 
				           cCodPro := aOtcTroca[ny][4]
				        Else             
				           cCodPro := aOtcTroca[ny][1]
				        EndIf
			    	    DbSelectArea("LF5")
			        	DbSetorder(9)
				        If DbSeek( xFilial("LF5") +  cNumItem + cCodPro )   
				        	If LF5->LF5_TM == SuperGetmv("MV_TM001")
							   LF5->(RecLock("LF5",.F.,.T.))
							   LF5->(Dbdelete())
							   LF5->(MsUnlock())			
				    	    EndIf
				         EndIf
				     	SL2->(DbSkip())
			        End
		        Endif	      
		    Next nY
		EndIf 
		
		For nCount := 1 to len(aCols)
			DbSelectArea("SB1")
			DbSetOrder(1)
		    If DbSeek(xFilial("SB1") + aCols[nCount][nProduto])
		    	If SB1->B1_TIPO $ "LG/LP/BL"
	    			cTipoProd := "LG/LP/BL"	
	    		EndIf	
		    EndIf
		    If  aCols[nCount][nVendAvu] != "1"   // Verifica se Exsite venda Avulsa
		    	lNoVendAvu := .T.
		    EndIf
		Next nCount
	
		// Interface para digitacao do CV
		If Len(Alltrim(M->LQ_NROPCLI)) <> 6 .AND. cTipoProd $ (If(ExistBlock("OTCPE01"),ExecBlock("OTCPE01",.F.,.F.),"LG/LP/BL/AR")) .AND. lNoVendAvu  
			@ 01,01 To 90,265 Dialog dPesq Title (STR0013) //"Informe o n๚mero de CV !"
			@ 10,10 Say (STR0014)   Size 59,10 //"N๚mero de CV "
			@ 10,60 Get _cCodigo picture "@E 999999" Size 35,10 Valid T_LjVldOS(_cCodigo) .AND. T_VerOS(ALLTRIM(@_cCodigo)+"00") //Adicionado o "00" para criacao da OS Pai		
			@ 25,40 BMPBUTTON TYPE 01 ACTION (_lRet := .T.,Close(dPesq))
			@ 25,85 BMPBUTTON TYPE 02 ACTION (_lRet := .F.,Close(dPesq))
			dPesq:lEscClose	:=	.F.    		//Cancela o ESC
			ACTIVATE DIALOG dPesq CENTERED

			If Empty(_cCodigo)				//Verifica็ใo caso usado ALT+F4, _lRet deve ser .F.
				_lRet	:=	.F.
			EndIf

			If _lRet
				M->LQ_NROPCLI := ALLTRIM(_cCodigo)+"00"   //Adicionado o "00" para criacao da OS Pai
			EndIf
		
		EndIf
	
	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณSe caso exista reserva atrelado a vEnda, apago as reservas,ณ
		//ณpara que nao gere problemas no estoque.                    ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If Valtype(nPosRes) <> "N" 
		   nPosRes := 1
		EndIf     
	
		For nX := 1 to Len( aCols )                             
			If aTail( aCols[nX] ) .AND. !Empty(aCols[nX][nProduto]) .AND. !Empty(aColsDet[nX][nPosRes]) .and. nPosRes > 1
	
				cProdRes := GDFieldGet("LR_PRODUTO",nX)
				If Posicione("SB1",1,xFilial("SB1")+GDFieldGet("LR_PRODUTO",nX),"B1_TIPO") $ "LG"
					SX2->( DbSetOrder(1) )
					SX2->( DbSeek( "SC0") )
					If SX2->X2_MODO == "E"
						cFilAnt := T_GetDepPad( cFilAnt )
						SM0->( DbSetOrder(1) )
						SM0->( DbSeek( cEmpAnt + cFilAnt ))
					EndIf
					cProdRes := aCols[nX][nPoslot]
				EndIf
	
				//Ponto de Entrada para selecionar qual filial deseja retirar a reserva do produto.
				If ExistBlock("OTCPE06")
					cFilAnt := ExecBlock("OTCPE06",.F.,.F.,{nX} )
					SM0->( DbSetOrder(1) )
					SM0->( DbSeek( cEmpAnt + cFilAnt ))
				EndIf
				
				SC0->( DbSetOrder(1) )
				SC0->( DbSeek( xFilial("SC0") + aCols[nX][nPosRes] ) )
	
				SLJ->( DbSetOrder(3) )
				SLJ->( DbSeek( xFilial("SLJ") + cEmpAnt + cFilAnt ) )
			
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//|Chama a funcao de cancelamento da         |
				//|reserva                                   |
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				a430Reserv({3,"LJ","",cUserName,cFilAnt},;
		 		aCols[nX][nPosRes],cProdRes,aColsDet[nX][nPosLoc],aCols[nX][nPosQua],;
	   		 	{aCols[nX][nPoslot],aColsDet[nX][nLotCtl],aColsDet[nX][nLocaIZ],;
		        aColsDet[nX][nNSERIE]},{},{})
			  	cFilAnt := cFilBkp
				RestArea(aAreaM0)
			EndIf
		Next nX 
	
		RestArea(_aArea)
	Endif
EndIf	

Return _lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVEROS     บAutor  ณMicrosiga           บ Data ณ  09/29/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ VerIficacao se o numero da OS cadastrada ja nao existe     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Template de Optica                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function VerOS( _cCodigo )
Local lRet := .T. // retorno da funcao

If lHasTplOTC
	SL1->(DbOrderNickname("SL1OTC1"))
	If SL1->(DbSeek(xFilial("SL1")+ _cCodigo)) 
		MsgStop(STR0029)  //"Ordem de Servi็o jแ cadastrada, favor alterar o n๚mero ! ! !"
		_cCodigo := ""
		lRet := .F.
	EndIf
EndIf	

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLJ7002    บ Autor ณ Pricila Premici    บ Data ณ  27/04/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Ponto de Entrada gerado para substituicao do PE VABE001,   บฑฑ
ฑฑบ          ณ para a rotina de VEnda Assistida.                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TPL - Opticas                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Template Function LJ7002()

Local _aArea    := GetArea()
Local nParcela  := 0
Local lGrava    := .T.
Local _nRet     := ParamIxb[1]
Local lRet		:= .T.
Local nFI       := 0
Local cNumOs	:= Space(TamSX3("L1_NROPCLI")[1])
Local cNumOrc	:= Space(TamSX3("L1_NUM")[1])                   
Local lExecOs		:= .T.                                  
Local lPaf			:=  SuperGetMv("MV_LJPAFEC",.F.,.F.)      // Verifica se esta Utilizando PAF
 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Validacao para o uso de PAF ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู  
           
If lPaf                               
	If !IsInCallStack("ljGrvBatch") 	// Se for PAF verifica se e o LJGRVBATCH que esta chamando.
     	lExecOs := .F.
	EndIf
EndIf 

If lHasTplOTC .AND. lExecOs


	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Validacao a Autorizacao de Uso de Template                          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	CHKTEMPLATE("OTC")

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Atualiza os dados do cliente na Optometria                          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	LF4->(DbSetOrder(2))
	If LF4->(DbSeek(xFilial("LF4")+SL1->L1_NUM))
		Reclock("LF4",.F.)
		LF4->LF4_CLIENT := SL1->L1_CLIENTE
		LF4->LF4_LOJA   := SL1->L1_LOJA
		LF4->LF4_NOMECL := POSICIONE("SA1", 1, xFilial("SA1") + SL1->L1_CLIENTE + SL1->L1_LOJA, "A1_NOME")
		MsUnlock()
	EndIf

	If _nRet == 1
	
		DbSelectArea("SL2")
		DbSetOrder(1)
		If DbSeek(xFilial("SL2")+SL1->L1_NUM)
	
			While !Eof() .AND. SL2->L2_NUM == SL1->L1_NUM .AND. SuperGetmv("MV_GERALF5") == "1"
		
				_lUsouGen := .F.
				If !SB1->(DbSeek(xFilial("SB1")+SL2->L2_PRODUTO))
					SL2->(DbSkip())
					Loop
				EndIf
		
				If SB1->B1_TIPO $ "LG"
					If !SB1->(DbSeek(xFilial("SB1")+SL2->L2_CODGENE))
						SL2->(DbSkip())
						Loop
					EndIf
					_lUsouGen := .T.
				EndIf
		
				If ExistBlock("OTCPE01")
					If !ExecBlock("OTCPE01",.F.,.F.)
						SL2->(DbSkip())
						Loop
					EndIf
				Else
					// O produto neste instante tem que ser bloco ou lente
					// utilizando ou nao o Generico
					If !SB1->B1_TIPO $ "BL/LP"
						SL2->(DbSkip())
						Loop
					EndIf
				EndIf
				_cFilial := T_GetDepPad(xFilial("SL1"))
				If Empty(_cFilial)
					lRet := .F.
				EndIf   
	
	 			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Verifica se a venda e avulsa ณ
   				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู			
				If SL2->(FieldPos("L2_VENDAVU"))>0

				   If SL2->L2_VENDAVU == "1"     // SIM
				   		SL2->(DbSkip())
						Loop
				   EndIf
				   
				EndIf
				
				If lRet 
					DbSelectArea("LF5")
					DbSetOrder(9)
					If !DbSeek(_cFilial + SL1->L1_NUM + SL2->L2_ITEM)  // LF5_COD + LF5_NUMITE  (NR ORC + ITEM)
						RecLock("LF5",.T.)
						LF5->LF5_FILIAL := T_GetDepPad(xFilial("SL1"))
						LF5->LF5_TM     := SuperGetmv("MV_TM001")
						LF5->LF5_COD    := IIf(_lUsouGen,Alltrim(SL2->L2_CODGENE),Alltrim(SL2->L2_PRODUTO))
						LF5->LF5_UM     := SL2->L2_UM
						LF5->LF5_QUANT  := SL2->L2_QUANT
						LF5->LF5_CF     := "RE4"
						LF5->LF5_LOCAL  := SL2->L2_LOCAL
						LF5->LF5_DOC    := SL1->L1_DOC
						LF5->LF5_CV     := SubStr(ALLTRIM(SL1->L1_NROPCLI),1,Len(ALLTRIM(SL1->L1_NROPCLI))-2 )+StrZero(SL2->L2_CONJUNT,2)+"-"+SL1->L1_FILIAL
						LF5->LF5_EMISSA := SL1->L1_EMISSAO
						LF5->LF5_GRUPO  := SB1->B1_GRUPO
						LF5->LF5_LOTECT := SL2->L2_RECEITA
						LF5->LF5_NUMSEQ := ""
						LF5->LF5_REF    := SB1->B1_REFER
						LF5->LF5_TIPO   := SB1->B1_TIPO
						LF5->LF5_NUMSER := IIf(_lUsouGen,"O:"+SL1->L1_NUM+" I:"+SL2->L2_ITEM+"G"+SL2->L2_PRODUTO,"INCLUSAO DIRETA")
						LF5->LF5_LOCALI := DTOS(Date())+" "+SubStr(TIME(),1,5)
						LF5->LF5_CHAVE  := ""
						LF5->LF5_MSFIL  := SL1->L1_FILIAL
						LF5->LF5_NUMITE := SL2->L2_NUM+SL2->L2_ITEM
						LF5->LF5_MOT    := "N"
						MsUnlock()
			   		EndIf
					SL2->(DbSkip())
				EndIf
			End
		EndIf
	ElseIf _nRet == 2
	
		DbSelectArea("SE1")
		DbSetOrder(1)
		If DbSeek(xFilial("SE1")+SL1->L1_SERIE+SL1->L1_DOC)
	    	
			While !Eof() .AND. SE1->E1_FILIAL+SE1->E1_PREFIXO+SE1->E1_NUM == xFILIAL("SE1")+SL1->L1_SERIE+SL1->L1_DOC
		
				RecLock("SE1",.F.)
				SE1->E1_VALJUR		:= SuperGetmv("MV_TXPER")
				SE1->E1_LJPEDID		:= ALLTRIM(SL1->L1_NROPCLI)+"-"+SL1->L1_FILIAL
				MsUnlock()
				DbSkip()
			End
		EndIf
	
		DbSelectArea("SL2")
		DbSetOrder(1)
		If DbSeek(xFilial("SL2")+SL1->L1_NUM)
	
			While !Eof() .AND. SL2->L2_NUM == SL1->L1_NUM
		
				_lUsouGen := .F.
				If !SB1->(DbSeek(xFilial("SB1")+SL2->L2_PRODUTO))
					SL2->(DbSkip())
					Loop
				EndIf
		
				If SB1->B1_TIPO $ "LG"
					If !SB1->(DbSeek(xFilial("SB1")+SL2->L2_CODGENE))
						SL2->(DbSkip())
						Loop
					EndIf
					_lUsouGen := .T.
				EndIf
		
				If ExistBlock("OTCPE01")
					If !ExecBlock("OTCPE01",.F.,.F.)
						SL2->(DbSkip())
						Loop
					EndIf
				Else
					// O produto neste instante tem que ser bloco ou lente
					// utilizando ou nao o Generico
					If !SB1->B1_TIPO $ "BL/LP"
						SL2->(DbSkip())
						Loop
					EndIf
				EndIf    
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Verifica se a venda e avulsa ณ
   				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู			
				If SL2->(FieldPos("L2_VENDAVU"))>0

				   If SL2->L2_VENDAVU == "1"     // SIM
				   		SL2->(DbSkip())
						Loop
				   EndIf
				   
				EndIf
				
				_cFilial := T_GetDepPad(xFilial("SL1"))
				If EMPTY(_cFilial)
					lRet := .F.
				EndIf
				If lRet
					LF5->(DbSelectArea("LF5"))
					LF5->(DbSetOrder(9))
					If LF5->(DbSeek(_cFilial + SL1->L1_NUM + SL2->L2_ITEM))  // LF5_COD + LF5_NUMITE  (NR ORC + ITEM)
						lGrava := .F. // Encontrei o registro
					Else
						lGrava := .T. // Nao encontrei o registro
					EndIf
			
					RecLock("LF5",lGrava)
					If !lGrava // Encontrei o Registro
						LF5->LF5_DOC    := SL1->L1_DOC
					Else
						LF5->LF5_FILIAL := _cFilial
						LF5->LF5_TM     := SuperGetmv("MV_TM001")
						LF5->LF5_COD    := IIf(_lUsouGen,Alltrim(SL2->L2_CODGENE),Alltrim(SL2->L2_PRODUTO))
						LF5->LF5_UM     := SL2->L2_UM
						LF5->LF5_QUANT  := SL2->L2_QUANT
						LF5->LF5_CF     := "RE4"
						LF5->LF5_LOCAL  := SL2->L2_LOCAL
						LF5->LF5_DOC    := SL1->L1_DOC
						LF5->LF5_CV     := SubStr(ALLTRIM(SL1->L1_NROPCLI),1,Len(ALLTRIM(SL1->L1_NROPCLI))-2 )+StrZero(SL2->L2_CONJUNT,2)+"-"+SL1->L1_FILIAL
						LF5->LF5_EMISSA := SL1->L1_EMISSAO
						LF5->LF5_GRUPO  := SB1->B1_GRUPO
						LF5->LF5_LOTECT := SL2->L2_RECEITA
						LF5->LF5_NUMSEQ := ""
						LF5->LF5_REF    := SB1->B1_REFER
						LF5->LF5_TIPO   := SB1->B1_TIPO
						LF5->LF5_NUMSER := IIf(_lUsouGen,"O:"+SL1->L1_NUM+" I:"+SL2->L2_ITEM+"G"+SL2->L2_PRODUTO,"INCLUSAO DIRETA")
						LF5->LF5_LOCALI := DTOS(Date())+" "+SubStr(TIME(),1,5)
						LF5->LF5_CHAVE  := ""
						LF5->LF5_MSFIL  := SL1->L1_FILIAL
						LF5->LF5_NUMITE := SL2->L2_NUM+SL2->L2_ITEM
						LF5->LF5_MOT    := "N"
					EndIf
			
					MsUnlock()
					DbSelectArea("SL2")
					SL2->(DbSkip())
				EndIf
			End
		EndIf 

		// IMPRIME O CARNE
		DbSelectArea("SL1")
		nTotParcela := SL1->L1_PARCELA
		
		DbSelectArea("SL4")
		DbSetOrder(1)
		If DbSeek(xFilial("SL4")+SL1->L1_NUM)
			nFI := 0
			For nParcela := 1 to nTotParcela
				If AllTrim(SL4->L4_FORMA) == "FI"
					nFI := nFI + 1
				EndIf
				DbSkip()
			Next nParcela
		EndIf
		If nFI > 0
			If MsgYesNo(STR0009, OemToAnsi(STR0010)) //"Emite o carn๊ de pagamento?"###"CREDIARIO"
				If FindFunction("U_TOTCR02")
					U_TOTCR02()
				Else
					T_TOTCR02()
				EndIf
			EndIf
		EndIf
	
	Else
		If !Empty(SuperGetmv("MV_RESESPE"))
			DbSelectArea("SL2")
			DbSetOrder(1)
			If DbSeek(xFilial("SL2")+SL1->L1_NUM)
				While !Eof() .AND. SL2->L2_NUM == SL1->L1_NUM
					_lUsouGen := .F.
					If !SB1->(DbSeek(xFilial("SB1")+SL2->L2_PRODUTO))
						SL2->(DbSkip())
						Loop
					EndIf
				
					If SB1->B1_TIPO $ "LG"
						If !SB1->(DbSeek(xFilial("SB1")+SL2->L2_CODGENE))
							SL2->(DbSkip())
							Loop
						EndIf
						_lUsouGen := .T.
					EndIf
				
					If ExistBlock("OTCPE01")
						If !ExecBlock("OTCPE01",.F.,.F.)
							SL2->(DbSkip())
							Loop
						EndIf
					Else
						// O produto neste instante tem que ser bloco ou lente
						// utilizando ou nao o Generico
						If !SB1->B1_TIPO $ "BL/LP"
							SL2->(DbSkip())
							Loop
						EndIf
					EndIf
					
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณ Verifica se a venda e avulsa ณ
	   				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู			
					If SL2->(FieldPos("L2_VENDAVU"))>0
	
					   If SL2->L2_VENDAVU == "1"     // SIM
					   		SL2->(DbSkip())
							Loop
					   EndIf
					   
					EndIf
					
					_cFilial := T_GetDepPad(xFilial("SL1"))
					If Empty(_cFilial)
	    				lRet := .F.
					EndIf
					If lRet 		
				 
					// Neste momento, SL1 estแ posicionado no orcamento de venda e nao no de pedido. Posiciona-se corretamente para 
					// que encontre SE1 e LF5.                
		
					cNumOs	:= SL1->L1_NROPCLI
					cNumOrc := SL1->L1_NUM

					SL1->(DbOrderNickname("SL1OTC1"))
					SL1->(DbSeek(xFilial("SL1")+cNumOs))
					
					While !EOF() .AND. (SL1->L1_NROPCLI == cNumOs)
						If SL1->L1_NUM == cNumOrc 
							SL1->(DbSkip())
						Else
							EXIT
						EndIf   
					EndDo
		
						LF5->(DbSelectArea("LF5"))
						LF5->(DbSetOrder(9))
						If LF5->(DbSeek(_cFilial + SL1->L1_NUM + SL2->L2_ITEM))  // LF5_COD + LF5_NUMITE  (NR ORC + ITEM)
							lGrava := .F. // Encontrei o registro
						Else
							lGrava := .T. // Nao encontrei o registro
						EndIf
						
						RecLock("LF5",lGrava)
						If !lGrava // Encontrei o Registro
							LF5->LF5_DOC    := SL1->L1_DOC
						Else
							LF5->LF5_FILIAL := _cFilial
							LF5->LF5_TM     := SuperGetmv("MV_TM001")
							LF5->LF5_COD    := IIf(_lUsouGen,Alltrim(SL2->L2_CODGENE),Alltrim(SL2->L2_PRODUTO))
							LF5->LF5_UM     := SL2->L2_UM
							LF5->LF5_QUANT  := SL2->L2_QUANT
							LF5->LF5_CF     := "RE4"
							LF5->LF5_LOCAL  := SL2->L2_LOCAL
							LF5->LF5_CV     := SubStr(ALLTRIM(SL1->L1_NROPCLI),1,Len(ALLTRIM(SL1->L1_NROPCLI))-2 )+StrZero(SL2->L2_CONJUNT,2)+"-"+SL1->L1_FILIAL
							LF5->LF5_EMISSA := SL1->L1_EMISSAO
							LF5->LF5_GRUPO  := SB1->B1_GRUPO
							LF5->LF5_LOTECT := SL2->L2_RECEITA
							LF5->LF5_NUMSEQ := ""
							LF5->LF5_REF    := SB1->B1_REFER
							LF5->LF5_TIPO   := SB1->B1_TIPO
							LF5->LF5_NUMSER := IIf(_lUsouGen,"O:"+SL1->L1_NUM+" I:"+SL2->L2_ITEM+"G"+SL2->L2_PRODUTO,"INCLUSAO DIRETA")
							LF5->LF5_LOCALI := DTOS(DATE())+" "+SUBSTR(TIME(),1,5)
							LF5->LF5_CHAVE  := ""
							LF5->LF5_MSFIL  := SL1->L1_FILIAL
							LF5->LF5_NUMITE := SL2->L2_NUM+SL2->L2_ITEM
							LF5->LF5_MOT    := "N"
							LF5->LF5_DOC    := SL1->L1_DOC
						EndIf
						
						MsUnlock()
						SL2->(DbSkip())
					EndIf
				End
			EndIf	
		
			// IMPRIME O CARNE
			DbSelectArea("SL1")
			nTotParcela := SL1->L1_PARCELA
		
			DbSelectArea("SL4")
			DbSetOrder(1)
			If DbSeek(xFilial("SL4")+SL1->L1_NUM)
				nFI := 0
				For nParcela := 1 to nTotParcela
					If	ALLTRIM(SL4->L4_FORMA) == "FI"
						nFI := nFI + 1
					EndIf
					DbSkip()
				Next nParcela
			EndIf
		
			If nFI > 0
				If MsgYesNo(STR0009, OemToAnsi(STR0010)) //"Emite o carn๊ de pagamento?"###"CREDIARIO"
					If FindFunction("U_TOTCR02")
						U_TOTCR02()
					Else
						T_TOTCR02()
					EndIf
				EndIf
			EndIf
		
			SE1->(DbSetOrder(1))
			SE1->(DbSeek(xFilial("SE1")+SL1->L1_SERPED+SL1->L1_DOCPED))
		
			While SE1->(!Eof()) .AND. SE1->E1_FILIAL+SE1->E1_PREFIXO+SE1->E1_NUM == xFILIAL("SE1")+SL1->L1_SERPED+SL1->L1_DOCPED
				RecLock("SE1",.F.)
				SE1->E1_VALJUR		:= SuperGetmv("MV_TXPER")
				SE1->E1_LJPEDID		:= ALLTRIM(SL1->L1_NROPCLI)+"-"+SL1->L1_FILIAL
				MsUnlock()
				SE1->(DbSkip())
			End
		Else
			// se a reserva estiver em branco
			DbSelectArea("SL2")
			DbSetOrder(1)
			If DbSeek(xFilial("SL2")+SL1->L1_NUM)
				While !Eof() .AND. SL2->L2_NUM == SL1->L1_NUM
					_lUsouGen := .F.
					If !SB1->(DbSeek(xFilial("SB1")+SL2->L2_PRODUTO))
						SL2->(DbSkip())
						Loop
					EndIf
				
					If SB1->B1_TIPO $ "LG"
						If !SB1->(DbSeek(xFilial("SB1")+SL2->L2_CODGENE))
							SL2->(DbSkip())
							Loop
						EndIf
						_lUsouGen := .T.
					EndIf
				
					If ExistBlock("OTCPE01")
						If !ExecBlock("OTCPE01",.F.,.F.)
							SL2->(DbSkip())
							Loop
						EndIf
					Else
						// O produto neste instante tem que ser bloco ou lente
						// utilizando ou nao o Generico
						If !SB1->B1_TIPO $ "BL/LP"
							SL2->(DbSkip())
							Loop
						EndIf
					EndIf 
					
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณ Verifica se a venda e avulsa ณ
	   				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู			
					If SL2->(FieldPos("L2_VENDAVU"))>0
	
					   If SL2->L2_VENDAVU == "1"     // SIM
					   		SL2->(DbSkip())
							Loop
					   EndIf
					   
					EndIf					
					
					_cFilial := T_GetDepPad(xFilial("SL1"))
					If Empty(_cFilial)
						lRet := .F.
					EndIf
				
					If lRet 
				
					// Neste momento, SL1 estแ posicionado no orcamento de venda e nao no de pedido. Posiciona-se corretamente para 
					// que encontre SE1 e LF5.          
		
					cNumOs	:= SL1->L1_NROPCLI
					cNumOrc := SL1->L1_NUM
		                                         
					SL1->(DbOrderNickname("SL1OTC1"))
					SL1->(DbSeek(xFilial("SL1")+cNumOs))
					
					While !EOF() .AND. (SL1->L1_NROPCLI == cNumOs)
						If SL1->L1_NUM == cNumOrc 
							SL1->(DbSkip())
						Else
							EXIT
						EndIf   
					EndDo
	   				
						LF5->(DbSelectArea("LF5"))
						LF5->(DbSetOrder(9))
						If LF5->(DbSeek(_cFilial + SL1->L1_NUM + SL2->L2_ITEM))  // LF5_COD + LF5_NUMITE  (NR ORC + ITEM)
							lGrava := .F. // Encontrei o registro
						Else
							lGrava := .T. // Nao encontrei o registro
						EndIf
					
						RecLock("LF5",lGrava)
						If !lGrava // Encontrei o Registro
							LF5->LF5_DOC    := SL1->L1_DOC
						Else
							LF5->LF5_FILIAL := _cFilial
							LF5->LF5_TM     := SuperGetmv("MV_TM001")
							LF5->LF5_COD    := IIf(_lUsouGen,Alltrim(SL2->L2_CODGENE),Alltrim(SL2->L2_PRODUTO))
							LF5->LF5_UM     := SL2->L2_UM
							LF5->LF5_QUANT  := SL2->L2_QUANT
							LF5->LF5_CF     := "RE4"
							LF5->LF5_LOCAL  := SL2->L2_LOCAL
							LF5->LF5_DOC    := SL1->L1_DOC
							LF5->LF5_CV     := SubStr(ALLTRIM(SL1->L1_NROPCLI),1,Len(ALLTRIM(SL1->L1_NROPCLI))-2 )+StrZero(SL2->L2_CONJUNT,2)+"-"+SL1->L1_FILIAL
							LF5->LF5_EMISSA := SL1->L1_EMISSAO
							LF5->LF5_GRUPO  := SB1->B1_GRUPO
							LF5->LF5_LOTECT := SL2->L2_RECEITA
							LF5->LF5_NUMSEQ := ""
							LF5->LF5_REF    := SB1->B1_REFER
							LF5->LF5_TIPO   := SB1->B1_TIPO
							LF5->LF5_NUMSER := IIf(_lUsouGen,"O:"+SL1->L1_NUM+" I:"+SL2->L2_ITEM+"G"+SL2->L2_PRODUTO,"INCLUSAO DIRETA")
							LF5->LF5_LOCALI := DTOS(DATE())+" "+SUBSTR(TIME(),1,5)
							LF5->LF5_CHAVE  := ""
							LF5->LF5_MSFIL  := SL1->L1_FILIAL
							LF5->LF5_NUMITE := SL2->L2_NUM+SL2->L2_ITEM
							LF5->LF5_MOT    := "N"
						EndIf
					
						MsUnlock()
						SL2->(DbSkip())
					EndIf
				End
			EndIf	
		
			// IMPRIME O CARNE
			nTotParcela := SL1->L1_PARCELA
		
			DbSelectArea("SL4")
			DbSetOrder(1)
			If DbSeek(xFilial("SL4")+SL1->L1_NUM)
				nFI := 0
				For nParcela := 1 to nTotParcela
					If	ALLTRIM(SL4->L4_FORMA) == "FI"
						nFI := nFI + 1
					EndIf
					DbSkip()
				Next nParcela
			EndIf
			If nFI > 0
				If MsgYesNo(STR0009, OemToAnsi(STR0010)) //"Emite o carn๊ de pagamento?"###"CREDIARIO"
					If FindFunction("U_TOTCR02")
						U_TOTCR02()
					Else
						T_TOTCR02()
					EndIf
				EndIf
			EndIf
		
			SE1->(DbSetOrder(1))
			If SE1->(DbSeek(xFilial("SE1")+SL1->L1_SERIE+SL1->L1_DOC))
		
				While SE1->(!Eof()) .AND. SE1->E1_FILIAL+SE1->E1_PREFIXO+SE1->E1_NUM == xFILIAL("SE1")+SL1->L1_SERIE+SL1->L1_DOC
			
					RecLock("SE1",.F.)
					SE1->E1_VALJUR		:= SuperGetmv("MV_TXPER")
					SE1->E1_LJPEDID		:= ALLTRIM(SL1->L1_NROPCLI)+"-"+SL1->L1_FILIAL
					MsUnlock()
					SE1->(DbSkip())
				End
			EndIf	
		EndIf
	EndIf

	RestArea(_aArea)
EndIf	

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออหออออออออออออหอออออออหอออออออออออออออออออหออออออหออออออออออปฑฑ
ฑฑบ Programa  บ LJ7016     บ Autor บ Pricila Premici   บ Data บ MAI/2004 บฑฑ
ฑฑฬอออออออออออฬออออออออออออสอออออออสอออออออออออออออออออสออออออสออออออออออนฑฑ
ฑฑบ Descricao บ Botao de cadastramento de receitas na vEnda assistida.	 บฑฑ
ฑฑบ           บ       												     บฑฑ
ฑฑฬอออออออออออฬออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso       บ Template de Oticas                                       บฑฑ
ฑฑศอออออออออออสออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function LJ7016()

Local _aMatRet := {}

If lHasTplOTC
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Validacao a Autorizacao de Uso de Template                          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	CHKTEMPLATE("OTC")

	AADD(_aMatRet,{STR0018,STR0018,"",{||T_TOTCM03(1)},.F.,.T.,4,{18,"Ctrl+R"}}) //"Receitas"###"Receitas"
EndIf	

Return _aMatRet
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLJ7025    บ Autor ณ Pricila Premici    บ Data ณ  04/05/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Ponto de Entrada criado na rotina de VEnda Assistida.      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TPL Opticas                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Template Function LJ7025

Local _aArea	:=	GetArea()
Local _nCod     := 0
Local _nDes     := 0
Local nPosCod 	:= Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_CODGENE"})
Local nPosDes 	:= Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_DESCRI2"})
Local nPosCodP 	:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_PRODUTO"})][2] // Posicao da codigo do produto
Local nPosDesP	:= aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_DESCRI"})][2]	 // Posicao da Descricao do produto

If lHasTplOTC
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Validacao a Autorizacao de Uso de Template                          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	CHKTEMPLATE("OTC")
	If !Empty(aCols[n][nPosCodP])
		SB1->(DbSetOrder(1))
		If SB1->(DbSeek(xFilial("SB1")+ aColsDet[n][nPosCodP]))
			If Alltrim(Upper(SB1->B1_TIPO)) == "LG"
				_nCod := nPosCod
				_nDes := nPosDes
			Else
				_nCod := nPosCodP
				_nDes := nPosDesP
			EndIf
		EndIf                    
	EndIf

	If _nCod == 0 
		_nCod := AScan(aPosCpo, { |x| Upper(AllTrim(x[1]))=="LR_PRODUTO" } )
		_nDes := AScan(aPosCpo, { |x| Upper(AllTrim(x[1]))=="LR_DESCRI"  } )
	EndIf

	RestArea(_aArea)
Else
	If _nCod == 0 // Se fez necessaria por esta verifica็ใo pois se aqui retornar com c๓digos com zero,a frente dแ errorlog na efetiva็ใo do pedido
		_nCod := aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_PRODUTO"})][2]
		_nDes := aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_DESCRI"})][2]
	EndIf	
EndIf

Return {_nCod,_nDes}

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLJ7037    บ Autor ณ Thiago Honorato    บ Data ณ  07/04/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Ponto de Entrada para validacao da linha do Orcamento.     บฑฑ
ฑฑบ          ณ Retorna se permite ou nao a delecao da linha.              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TPL Opticas                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Template Function LJ7037()

Local _aArea      := GetArea()
Local nPosNLote   := AScan(aHeader,{ |x| UPPer(alltrim(x[2]))=="LR_CODGENE"    } )
Local nPosProduto := AScan(aHeaderDet,{ |x| UPPer(alltrim(x[2]))=="LR_PRODUTO"  } )
Local nPosProd	  := aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_PRODUTO"})][2]	// Posicao da codigo do produto
Local nPosDescri2 := Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_DESCRI2"})				// Posicao da descricao 2, se a primeira posicao preenchida com o "|": importacao e tem OS baixada na retaguarda
Local _cFilial    := ""
Local _lRet       := .T.

If lHasTplOTC
	_cFilial  := T_GetDepPad(xFilial("SL1"))
	If Empty(_cFilial)
		_lRet := .F.
	EndIf
	If _lRet
		DbSelectArea("LF5")
		DbSetOrder(9)
	
		If DbSeek(_cFilial + M->LQ_NUM + STRZERO(n,2))  // LF5_COD + LF5_NUMITE  (NR ORC + ITEM)
			If LF5->LF5_COD == aCols[n][nPosNLote] .OR. LF5->LF5_COD == aColsDet[n][nPosProduto]
				If AllTrim(LF5->LF5_TM) <> AllTrim(SuperGetMV("MV_TM001",,"700"))				
					_lRet := .F.
					MsgBox(STR0020 +LF5->LF5_CV+ STR0024) //'OS: ' +' nao se encontra em status aberto, portanto NAO PODERA SER DELETADO. Entre em contato com o laboratorio ! ! !'
				EndIf
			EndIf
		EndIf  
		cCodigo  := aCols[n][nPosProd] //aColsDet[n][nPosProduto] // codigo do produto do tipo LG    
		cCodGen  := aCols[n][nPosNLote] // codigo do produto do tipo LP,BL

	   	If _lRet .AND. nPosDescri2 > 0
	   		If Subs(AllTrim(aCols[n][nPosDescri2]),1,1) == "#" // Caso possua OS amarrada nao pode excluir, somente quando importacao de orcamento.
	   			MsgBox(STR0032) //"Item nao pode ser deletado, existe uma OS baixada para este produto"
	   			_lRet := .F.
	   		Endif
	   	EndIf		
			
		If _lRet
			aCols[n][nPosProd] := cCodGen
		EndIf
	EndIf
	RestArea(_aArea)
EndIf
	
Return (_lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLJ7030    บ Autor ณ Pricila Premici    บ Data ณ  02/08/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Ponto de Entrada para verIficacao do preenchimento do      บฑฑ
ฑฑบ          ณ campo OLHO, quando o produto for do Tipo = LG.             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TPL Opticas                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Template Function LJ7030()

Local _lRet         := .T.
Local nPosOlho      := AScan(aHeader,{ |x| UPPer(alltrim(x[2]))=="LR_OLHO"} )
Local nPosProduto   := AScan(aHeader,{ |x| UPPer(alltrim(x[2]))=="LR_PRODUTO"} )     // Posicao do codigo do produto
Local cCodProd      := ""                                                             // Codigo do produto para validacao do tipo                            

If lHasTplOTC
	cCodProd  := aCols[n][nPosProduto]
	DbSelectArea("SB1")
	DbSetOrder(1)
	If DbSeek(xFilial("SB1")+cCodProd)
		If Alltrim(Upper(SB1->B1_TIPO)) $"LG|LP|BL" .AND.	Empty(aCols[n][nPosOlho])
			MsgStop( STR0025, STR0026 )//"Favor preencher o campo OLHO, pois o produto selecionado ้ uma Lente Gen้rica !" , "Aten็ใo" )
			_lRet := .F.
		EndIf
	EndIf
EndIf	

Return (_lRet)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออปฑฑ
ฑฑบ	VEndA BALCAO			                                              บฑฑ
ฑฑศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออหออออออออออออหอออออออหอออออออออออออออออออหออออออหออออออออออปฑฑ
ฑฑบ Programa  บ LJPRDRES   บ Autor บ Pricila Premici   บ Data บ NOV/2004 บฑฑ
ฑฑฬอออออออออออฬออออออออออออสอออออออสอออออออออออออออออออสออออออสออออออออออนฑฑ
ฑฑบ Descricao บ PE para alteracao do codigo do produto para a reserva.   บฑฑ
ฑฑฬอออออออออออฬออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso       บ Template de Oticas                                       บฑฑ
ฑฑศอออออออออออสออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function LJPRDRES()
Local _aArea	:=	GetArea()
Local _nCod     := 0
Local _nDes     := 0
Local nPosCod 	:= AScan(aHeader,{ |x| UPPer(alltrim(x[2]))=="L2_CODGENE"   } )
Local nPosDes 	:= AScan(aHeader,{ |x| UPPer(alltrim(x[2]))=="L2_DESCRI2" } )
Local nPosCodP 	:= AScan(aHeader,{ |x| UPPer(alltrim(x[2]))=="L2_PRODUTO" } )
Local nPosDesP 	:= AScan(aHeader,{ |x| UPPer(alltrim(x[2]))=="L2_DESCRI"  } )
                 
If lHasTplOTC
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Validacao a Autorizacao de Uso de Template                          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	CHKTEMPLATE("OTC")
	SB1->(DbSetOrder(1))
	If SB1->(DbSeek(xFilial("SB1")+ aCols[n][nPosCodP]))
		If Alltrim(Upper(SB1->B1_TIPO)) == "LG"
			_nCod := nPosCod
			_nDes := nPosDes
		Else
			_nCod := nPosCodP
			_nDes := nPosDesP
		EndIf
	EndIf

	If _nCod == 0 
		_nCod := AScan(aHeader,{ |x| UPPer(alltrim(x[2]))=="L2_PRODUTO" } )
		_nDes := AScan(aHeader,{ |x| UPPer(alltrim(x[2]))=="L2_DESCRI"  } )
	EndIf

	RestArea(_aArea)
Else	          
	If _nCod == 0 
		_nCod := AScan(aHeader,{ |x| UPPer(alltrim(x[2]))=="L2_PRODUTO" } )
		_nDes := AScan(aHeader,{ |x| UPPer(alltrim(x[2]))=="L2_DESCRI"  } )
	EndIf
EndIf	

Return {_nCod,_nDes}


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออหออออออออออออหอออออออหอออออออออออออออออออหออออออหออออออออออปฑฑ
ฑฑบ Programa  บ Lj010bu4   บ Autor บ AlexandreRS       บ Data บ JAN/2002 บฑฑ
ฑฑฬอออออออออออฬออออออออออออสอออออออสอออออออออออออออออออสออออออสออออออออออนฑฑ
ฑฑบ Descricao บ Botao de cadastramento de Receitas na VEnda Balcao.      บฑฑ
ฑฑฬอออออออออออฬออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso       บ Template de Oticas                                       บฑฑ
ฑฑศอออออออออออสออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function Lj010bu4()

If lHasTplOTC
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Validacao a Autorizacao de Uso de Template                          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	CHKTEMPLATE("OTC")

	aRetBu4 := {"NOTE",{||T_TOTCM03(1)},"Optometrias"}
EndIf	

Return aRetBu4

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออหออออออออออออหอออออออหอออออออออออออออออออหออออออหออออออออออปฑฑ
ฑฑบ Programa  บ LjKeyF6    บ Autor บ Pricila Premici   บ Data บ OUT/2004 บฑฑ
ฑฑฬอออออออออออฬออออออออออออสอออออออสอออออออออออออออออออสออออออสออออออออออนฑฑ
ฑฑบ Descricao บ Tecla F6, para cadastramento de Receitas na VEnda Balcao.บฑฑ
ฑฑฬอออออออออออฬออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso       บ Template de Oticas                                       บฑฑ
ฑฑศอออออออออออสออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function LjKeyF6()

If lHasTplOTC
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Validacao a Autorizacao de Uso de Template                          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	CHKTEMPLATE("OTC")

	T_TOTCM03(1)
EndIf	

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษอออออออออออหออออออออออออหอออออออหอออออออออออออออออออหออออออหออออออออออปฑฑ
ฑฑบ Programa  บ Tlsp001    บ Autor บ AlexandreRS       บ Data บ JAN/2002 บฑฑ
ฑฑฬอออออออออออฬออออออออออออสอออออออสอออออออออออออออออออสออออออสออออออออออนฑฑ
ฑฑบ Descricao บ PE para processamento da chamada de reserva automatica.  บฑฑ
ฑฑฬอออออออออออฬออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso       บ Template de Oticas                                       บฑฑ
ฑฑศอออออออออออสออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Template Function Tlsp001()

If lHasTplOTC
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Validacao a Autorizacao de Uso de Template                          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	CHKTEMPLATE("OTC")
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณRetirado a condicao que verIficava se Empty(aCols[_nI][nPosRes]), pois, ณ
	//ณquando era alterado algum orcamento, nao passava neste ponto.           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If SuperGetmv("MV_RESESPE") == "1"
		Lj7BtnRes( 1 )
	ElseIf SuperGetmv("MV_RESESPE") == "2"
		T_ReservVB()
	EndIf
EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณL010DEL   บ Autor ณ Pricila Premici    บ Data ณ  02/08/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Ponto de Entrada para validacao da linha do Orcamento.     บฑฑ
ฑฑบ          ณ Retorna se permite ou nao a delecao da linha.              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TPL Opticas                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Template Function L010DEL()

Local _aArea      := GetArea()
Local nPosNLote   := AScan(aHeader,{ |x| UPper(Alltrim(x[2]))=="L2_CODGENE"    } )
Local nPosProduto := AScan(aHeader,{ |x| UPper(Alltrim(x[2]))=="L2_PRODUTO"  } )
Local _cFilial    := ""
Local _lRet       := .T.

If lHasTplOTC
	_cFilial  := T_GetDepPad(cFilAnt)
	If Empty(_cFilial)
		_lRet := .F.
	EndIf
	If _lRet 
	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณEsta rotina nao poderแ utilizar MsSeek pelo fato de que o cache ณ
		//ณencontra-se desatualizado, uma vez que o controle do laboratorioณ
		//ณ้ online.                                                       ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		DbSelectArea("LF5")
		DbSetOrder(9)
		//Corrigir o indice 9 do arquivo LF5 - LF5_FILIAL+LF5_MSFIL+LF5_NUMITE - BOPS: 97168
		If DbSeek(cFilAnt + SL1->L1_NUM + STRZERO(n,2))
			If LF5->LF5_COD == aCols[n][nPosNLote] .OR. LF5->LF5_COD == aCols[n][nPosProduto]
				If LF5->LF5_TM <> SuperGetmv("MV_TM001")
					_lRet := .F.
					MsgBox(STR0020 +LF5->LF5_CV+ STR0024)//' nใo se encontra em status aberto, portanto NรO PODERม SER DELETADO. Entre em contato com o laborat๓rio ! ! !'
				EndIf
			EndIf
		EndIf
	
		RestArea(_aArea)
	EndIf
EndIf	

Return _lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLJ010EVALIบ Autor ณ Pricila Premici    บ Data ณ  02/08/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Ponto de Entrada para verIficacao do preenchimento do      บฑฑ
ฑฑบ          ณ campo OLHO, quando o produto for do Tipo = LG.             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TPL Opticas                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Template Function LJ010EVALI()

Local _lRet      := .T.
Local nPosOlho   := AScan(aHeader,{ |x| UPPer(alltrim(x[2]))=="L2_OLHO"    } )

If lHasTplOTC
	SB1->( DbSetOrder(1) )
	SB1->( DbSeek( xFilial("SB1")+GDFieldGet("L2_PRODUTO")))

	If Alltrim(Upper(SB1->B1_TIPO)) == "LG" .AND.	Empty(aCols[n][nPosOlho])
		MsgStop( STR0025, STR0026 )//"Favor preencher o campo OLHO, pois o produto selecionado ้ uma Lente Gen้rica !" , "Aten็ใo" )
		_lRet := .F.
	EndIf
EndIf	

Return _lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLJ020DEL  บAutor  ณFernando Salvatori  บ Data ณ  06/02/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida a delecao do produto, pois nao podera permitir a    บฑฑ
ฑฑบ          ณ Exclusao caso o CV esteja dIferente de Aberto.             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ LOJA020A                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function LJ720DEL()
Local aArea    := GetArea() 			//Area do Sistema
Local aAreaLF5 := {}					//Area do arquivo de CV
Local lRet     := .T. 					//Retorno da Funcao
Local cChave   := ""                    //Chave de pesquisa no arquivo LF5 com base no orcamento e item 

If lHasTplOTC
	aAreaLF5 := LF5->( GetArea() )	//Area do arquivo de CV	
	SL2->( DbSetOrder(3) )
	If SL2->( DbSeek( xFilial("SL2") + TRB->TRB_SERORI + TRB->TRB_NFORI  + TRB->TRB_CODPRO ))
	   cChave  := SL2->L2_NUM + SL2->L2_ITEM
	EndIf

	LF5->( DbSetOrder(9) )	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณEsta rotina nao poderแ utilizar MsSeek pelo fato de que o cache ณ
	//ณencontra-se desatualizado, uma vez que o controle do laboratorioณ
	//ณe online.                                                       ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If LF5->( DbSeek( cFilAnt + cChave + TRB->TRB_CODPRO )) .AND. LF5->LF5_TM <> SuperGetMv( "MV_TM001" )
    	//"O produto selecionado nao podera sofrer exclusao, pois o C.V. encontra-se com movimentacao no laboratorio. Entre em contato com o Laboratorio para reabrir o C.V."
	    //"Atencao"
		MsgStop(STR0028,STR0026)
		lRet := .F.
	EndIf  
                                     
	RestArea( aAreaLF5 )
	RestArea( aArea )
EndIf	

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLJ7003    บ Autor ณ Thiago Honorato    บ Data ณ  07/04/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Ponto de Entrada para atualizar o conteudo de aCols 		  บฑฑ
ฑฑบ          ณ na posicao do codigo do produto                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ TPL Opticas                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Template Function LJ7003()
Local nPosProd	  := aPosCpo[Ascan(aPosCpo,{|x| Alltrim(Upper(x[1])) == "LR_PRODUTO"})][2]	// Posicao da codigo do produto
Local lValidOK    := .T.
Local lRet        := .F.  

If lHasTplOTC
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Validacao a Autorizacao de Uso de Template                          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
  	DbSelectArea("LF5")
	DbSetOrder(9)
   	DbSelectArea("LF5")
	DbSetOrder(1)
	If DbSeek(cFilAnt + LF5->LF5_COD + M->LQ_NUM  + STRZERO(n,2) )
		If LF5->LF5_COD == cCodigo  .OR. LF5->LF5_COD == cCodGen
			If LF5->LF5_TM <> SuperGetmv("MV_TM001")
			   lValidOK := .F.    
			Else
		       lValidOK := .T.    
            EndIf
        EndIf
    EndIf   
	CHKTEMPLATE("OTC")

	If lValidOK
		If ValType("cCodGen") == "C"
			aCols[n][nPosProd] := cCodigo
		EndIf
		lRet  := .T.
	EndIf
EndIf	

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLJUsaCRe  บAutor  ณFernando Salvatori  บ Data ณ  06/01/06   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida a execucao da rotina de cancelamento da reserva da  บฑฑ
ฑฑบ          ณ vEnda balcao.                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ LOJA010A                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function LJUsaCRe
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFuncao retornarแ falso pois o cancelamento da reserva sera efetuado apenas no ponto de entrada SACI001 poisณ
//ณna vEnda balcao o cancelamento e efetuado no ato da vEnda, no caso do template, o sistem exclui a reserva  ณ
//ณe faz com que todo o controle do template seja invalidado.                                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Return .F.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLjVldOS  บAutor  ณVendas & CRM  บ Data ณ  04/06/12		  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida o valor do campo N๚mero de OS 					  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ LOJA701	                                                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function LjVldOS(cCodOS)

Local lRet := .F.

If Len(Alltrim(cCodOS)) == 6
	lRet := .T.
Else     
	lRet := .F.
	If	Len(AllTrim(cCodOS)) > 0
		MsgInfo(STR0031) 	//"Este campo deve ser preenchido com seis caracteres. Complete com zeros a esquerda !"
	EndIf
EndIf		

Return lRet        


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณLjVerOSBx บAutor  ณVendas Clientes     บ Data ณ  20/06/12	  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Executada na retaguarda, quando for importacao de orcamentoบฑฑ
ฑฑบ 		 ณ que verifica se o item do mesmo tem alguma OS amarrada,	  บฑฑ
ฑฑบ 		 ณ se existir, 'flega' L2_DESCRI2 para impedir a delecao do   บฑฑ
ฑฑบ 		 ณ item no PDV. Se houver a mesma situacao porem com a OS sem บฑฑ
ฑฑบ 		 ณ baixar, a exclusao do item da OS sera permitida.			  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ FRTA271C		                                              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Template Function LjVerOSBx(cFil,cAcao)

Local lRet 	:= .T.
Local cDescricao:= ""
Local aArea		:= {}

DEFAULT cAcao	:= ""	//Vazio: Tira o flag/ "F": Insere o flag
DEFAULT cFil	:= xFilial()

cFil	:= T_GetDepPad(cFil)
aArea	:= GetArea()

If Empty(cFil)
	lRet := .F.
EndIf

If lRet
	DbSelectArea("LF5")
	LF5->(DbSetOrder(9))

	If LF5->(DbSeek(cFil + SL1->L1_NUM + SL2->L2_ITEM + SL2->L2_PRODUTO))  // LF5_MSFIL + LF5_NUMITE (Num. Orc. + Num. Item) +LF5_COD  (ORCAMENTO+PRODUTO)
		If AllTrim(LF5->LF5_TM) <> AllTrim(SuperGetMV("MV_TM001",,"700"))

			// A primeira posi็ใo foi reservada para uso de flag na importa็ใo quando OS baixada
			cDescricao	:= AllTrim(SL2->L2_DESCRI2)
			cDescricao	:= Subs(cDescricao,IIf(Subs(cDescricao,1,1) == "#",2,1),TamSX3("L2_DESCRI2")[1])
				
			RecLock("SL2",.F.)
			Do Case
				Case AllTrim(cAcao) == "F"
					REPLACE SL2->L2_DESCRI2 WITH "#" + cDescricao
				Case AllTrim(cAcao) == ""
					REPLACE SL2->L2_DESCRI2 WITH " " + cDescricao
			EndCase
				
			SL2->(MsUnlock())
		EndIf
	EndIf
EndIf 

RestArea(aArea)

Return lRet        
