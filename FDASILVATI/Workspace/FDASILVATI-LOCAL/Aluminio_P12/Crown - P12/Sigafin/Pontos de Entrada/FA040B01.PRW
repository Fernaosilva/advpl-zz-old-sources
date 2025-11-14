#INCLUDE 'PROTHEUS.CH'
#INCLUDE 'FWMVCDEF.CH'
#INCLUDE 'RWMAKE.CH'
#INCLUDE 'FONT.CH'
#INCLUDE 'COLORS.CH'
#INCLUDE "TOPCONN.CH"


// ##########################################################################################
// Projeto: A007/15 - Devolução de Cliente
// Modulo : SIGAFIN
// Fonte  : FA040B01
// ---------+-------------------+--------------------------------------------+---------------
// Data     | Autor             | Descricao                                  | Chamado
// ---------+-------------------+--------------------------------------------+---------------
// 11/05/17 | Andre (MRC)       | Ponto de Entrada responsavel por excluir   | 364041
//          |                   | titulo do arquivo de divergencia somente   |
//          |                   | quando for Provisorio                      |
// ---------+-------------------+--------------------------------------------+---------------
//          |                   |                                            |
// ---------+-------------------+--------------------------------------------+---------------
// ##########################################################################################
USER Function FA040B01()

	LOCAL lRet := .T.

	//Somente processa se for título provisório
	If SE1->E1_TIPO $ MVPROVIS
		//Pesquisando se existe registro na tabela de divergencia
		dbSelectArea("SZD")
		dbSetOrder( 3 )
		If dbSeek( xFilial("SZD") + SE1->E1_NUM + SE1->E1_PREFIXO + SE1->E1_PARCELA + SE1->E1_TIPO + SE1->E1_CLIENTE + SE1->E1_LOJA )

			//Pesquisando se já foi iniciado as aprovações
			If Empty( SZD->ZD_DTLIB1 ) .AND. Empty( SZD->ZD_DTLIB2 )
				If RecLock("SZD", .F. )
					dbDelete()
					MsUnlock()
				Endif

				//Limpando campos da tabela
				dbSelectArea("ZA4")
				dbSetOrder( 6 )
				If dbSeek( xFilial("ZA4") + SE1->E1_NUM + SE1->E1_PREFIXO + SE1->E1_PARCELA )
					If RecLock("ZA4", .F. )
						ZA4->ZA4_NUM	:= ""
						ZA4->ZA4_SERIE	:= ""
						ZA4->ZA4_PARCEL	:= ""
						ZA4->ZA4_RECSZD	:= 0
						ZA4->ZA4_STATUS := "0"
						MsUnlock()
					Endif
				Endif
			Else
				MsgAlert("ATENÇÃO..." + CRLF+CRLF + "Notificar a Assistência Técnica que já foi iniciado processo de aprovação")
				lRet := .F.
			Endif
		Endif
	Endif
Return( lRet )