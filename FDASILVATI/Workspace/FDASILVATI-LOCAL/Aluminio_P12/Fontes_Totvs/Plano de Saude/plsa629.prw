#INCLUDE "plsa629.ch"
#Include "PLSMGER.CH"
#Include "PROTHEUS.CH"
#Include "COLORS.CH"

Static lContabiliza := .F.
Static aRecSE1 := {}

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PLSA629 ³ Autor ³Geraldo Felix Junior. ³ Data ³ 29.04.2004 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exclusao de titulos no financeiro...                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Advanced Protheus 8.11                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA629()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis...                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL n
LOCAL cFiltro
Local cPerg			:= "PLSA629"
PRIVATE aRotina     := MenuDef()
PRIVATE cCadastro 	:= STR0001 //"Exclusao de titulos a receber"
PRIVATE cMarcaE1
PRIVATE lIntegracao := IF(GetMV("MV_EASY")=="S",.T.,.F.) // utilizado na FA040DELET()
PRIVATE lF040Auto   := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ajustes no dicionario...                                                 ³
//³ Caso o indice 19 da tabea BEAJ nao tenha cido criada nao deixa o sistema ³
//³ processeguir, alteracao requisita e aprovado pelo Tulio.                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! CheckBEAIndex("BEAJ")
	Return .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama pergunte para pegar a data a ser usada no filtro
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AjustSX1(cPerg)
If	!Pergunte(cPerg,.T.)
	Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama funcao para pegar as marcas do mark browse...                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cMarcaE1 := GetMark()

SE1->( dbGotop() )
SE1->( dbSeek(xFilial("SE1")) )
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Filtro do objeto MarkBrow...                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFiltro := "E1_FILIAL = '"+xFilial("SE1")+"' AND E1_EMISSAO BETWEEN '"+DtoS(MV_PAR01)+"' AND '"+DtoS(MV_PAR02)+"' AND E1_CODINT <> '"+Space(Len(SE1->E1_CODINT))+"' AND (E1_ORIGEM = 'PLSA510' OR E1_ORIGEM = 'PLSMPAG' OR E1_ORIGEM = 'PLSA260' OR E1_ORIGEM = 'PLSA090') AND D_E_L_E_T_ = ' '"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama mark browse...                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MarkBrow("SE1","E1_OK","(E1_SALDO <> E1_VALOR)",,,cMarcaE1,"A629AllMk()",,,,"A629Mark()",,cFiltro)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desmasca os registros caso a rotina seja abortada com titulos marcados...		  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For n := 1 To Len(aRecSE1)
	If aRecSE1[n] > 0
		SE1->( dbGoto(aRecSE1[n]) )
		If !SE1->( Eof() )
			SE1->( RecLock("SE1", .F.) )
				SE1->E1_OK := Space(Len(SE1->E1_OK))
			SE1->( MsUnlock() )
		Endif
	Endif
