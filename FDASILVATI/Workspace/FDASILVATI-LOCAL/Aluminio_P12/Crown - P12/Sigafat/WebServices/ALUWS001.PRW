#INCLUDE "TOTVSWEBSRV.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "APWEBSRV.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ ALUWS001 ³ Autor ³ Felipe Geraldo        ³ Data ³ 04/02/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ WebServices Server para Ordem de Embarques Resumidas - SLIIC ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ PROJETO A031/13 - PROJETO SLIIC - Chamado 287585				³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	          ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL		        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Analista ³  Data  ³Chamado³ Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe MRC³29/09/15³329727 ³ Envia alteracao da placa do cavalo na ordem ³±±
±±³          ³        ³       ³ de embarque                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar³07/02/18³       ³ Chamado 366903 - projeto - O2P              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

//Retorno dos Dados das Ordens de Embarque
WSSTRUCT OrdEmb
	WSDATA IdOrdEmb         AS integer OPTIONAL
	WSDATA NumeroOE         AS integer OPTIONAL
	WSDATA DataAlteracao    AS string OPTIONAL
	WSDATA DataCancelamento AS string OPTIONAL
ENDWSSTRUCT

WSSTRUCT OrdEmbs
	WSDATA Registros AS ARRAY OF OrdEmb OPTIONAL
ENDWSSTRUCT

WSSERVICE WS_SLC01 DESCRIPTION "WS OEs Resumidas"
	WSDATA _Dados AS OrdEmbs OPTIONAL
	WSMETHOD OEResumida DESCRIPTION "<b>Método que retorna as Ordens de Embarque de forma resumida "
ENDWSSERVICE

//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß//
//METODO PARA RETORNAR AS OEs RESUMIDAS //
//ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß//

WSMETHOD OEResumida WSRECEIVE NULLPARAM WSSEND _Dados WSSERVICE WS_SLC01

//Variaveis Locais
Local _cQuery   := ""
Local _cDtExc   := ""
Local _cDtAlt   := "" //Felipe - 29/09/15 - Chamado 329727 - Variavel que guarda a data de alteracao da OE
Local _nNroOE   := 0
Local _nIndice  := 0
Local oOrdEmb

RPCSETType(3) //Nao utiliza licenca
If RpcSetEnv("01","02")

	//Valida se ja existe o alias
	If Select("TRBOES") > 0
		TRBOES->(dbCloseArea())
	EndIf

	//Query que retorna as OEs
	_cQuery := " SELECT * FROM " + RetSQLName("ZZE") + " ZZE "
	_cQuery += " WHERE ZZE_FILIAL = '" + xFilial("ZZE") + "'"
	_cQuery += " AND ZZE_A_ENV = ' ' "
	_cQuery += " AND ZZE.D_E_L_E_T_ = ' ' "
	_cQuery += " ORDER BY ZZE_A_ID "
	_cQuery := ChangeQuery(_cQuery)
	MemoWrite("\SYSTEM\QUERY\WS_SLC01.SQL",_cQuery)
	dbUseArea(.T.,"TOPCONN",TCGENQRY(,,_cQuery),"TRBOES",.F.,.T.)

	//Percorre todos os registros
	dbSelectArea("TRBOES")
	TRBOES->(dbGoTop())
	If TRBOES->(!Eof())

		//Instancia a nova classe
		::_Dados:Registros:={} //Inicia o array de retorno (zerado)

		While TRBOES->(!Eof())

			//Numero da Ordem de Embarque atual
			_nNroOE := TRBOES->ZZE_A_OE

			dbSelectArea("ZZC")
			dbSetOrder(1)
			If dbSeek( xFilial("ZZC") + Alltrim(Str(_nNroOE)) )

				//Incrementa o indice de registros
				_nIndice++

				//Felipe - 29/09/15 - Chamado 329727 - Atualiza variavel com a data de alteracao da OE
				_cDtAlt :=  IIf(!Empty(ZZC->ZZC_A_DTAL),DtoS(ZZC->ZZC_A_DTAL),"")

				//Se a Ordem de Embarque atual foi cancelada
				_cDtExc :=  IIf(!Empty(ZZC->ZZC_A_DTEX),DtoS(ZZC->ZZC_A_DTEX),"")

				//Cria e alimenta uma nova instancia do cliente
				oOrdEmb:=WSClassNew("OrdEmb")
				oOrdEmb:IdOrdEmb:=TRBOES->ZZE_A_ID
				oOrdEmb:NumeroOE:=_nNroOE

				//Felipe - 29/09/15 - Chamado 329727 - Envia data de alteracao da OE para o Sliic
				If !Empty(_cDtAlt) .AND. TRBOES->ZZE_A_TIPO = 'A'  //Se OE Alterada // Luiz Cesar - 07/02/18 - ch 366903
					oOrdEmb:DataAlteracao:=Substr(_cDtAlt,1,4) + "-" + Substr(_cDtAlt,5,2) + "-" + Substr(_cDtAlt,7,2) + " " + ZZC->ZZC_A_HRAL
				Else
					oOrdEmb:DataAlteracao:=""
				EndIf

				//OE Cancelada
				If !Empty(_cDtExc)
					oOrdEmb:DataCancelamento:=Substr(_cDtExc,1,4) + "-" + Substr(_cDtExc,5,2) + "-" + Substr(_cDtExc,7,2) + " " + ZZC->ZZC_A_HREX
				Else
					oOrdEmb:DataCancelamento:=""
				EndIf

				AAdd( ::_Dados:Registros, oOrdEmb ) //Adiciona o objeto ao array de retorno

			EndIf

			dbSelectArea("TRBOES")
			TRBOES->(dbSkip())

		End

	EndIf

EndIf

//Valida se ja existe o alias
If Select("TRBOES") > 0
	TRBOES->(dbCloseArea())
EndIf

Return(.T.)