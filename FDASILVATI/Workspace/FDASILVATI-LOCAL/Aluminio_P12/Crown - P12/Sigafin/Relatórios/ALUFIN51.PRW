#INCLUDE "Protheus.ch"
#include "Topconn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³PROGRAMA: ³ ALUFIN51 ³AUTOR: ³ Felipe Geraldo        ³DATA: ³ 29/04/16         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³DESCRI€O:³ Relatorio de Auditoria de Pagamentos					        	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Uso       ³ SIGAFIN - PROJETO A021/14 - FINNET - CHAMADO 346263 		          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.	                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Programador    ³ Data   ³Chamado³ Motivo da Alteracao                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre (MRC)    ³13/10/16³346263 ³ Adicionado campo data para controle          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Andre (MRC)    ³ 18/04/17 ³362518 ³ Ajuste para retornar apenas 5 digitos do   ³±±
±±³               ³          ³       ³ codigo da agencia para verificação de      ³±±
±±³               ³          ³       ³ inconsistencia                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUFIN51()

//Variaveis Locais
Local _cDesc1  := "Este programa tem como objetivo imprimir relatorio "
Local _cDesc2  := "de acordo com os parametros informados pelo usuario."
Local _cDesc3  := "Relatório de Auditoria de Pagamentos "
Local _cPict   := ""
Local _cTitulo := "Relatório de Auditoria de Pagamentos "
Local _cCabec1 := ""
Local _cCabec2 := ""
Local _cPerg   := "Z_ALUFIN51"
Local _nLin    := 80
Local _aOrd := {}

//Variaveis Privadas
Private lEnd       := .F.
Private lAbortPrint:= .F.
Private _cCbTxt    := ""
Private _climite   := 132
Private _cTamanho  := "G"
Private _cNomeprog := "ALUFIN51" // Coloque aqui o nome do programa para impressao no cabecalho
Private _nTipo     := 18
Private aReturn    := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey   := 0
Private m_pag      := 01
Private _wnrel     := "ALUFIN51" // Coloque aqui o nome do arquivo usado para impressao em disco
Private _cString   := "SEA"
Private _aPos      := {}
Private _aDados    := {}

//Perguntas
ValidPerg(_cPerg)
Pergunte(_cPerg,.F.)

//Monta a interface padrao com o usuario...
_wnrel := SetPrint(_cString,_cNomeprog,_cPerg,@_cTitulo,_cDesc1,_cDesc2,_cDesc3,.F.,_aOrd,.T.,_cTamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,_cString)

If nLastKey == 27
	Return
Endif

_nTipo := If(aReturn[4]==1,15,18)

//0         1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
_cCabec1  :="Filial Nro.Titulo Prefixo Bordero Fornecedor                               Valor              Dt.Pagto.  Status                         "
//           XX     XXXXXXXXX  XXX     XXXXXX  XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX 999,999,999,999.99 XX/XX/XX   XXXXXX
_aPos    := {00,    07,       18,     26,     34,                                      65,                94,         105}
//            1      2         3       4       5                                        6                  7          8