Next

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina Principal...                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PL629Mov  ºAutor  ³Geraldo Felix Juniorº Data ³  29/04/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina que ira exlcuir um titulo gerado pelo PLS no        º±±
±±º          ³ no financeiro...                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PL629Mov(cAlias,nReg,nOpc)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa variaveis                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Local lErro
	Local lFirstSE1
	Local lExcSE1
	Local aErro	:= {}
	Local nI		:= 0
	Local nX		:= 0
	Local bOrdem 	:= {|x,y| x>y}
	Local nRecSE1	:= 0
	Local aRetPto	:= {}
	LOCAL aRegSD2
	LOCAL aRegSE1
	LOCAL aRegSE2
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Confirma a exclusao dos titulos marcados...                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  Aviso(STR0002,STR0003,{STR0004,STR0005}) == 2 //"Confirmacao de exclusao"###"Deseja realmente excluir todos os titulos marcados?"###"Sim"###"Nao"
		Return(.F.)
	Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ordena o conteudo do array de forma decrescente                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aSort(aRecSE1,,,bOrdem)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa os regsitros marcados...                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nI:=1 To Len(aRecSE1)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa variaveis                                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lErro     := .F.
		lFirstSE1 := .T.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona registro marcado...                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SE1->(dbGoto(aRecSE1[nI]))

		If  SE1->( Eof() )
			Loop
		Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica situacao do titulo                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		aRet := PLSA090AE1(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_CLIENTE,SE1->E1_LOJA)

    // Titulo movimentado com motivo diferente de "CAN"(cancelamento)
    // se estiver baixado para desconto na producao medica e ja descontou, nao pode excluir o titulo
		If  aRet[2] .and. !aRet[3] .and. (!aRet[6] .or. (aRet[6] .and. aRet[7]))
			If  lFirstSE1
				aadd(aErro,{STR0006,STR0007,SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA + SE1->E1_TIPO,STR0008}) //"SE1-Contas a Receber"###"1 Prefixo+Numero+Parcela+Tipo"###"Titulo nao pode ser excluido porque ja foi movimentado"
			Else
				aadd(aErro,{"","","",STR0008}) //"Titulo nao pode ser excluido porque ja foi movimentado"
			Endif
			lErro     := .T.
			lFirstSE1 := .F.
		Endif
		If  SE1->E1_SITUACA <> '0'  // Titulo nao esta em carteira
			If  lFirstSE1
				aadd(aErro,{STR0006,STR0007,SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA + SE1->E1_TIPO,STR0009}) //"SE1-Contas a Receber"###"1 Prefixo+Numero+Parcela+Tipo"###"Titulo nao pode ser excluido porque nao esta em carteira"
			Else
				aadd(aErro,{"","","",STR0009}) //"Titulo nao pode ser excluido porque nao esta em carteira"
			Endif
			lErro     := .T.
			lFirstSE1 := .F.
		Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se o titulo esta em TELECOBRANCA                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		SK1->(DbSelectarea("SK1"))
		SK1->(DbSetorder(1))            	// K1_FILIAL+K1_PREFIXO+K1_NUM+K1_PARCELA+K1_TIPO
		If SK1->( DbSeek( xFilial("SK1")+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO) )
			If SK1->K1_OPERAD != "XXXXXX"
				MsgInfo(STR0030,STR0031)//"Este título não pode ser excluido pois se encontra em cobrança" , "Atencao"

				lErro     := .T.
				lFirstSE1 := .F.
				Return(.F.)
			EndIf
		Endif

		If ExistBlock("PL629E1V")
			nRecSE1 := SE1->(RecNo())

			aRetPto := ExecBlock("PL629E1V",.F.,.F.,{SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,SE1->E1_CLIENTE,SE1->E1_LOJA,lErro,aErro,aRecSE1})

			lErro := aRetPto[1]
			aErro := aRetPto[2]

			SE1->(dbGoTo(nRecSE1))
		EndIf
		If  lErro
			Loop
		Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ ! aRet[5] - nao controla numeracao                                  ³
	//³   aRet[4] - eh o ultimo titulo da numeracao                         ³
	//³ -> se ocorrer uma das 2 situacoes acima, pode excluir o titulo      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cPaisLoc == "BRA" .And. !aRet[1] .and. (!aRet[5] .or. aRet[4])
			lExcSE1 := .T.
		Else
			lExcSE1 := .F.
		Endif
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Chama funcao generica para excluir o titulo...                      ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		BBT->( dbSetorder(07) )
		If BBT->( dbSeek(xFilial("BBT")+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA+SE1->E1_TIPO) )
			If  ! lExcSE1
	   		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se o arquivo de historico da composicao de cobranca existir, sera gravado historico...|
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If PLSALIASEX("BMN")
					PL627HSBM1(SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO)
				Endif
			Endif

			PLSA629SE1(SE1->E1_PLNUCOB,;
						Iif(BBT->BBT_INTERC=='1',.T.,.F.),;
						SE1->E1_PREFIXO,;
						SE1->E1_NUM,;
						SE1->E1_PARCELA,;
						SE1->E1_TIPO,;
						BBT->BBT_NIVEL,;
						BBT->BBT_TIPINT,;
						lExcSE1,;
						(aRet[2].or.aRet[6]),;
						Iif(Len(aRet) > 9,aRet[10],.F.))

        //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
        //³ Chama ponto de entrada antes da possivel exclusao do SE1                   ³
        //³ o titulo podera nao ser excluido em funcao da numeracao sequencial         ³
        //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  ExistBlock("PL629E1D")
				nRecSE1 := SE1->(RecNo())

				ExecBlock("PL629E1D",.F.,.F.)

				SE1->(dbGoTo(nRecSE1))
			Endif
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Funcao antes da possivel exclusao do SE1. O titulo podera nao ser excluido                  ³
		//³ em funcao da numeracao sequencial. Checa se o arquivo BMO e indice existem na base de dados ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  PLSALIASEX("BMO") .And. SIX->(msSeek("BMO1")) .And. PLSALIASEX("BMK") .And. SIX->(msSeek("BMK1"))
				PL627E1D()
			Endif
		
			If Len(aRet) > 9 .And. aRet[10]
				PL627BXCAN(.F.)
			ElseIf !lExcSE1
        	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se baixou o titulo para descontar da producao e esta ainda na foi   ³
			//³ paga, posso excluir a baixa e o lancamento de debito para o medico..³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If (aRet[6] .and. !aRet[7]) .And. cPaisLOC == "BRA"
					P629ExcE1((aRet[2].OR.aRet[6]), lExcSE1)
				Endif

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Se o titulo nao puder ser excluido, faz a baixa por cancelamento... ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If cPaisLoc == "BRA"
					PL627BXCAN(lContabiliza)
				Endif
			Endif
			lFirst := .F.
		ElseIf AllTrim(SE1->E1_ORIGEM) == 'PLSMPAG'
    	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Tratamento da exclusao dos titulos de contestacao 					³
		//|																		³
		//| Primeiro posiciono o BRJ, pois nessa tabela eu tenho as duas chaves ³
		//| necessarias (do titulo a pagar e do titulo a receber).				³									³
		//|																		³
		//| Chave SE1 -> BRJ_PREFIX+BRJ_NUMTIT+BRJ_PARCEL+BRJ_TIPTIT			³
		//| Chave SE2 -> BRJ_PRESE2+BRJ_NUMSE2+BRJ_PARSE2+BRJ_TIPSE2 			³
		//|																		³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

			BRJ->(dbSetOrder(5))
			If BRJ->(MsSeek(xFilial("BRJ") + SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)))

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Com o BRJ ja posicionado, vou procurar no BGQ o credito gerado.							 |
			//³	Foi preciso posicionar antes no BRJ, pois essa tabela possui a chave dos dois titulos    |
			//³	o de cobranca (SE1) e o de pagamento (SE2).                                              |
			//³	No credito que eh gerado pelo lote de pagamento com titulo de contestacao a chave        |
			//³	gravada eh a do SE2 (titulo a pagar). Por isso uso a chave:                              |
			//³	BRJ_PRESE2+BRJ_NUMSE2+BRJ_PARSE2+BRJ_TIPSE2                                              |
			//³	Esse BGQ sempre deve ser excluido, sendo o titulo do SE1 baixado ou excluido.            |
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				BGQ->(dbSetOrder(7))
				If BGQ->(MsSeek(xFilial("BGQ")+BRJ->(BRJ_PRESE2+BRJ_NUMSE2+BRJ_PARSE2+BRJ_TIPSE2)))
					BGQ->(RecLock("BGQ",.F.))
					BGQ->(dbDelete())
					BGQ->(MsUnlock())
				EndIF

				If !aRet[1] .and. !aRet[2] .and. (! aRet[5] .or. aRet[4])
					P629ExcE1(.T.)
				Else
					SE1->(RecLock("SE1",.F.))
					SE1->E1_HIST := STR0032//"Baixa por canc. - Título de contestação"
					SE1->(MsUnLock())
					PL627BXCAN(.F.)//baixa por cancelamento
				Endif
			Else
				aadd(aErro,{STR0006,STR0007,SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA + SE1->E1_TIPO,"Inconsistencia - BRJ nÃo encontrado"}) //"SE1-Contas a Receber"###"1 Prefixo+Numero+Parcela+Tipo"###"Inconsistencia - BBT (Complemento do Contas a Receber) nao encontrado"
			EndIf

		Else
			If  lFirstSE1
				aadd(aErro,{STR0006,STR0007,SE1->E1_PREFIXO + SE1->E1_NUM + SE1->E1_PARCELA + SE1->E1_TIPO,STR0010}) //"SE1-Contas a Receber"###"1 Prefixo+Numero+Parcela+Tipo"###"Inconsistencia - BBT (Complemento do Contas a Receber) nao encontrado"
			Else
				aadd(aErro,{"","","",STR0010}) //"Inconsistencia - BBT (Complemento do Contas a Receber) nao encontrado"
			Endif
			lErro     := .T.
			lFirstSE1 := .F.
		Endif

	Next nI
	If  Len(aErro) > 0
		PLSCRIGEN(aErro,{ {STR0011,"@C",60} , {STR0012,"@C",100 } , {STR0013,"@C",60 } , {STR0014,"@C",40 } } , STR0015) //"Tabela"###"Chave (composicao)"###"Chave (conteudo)"###"Mensagem"###"Ocorrencias na exclusao dos titulos selecionados"
	Endif
	aRecSE1:={}

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSA629SE1 ³ Autor ³Geraldo Felix Junior  ³ Data ³ 30.04.04 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Deleta titulos/comissoes pagas para o lote de   cobranca  ou³±±±
±±³          ³ tambem podera deletar um titulo de um lote de cobranca      ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA629SE1(cNumCob,lInterC,cBBT_PREFIX,cBBT_NUMTIT,cBBT_PARCEL,cBBT_TIPTIT,cBBTNIV,cTIPINT,lExcSE1,lExcMov,lCanBaix)
LOCAL cFor 		:= "BBT_NUMCOB = '"+cNumCob+"'"
LOCAL cFiltro 	:= ""
LOCAL cArea 	:= Alias()
LOCAL cDoctoSrk := GetMv("MV_PLSVSRK", .F., "PLSCOM")	// Numero do Documento comissao PLS
LOCAL cAAMMSrk	:= ""
LOCAL cSqlCom	:= ""
LOCAL cOrig		:= ""
LOCAL cCpoBTV	:= ""
LOCAL nBASE 	:= 0
LOCAL n			:= 0
LOCAL nCOMI 	:= 0,ncnt
LOCAL nVALOR 	:= 0
LOCAL nPos		:= 0
LOCAL nForReg	:= 0
LOCAL aSE1TOBTV := {{"SE1_BASCOM1","BTV_BASCO1"},;
					{"SE1_BASCOM2","BTV_BASCO2"},;
					{"SE1_BASCOM3","BTV_BASCO3"},;
					{"SE1_BASCOM4","BTV_BASCO4"},;
					{"SE1_BASCOM5","BTV_BASCO5"},;
					{"SE1_VALCOM1","BTV_VALCO1"},;
					{"SE1_VALCOM2","BTV_VALCO2"},;
					{"SE1_VALCOM3","BTV_VALCO3"},;
					{"SE1_VALCOM4","BTV_VALCO4"},;
					{"SE1_VALCOM5","BTV_VALCO5"}}
DEFAULT lCanBaix	:= .F.

