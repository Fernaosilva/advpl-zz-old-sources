#INCLUDE "RWMAKE.CH"
#INCLUDE "TOPCONN.CH"
#INCLUDE "PROTHEUS.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ ALUCOM26 ³ AUTOR ³ Felipe Geraldo (MRC)  ³ DATA ³ 17/01/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€ŽO:³ Altera o campo Produto Importado na SC via modelo2.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ SIGACOM - Solicit. Compras - Botao Alt. Status Importado	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ PROJETO A024/11 - Chamado: 235703						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³               ³        ³                    				          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUCOM26()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis Locais   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local _aAreaAtu   := GetArea()
Local _cUsers     := UPPER(Alltrim(GetNewPar("CE_USRIMPO","Administrador")))
Local _nCnt       := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis Privadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private lRetMod2  := .F. 
Private N         := 1
Private _nOpcx    := 6
Private _nUsado   := 0
Private nLinGetD  := 0
Private aHeader   := {}
Private aCols     := {}
Private aRecno    := {}
Private AC        := {}
Private AR        := {}
Private ACGD      := {44,5,118,315} //Array com coordenadas da GetDados no modelo2
Private cTitulo   := "Altera Importado - SC"
Private cLinhaOk  := "AllwaysTrue()"
Private cTudoOk   := "AllwaysTrue()"
Private _cNumSC   := SC1->C1_NUM
Private _cNome    := Alltrim(SC1->C1_SOLICIT)
Private _cData    := dTOc(SC1->C1_EMISSAO)
Private _cAlias1  := "SC1"
Private _cFilSC1  := xFilial("SC1")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida se usuario esta autorizado ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !UPPER(Alltrim(cUserName)) $ _cUsers
	Aviso( "CE_USRIMPO" , "Usuário não autorizado a utilizar essa rotina. Solicite liberação ao departamento de suprimentos !" , {"Ok"} )
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando aHeader ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek(_cAlias1)
While !Eof() .And. (X3_ARQUIVO == _cAlias1)

	If Alltrim(SX3->X3_CAMPO) $ "C1_ITEM/C1_PRODUTO/C1_IMPORT" .OR. Alltrim(SX3->X3_CAMPO) == "C1_DESCRI"
		_nUsado:=_nUsado+1
		Aadd(aHeader,{ AllTrim(SX3->X3_TITULO),;
						SX3->X3_CAMPO,;
						SX3->X3_PICTURE,;
						SX3->X3_TAMANHO,;
						SX3->X3_DECIMAL,; 
						SX3->X3_VALID,;
						SX3->X3_USADO,; 
						SX3->X3_TIPO,; 
						SX3->X3_ARQUIVO,;
						SX3->X3_CONTEXT })
	EndIf

	dbSelectArea("SX3")
	dbSkip()
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montando aCols - Posiciona os itens da tabela conforme a filial corrente ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(_cAlias1)
dbSetOrder(1)
dbSeek( _cFilSC1 + _cNumSC )
While (_cAlias1)->(!Eof()) .And. SC1->C1_FILIAL + SC1->C1_NUM == _cFilSC1 + _cNumSC
	
	If SC1->C1_IMPORT == "S"
	
		If !Empty(SC1->C1_NUM_SI)
			Aviso( "SC com SI" , "Não é permitido alterar a SC pois um ou mais itens da mesma já gerou uma SI. Favor verificar !" , {"Ok"} )
			Return
		EndIf
	
	Else
	
		If !Empty(SC1->C1_PEDIDO)
			Aviso( "SC com PC" , "Não é permitido alterar a SC pois um ou mais itens da mesma já gerou um PC. Favor verificar !" , {"Ok"} )
			Return
		ElseIf !Empty(SC1->C1_COTACAO)
			Aviso( "Cotação" , "Não é permitido alterar a SC pois um ou mais itens da mesma já gerou uma cotação. Favor verificar !" , {"Ok"} )
			Return
		EndIf
	
	EndIf
	
	Aadd(aCols ,Array(_nUsado+1))
	Aadd(aRecNo,Array(_nUsado+1))
	For nQ:=1 to _nUsado
		aCols[Len(aCols),nQ]  := FieldGet(FieldPos(aHeader[nQ,2]))
		aRecNo[Len(aCols),nQ] := FieldGet(FieldPos(aHeader[nQ,2]))
	Next
	aRecNo[Len(aCols),_nUsado+1] := RecNo()
	aCols[Len(aCols),_nUsado+1]  := .F.
	_nCnt++

	dbSelectArea(_cAlias1)
	(_cAlias1)->(dbSkip())
	
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Valida se ha registros ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If _nCnt == 0
   Return .T.
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Array com descricao dos campos do Cabecalho do Modelo 2      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Aadd(aC,{"_cNumSC",{015,012} ,"Número:"      ,"@!"," ","",.f.})
Aadd(aC,{"_cNome" ,{015,070} ,"Solicitante:" ,"@!"," ","",.f.})
Aadd(aC,{"_cData" ,{015,150} ,"Emissão:"     ,"@!"," ","",.f.})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chamada da Modelo2 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRetMod2 := Modelo2(	cTitulo,;								// Titulo da Janela
						aC,;									// Array com os campos do cabeçalho
						aR,;									// Array com os campos do rodapé
						aCGD,;									// Array com as coordenadas da getdados
						_nOpcx,;								// Modo de operação (3=Incluir;4=Alterar;5=Excluir)
						cLinhaOk,;								// Validação da LinhaOk
						cTudoOk,;								// Validação do TudoOk
						{"C1_IMPORT"},;							// Array com os campos da getdados que serão editáveis
						Nil,;									// Bloco de código para a tecla F4
						Nil,;									// String com os campos que serão inicializados quando seta para baixo
						900,;									// Número máximo de elementos da getdados
						Nil,;									// Coordenados windows
						.F.	;									// Permitie deletar itens da Getdados
						)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se clicou em OK ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lRetMod2
	If MsgYesNo("Confirma a alteração?" ,"AVISO") 
		GravaImp(_cAlias1)
		Aviso( "Sucesso" , "Solicitação alterada com sucesso !" , {"Ok"} )
	EndIf
Endif
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura Area ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(_aAreaAtu)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ GravaImp ³ Autor ³ Felipe Geraldo        ³ Data ³ 16.01.12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava Alteracao se Produto Importado ou nao				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ Generico 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function GravaImp()

dbSelectArea(_cAlias1)
dbSetOrder(1)
For _nI:=1 To Len(aCols)
	If dbSeek( _cFilSC1 + _cNumSC + aCols[_nI,1] ) .AND. !aCols[_nI][_nUsado+1]
		RecLock(_cAlias1,.F.)
		SC1->C1_IMPORT  := aCols[_nI,4]
		SC1->C1_COTACAO := Iif(aCols[_nI,4]=="S","IMPORT","")
		MsUnLock(_cAlias1)      
	EndIf
Next _nI

Return