//Processamento. RPTSTATUS monta janela com a regua de processamento
RptStatus({|| FUN51RUN(_cCabec1,_cCabec2,_ctitulo,_nLin) },_ctitulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³ FUN51RUN º Autor ³ AP6 IDE            º Data ³  29/04/16   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function FUN51RUN(_cCabec1,_cCabec2,_ctitulo,_nLin)

//Variaveis Locais
Local _aArqVan  := {}
Local _aStruct  := {}
Local _aIncons  := {}
Local _aCabec   :=  {"Filial","Nro Titulo","Prefixo","Fornecedor","Loja","Nome","Bordero","Valor Pagto.","Data Pagto.","IdCnab","Status"} //Cabec ddo Excel
Local _cPathVan := "\\192.168.10.214\dptos\o0055finnet\saida\Backup\
Local _cArqVan  := "" //Arquivo de envvio lido pela finnet
Local _cType    := "Arquivos Retorno (.ret)|*.ret" //_cType := "Todos Arquivos|*.*|Arquivos Retorno|*.ret'"
Local _cDesType := "Selelecione o Arquivo de Retorno"
Local _cArqRet  := cGetFile(_cType,_cDesType,0,"C:\TEMP\",.T.,GETF_LOCALHARD+GETF_NETWORKDRIVE,.T.)
Local _cNumBor  := ""
Local _cFilBor  := ""
Local _cIndRet  := ""
Local _cTraRet  := ""
Local _cBuffer  := ""
Local _cTpLin   := ""
Local _cCgcARet := ""
Local _cIdCnab  := ""
Local _cIncons  := ""
Local _nPosFil  := 0
Local _nPosInc  := 0
Local _nQtLinRet:= 0
Local _lAchou   := .F.
Local _lAbreExc := IIf(MV_PAR01=1,.T.,.F.)

//Valida se arquivo de retorno foi selecioando
If !File(_cArqRet)
	Aviso("Atenção !","Arquivo não selecionado ou inválido !",{"Ok"})
	Return nil
Endif

//Abre o arquivo de retorno
nHdl := FT_FUSE(_cArqRet)

//Valida se conseguiu abrir o arquivo de retorno
If nHdl <> Nil .and. nHdl <= 0
	Aviso("Atenção !","Não foi possível abrir o arquivo de retorno. Favor verificar !",{"Ok"})
	Return nil
EndIf

//Monta estrutura do arquivo de retorno
AADD(_aStruct,{ "CGC_CPF"  , "C" , 15 , 0 }) //Pos 003 a 017
AADD(_aStruct,{ "NOMEFOR"  , "C" , 30 , 0 }) //Pos 018 a 047
AADD(_aStruct,{ "BANCOFOR" , "C" , 03 , 0 }) //Pos 096 a 098
AADD(_aStruct,{ "AGENCFOR" , "C" , 06 , 0 }) //Pos 099 a 104
AADD(_aStruct,{ "CONTAFOR" , "C" , 15 , 0 }) //Pos 105 a 119
AADD(_aStruct,{ "IDCNAB"   , "C" , 16 , 0 }) //Pos 120 a 135
AADD(_aStruct,{ "VLR_PAGO" , "N" , 14 , 2 }) //Pos 205 a 219
AADD(_aStruct,{ "VLR_DESC" , "N" , 14 , 2 }) //Pos 220 a 234
AADD(_aStruct,{ "VLR_ACRE" , "N" , 14 , 2 }) //Pos 235 a 249
AADD(_aStruct,{ "DATA_OCO" , "C" , 08 , 0 }) //Pos 266 a 273
AADD(_aStruct,{ "SITUACAO" , "C" , 02 , 0 }) //Pos 277 a 278
AADD(_aStruct,{ "COD_OCO1" , "C" , 02 , 0 }) //Pos 279 a 280
AADD(_aStruct,{ "COD_OCO2" , "C" , 02 , 0 }) //Pos 281 a 282
AADD(_aStruct,{ "COD_OCO3" , "C" , 02 , 0 }) //Pos 283 a 284
AADD(_aStruct,{ "COD_OCO4" , "C" , 02 , 0 }) //Pos 285 a 286
AADD(_aStruct,{ "COD_OCO5" , "C" , 02 , 0 }) //Pos 287 a 288
AADD(_aStruct,{ "STATUS_R" , "C" ,250 , 0 })

//Cria o arquivo de trabalho que ira receber os dados do arquivo de retorno
_cTraRet := CriaTrab(_aStruct,.T.)
dbUseArea( .T. , , _cTraRet , "RETTRB" , , .F. )
IndRegua("RETTRB",_cTraRet,"IDCNAB",,,"Selecionando Registros...")

//Abre e percorre o arquivo de retorno
FT_FGOTOP()
While !FT_FEOF()

	_cBuffer  := FT_fReadLn() //Le a linha
	_cTpLin   := Substr(_cBuffer,1,1)  //Identificacao do registro
	_cCgcARet := Substr(_cBuffer,12,8) //CNPJ da empresa

	If _cTpLin == "0"

		If Substr(SM0->M0_CGC,1,8) <> Substr(_cBuffer,12,8) //"33174335" - CEMA  /   "09038731" //ARUMA
			Aviso("Atenção !","O arquivo de retorno selecionado não pertence a empresa conectada. Favor verificar !",{"Ok"})
			Return nil
		EndIf

	ElseIf _cTpLin == "1" //Soh gravo qdo for registro transacao

		_nQtLinRet := _nQtLinRet + 1 //Qtd linhas no arquivo de retorno
		Reclock("RETTRB",.T.)
		RETTRB->CGC_CPF  :=  Substr(_cBuffer,3,15)   //Pos 003 a 017
		RETTRB->NOMEFOR  :=  Substr(_cBuffer,18,30)  //Pos 018 a 047
		RETTRB->BANCOFOR :=  Substr(_cBuffer,96,3)   //Pos 096 a 098
		RETTRB->AGENCFOR :=  Substr(_cBuffer,99,6)   //Pos 099 a 104
		RETTRB->CONTAFOR :=  Substr(_cBuffer,105,15) //Pos 105 a 119
		RETTRB->IDCNAB   :=  Substr(_cBuffer,120,16) //Pos 120 a 135
		RETTRB->VLR_PAGO :=  Val( Substr(_cBuffer,205,13) + "." + Substr(_cBuffer,218,2) ) //Pos 205 a 219
		RETTRB->VLR_DESC :=  Val( Substr(_cBuffer,220,13) + "." + Substr(_cBuffer,233,2) ) //Pos 220 a 234
		RETTRB->VLR_ACRE :=  Val( Substr(_cBuffer,235,13) + "." + Substr(_cBuffer,248,2) ) //Pos 235 a 249
		RETTRB->DATA_OCO :=  Substr(_cBuffer,266,8)  //Pos 266 a 273
		RETTRB->SITUACAO :=  Substr(_cBuffer,277,2)  //Pos 277 a 278
		RETTRB->COD_OCO1 :=  Substr(_cBuffer,279,2)  //Pos 279 a 280
		RETTRB->COD_OCO2 :=  Substr(_cBuffer,281,2)  //Pos 281 a 282
		RETTRB->COD_OCO3 :=  Substr(_cBuffer,283,2)  //Pos 283 a 284
		RETTRB->COD_OCO4 :=  Substr(_cBuffer,285,2)  //Pos 285 a 286
		RETTRB->COD_OCO5 :=  Substr(_cBuffer,287,2)  //Pos 287 a 288
		RETTRB->(Msunlock())

	EndIf

	FT_FSKIP() //Proxima linha

End

//Fecha o arquivo de retorno
FT_FUSE()

//Percorre todos os titulos e busca os dados nos arquivos de envio lidos pela Van
SetRegua(_nQtLinRet * 2)
dbSelectArea("RETTRB")
dbSetOrder(1)
RETTRB->(dbGoTop())
While RETTRB->(!Eof())

	//Atualizo as variaveis
	_cIdCnab := Alltrim(RETTRB->IDCNAB)
	_cIncons := ""
	_cNumBor := ""
	_cArqVan := ""
	_cBuffer := ""
	_cTpLin  := ""
	_aArqVan := {}
	_lAchou  := .F.
	_nPosFil := 0

	//Regua de processamento
	IncRegua()

	//Posiciona no titulo no SE2
	dbSelectArea("SE2")
	dbSetOrder(13)
	If dbSeek(_cIdCnab)

		//Guardo o nro do Bordero atual
		_cNumBor := SE2->E2_NUMBOR

		//Filial responsavel do Bordero
		If cEmpAnt == "01"
			If SE2->E2_FILIAL == "01"
				_cFilBor := "MAN"
			ElseIf SE2->E2_FILIAL == "02"
				_cFilBor := "CBV"
			ElseIf SE2->E2_FILIAL == "03"
				_cFilBor := "ARA"
			ElseIf SE2->E2_FILIAL == "04"
				_cFilBor := "PTG"
			ElseIf SE2->E2_FILIAL == '05'
				_cFilBor := "SERCEMA"
			ElseIf SE2->E2_FILIAL == '06'
				_cFilBor := "TERCEMA"
			EndIf
		ElseIf cEmpAnt == "03"
			If SE2->E2_FILIAL == "01"
				_cFilBor := "SER"
			ElseIf SE2->E2_FILIAL == "02"
				_cFilBor := "STI"
			ElseIf SE2->E2_FILIAL == "03"
				_cFilBor := "TER"
			EndIf
		EndIf

		//Arquivos de envio lidos pela Van com o numero do bordero do titulo - pode haver o mesmo numero em outras filiais
		_aArqVan := Directory(_cPathVan + "*" + _cNumBor + ".*")

		/*
		//Seleciona o arquivo lido pela Van da filial corrente
		If Len(_aArqVan) = 0

			//Adiciona inconsistencia no array
			AADD(_aIncons, { _cIdCnab  , "INCONS. - NAO FOI LOCALIZADO O ARQUIVO DE ENVIO LIDO PELA VAN. BORDERO: " + _cNumBor  })

			//Nao localizou o titulo pelo IDCNAB
			Reclock("RETTRB",.F.)
			RETTRB->STATUS_R := "INCONS. - NAO FOI LOCALIZADO O ARQUIVO DE ENVIO LIDO PELA VAN. BORDERO: " + _cNumBor
			RETTRB->(Msunlock())

		ElseIf Len(_aArqVan) = 1

			_cArqVan := _cPathVan + _aArqVan[1,1]

		Else

			_nPosFil := aScan( _aArqVan ,{ |x| _cFilBor $ Upper(Alltrim(x[1])) })
			If _nPosFil > 0
				_cArqVan := _cPathVan + _aArqVan[_nPosFil,1]
			Else

				//ESSE TRECHO SERA SOMENTE PARA TESTES - POIS ATUALMENTE O ARQUIVO VAI COM O NOME DE UMA PLANTA COM TITULOS DE OUTRAS
				//COM ESSE PROJETO ESSE PROCEDIMENTO DEVERA SER MODIFICIADO
				If cEmpAnt == "01"
					_cFilBor := "MAN"
				Else
					_cFilBor := "SER"
				EndIf

				_nPosFil := aScan( _aArqVan ,{ |x| _cFilBor $ Upper(Alltrim(x[1])) })
				If _nPosFil > 0
					_cArqVan := _cPathVan + _aArqVan[_nPosFil,1]
				Else

					//Adiciona inconsistencia no array
					AADD(_aIncons, { _cIdCnab  , "INCONS. - NAO FOI LOCALIZADO O ARQUIVO DE ENVIO LIDO PELA VAN. BORDERO: " + _cNumBor  })

					//Nao localizou o titulo pelo IDCNAB
					Reclock("RETTRB",.F.)
					RETTRB->STATUS_R := "INCONS. - NAO FOI LOCALIZADO O ARQUIVO DE ENVIO LIDO PELA VAN. BORDERO: " + _cNumBor
					RETTRB->(Msunlock())

				EndIf
			EndIf
		EndIf
		*/
	Else

		//Adiciona inconsistencia no array
		AADD(_aIncons, { _cIdCnab  , "INCONS. - TITULO NAO LOCALIZADO NO CONTAS A PAGAR PELO IDCNAB"  })

		//Nao localizou o titulo pelo IDCNAB
		Reclock("RETTRB",.F.)
		RETTRB->STATUS_R := "INCONS. - TITULO NAO LOCALIZADO NO CONTAS A PAGAR PELO IDCNAB"
		RETTRB->(Msunlock())

	EndIf

	For nCont := 1 TO LEN( _aArqVan )
		If !Empty(_aArqVan[ nCont ][1])

			//Abre o arquivo de envio lido pela Van
			_cArqVan	:= _cPathVan + _aArqVan[ nCont, 1]
			nHdl		:= FT_FUSE(_cArqVan)

			//Valida se conseguiu abrir o arquivo de envio lido pela Van
			If nHdl <> Nil .and. nHdl <= 0

				//Adiciona inconsistencia no array
				AADD(_aIncons, { _cIdCnab  , "INCONS. - NAO FOI POSSIVEL ABRIR O ARQUIVO DE ENVIO LIDO PELA VAN. ARQUIVO: " + _cArqVan })

				//Nao conseguiu abrir o arquivo de envio lido pela Vab
				Reclock("RETTRB",.F.)
				RETTRB->STATUS_R := "INCONS. - NAO FOI POSSIVEL ABRIR O ARQUIVO DE ENVIO LIDO PELA VAN. ARQUIVO: " + _cArqVan
				RETTRB->(Msunlock())

			Else //Faz as comparacoes

				//Abre e percorre o arquivo de envio lido pela Van
				FT_FGOTOP()
				While !FT_FEOF()

					_cBuffer := FT_fReadLn() //Le a linha
					_cTpLin  := Substr(_cBuffer,1,1) //Identificacao do registro

					If _cTpLin == "1" //Soh valido qdo for registro transacao

						If _cIdCnab == Substr(_cBuffer,120,10) //Verifica se a linha corresponde ao titulo

							_lAchou := .T. //Flag de controle se encontrou

							//VALIDA CNPJ DO FORNECEDOR
							If RETTRB->CGC_CPF <> Substr(_cBuffer,3,15)

								//Adiciona inconsistencia no array
								AADD(_aIncons, { _cIdCnab  , "CNPJ/CPF: Arquivo de envio lido pela Van = " + Substr(_cBuffer,3,15) })
								AADD(_aIncons, { _cIdCnab  , "CNPJ/CPF: Arquivo de Retorno = " + RETTRB->CGC_CPF })

								_cIncons := _cIncons + " CNPJ/CPF: Arquivo de envio lido pela Van = " + Substr(_cBuffer,3,15) +CHR(13)+CHR(10)
								_cIncons := _cIncons + " CNPJ/CPF: Arquivo de Retorno = " + RETTRB->CGC_CPF +CHR(13)+CHR(10)

							EndIf

							//O STRTRAN FOI COLOCADO POIS EM ALGUNS REGISTROS NO SA2 HA UM CARACTER ESPECIAL NA BASE DE DADOS
							//E O STRTRAN ELIMINA ESSE CARACTER
							//VALIDA DO NOME FORNECEDOR
							If Alltrim(RETTRB->NOMEFOR) <> Alltrim(StrTran( Substr(_cBuffer,18,30) , "	" , "" ))

								//Adiciona inconsistencia no array
								AADD(_aIncons, { _cIdCnab  , "Nome Fornec.: Arquivo de envio lido pela Van = " + Alltrim(Substr(_cBuffer,18,30)) })
								AADD(_aIncons, { _cIdCnab  , "Nome Fornec.: Arquivo de Retorno = " + Alltrim(RETTRB->NOMEFOR) })

								_cIncons := _cIncons + " Nome Fornec.: Arquivo de envio lido pela Van = " + Alltrim(Substr(_cBuffer,18,30)) +CHR(13)+CHR(10)
								_cIncons := _cIncons + " Nome Fornec.: Arquivo de Retorno = " + Alltrim(RETTRB->NOMEFOR) +CHR(13)+CHR(10)

							EndIf

							//VALIDA DO BANCO
							If RETTRB->BANCOFOR <> Substr(_cBuffer,96,3)

								//Adiciona inconsistencia no array
								AADD(_aIncons, { _cIdCnab  , "Banco Fornec.: Arquivo de envio lido pela Van = " + Substr(_cBuffer,96,3) })
								AADD(_aIncons, { _cIdCnab  , "Banco Fornec.: Arquivo de Retorno = " + RETTRB->BANCOFOR })

								_cIncons := _cIncons + " Banco Fornec.: Arquivo de envio lido pela Van = " + Substr(_cBuffer,96,3) +CHR(13)+CHR(10)
								_cIncons := _cIncons + " Banco Fornec.: Arquivo de Retorno = " + RETTRB->BANCOFOR +CHR(13)+CHR(10)

							EndIf

							//VALIDA AGENCIA
							//Andre (MRC) - Chamado: 362518
							//Ajustado Substring de 06 para 04
							//Ajustado Substring de 099 para 100
							If Substr( RETTRB->AGENCFOR, 01, 04 ) <> Substr( _cBuffer, 100, 04 )

								//Adiciona inconsistencia no array
								//Andre (MRC) - Chamado: 362518
								//Ajustado Substring de 06 para 04
								AADD(_aIncons, { _cIdCnab  , "Agencia Fornec.: Arquivo de envio lido pela Van = " + Substr(_cBuffer, 100, 04 ) } )
								AADD(_aIncons, { _cIdCnab  , "Agencia Fornec.: Arquivo de Retorno = " + Substr( RETTRB->AGENCFOR, 01, 04 ) } )

								//Andre (MRC) - Chamado: 362518
								//Ajustado Substring de 06 para 04
								//Ajustado Substring de 099 para 100
								_cIncons := _cIncons + " Agencia Fornec.: Arquivo de envio lido pela Van = " + Substr(_cBuffer, 100, 04) +CHR(13)+CHR(10)
								_cIncons := _cIncons + " Agencia Fornec.: Arquivo de Retorno = " + Substr( RETTRB->AGENCFOR, 01, 04 ) +CHR(13)+CHR(10)

							EndIf

							//VALIDA CONTA
							If RETTRB->CONTAFOR <> Substr(_cBuffer,105,15)

								//Adiciona inconsistencia no array
								AADD(_aIncons, { _cIdCnab  , "Conta Fornec.: Arquivo de envio lido pela Van = " + Substr(_cBuffer,105,15) })
								AADD(_aIncons, { _cIdCnab  , "Conta Fornec.: Arquivo de Retorno = " + RETTRB->CONTAFOR })

								_cIncons := _cIncons + " Conta Fornec.: Arquivo de envio lido pela Van = " + Substr(_cBuffer,105,15) +CHR(13)+CHR(10)
								_cIncons := _cIncons + " Conta Fornec.: Arquivo de Retorno = " + RETTRB->CONTAFOR +CHR(13)+CHR(10)

							EndIf

							//VALIDA VALOR
							If RETTRB->VLR_PAGO <> Val( Substr(_cBuffer,205,13) + "." + Substr(_cBuffer,218,2) )

								//Adiciona inconsistencia no array
								AADD(_aIncons, { _cIdCnab  , "Valor: Arquivo de envio lido pela Van = " + Substr(_cBuffer,205,13) + "." + Substr(_cBuffer,218,2) })
								AADD(_aIncons, { _cIdCnab  , "Valor: Arquivo de Retorno = " + Alltrim(Str(RETTRB->VLR_PAGO)) })

								_cIncons := _cIncons + " Valor: Arquivo de envio lido pela Van = " + Substr(_cBuffer,205,13) + "." + Substr(_cBuffer,218,2) +CHR(13)+CHR(10)
								_cIncons := _cIncons + " Valor: Arquivo de Retorno = " + Alltrim(Str(RETTRB->VLR_PAGO)) +CHR(13)+CHR(10)

							EndIf

							//VALIDA DESCONTO
							If RETTRB->VLR_DESC <> Val( Substr(_cBuffer,220,13) + "." + Substr(_cBuffer,233,2) )

								//Adiciona inconsistencia no array
								AADD(_aIncons, { _cIdCnab  , "Desconto: Arquivo de envio lido pela Van = " + Substr(_cBuffer,220,13) + "." + Substr(_cBuffer,233,2) })
								AADD(_aIncons, { _cIdCnab  , "Desconto: Arquivo de Retorno = " + Alltrim(Str(RETTRB->VLR_DESC)) })

								_cIncons := _cIncons + " Desconto: Arquivo de envio lido pela Van = " + Substr(_cBuffer,220,13) + "." + Substr(_cBuffer,233,2) +CHR(13)+CHR(10)
								_cIncons := _cIncons + " Desconto: Arquivo de Retorno = " + Alltrim(Str(RETTRB->VLR_DESC)) +CHR(13)+CHR(10)

							EndIf

							//VALIDA ACRESCIMO
							If RETTRB->VLR_ACRE <> Val( Substr(_cBuffer,235,13) + "." + Substr(_cBuffer,248,2) )

								//Adiciona inconsistencia no array
								AADD(_aIncons, { _cIdCnab  , "Acrescimo: Arquivo de envio lido pela Van = " + Substr(_cBuffer,235,13) + "." + Substr(_cBuffer,248,2) })
								AADD(_aIncons, { _cIdCnab  , "Acrescimo: Arquivo de Retorno = " + Alltrim(Str(RETTRB->VLR_ACRE)) })

								_cIncons := _cIncons + " Acrescimo: Arquivo de envio lido pela Van = " + Substr(_cBuffer,235,13) + "." + Substr(_cBuffer,248,2) +CHR(13)+CHR(10)
								_cIncons := _cIncons + " Acrescimo: Arquivo de Retorno = " + Alltrim(Str(RETTRB->VLR_ACRE)) +CHR(13)+CHR(10)

							EndIf

							//VALIDA DATA DE PAGTO
							If RETTRB->DATA_OCO <> Substr(_cBuffer,266,8)

								//Adiciona inconsistencia no array
								AADD(_aIncons, { _cIdCnab  , "Data Operac: Arquivo de envio lido pela Van = " + Substr(_cBuffer,266,8) })
								AADD(_aIncons, { _cIdCnab  , "Data Operac: Arquivo de Retorno = " + RETTRB->DATA_OCO })

								_cIncons := _cIncons + " Data Operac: Arquivo de envio lido pela Van = " + Substr(_cBuffer,266,8) +CHR(13)+CHR(10)
								_cIncons := _cIncons + " Data Operac: Arquivo de Retorno = " + RETTRB->DATA_OCO +CHR(13)+CHR(10)

							EndIf

							If Empty(_cIncons) //Se nao ha inconsistencias
								AADD(_aIncons, { _cIdCnab  , "TÍTULO OK" })
								Reclock("RETTRB",.F.)
								RETTRB->STATUS_R := "TITULO OK"
								RETTRB->(Msunlock())
							Else
								Reclock("RETTRB",.F.)
								RETTRB->STATUS_R := _cIncons
								RETTRB->(Msunlock())
							EndIf

						EndIf

					EndIf

					//Se encontrou o titulo no arquivo de envio lido pela Van vai para o proximo titulo
					If _lAchou
						FT_FUSE() //Fecha o arquivo de envio lido pela van
						Exit //Sai do Loop
					Else
						FT_FSKIP() //Proxima linha
					EndIf

				EndDo

				//Se percorreu todo o arquivo e nao localizou o titulo
				If !_lAchou
					AADD(_aIncons, { _cIdCnab  , "INCONS. - NAO FOI LOCALIZADO O TITULO " + _cIdCnab + " NO ARQUIVO DE ENVIO LIDO PELA VAN. BORDERO: " + _cNumBor + ". Arquivo: " + _aArqVan[ nCont, 1] })
					FT_FUSE() //Fecha o arquivo de envio lido pela van

					Reclock("RETTRB",.F.)
					RETTRB->STATUS_R := "INCONS. - NAO FOI LOCALIZADO O TITULO " + _cIdCnab + " NO ARQUIVO DE ENVIO LIDO PELA VAN. BORDERO: " + _cNumBor + ". Arquivo: " + _aArqVan[ nCont, 1]
					RETTRB->(Msunlock())
				EndIf

			EndIf

		EndIf
	Next

	//Proxima Linha
	dbSelectArea("RETTRB")
	RETTRB->(dbSkip())

End

//IMPRESSAO
dbSelectArea("RETTRB")
dbSetOrder(1)
RETTRB->(dbGoTop())
While RETTRB->(!Eof())

	//Zera variaveis
	_nPosInc := 0

	//Regua de processamento
	IncRegua()

	//Verifica o cancelamento pelo usuario...
	If lAbortPrint
		@_nLin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
		Exit
	Endif

	//Impressao do cabecalho do relatorio. . .
	If _nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
		Cabec(_ctitulo,_cCabec1,_cCabec2,_cNomeProg,_cTamanho,_nTipo)
		_nLin := 08
	Endif

	//Posiciona no titulo no SE2
	dbSelectArea("SE2")
	dbSetOrder(13)
	If dbSeek( Alltrim(RETTRB->IDCNAB) )

		//Array de dados para o excel
		aadd(_aDados,{SE2->E2_FILIAL,;
		SE2->E2_NUM,;
		SE2->E2_PREFIXO,;
		SE2->E2_FORNECE,;
		SE2->E2_LOJA,;
		Alltrim(SE2->E2_NOMFOR),;
		Alltrim(SE2->E2_NUMBOR),;
		Alltrim(Transform(RETTRB->VLR_PAGO, PESQPICT("SE2","E2_VALOR"))),;
		RETTRB->DATA_OCO,;
		SE2->E2_IDCNAB,;
		"" })

		//Impressao
		@_nLin,_apos[1] PSAY SE2->E2_FILIAL
		@_nLin,_apos[2] PSAY SE2->E2_NUM
		@_nLin,_apos[3] PSAY SE2->E2_PREFIXO
		@_nLin,_apos[4] PSAY Alltrim(SE2->E2_NUMBOR)
		@_nLin,_apos[5] PSAY Alltrim(Substr(SE2->E2_NOMFOR,1,40))
		@_nLin,_apos[6] PSAY Alltrim(Transform(RETTRB->VLR_PAGO, PESQPICT("SE2","E2_VALOR")))
		@_nLin,_apos[7] PSAY DTOC(STOD(RETTRB->DATA_OCO))   PICTURE "@D"

	Else

		//Array de dados para o excel
		aadd(_aDados,{"",;
		"",;
		"",;
		"",;
		"",;
		Alltrim(RETTRB->NOMEFOR),;
		"",;
		Alltrim(Transform(RETTRB->VLR_PAGO, PESQPICT("SE2","E2_VALOR"))),;
		RETTRB->DATA_OCO,;
		RETTRB->IDCNAB,;
		"" })

		//Impressao
		@_nLin,_apos[1] PSAY "*** TITULO NÃO LOCALIZADO ***"
		@_nLin,_apos[2] PSAY " "
		@_nLin,_apos[3] PSAY " "
		@_nLin,_apos[4] PSAY " "
		@_nLin,_apos[5] PSAY Alltrim(Substr(RETTRB->NOMEFOR,1,40))
		@_nLin,_apos[6] PSAY Alltrim(Transform(RETTRB->VLR_PAGO, PESQPICT("SE2","E2_VALOR")))
		@_nLin,_apos[7] PSAY DTOC(STOD(RETTRB->DATA_OCO))   PICTURE "@D"

	EndIf

	//Busca as inconsistencias do titulo para imprimir e gravar no array de dados do excel
	_nPosInc := aScan( _aIncons , { |x| Alltrim(x[1]) == Alltrim(RETTRB->IDCNAB) })
	If _nPosInc > 0 //Inconsistencias
		For _nI:=_nPosInc To Len(_aIncons)
			If Alltrim(_aIncons[_nI,1]) == Alltrim(RETTRB->IDCNAB)
				_aDados[Len(_aDados),11] := _aDados[Len(_aDados),11] + Alltrim(_aIncons[_nI,2]) + CHR(13)+CHR(10) //Inconsistencias para excel
				@_nLin,_apos[8] PSAY Alltrim(_aIncons[_nI,2])
				_nLin := _nLin + 1 // Avanca a linha de impressao
				If _nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
					Cabec(_cTitulo,_cCabec1,_cCabec2,_cNomeProg,_cTamanho,_nTipo)
					_nLin := 08
				Endif
			Else
				Exit
			EndIf
		Next
	Else
		_aDados[Len(_aDados),11] := Alltrim(RETTRB->STATUS_R) //Inconsistencias para excel
		@_nLin,_apos[8] PSAY Alltrim(RETTRB->STATUS_R)
	EndIf
	_nLin := _nLin + 1 // Avanca a linha de impressao

	//Procima Linha
	dbSelectArea("RETTRB")
	RETTRB->(dbSkip())

End

//Abre Excel
If _lAbreExc .AND. Len(_aDados) > 0

	//Valida se MSExcel esta instalado
	If !ApOleClient("MSExcel")
		MsgAlert("Microsoft Excel não instalado!")
		Return Nil
	EndIf

	//Abre MSExcel com os dados
	MsAguarde({|| DlgToExcel({ { "ARRAY" , , _aCabec , _aDados } }) },"Aguarde","Exportando em Excel...")

Endif

SET DEVICE TO SCREEN

//Se impressao em disco, chama o gerenciador de impressao...
If aReturn[5]==1
	dbCommitAll()
	SET PRINTER TO
	OurSpool(_wnrel)
Endif

MS_FLUSH()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³VALIDPERG ³ Autor ³                       ³ Data ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica as perguntas incluindo-as caso nao existam		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Generico                                              	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ValidPerg(_cPerg)

//Variaveis Locais
Local _aArea := GetArea()
Local _aRegs := {}

//Perguntas
aAdd(_aRegs,{_cPerg,"01","Abre Excel?" ,"","","MV_CH1","N",1,0,0,"C","","MV_PAR01","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","","","","",""})

//Atualizacao do SX1 com os parametros criados
dbSelectArea("SX1")
dbSetorder(1)
For _i:=1 to Len(_aRegs)
	If !dbSeek(_cPerg + _aRegs[_i,2] )
		RecLock("SX1",.t.)
		For _j := 1 to FCount()
			If _j <= Len(_aRegs[_i])
				FieldPut( _j, _aRegs[_i,_j] )
			Endif
		Next
		MsUnlock()
	Endif
Next

//Retorna ambiente original
RestArea(_aArea)

Return()