Begin  Transaction
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza informacoes do lote de cobranca...                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cBBT_PREFIX # Nil .And. !lInterC
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Diminuo as cobrancas a serem excluidas do resumo da cobranca        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSqlCom := "SELECT BMZ_BASE, BMZ_COMIS FROM "+BMZ->(RetSQLName("BMZ")) + " BMZ WHERE "
	cSqlCom += "BMZ_FILIAL = '" + xFilial("BMZ") + "' AND "
	cSqlCom += "BMZ_PRESE1 = '" + cBBT_PREFIX + "' AND "
	cSqlCom += "BMZ_NUMSE1 = '" + cBBT_NUMTIT + "' AND "
	cSqlCom += "BMZ_PARSE1 = '" + cBBT_PARCEL + "' AND "
	cSqlCom += "BMZ_TIPSE1 = '" + cBBT_TIPTIT + "' AND "
	cSqlCom += "BMZ_PLNUCO = '" +   cNumCob   + "' AND "
	cSqlCom += "BMZ_NIVCOB = '"+cBBTNIV+"' AND "
	cSqlCom += "BMZ.D_E_L_E_T_ = ' ' "

    cSqlCom := ChangeQuery(cSqlCom)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cSqlCom), "TRBC", .F., .T.)

	TRBC->( dbEval({|| nBASE += BMZ_BASE, nCOMI += BMZ_COMIS}) )

	TRBC->( dbCloseArea() )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Diminuo as cobrancas a serem excluidas do resumo da cobranca        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSqlCom := "SELECT BM1_VALOR VALOR , BM1_VALDES  VALDES, BM1_TIPO TIPO   FROM " + BM1->(RetSQLName("BM1")) + " BM1 "
	cSqlCom += "WHERE BM1_FILIAL = '"+xFilial("BM1")+"' "
	cSqlCom += "AND BM1_PREFIX = '" + cBBT_PREFIX + "' "
	cSqlCom += "AND BM1_NUMTIT = '" + cBBT_NUMTIT + "' "
	cSqlCom += "AND BM1_PARCEL = '" + cBBT_PARCEL + "' "
	cSqlCom += "AND BM1_TIPTIT = '" + cBBT_TIPTIT + "' "
	cSqlCom += "AND BM1_PLNUCO = '" +cNumCob      + "' "
	If !Empty(cBBTNIV)
		cSqlcom += "AND BM1_NIVCOB = '"+cBBTNIV+"' "
	Endif
	cSqlCom += "AND BM1.D_E_L_E_T_ = ' ' "

	cSqlCom := ChangeQuery(cSqlCom)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cSqlCom), "TRBC", .F., .T.)

	TCSETFIELD("TRBC","VALOR","N",nVlPrec,nVlDec)
	TRBC->( dbEval({|| Iif(TIPO =='1',nVALOR += VALOR,nVALOR -= VALOR )}) )

	TRBC->( dbCloseArea() )
	
	nVlrExt:=0
	nVlrCex:=0
	nVlrBse:=0
	
	// gerando um select para a soma dos valores e esses valores sera transferido para variaeis
	// e serão aplicadas nos updates seguintes
	
	cSql := "SELECT BDD_VLREXT VLREXT, BDD_BSECEX BSECEX, BDD_VLRCEX VLRCEX FROM " + RetSQLName("BDD") + " BDD "
	cSql += "WHERE BDD_FILIAL = '"+xFilial("BDD")+"' AND "
	cSql += "BDD_INTERC = '0' AND "
	cSql += "BDD_CODOPE = '"+Substr(cNumCob,1,4)+"' AND "
	cSql += "BDD_NUMERO = '"+Substr(cNumCob,5,8)+"' AND "
	cSql += "BDD_NIVEL = '"+cBBTNIV+"' AND "
	cSql += +" D_E_L_E_T_ = ' ' "

	cSql := ChangeQuery(cSql)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cSql), "TRBC", .F., .T.)

	TCSETFIELD("TRBC","VLREXT","N",nVlPrec,nVlDec)
	TCSETFIELD("TRBC","BSECEX","N",nVlPrec,nVlDec)
	TCSETFIELD("TRBC","VLRCEX","N",nVlPrec,nVlDec)
	TRBC->( dbEval({|| nVlrExt += VLREXT }) )
	TRBC->( dbEval({|| nVlrBse += BSECEX }) )
	TRBC->( dbEval({|| nVlrCex += VLRCEX }) )
	TRBC->( dbCloseArea() )
	
	nVlrTotEst:=nVlrExt+nVALOR
	nVlrTotBse:=nVlrBse+nBASE
	nVlrTotCex:=nVlrCex+nCOMI
	cSql := "UPDATE "+BDD->(RetSQLName("BDD"))+" SET "

	cSql += "BDD_GERADO = (BDD_GERADO -1), "
	cSql += "BDD_VALOR  = (BDD_VALOR - "+Alltrim(Str(nVALOR))+"), "
	
	cSql += "BDD_VLREXT = ("+Alltrim(Str(nVlrTotEst))+"), "
	cSQL += "BDD_BSECEX = ("+Alltrim(Str(nVlrTotBse))+"), "
	cSQL += "BDD_VLRCEX = ("+Alltrim(Str(nVlrTotCex))+") "
	
	cSql += "WHERE BDD_FILIAL = '"+xFilial("BDD")+"' AND "
	cSql += "BDD_INTERC = '0' AND "
	cSql += "BDD_CODOPE = '"+Substr(cNumCob,1,4)+"' AND "
	cSql += "BDD_NUMERO = '"+Substr(cNumCob,5,8)+"' AND "
	cSql += "BDD_NIVEL = '"+cBBTNIV+"' AND "
	cSql += +BDD->(RetSQLName("BDD"))+".D_E_L_E_T_ = ' ' "
	
	TCSQLExec(cSql)


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Marco as comissoes como cancelados... Nao alterado... testar!!      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSQL := "UPDATE "+BDF->(RetSQLName("BDF"))+" SET "
	cSQL += "BDF_TIPO = '2' 
	cSQL += "WHERE BDF_FILIAL = '"+xFilial("BDF")+"' AND "
	cSQL += "BDF_PREFIX = '" + cBBT_PREFIX + "' AND "
	cSQL += "BDF_NUMTIT = '" + cBBT_NUMTIT + "' AND "
	cSQL += "BDF_PARCEL = '" + cBBT_PARCEL + "' AND "
	cSQL += "BDF_TIPTIT = '" + cBBT_TIPTIT + "' AND "
	cSQL += "BDF_CODOPE = '"+Substr(cNumCob,1,4)+"' AND "
	cSQL += "BDF_NUMERO = '"+Substr(cNumCob,5,8)+"' AND "
	cSQL += "BDF_NIVEL  = '"+cBBTNIV       +"' AND "
	cSQL += "D_E_L_E_T_ = ' ' "
	cSQL += "AND EXISTS (SELECT BMZ.R_E_C_N_O_ "
		cSQL += "FROM " + BMZ->(RetSQLName("BMZ")) + " BMZ "
		cSQL += "WHERE BMZ_FILIAL = '"+xFilial("BMZ")+"' AND "
		cSQL += "BMZ_PREFIX = BDF_PREFIX AND " 
		cSQL += "BMZ_NUMTIT = BDF_NUMTIT AND " 
		cSQL += "BMZ_PARCEL = BDF_PARCEL AND " 
		cSQL += "BMZ_TIPTIT = BDF_TIPTIT AND "	 
		If AllTrim( TCGetDB() ) == "ORACLE"
			cSQL += "BMZ_PLNUCO = BDF_CODOPE || BDF_NUMERO AND "
		Else
			cSQL += "BMZ_PLNUCO = BDF_CODOPE + BDF_NUMERO AND "	
		Endif	
		cSQL += "BMZ.D_E_L_E_T_ = ' ') 
	
	TCSQLExec(cSQL)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Marco os titulos como cancelados                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  	cSQL := "UPDATE "+BDF->(RetSQLName("BDF"))+" SET "
	cSQL += "BDF_TIPO = '2' "
	cSQL += "WHERE BDF_FILIAL = '"+xFilial("BDF")+"' AND "
	cSQL += "BDF_PREFIX = '" + cBBT_PREFIX + "' AND "
	cSQL += "BDF_NUMTIT = '" + cBBT_NUMTIT + "' AND "
	cSQL += "BDF_PARCEL = '" + cBBT_PARCEL + "' AND "
	cSQL += "BDF_TIPTIT = '" + cBBT_TIPTIT + "' AND "
	cSQL += "BDF_CODOPE = '"+Substr(cNumCob,1,4)+"' AND "
	cSQL += "BDF_NUMERO = '"+Substr(cNumCob,5,8)+"' AND "
	cSql += "D_E_L_E_T_ = ' ' "

	TCSQLExec(cSQL)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o lote de cobranca...                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BDC->( dbSetorder(01) )
	If BDC->( dbSeek(xFilial("BDC")+cNumCob) )
		BDC->(RecLock("BDC", .F.))
			BDC->BDC_CONGER -= 1
			BDC->BDC_VALOR  -= SE1->E1_VALOR
		BDC->( msUnlock() )
	Endif
ElseIf cBBT_PREFIX # Nil .And. lInterC
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza a linha do detalhe do faturamento de intercambio eventual..³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BTO->( dbSetorder(02) )
	If BTO->( dbSeek(xFilial("BTO")+cNumCob+cBBT_PREFIX+cBBT_NUMTIT+cBBT_PARCEL+cBBT_TIPTIT) )
		While !BTO->(RecLock("BTO",.F.)) // Aguarda liberacao do registro...
		Enddo

		BTO->BTO_STATUS := '4'  // Cancelado

		BTO->( MsUnlock() )
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza o cabecalho do lote de intercambio eventual... diminui vlr.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BTF->( dbSetorder(01) )
	If BTF->( dbSeek(xFilial("BTF")+cNumCob) )
		While !BTF->(RecLock("BTF",.F.)) // Aguarda liberacao do registro...
		Enddo

			BTF->BTF_OPECAN += 1
			BTF->BTF_OPEGER -= 1
			BTF->BTF_VLRCOP -= BTO->BTO_VLRCOP
			BTF->BTF_VLRCP2 -= BTO->BTO_VLRCP2
			BTF->BTF_VLRTAX -= BTO->BTO_VLRTAX
			BTF->BTF_CUSTOT -= BTO->BTO_CUSTOT

		BTF->( MsUnlock() )
	Endif
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona BBT dos titulos selecionados...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFor := "SELECT * FROM " + RetSqlName("BBT")
cFor += " WHERE BBT_FILIAL = '" + xFilial("BBT") + "' AND "// AND BBT_NUMCOB = '"+cNumCob+"' AND "//DENNIS
		cFor += " BBT_NUMCOB = '"+cNumCob+"' AND "
If cBBT_PREFIX # Nil
	cFor += "BBT_PREFIX = '" + cBBT_PREFIX + "' AND "
	cFor += "BBT_NUMTIT = '" + cBBT_NUMTIT + "' AND "
	cFor += "BBT_PARCEL = '" + cBBT_PARCEL + "' AND "
	cFor += "BBT_TIPTIT = '" + cBBT_TIPTIT + "' AND "
Endif
cFor += "D_E_L_E_T_ = ' '"

cFor := ChangeQuery(cFor)
dbUseArea(.T., "TOPCONN", TCGenQry(,,cFor), "BBTQRY", .F., .T.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa analize dos titulos...                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While ! BBTQRY->( Eof() )
	If BBTQRY->BBT_RECPAG == "0"
		SE1->( DbSetOrder(1) )
		If SE1->(DbSeek(xFilial("SE1")+BBTQRY->(BBT_PREFIX+BBT_NUMTIT+BBT_PARCEL+BBT_TIPTIT)))

			If cBBT_PREFIX = Nil .And. VerPadrao(cPadrao) .and. SubStr(SE1->E1_LA,1,1)=="S"
				If nHdlPrv = 0
					nHdlPrv:=HeadProva(cLote,"FINA040",Substr(cUserName,1,6),@cArquivo)
				Endif
				nTotCTB+=PlsCtbSE1(nHdlPrv,cPadrao,"FINA040",cLote)
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava arquivo de historico de titulos excluidos pelo PLS            ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  PLSALIASEX("BTV")
				BTV->( RecLock("BTV", .T.) )
				For nCnt := 1 To SE1->( FCount() )
					cCampo := SE1->(Field(nCnt))
					cOrig  := cCampo

					If Len(Alltrim(cCampo)) == 10
						cCampo := Substr(cCampo,1,9)
					EndIf
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Alguns campo do btv nao puderam ter o mesmo nome do SE1, foi criado ³
					//| um array que servira como de/para para esses campos!                |
					//| Neste pondo o DE/PARA e consultado!									|
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					If (nPos := Ascan(aSE1TOBTV, {|x| Alltrim(x[1]) == Alltrim(cOrig)})) <> 0
						cCpoBTV := aSE1TOBTV[nPos][2]
					Else
						cCpoBTV := StrTran(cCampo,"E1","BTV")
					Endif

					If (nPosBTV := BTV->(FieldPos(cCpoBTV))) <> 0
						If  Alltrim(cCpoBTV) == 'BTV_OK'
						Elseif  Alltrim(cCpoBTV) == 'BTV_FILIAL'
							BTV->BTV_FILIAL := xFilial("BTV")
						Else
							BTV->( FieldPut(nPosBTV,SE1->(FieldGet(nCnt))) )
						Endif
					Endif
				Next
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Trata intercambio...                                                ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				BTV->BTV_INTERC := BBTQRY->BBT_INTERC
				BTV->BTV_TIPINT := BBTQRY->BBT_TIPINT
				BTV->( MsUnlock() )
			Endif
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Cancela baixa                                                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If  lExcSE1
				If cPaisLoc == "BRA" .And. !lCanBaix
				   P629ExcE1(lExcMov)
				EndIf

			EndIf
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Deleta registro de complemento do titulo... o famoso BBT.           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	BBT->( DbGoto(BBTQRY->R_E_C_N_O_) )
	BBT->(RecLock("BBT",.F.))
		BBT->(DbDelete())
	BBT->(MsUnLock())

	BBTQRY->(DbSkip())
EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha area de trabalho...                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BBTQRY->(DbCloseArea())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Desmarco faturamento das taxas de identificacao de usuario...       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL := "UPDATE "+BED->(RetSQLName("BED"))+" SET "
cSQL += "BED_FATUR = '0', BED_ANMSFT = ' ', BED_NUMCOB = ' ',  "
cSQL += "BED_PREFIX = ' ', BED_NUMTIT = ' ', BED_PARCEL = ' ', BED_TIPTIT = ' ' "
cSQL += "WHERE BED_FILIAL = '"+xFilial("BED")+"' AND "
cSQL += "BED_NUMCOB = '"+cNumCob+"' AND "
If cBBT_PREFIX # Nil
	cSQL += "BED_PREFIX = '" + cBBT_PREFIX + "' AND "
	cSQL += "BED_NUMTIT = '" + cBBT_NUMTIT + "' AND "
	cSQL += "BED_PARCEL = '" + cBBT_PARCEL + "' AND "
	cSQL += "BED_TIPTIT = '" + cBBT_TIPTIT + "' AND "
Else
	cSQL += "BED_INTERC "+Iif(lInterc, " = '1' "," <> '1' ")+" AND "
Endif
cSQL += "BED_FATUR  = '1' AND BED_COBRAR = '1' AND BED_VALOR > 0 AND D_E_L_E_T_ = ' '"
TCSqlExec(cSQL)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se for informado somente o lote de cobranca							³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cBBT_PREFIX # Nil
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desmarco a taxa de inscricao do usuario...                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For n := 1 To 3
		cSql := "SELECT BA1.R_E_C_N_O_ AS BA1REC "
		cSql += "FROM " + BA1->(RetSQLName("BA1")) + " BA1, " + BM1->(RetSQLName("BM1")) + " BM1 "
		cSql += "WHERE BA1_FILIAL = '" + xFilial("BA1") + "' "
		cSql += "AND BM1_FILIAL = '" + xFilial("BM1") + "' "
		cSql += "AND BM1_PREFIX = '" + cBBT_PREFIX + "' "
		cSql += "AND BM1_NUMTIT = '" + cBBT_NUMTIT + "' "
		cSql += "AND BM1_PARCEL = '" + cBBT_PARCEL + "' "
		cSql += "AND BM1_TIPTIT = '" + cBBT_TIPTIT + "' "
		cSql += "AND BM1_PLNUCO = '"+cNumCob+"' "
		If n == 1
			cSql += "AND BM1_CODTIP = '103' "
		ElseIf n == 2
			cSql += "AND BM1_CODTIP = '101' "
		ElseIf n == 3
		    cSql += "AND BM1_CODTIP = '133' "
		EndIf
		cSql += "AND BA1_CODINT = BM1.BM1_CODINT "
		cSql += "AND BA1_CODEMP = BM1.BM1_CODEMP "
		cSql += "AND BA1_MATRIC = BM1.BM1_MATRIC "
		cSql += "AND BA1_TIPREG = BM1.BM1_TIPREG "
		cSql += "AND BA1_DIGITO = BM1.BM1_DIGITO "
		cSql += "AND (BA1_NUMCOB = '"+cNumCob+"'  OR BA1_COBINI = '"+cNumCob+"' )"
		cSql += "AND BA1.D_E_L_E_T_ = ' '"
		cSql += "AND BM1.D_E_L_E_T_ = ' ' "

	    cSql := ChangeQuery(cSql)
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cSql), "TRBBA1", .F., .T.)

		While !TRBBA1->( Eof() )
			BA1->( dbGoto(TRBBA1->BA1REC) )
			If !BA1->( Eof() )
				BA1->( Reclock("BA1", .F.) )
			 		If n == 1
						BA1->BA1_CBTXAD := '0'
						BA1->BA1_VLTXAD := 0
					Endif
			 		If n == 3
						BA1->BA1_TXADOP := ' '
						BA1->BA1_VLTXOP := 0
					Endif
					If BA1->BA1_COBINI == cNumCob
						BA1->BA1_JACOBR = '0'
						BA1->BA1_COBINI = ' '
						BA1->BA1_ANOMES = ' '
					Endif
				BA1->( MsUnlock() )
			Endif
			TRBBA1->( dbSkip() )
		Enddo
		TRBBA1->( dbCloseArea() )
	Next
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desmarco as movimentacoes de debito / credito...                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aRegs := {}
	BSQ->( dbSetorder(03) )//BSQ_FILIAL + BSQ_PREFIX + BSQ_NUMTIT + BSQ_PARCEL + BSQ_TIPTIT + BSQ_SEQ

	If BSQ->( dbSeek( xFilial("BSQ")+cBBT_PREFIX + cBBT_NUMTIT + cBBT_PARCEL + cBBT_TIPTIT) )
		While !BSQ->( Eof() ) .And. BSQ->(BSQ_FILIAL+BSQ_PREFIX+BSQ_NUMTIT+BSQ_PARCEL+BSQ_TIPTIT) == xFilial("BSQ")+cBBT_PREFIX + cBBT_NUMTIT + cBBT_PARCEL + cBBT_TIPTIT

			Aadd( aRegs, BSQ->(Recno()) )
			BSQ->( dbSkip() )
		Enddo
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ For de registros bsq												³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nCnt := 1 To Len(aRegs)
		BSQ->( dbGoto(aRegs[nCnt]) )

		If !BSQ->( Eof() )
			BSQ->( RecLock("BSQ", .F.) )
				BSQ->BSQ_NUMCOB := ''
				BSQ->BSQ_PREFIX := ''
				BSQ->BSQ_NUMTIT := ''
				BSQ->BSQ_PARCEL := ''
				BSQ->BSQ_TIPTIT := ''
			BSQ->( MsUnlock() )
		Endif
	Next

	If PLSALIASEXI("B44")
		aRegs := {}
		B44->( dbSetorder(3) )
		If B44->( dbSeek(xFilial("B44")+cBBT_PREFIX + cBBT_NUMTIT + cBBT_PARCEL + cBBT_TIPTIT) )
				While !B44->( Eof() ) .and. B44->(B44_FILIAL+B44_PREFIX+B44_NUM+B44_PARCEL+B44_TIPO) ==;
											 xFilial("B44")+cBBT_PREFIX + cBBT_NUMTIT + cBBT_PARCEL + cBBT_TIPTIT

						Aadd( aRegs, B44->(Recno()) )
						B44->( dbSkip() )
				Enddo
		Endif

		For nCnt := 1 To Len(aRegs)
			B44->( dbGoto(aRegs[nCnt]) )

				If !B44->( Eof() )
					B44->( RecLock("B44", .F.) )
					B44->B44_PREFIX := ''
					B44->B44_NUM := ''
					B44->B44_PARCEL := ''
					B44->B44_TIPO := ''
					B44->( MsUnlock() )
				Endif
		Next
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desmarco as movimentacoes de co-participacao e custo operacional... ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aRegs := {}
	BDH->(DbSetOrder(8))
	If BDH->(DbSeek(xFilial("BDH")+cBBT_PREFIX + cBBT_NUMTIT + cBBT_PARCEL + cBBT_TIPTIT))
		While ! BDH->( Eof() ) .And. (cBBT_PREFIX + cBBT_NUMTIT + cBBT_PARCEL + cBBT_TIPTIT) == 	BDH->BDH_PREFIX+;
																			           				BDH->BDH_NUMTIT+;
           																							BDH->BDH_PARCEL+;
          																							BDH->BDH_TIPTIT

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Desmarco as movimentacoes de co-participacao e custo operacional... ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	    	aadd(aRegs,BDH->(Recno()))

    	    BDH->(DbSkip())
        Enddo
    Endif

    For nForReg := 1 To Len(aRegs)
        BDH->(DbGoTo(aRegs[nForReg]))
        If ! FindFunction("PLSNOTXBDH") //nova funcao que alem de atualizar o bdh atualiza as notas e eventos. plsmctmd.prw
		   BDH->(RecLock("BDH",.F.))
		   BDH->BDH_STATUS := "1"
		   BDH->BDH_OPEFAT := ""
           BDH->BDH_NUMFAT := ""
           BDH->BDH_NUMSE1 := ""
           BDH->(MsUnLock())
        Else
			PLSNOTXBDH("1","","",{"","","",""},.F.)
        Endif

	Next
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Deleta o BM1 relacionado ao titulo...                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSql := "UPDATE "+RetSQLName("BM1")+" SET D_E_L_E_T_ = '*' "
	cSql += "WHERE BM1_FILIAL = '" + xFilial("BM1") + "'"
	cSql += "AND BM1_PREFIX = '" + cBBT_PREFIX + "' "
	cSql += "AND BM1_NUMTIT = '" + cBBT_NUMTIT + "' "
	cSql += "AND BM1_PARCEL = '" + cBBT_PARCEL + "' "
	cSql += "AND BM1_TIPTIT = '" + cBBT_TIPTIT + "' "
	cSql += "AND BM1_PLNUCO = '" + cNumCob + "' "
	If !Empty(cNumCob)
		cSql += "AND BM1_PLNUCO = '" + cNumCob + "' "//DENNIS
	EndIf
	cSql += "AND D_E_L_E_T_ = ' '"

	TCSqlExec(cSql)

Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desmarco a cobranca de taxa de adesao do usuario...                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSql := "SELECT BA1.R_E_C_N_O_ AS BA1REC "
	cSql += "WHERE BA1_FILIAL = '" + xFilial("BA1") + "' "
	cSql += "AND BA1_NUMCOB = '"+cNumCob+"' "
	cSql += "AND D_E_L_E_T_ = ' '"

	cSql := ChangeQuery(cSql)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cSql), "TRBBA1", .F., .T.)

	While !TRBBA1->( Eof() )
		BA1->( dbGoto(TRBBA1->BA1REC) )
		If !BA1->( Eof() )
			BA1->( Reclock("BA1", .F.) )
				BA1->BA1_CBTXAD := '0'
				BA1->BA1_VLTXAD := 0
				If BA1->BA1_COBINI == cNumCob
					BA1->BA1_JACOBR = '0'
					BA1->BA1_COBINI = ' '
				Endif
			BA1->( MsUnlock() )
		Endif
		TRBBA1->( dbSkip() )
	Enddo
	TRBBA1->( dbCloseArea() )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desmarco as movimentacoes de debito / credito...                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSql := "UPDATE "+RetSQLName("BSQ")+" SET BSQ_NUMCOB = ' ', BSQ_PREFIX = ' ', BSQ_NUMTIT = ' ', BSQ_PARCEL = ' ', BSQ_TIPTIT = ' ' "
	cSql += "WHERE BSQ_FILIAL = '" + xFilial("BSQ") + "' "
	cSql += "AND BSQ_NUMCOB = '"+cNumCob+"' "
	cSql += "AND D_E_L_E_T_ = ' '"
	TCSqlExec(cSql)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Desmarco os BDH														³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSql := "SELECT BDH.R_E_C_N_O_ AS BDHREC FROM " + BDH->(RetSQLName("BDH")) + " BDH, " + BM1->(RetSQLName("BM1")) + " BM1 "
	cSql += "WHERE BDH_FILIAL = '" + xFilial("BDH") + "' "
	cSql += "AND BM1_FILIAL = '" + xFilial("BM1") + "' "
	cSql += "AND BM1_PLNUCO = '" + cNumCob + "' "
	cSql += "AND BDH_CODINT = BM1_CODINT "
	cSql += "AND BDH_CODEMP = BM1_CODEMP "
	cSql += "AND BDH_MATRIC = BM1_MATRIC "
	cSql += "AND BDH_TIPREG = BM1_TIPREG "
	cSql += "AND BDH_NUMFAT = '" + cNumCob + "' "
	cSql += "AND BDH.D_E_L_E_T_ = ' ' "
	cSql += "AND BM1.D_E_L_E_T_ = ' ' "

	cSql := ChangeQuery(cSql)
	dbUseArea(.T., "TOPCONN", TCGenQry(,,cSql), "TRBBDH", .F., .T.)

	While !TRBBDH->( Eof() )
		BDH->( dbGoto(TRBBDH->BDHREC) )
		If !BDH->( Eof() )
			BDH->( RecLock('BDH',.F.) )
		    	If ! FindFunction("PLSNOTXBDH") //nova funcao que alem de atualizar o bdh atualiza as notas e eventos. plsmctmd.prw
					BDH->(RecLock("BDH",.F.))
		   			   	BDH->BDH_STATUS := "1"
		   				BDH->BDH_OPEFAT := ""
           				BDH->BDH_NUMFAT := ""
           				BDH->BDH_PREFIX := ""
           				BDH->BDH_NUMTIT := ""
           				BDH->BDH_PARCEL := ""
           				BDH->BDH_TIPTIT := ""
    		       BDH->(MsUnLock())
		        Else
        		   PLSNOTXBDH("1","","",{"","","",""},.F.)
		        Endif
			BDH->( MsUnlock() )
		Endif

		TRBBDH->( dbSkip() )
	EndDo
	TRBBDH->( dbClosearea() )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Deleta o BQG relacionado ao LOTE...                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    If BGQ->(FieldPos("BGQ_NUMCOB")) > 0
		cSql := "UPDATE "+RetSQLName("BGQ")+" SET D_E_L_E_T_ = '*' "
		cSql += "WHERE BGQ_FILIAL = '" + xFilial("BGQ") + "'"
		cSql += "AND BGQ_NUMCOB = '" + cNumCob + "' "
		cSql += "AND BGQ_INTERC "+Iif(lInterc, " = '1' "," <> '1' ")+" "
		cSql += "AND D_E_L_E_T_ = ' '"
		TcSqlExec(cSql)
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Deleta o BM1 relacionado ao Lote...                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cSql := "UPDATE "+RetSQLName("BM1")+" SET D_E_L_E_T_ = '*' "
	cSql += "WHERE BM1_FILIAL = '" + xFilial("BM1") + "'"
	cSql += "AND BM1_PLNUCO = '" + cNumCob + "' "
	cSql += "AND BM1_INTERC "+Iif(lInterc, " = '1' "," <> '1' ")+" "
	cSql += "AND D_E_L_E_T_ = ' '"
	TcSqlExec(cSql)

EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pessoa Juridica														³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TcSqlExec("UPDATE "+RetSQLName("BQC")+" SET BQC_NUMCOB = ' ', BQC_ULTCOB = ' ' " +;
			"WHERE BQC_FILIAL = '" + xFilial("BQC") + "' AND " +;
			      "BQC_NUMCOB = '"+cNumCob+"' AND D_E_L_E_T_ = ' '")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Pessoa Fisica														³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TcSqlExec("UPDATE "+RetSQLName("BA3")+" SET BA3_NUMCOB = ' ', BA3_ULTCOB = ' ' " +;
			"WHERE BA3_FILIAL = '" + xFilial("BA3") + "' AND " +;
			      "BA3_NUMCOB = '"+cNumCob+"' AND D_E_L_E_T_ = ' '")

If ! Empty(cArea)
	DbSelectArea(cArea)
Endif

End Transaction
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Refresh nas tabelas													³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
TCREFRESH(RetSqlName("BDD"))
TCREFRESH(RetSqlName("BDF"))
TCREFRESH(RetSqlName("BED"))
TCREFRESH(RetSqlName("BA1"))
TCREFRESH(RetSqlName("BSQ"))
TCREFRESH(RetSqlName("BDH"))
TCREFRESH(RetSqlName("BGQ"))
TCREFRESH(RetSqlName("BM1"))
TCREFRESH(RetSqlName("BQC"))
TCREFRESH(RetSqlName("BAE"))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da rotina														³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ P629ExcE1  ³ Autor ³ Angelo Sperandio     ³ Data ³ 03.03.05 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Exclui SE1-Contas a Receber                                 ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function P629ExcE1(lExcMov, lExcSE1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variavel de integracao com o erp									   	 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL aRegSd2   := {}
LOCAL aRegSe1   := {}
LOCAL aRegSe2   := {}
LOCAL cOrigem   := ""
PRIVATE lIntegracao := IF(GetMV("MV_EASY")=="S",.T.,.F.) // utilizado na FA040DELET()
PRIVATE lF040Auto   := .T.
PRIVATE nIndexSE1 := ""
PRIVATE cIndexSE1 := ""
PRIVATE cLote,lAltera:=.f.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variavel de integracao com o erp									   	 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFAULT lExcSE1		:= .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se deve excluir movimentacao em funcao de baixa para       ³
//³ desconto na producao medica                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If  lExcMov
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Cancela baixa no SE1                                                ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    SE1->(RecLock("SE1",.F.))
    SE1->E1_SALDO   := SE1->E1_VALOR
    SE1->E1_BAIXA   := ctod("  /  /  ")
    SE1->E1_MOVIMEN := ctod("  /  /  ")
    SE1->E1_VALLIQ  := 0
    SE1->E1_STATUS  := "A"
    SE1->(msUnLock())
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Exclui baixa no SE5                                                 ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    SE5->(dbSetOrder(7))
    If  SE5->(dbSeek(xFilial("SE5")+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CLIENTE+E1_LOJA)))
        While ! SE5->(eof()) .and. SE5->(E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA) == ;
                                    xFilial("SE1")+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CLIENTE+E1_LOJA)
           //Função PLS de Exclusão do SE5, através da reestruturação SE5 - Model FINM030
           If SE5->(FieldPos("E5_TABORI")) > 0
           	P629ExcE5()
           EndIf
           /*
           SE5->(RecLock("SE5",.F.))
           SE5->(dbDelete())
           SE5->(msUnLock())
           */
           SE5->(dbSkip())
        EndDo
    Endif

    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
    //³ Exclui baixa no SE5                                                 ³
    //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    BGQ->(dbSetOrder(7))
    If  BGQ->(dbSeek(xFilial("BGQ")+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO)))
        BGQ->(RecLock("BGQ",.F.))
        BGQ->(dbDelete())
        BGQ->(msUnLock())
        BGQ->(dbSkip())
    Endif
Endif

If lExcSE1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se for o ultimo titulo, decrementa no SX5. - Geraldo                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If  SX5->( dbSeek(xFilial("SX5")+"BK"+SE1->E1_PREFIXO) )
		If  StrZero(Val(SX5->X5_DESCRI)-1,Len(SE1->E1_NUM)) == SE1->E1_NUM
		    _nH := PLSAbreSem("PL627X5.SMF")
				SX5->( RecLock("SX5", .F.) )
					SX5->X5_DESCRI := Tira1(Alltrim(SX5->X5_DESCRI)) // StrZero(Val(SX5->X5_DESCRI)-1, 6)
					SX5->X5_DESCSPA:= SX5->X5_DESCRI
					SX5->X5_DESCENG:= SX5->X5_DESCRI
				SX5->( MsUnlock() )
		    PLSFechaSem(_nH,"PL627X5.SMF")
		Endif
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chama funcao generica para gerar e excluir movimentacoes...         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nRecSE1 := SE1->(Recno())
	SE1->( dbClearFilter() )

	SE1->( dbSetorder(01) )
	SE1->( dbGoto(nRecSE1) )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Exclui o titulo no financeiro										³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       SF2->(DbSetOrder(1))
       If SF2->(DbSeek(xFilial("SF2")+SE1->(E1_NUM+E1_PREFIXO+E1_CLIENTE+E1_LOJA)))
	       	If SE1->E1_TIPO='NCC'
		       	 Fa040Delet("SE1",nRecSE1,K_Excluir)
	       	Endif
	       	If FunName() $ "PLSA094A,PLSA094B,PLSA094C,PLSA094D"
				cOrigem:="PLSA090"
			Else
				cOrigem:="PLSA510"
			EndIf
	       	If MaCanDelF2("SF2",SF2->(RecNo()),@aRegSD2,@aRegSE1,@aRegSE2,SE1->E1_ORIGEM)

		  //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   		  //³ Estorna o documento de saida                                   ³
		  //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    	      aRegSE2:=DelSE2()
    	      lAnulaSF3 := GetNewPar("MV_PLSCSF3","1") == "1"
			  SF2->(MaDelNFS(aRegSD2,aRegSE1,aRegSE2,.F.,.F.,.F.,.F.))
	   		Endif
		Else
		   Fa040Delet("SE1",nRecSE1,K_Excluir)
		Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ filtra tabela...                                                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectarea("SE1")
	dbSetorder(01)

	SE1->( dbGoto(nRecSE1) )
Endif

Return()


Function PLSA629Vis()
LOCAL cOldCad := cCadastro

cCadastro := STR0016  //"Visualizacao do Titulo a Receber"

FA280Visua("SE1",SE1->(Recno()),K_Visualizar)

cCadastro := cOldCad

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSA629   ºAutor  ³Microsiga           º Data ³  05/23/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP         	                                              º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSA629COM()

PLSCOMPFIN(SE1->E1_PREFIXO, SE1->E1_NUM, SE1->E1_PARCELA, SE1->E1_TIPO, SE1->E1_PLNUCOB, .F., .F.)

Return()



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSA629BOLºAutor  ³Geraldo Felix Jr.   º Data ³  11/01/04   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Impressao do boleto.                                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLSA629BOL(SE1Rec)
PRIVATE aRet		 :={}

DEFAULT SE1Rec := SE1->( Recno() )

If SE1->E1_SITUACA == '0'
	MsgInfo(STR0017) //"Nao sera possivel imprimir o boleto... Titulo em carteira!"
	Return(.F.)
Endif

If MsgYesNo(STR0018) //"Deseja imprimir o boleto ?"

	If ParamBox({ {2,STR0019     ,STR0020,{STR0020,STR0021,STR0022},50,,.T.} ,;				// Tipo //"Detalha Cob."###"Por Usuario"###"Por Usuario"###"Tipo de Cobranca"###"Faixa Etaria"
				  {2,STR0023,STR0005        ,{STR0005,STR0004}                                    ,30,,.T.}},; //"Cobra segunda via"###"Nao"###"Nao"###"Sim"
		  		  STR0024,@aRet ) //"Emissao do boleto"

		If Existblock("PLSBOL")

			U_PLSBOL(SE1->E1_CLIENTE, SE1->E1_LOJA, SE1->E1_CLIENTE, SE1->E1_LOJA,;
			SE1->E1_CODINT , SE1->E1_CODINT , SE1->E1_CODEMP , SE1->E1_CODEMP ,;
			Space(Len(BA3->BA3_CONEMP)), Replicate("Z", Len(BA3->BA3_CONEMP))  ,;
			Space(Len(BA3->BA3_SUBCON)), Replicate("Z", Len(BA3->BA3_SUBCON))  ,;
			SE1->E1_MATRIC  , SE1->E1_MATRIC , SE1->E1_MESBASE, SE1->E1_ANOBASE,;
			SE1->E1_MESBASE , SE1->E1_ANOBASE, Iif(Alltrim(aRet[1])==STR0020,1,Iif(Alltrim(aRet[1])==STR0021,2,3)),; //"Por Usuario"###"Tipo de Cobranca"
			Iif(Alltrim(aRet[2]) == STR0005,1,2)) //"Nao"
		Else
			PLSR580(SE1->E1_CLIENTE, SE1->E1_LOJA, SE1->E1_CLIENTE, SE1->E1_LOJA,;
			SE1->E1_CODINT , SE1->E1_CODINT , SE1->E1_CODEMP , SE1->E1_CODEMP ,;
			Space(Len(BA3->BA3_CONEMP)), Replicate("Z", Len(BA3->BA3_CONEMP))  ,;
			Space(Len(BA3->BA3_SUBCON)), Replicate("Z", Len(BA3->BA3_SUBCON))  ,;
			SE1->E1_MATRIC  , SE1->E1_MATRIC , SE1->E1_MESBASE, SE1->E1_ANOBASE ,;
			SE1->E1_MESBASE , SE1->E1_ANOBASE, Iif(Alltrim(aRet[1])==STR0020,1,Iif(Alltrim(aRet[1])==STR0021,2,3)),; //"Por Usuario"###"Tipo de Cobranca"
			Iif(Alltrim(aRet[2]) == STR0005,1,2)) //"Nao"
		Endif
	Endif
Endif

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Darcio R. Sporl       ³ Data ³05/01/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
Private aRotina := { 	{ STRPL01  ,'AxPesqui'		, 0 ,K_Pesquisar   , 0, .F.},; // Pesquisar
						{ STR0025  ,'PLSA629VIS'	, 0 ,K_Visualizar  , 0, Nil},; //"Visualizar"
						{ STR0026  ,'PLSA629COM'	, 0 ,K_Visualizar  , 0, Nil},; //"Composicao"
						{ STR0027  ,'PLSA629BOL'	, 0 ,K_Visualizar  , 0, Nil},; //"Boleto"
						{ STR0028  ,'PL629Mov'   	, 0 ,K_Excluir     , 0, Nil} } //"Excluir"
Return(aRotina)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A629Mark()ºAutor  ³Geraldo Felix Juniorº Data ³  10/30/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida o titulo selecionado...                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A629Mark()
Local lRet := .T.
Local nPos := 0

SE1->( RecLock("SE1", .F.) )
	If Empty(SE1->E1_OK)
		SE1->E1_OK := cMarcaE1

		// Atualiza matriz para desmarcar os registros caso seja necessario.
		If (nPos := Ascan(aRecSE1, SE1->( Recno() ))) == 0
			Aadd(aRecSE1, SE1->( Recno() ))
		Endif
	Else
		SE1->E1_OK := Space(Len(SE1->E1_OK))

		// Remove registro da matriz
		If (nPos := Ascan(aRecSE1, SE1->( Recno() ))) # 0
			Adel(aRecSE1, nPos)

			If Len(aRecSE1) > 1
				ASize(aRecSE1, (Len(aRecSE1)-1))
			Else
				aRecSE1 := {}
			Endif
		Endif
	Endif
SE1->( MsUnlock() )

Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A629Mark()ºAutor  ³Robson Nayland      º Data ³  04/10/2010 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Marca todos os titulos                                      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A629AllMk()
Local lRet 		:= .T.
Local nPos 		:= 0
Local aArea    	:= GetArea()

DbSelectarea("SE1")
DbGoTop()

While !Eof()
	SE1->( RecLock("SE1", .F.) )
	If !Empty(SE1->E1_OK)
		SE1->E1_OK := Space(Len(SE1->E1_OK))

		// Remove registro da matriz
		If (nPos := Ascan(aRecSE1, SE1->( Recno() ))) # 0
			Adel(aRecSE1, nPos)

			If Len(aRecSE1) > 1
				ASize(aRecSE1, (Len(aRecSE1)-1))
			Else
				aRecSE1 := {}
			Endif
		Endif

	Else
		SE1->E1_OK := cMarcaE1

		// Atualiza matriz para desmarcar os registros caso seja necessario.
		If (nPos := Ascan(aRecSE1, SE1->( Recno() ))) == 0
			Aadd(aRecSE1, SE1->( Recno() ))
		Endif

	Endif
	SE1->( MsUnlock() )
	Dbskip()
Enddo

RestArea(aArea)

Return(lRet)




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSA629   ºAutor  ³Microsiga           º Data ³  04/23/14   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static function DelSE2()

Local aRetorno:={}
Local cMunic      := PadR(SuperGetMv("MV_MUNIC"),Len(SE2->E2_FORNECE))
Local cLojaZero   := PadR("00",Len( SE2->E2_LOJA ) , "0" )
Local cForINSS 	  := PadR(SuperGetMV("MV_FORINSS"),Len(SE2->E2_FORNECE))

If  SE1->E1_ISS <> 0
	dbSelectArea("SE2")
	dbSetOrder(1)
	DbSeek(xFilial("SE2")+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA)
	While !Eof() .And. xFilial("SE2") == SE2->E2_FILIAL .And.;
		SE1->E1_PREFIXO == SE2->E2_PREFIXO .And.;
		SE1->E1_NUM == SE2->E2_NUM .And.;
		SE1->E1_PARCELA == SE2->E2_PARCELA

		If AllTrim(SE2->E2_NATUREZ) == Alltrim(&(SuperGetMv("MV_ISS"))) .And.;
			SE2->E2_FORNECE == cMunic .And. SE2->E2_LOJA == cLojaZero
			aadd(aRetorno,SE2->(RECNO()))
		EndIf

		dbSelectArea("SE2")
		dbSkip()

	EndDo
EndIf

If SE1->E1_INSS <> 0
	dbSelectArea("SE2")
	dbSetOrder(1)
	DbSeek(xFilial("SE2")+SE1->E1_PREFIXO+SE1->E1_NUM+SE1->E1_PARCELA)
	While !Eof() .And. xFilial("SE2") == SE2->E2_FILIAL .And.;
		SE1->E1_PREFIXO == SE2->E2_PREFIXO .And.;
		SE1->E1_NUM == SE2->E2_NUM .And.;
		SE1->E1_PARCELA == SE2->E2_PARCELA

		If AllTrim(SE2->E2_NATUREZ) == Alltrim(&(SuperGetMv("MV_INSS"))) .And.;
			SE2->E2_FORNECE == cForINSS .And. SE2->E2_LOJA == cLojaZero
			aadd(aRetorno,SE2->(RECNO()))
		EndIf

		dbSelectArea("SE2")
		dbSkip()

	EndDo
EndIf

Return(aRetorno)

/*/{Protheus.doc} ViewDef
Função PLS de Exclusão do SE5, Através da reestruturação do SE5 com Model FINM030
@author
@since 08/09/2014
@Version P120
/*/
Static Function P629ExcE5 ()
Local aAreaFKs := {}
Local oModelMov := FWLoadModel("FINM030")
Local cLog := ""
Local lRet := .T.
//Local nOpe :=

//Posiciona a FK5 para mandar a operação de alteração com base no registro posicionado da SE5
If AllTrim( SE5->E5_TABORI ) == "FK5"
	aAreaFKs := GetArea()
	dbSelectArea( "FK5" )
	FK5->( DbSetOrder( 1 ) )
	If MsSeek( xFilial("FK5") + SE5->E5_IDORIG )
		oModelMov := FWLoadModel("FINM030") //Recarrega o Model de movimentos para pegar o campo do relacionamento (SE5->E5_IDORIG)
		oModelMov:SetOperation( 4 ) //Alteração
		oModelMov:Activate()
		oModelMov:SetValue( "MASTER", "E5_GRV", .T. ) //Habilita gravação SE5
		//E5_OPERACAO 1 = Altera E5_SITUACA da SE5 para 'C' e gera estorno na FK5
		//E5_OPERACAO 2 = Grava E5 com E5_TIPODOC = 'ES' e gera estorno na FK5
		//E5_OPERACAO 3 = Deleta da SE5 e gera estorno na FK5
		oModelMov:SetValue( "MASTER", "E5_OPERACAO", 3 ) //E5_OPERACAO 3 = Deleta da SE5 e gera estorno na FK5

		If oModelMov:VldData()
	       	oModelMov:CommitData()
	       	oModelMov:DeActivate()
		Else
			lRet := .F.
		    cLog := cValToChar(oModelMov:GetErrorMessage()[4]) + ' - '
		    cLog += cValToChar(oModelMov:GetErrorMessage()[5]) + ' - '
		    cLog += cValToChar(oModelMov:GetErrorMessage()[6])

	       	If !lF100Auto
	       		Help( ,,"M030VALID",,cLog, 1, 0 )
       		Endif
		Endif
	Endif
	RestArea(aAreaFKs)
Endif
Return

/*
Ajusta SX1
30/03/2016
*/

Static Function AjustSX1(cPerg)
Local aRegs	:=	{}


aAdd(aRegs,{cPerg,"01","Emissão De"       ,"","","mv_ch1","D", 8,0,0,"G","","mv_par01",""       ,"","","","",""       ,"","","","",""         ,"","","","",""       ,"","","","","","","","",""   ,""})
aAdd(aRegs,{cPerg,"02","Emissão Ate"      ,"","","mv_ch2","D", 8,0,0,"G","","mv_par02",""       ,"","","","",""       ,"","","","",""         ,"","","","",""       ,"","","","","","","","",""   ,""})

PlsVldPerg( aRegs )
    
Return .T.
