#Include "FiveWin.ch"
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁFun┤┘o    Ё DFata17  Ё Autor Ё Marcos Cesar          Ё Data Ё 26/06/1999 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Rdmake p/ Manutencao do Cadastro de Metas do Vendedor.       Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё DFata17()                                                    Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ                                                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Especifico p/ Distribuidora Antarctica.                      Ё╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Atualizacoes sofridas desde a Construcao Inicial.                       Ё╠╠
╠╠цддддддддддддддбддддддддбддддддбдддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Programador  Ё Data   Ё BOPS Ё Motivo da Alteracao                      Ё╠╠
╠╠цддддддддддддддеддддддддеддддддедддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё              Ё        Ё      Ё                                          Ё╠╠
╠╠юддддддддддддддаддддддддаддддддадддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function Disa013()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variavel usada na Exclusao.                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cDelFunc := Nil

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define Array contendo as Rotinas a executar do programa      Ё
//Ё ----------- Elementos contidos por dimensao ------------     Ё
//Ё 1. Nome a aparecer no cabecalho                              Ё
//Ё 2. Nome da Rotina associada                                  Ё
//Ё 3. Usado pela rotina                                         Ё
//Ё 4. Tipo de Transa┤└o a ser efetuada                          Ё
//Ё    1 - Pesquisa e Posiciona em um Banco de Dados             Ё
//Ё    2 - Simplesmente Mostra os Campos                         Ё
//Ё    3 - Inclui registros no Bancos de Dados                   Ё
//Ё    4 - Altera o registro corrente                            Ё
//Ё    5 - Remove o registro corrente do Banco de Dados          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aRotina := {{ "Pesquisar" , "AxPesqui"  , 0, 1 },;
				{ "Visualizar", 'A013Vis'   , 0, 2 },;  //ExecBlock("DFATA171",.F.,.F.)
				{ "Incluir"   , 'A013Inclui', 0, 3 },;  //ExecBlock("DFATA172",.F.,.F.)
				{ "Alterar"   , 'A013Altera', 0, 4 },;  //ExecBlock("DFATA173",.F.,.F.)
				{ "Excluir"   , 'A013Exclui', 0, 5 },;  //ExecBlock("DFATA174",.F.,.F.)
				{ "Copiar p/" , 'A013Cop'   , 0, 3 } }  //ExecBlock("DFATA178",.F.,.F.)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Campos que nao devem aparecer na GetDados.                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aCampos := { "DAH_ANO   ", "DAH_VEND  ", "DAH_DESVEN" }

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Define o Cabecalho da tela de mBrowse.                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cCadastro := OemToAnsi("Manutencao do Cadastro de Metas do Vendedor")

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Endereca a funcao de BROWSE.                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("DAH")
dbSetOrder(1)
dbGoTop()

mBrowse(06,01,22,75,"DAH")

Return Nil
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁFun┤┘o    Ё DFATA171 Ё Autor Ё Marcos Cesar          Ё Data Ё 01/07/1999 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Visualizacao do Arquivo DAH (Metas do Vendedor).             Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё DFATA171()                                                   Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ                                                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Especifico p/ Distribuidora Antarctica.                      Ё╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Atualizacoes sofridas desde a Construcao Inicial.                       Ё╠╠
╠╠цддддддддддддддбддддддддбддддддбдддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Programador  Ё Data   Ё BOPS Ё  Motivo da Alteracao                     Ё╠╠
╠╠цддддддддддддддеддддддддеддддддедддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё              Ё        Ё      Ё                                          Ё╠╠
╠╠юддддддддддддддаддддддддаддддддадддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Function A013Vis(cAlias, nReg, nOpcx)

Local nA        := 0
Local nRecnoDAH := 0
aHeader         := {}
aCols           := {}
aC              := {}
aR              := {}
nUsado          := 0

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Salva o Ponteiro do Arquivo DAH (Metas do Vendedor).         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nRecnoDAH := Recno()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Pesquisa o Arquivo SA3 (Cadastro de Vendedores).             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("SA3")
dbSetOrder(1)
dbSeek(xFilial() + DAH->DAH_VEND)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis do Cabecalho da Modelo 2.                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cVendedor := DAH->DAH_VEND
cDescVend := SA3->A3_NREDUZ
cAno      := DAH->DAH_ANO

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Montando aHeader.                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("DAH")

While !Eof() .And. SX3->X3_ARQUIVO == "DAH"
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se o Campo deve aparecer na GetDados.               Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nElem := Ascan(aCampos, SX3->X3_CAMPO)

	If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL .And. Empty(nElem)
		nUsado := nUsado + 1

		Aadd(aHeader, {   AllTrim(X3Titulo()),;
								SX3->X3_CAMPO,;
								SX3->X3_PICTURE,;
								SX3->X3_TAMANHO,;
								SX3->X3_DECIMAL,;
								SX3->X3_VALID,;
								SX3->X3_USADO,;
								SX3->X3_TIPO,;
								SX3->X3_ARQUIVO,;
								SX3->X3_CONTEXT } )
	EndIf

	dbSelectArea("SX3")
	dbSkip()
End

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Montando aCols.                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("DAH")
dbSetOrder(1)
dbSeek(xFilial() + cVendedor + cAno)

While DAH->DAH_FILIAL == xFilial() .And. DAH->DAH_VEND == cVendedor .And.;
		DAH->DAH_ANO    == cAno     .And. !Eof()

	Aadd(aCols, Array(nUsado + 1))

	For nA := 1 To Len(aHeader)
		If aHeader[nA][2] == "DAH_DESC  "
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Pesquisa o Arquivo SB1 (Cadastro de Produtos).               Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			dbSelectArea("SB1")
			dbSetOrder(1)
			dbSeek(xFilial() + DAH->DAH_PROD)

			aCols[Len(aCols)][nA] := SB1->B1_DESC
		Else
			dbSelectArea("DAH")

			aCols[Len(aCols)][nA] := &(aHeader[nA][2])
		EndIf
	Next nA

	aCols[Len(aCols)][nUsado + 1] := .F.

	dbSelectArea("DAH")
	dbSkip()
End

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Titulo da Janela.                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cTitulo := "Metas do Vendedor"

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Array com descricao dos campos do Cabecalho da Modelo 2.     Ё
//Ё Estrutura :                                                  Ё
//Ё                                                              Ё
//Ё aC[n][1] : Nome da Variavel. Ex.: "cCliente"                 Ё
//Ё aC[n][2] : Array com coordenadas, em Pixel, do Get [x,y]     Ё
//Ё aC[n][3] : Titulo do Campo                                   Ё
//Ё aC[n][4] : Picture                                           Ё
//Ё aC[n][5] : Validacao                                         Ё
//Ё aC[n][6] : F3                                                Ё
//Ё aC[n][7] : Edita o campo (.T. / .F.)                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Aadd(aC, { "cVendedor", { 20,  10 }, "Vendedor"   , "@!"  ,,, .F. })
Aadd(aC, { "cDescVend", { 20, 100 }, "Nome Reduz.", "@!"  ,,, .F. })
Aadd(aC, { "cAno"     , { 20, 250 }, "Ano   "     , "9999",,, .F. })

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Array com Coordenadas da GetDados na Modelo2.                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aCGD := { 44, 5, 118, 315 }

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Chamada da Modelo2.                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
lRetMod2 := Modelo2(cTitulo,aC,aR,aCGD,nOpcx)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Retorna o Ponteiro do Arquivo DAH (Metas do Vendedor).       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("DAH")
dbSetOrder(1)
dbGoto(nRecnoDAH)

Return Nil
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁFun┤┘o    Ё DFATA172 Ё Autor Ё Marcos Cesar          Ё Data Ё 01/07/1999 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Inclusao do Arquivo DAH (Metas do Vendedor).                 Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё DFATA172()                                                   Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ                                                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Especifico p/ Distribuidora Antarctica.                      Ё╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Atualizacoes sofridas desde a Construcao Inicial.                       Ё╠╠
╠╠цддддддддддддддбддддддддбддддддбдддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Programador  Ё Data   Ё BOPS Ё  Motivo da Alteracao                     Ё╠╠
╠╠цддддддддддддддеддддддддеддддддедддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё              Ё        Ё      Ё                                          Ё╠╠
╠╠юддддддддддддддаддддддддаддддддадддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function A013Inclui(cAlias, nReg, nOpcx)

Local nRecnoDAH   := 0
Local nA          := 0
Local nB          := 0
nUsado            := 0
aHeader           := {}
aCols             := {}
aC                := {}
aR                := {}

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Salva o Ponteiro do Arquivo.                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nRecnoDAH := Recno()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Opcao de Acesso p/ a Modelo 2 : Inclusao/Alteracao.          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//nOpcx := 3

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Montando aHeader.                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("DAH")

While !Eof() .And. SX3->X3_ARQUIVO == "DAH"
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se o Campo deve aparecer na GetDados.               Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nElem := Ascan(aCampos, SX3->X3_CAMPO)

	If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL .And. Empty(nElem)
		nUsado := nUsado + 1

		Aadd(aHeader, {   AllTrim(X3Titulo()),;
								SX3->X3_CAMPO,;
								SX3->X3_PICTURE,;
								SX3->X3_TAMANHO,;
								SX3->X3_DECIMAL,;
								SX3->X3_VALID,;
								SX3->X3_USADO,;
								SX3->X3_TIPO,;
								SX3->X3_ARQUIVO,;
								SX3->X3_CONTEXT } )
	EndIf

	dbSelectArea("SX3")
	dbSkip()
End

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Montando aCols.                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Aadd(aCols, Array(nUsado + 1))

For nA := 1 To Len(aHeader)
	If aHeader[nA][10] == "V"
		aCols[1][nA] := CriaVar(aHeader[nA][2])
	Else
		If     aHeader[nA][8] == "C"
			aCols[1][nA] := Space(aHeader[nA][4])

		ElseIf aHeader[nA][8] == "N"
			aCols[1][nA] := 0

		ElseIf aHeader[nA][8] == "D"
			aCols[1][nA] := Ctod("  /  /  ")

		ElseIf aHeader[nA][8] == "M"
			aCols[1][nA] := ""

		Else
			aCols[1][nA] := .F.
		EndIf
	EndIf
Next nA

aCols[1][nUsado + 1] := .F.

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Identifica a Posicao dos Campos no aCols. Essa informacao    Ё
//Ё sera usada nos ExecBlocks chamados por esse RdMake.          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For nA := 1 To Len(aHeader)
	If     AllTrim(aHeader[nA][2]) == "DAH_PROD"
		nPosProduto := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_DESC"
		nPosDesc    := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_QTD01"
		nPosQtd01   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_VLR01"
		nPosVlr01   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_QTD02"
		nPosQtd02   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_VLR02"
		nPosVlr02   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_QTD03"
		nPosQtd03   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_VLR03"
		nPosVlr03   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_QTD04"
		nPosQtd04   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_VLR04"
		nPosVlr04   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_QTD05"
		nPosQtd05   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_VLR05"
		nPosVlr05   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_QTD06"
		nPosQtd06   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_VLR06"
		nPosVlr06   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_QTD07"
		nPosQtd07   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_VLR07"
		nPosVlr07   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_QTD08"
		nPosQtd08   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_VLR08"
		nPosVlr08   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_QTD09"
		nPosQtd09   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_VLR09"
		nPosVlr09   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_QTD10"
		nPosQtd10   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_VLR10"
		nPosVlr10   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_QTD11"
		nPosQtd11   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_VLR11"
		nPosVlr11   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_QTD12"
		nPosQtd12   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_VLR12"
		nPosVlr12   := nA
	EndIf
Next nA

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis do Cabecalho da Modelo 2.                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cVendedor := Space(6)
cDescVend := Space(15)
cAno      := Space(4)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Titulo da Janela.                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cTitulo := "Metas do Vendedor"

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Array com descricao dos campos do Cabecalho da Modelo 2.     Ё
//Ё Estrutura :                                                  Ё
//Ё                                                              Ё
//Ё aC[n][1] : Nome da Variavel. Ex.: "cCliente"                 Ё
//Ё aC[n][2] : Array com coordenadas, em Pixel, do Get [x,y]     Ё
//Ё aC[n][3] : Titulo do Campo                                   Ё
//Ё aC[n][4] : Picture                                           Ё
//Ё aC[n][5] : Validacao                                         Ё
//Ё aC[n][6] : F3                                                Ё
//Ё aC[n][7] : Edita o campo (.T. / .F.)                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Aadd(aC, { "cVendedor", { 20,  10 }, "Vendedor"   , "@!"  , "A013Vendedor( 1 )", "SA3", .T. }) //ExecBlock('DFata175',.f.,.f.,1)
Aadd(aC, { "cDescVend", { 20, 100 }, "Nome Reduz.", "@!"  ,                    ,      , .F. })
Aadd(aC, { "cAno"     , { 20, 250 }, "Ano   "     , "9999", "A013Vendedor( 2 )",      , .T. }) //ExecBlock('DFata175',.f.,.f.,2)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Array com Coordenadas da GetDados na Modelo2.                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aCGD := { 44, 5, 118, 315 }

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Validacoes na GetDados da Modelo 2.                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cLinhaOk := "A013Produto()" //ExecBlock('DFata176',.f.,.f.)
cTudoOk  := "A013Produto()" //ExecBlock('DFata176',.f.,.f.)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Chamada da Modelo2.                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
lRetMod2 := Modelo2(cTitulo,aC,aR,aCGD,nOpcx,cLinhaOk,cTudoOk)

If lRetMod2
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Varre o Array aCols p/ Gravar o Arquivo DAH.                 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	For nA := 1 To Len(aCols)
		If aCols[nA][nUsado + 1]
			Loop
		EndIf

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Grava o Arquivo DAH (Metas do Vendedor).                     Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		dbSelectArea("DAH")
		RecLock("DAH", .T.)

		DAH->DAH_FILIAL := xFilial()
		DAH->DAH_VEND   := cVendedor
		DAH->DAH_ANO    := cAno

		For nB := 1 To Len(aHeader)
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Obtem a Posicao do Campo no Arquivo.                         Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			nPosCampo := FieldPos(aHeader[nB][2])

			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Grava o Campo no Arquivo.                                    Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			FieldPut(nPosCampo, aCols[nA][nB])
		Next nB

		MsUnLock()
	Next nA
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Retorna o Ponteiro do Arquivo.                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("DAH")
dbSetOrder(1)
dbGoto(nRecnoDAH)

Return Nil
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁFun┤┘o    Ё DFATA175 Ё Autor Ё Marcos Cesar          Ё Data Ё 01/07/1999 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Validacao das Variaveis de Cabecalho Vendedor e Ano.         Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё ExecBlock("DFata175",.f.,.f.,ExpN1)                          Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ ExpN1 : Indica o Campo que esta sendo Preenchido (1 == Vende-Ё╠╠
╠╠Ё          Ё         dor / 2 == Ano).                                     Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Especifico p/ Distribuidora Antarctica.                      Ё╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Atualizacoes sofridas desde a Construcao Inicial.                       Ё╠╠
╠╠цддддддддддддддбддддддддбддддддбдддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Programador  Ё Data   Ё BOPS Ё  Motivo da Alteracao                     Ё╠╠
╠╠цддддддддддддддеддддддддеддддддедддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё              Ё        Ё      Ё                                          Ё╠╠
╠╠юддддддддддддддаддддддддаддддддадддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function A013Vendedor(nCpo)

Local nCampo := nCpo
Local lRet   := .T.

If nCampo == 1
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Campo Vendedor.                                              Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Vendedor nao pode estar vazio.                               Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If Empty(cVendedor)
		MsgInfo("Vendedor Invalido.","Atencao")

		lRet := .F.
	EndIf

	If lRet
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Pesquisa o Arquivo SA3 (Cadastro de Vendedores).             Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		dbSelectArea("SA3")
		dbSetOrder(1)
		dbSeek(xFilial() + cVendedor)

		If Found()
			cDescVend := SA3->A3_NREDUZ
		Else
			MsgInfo("Vendedor Nao Cadastrado.","Atencao")

			lRet := .F.
		EndIf
	EndIf

ElseIf nCampo == 2
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Campo Ano.                                                   Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Ano nao pode estar vazio.                                    Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If Empty(cAno)
		MsgInfo("Ano Invalido.","Atencao")

		lRet := .F.
	EndIf

	If lRet
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Pesquisa o Arquivo DAH (Cadastro de Metas do Vendedor).      Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		dbSelectArea("DAH")
		dbSetOrder(1)
		dbSeek(xFilial() + cVendedor + cAno)

		If Found()
			MsgInfo("Metas ja Cadastradas.","Atencao")

			lRet := .F.
		EndIf
	EndIf
EndIf

Return( lRet )
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁFuncao    ЁD013VldProЁ Autor Ё Robson Alves          Ё Data Ё 02/06/2000 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescricao Ё Faz a validacao do Codigo do Produto.                        Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё D013VldProd()                                                Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ                                                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Especifico p/ Distribuidora Antarctica.                      Ё╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Atualizacoes sofridas desde a Construcao Inicial.                       Ё╠╠
╠╠цддддддддддддддбддддддддбддддддбдддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Programador  Ё Data   Ё BOPS Ё  Motivo da Alteracao                     Ё╠╠
╠╠цддддддддддддддеддддддддеддддддедддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё              Ё        Ё      Ё                                          Ё╠╠
╠╠юддддддддддддддаддддддддаддддддадддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function D013VldProd()

Local cCod       := &(ReadVar())
Local lRet       := .T.
Local nA         := 0

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se a Tabela de Preco ja existe no aCols.            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For nA := 1 To Len(aCols)
	If aCols[nA][Len(aCols[nA])]
		Loop
	EndIf

	If nA <> n .And. aCols[nA][nPosProduto] == cCod

		MsgInfo(OemToAnsi("Codigo do Produto ja cadastrado."),"Atencao")

		lRet := .F.
	EndIf		

Next nA

If lRet
	dbSelectArea("SB1")
	dbSetOrder(1)
	dbSeek(xFilial() + cCod)
		
	aCols[n][nPosDesc] := SB1->B1_DESC
EndIf

Return(lRet)
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁFun┤┘o    Ё DFATA173 Ё Autor Ё Marcos Cesar          Ё Data Ё 02/07/1999 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Alteracao do Arquivo DAH (Metas do Vendedor).                Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё DFATA173()                                                   Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ                                                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Especifico p/ Distribuidora Antarctica.                      Ё╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Atualizacoes sofridas desde a Construcao Inicial.                       Ё╠╠
╠╠цддддддддддддддбддддддддбддддддбдддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Programador  Ё Data   Ё BOPS Ё  Motivo da Alteracao                     Ё╠╠
╠╠цддддддддддддддеддддддддеддддддедддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё              Ё        Ё      Ё                                          Ё╠╠
╠╠юддддддддддддддаддддддддаддддддадддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function A013Altera(cAlias, nReg, nOpcx)

Local nRecnoDAH := 0
Local nA := 0
Local nB := 0
aHeader := {}
aCols   := {}
aC      := {}
aR      := {}
nUsado  := 0


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Salva o Ponteiro do Arquivo.                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nRecnoDAH := Recno()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Pesquisa o Arquivo SA3 (Cadastro de Vendedores).             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("SA3")
dbSetOrder(1)
dbSeek(xFilial() + DAH->DAH_VEND)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis do Cabecalho da Modelo 2.                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cVendedor := DAH->DAH_VEND
cDescVend := SA3->A3_NREDUZ
cAno      := DAH->DAH_ANO

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Opcao de Acesso p/ a Modelo 2 : Inclusao/Alteracao.          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//nOpcx := 3

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Montando aHeader.                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("DAH")

While !Eof() .And. SX3->X3_ARQUIVO == "DAH"
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se o Campo deve aparecer na GetDados.               Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nElem := Ascan(aCampos, SX3->X3_CAMPO)

	If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL .And. Empty(nElem)
		nUsado := nUsado + 1

		Aadd(aHeader, {   AllTrim(X3Titulo()),;
								SX3->X3_CAMPO,;
								SX3->X3_PICTURE,;
								SX3->X3_TAMANHO,;
								SX3->X3_DECIMAL,;
								SX3->X3_VALID,;
								SX3->X3_USADO,;
								SX3->X3_TIPO,;
								SX3->X3_ARQUIVO,;
								SX3->X3_CONTEXT } )
	EndIf

	dbSelectArea("SX3")
	dbSkip()
End

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Montando aCols.                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("DAH")
dbSetOrder(1)
dbSeek(xFilial() + cVendedor + cAno)

While DAH->DAH_FILIAL == xFilial() .And. DAH->DAH_VEND == cVendedor .And.;
		DAH->DAH_ANO    == cAno     .And. !Eof()
	Aadd(aCols, Array(nUsado + 1))

	For nA := 1 To Len(aHeader)
		If aHeader[nA][2] == "DAH_DESC  "
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Pesquisa o Arquivo SB1 (Cadastro de Produtos).               Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			dbSelectArea("SB1")
			dbSetOrder(1)
			dbSeek(xFilial() + DAH->DAH_PROD)

			aCols[Len(aCols)][nA] := SB1->B1_DESC
		Else
			dbSelectArea("DAH")

			aCols[Len(aCols)][nA] := &(aHeader[nA][2])
		EndIf
	Next nA

	aCols[Len(aCols)][nUsado + 1] := .F.

	dbSelectArea("DAH")
	dbSkip()
End

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Identifica a Posicao dos Campos no aCols. Essa informacao    Ё
//Ё sera usada nos ExecBlocks chamados por esse RdMake.          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For nA := 1 To Len(aHeader)
	If     AllTrim(aHeader[nA][2]) == "DAH_PROD"
		nPosProduto := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_DESC"
		nPosDesc    := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_QTD01"
		nPosQtd01   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_VLR01"
		nPosVlr01   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_QTD02"
		nPosQtd02   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_VLR02"
		nPosVlr02   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_QTD03"
		nPosQtd03   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_VLR03"
		nPosVlr03   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_QTD04"
		nPosQtd04   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_VLR04"
		nPosVlr04   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_QTD05"
		nPosQtd05   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_VLR05"
		nPosVlr05   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_QTD06"
		nPosQtd06   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_VLR06"
		nPosVlr06   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_QTD07"
		nPosQtd07   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_VLR07"
		nPosVlr07   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_QTD08"
		nPosQtd08   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_VLR08"
		nPosVlr08   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_QTD09"
		nPosQtd09   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_VLR09"
		nPosVlr09   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_QTD10"
		nPosQtd10   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_VLR10"
		nPosVlr10   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_QTD11"
		nPosQtd11   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_VLR11"
		nPosVlr11   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_QTD12"
		nPosQtd12   := nA

	ElseIf AllTrim(aHeader[nA][2]) == "DAH_VLR12"
		nPosVlr12   := nA
	EndIf
Next nA

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Titulo da Janela.                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cTitulo := "Metas do Vendedor"

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Array com descricao dos campos do Cabecalho da Modelo 2.     Ё
//Ё Estrutura :                                                  Ё
//Ё                                                              Ё
//Ё aC[n][1] : Nome da Variavel. Ex.: "cCliente"                 Ё
//Ё aC[n][2] : Array com coordenadas, em Pixel, do Get [x,y]     Ё
//Ё aC[n][3] : Titulo do Campo                                   Ё
//Ё aC[n][4] : Picture                                           Ё
//Ё aC[n][5] : Validacao                                         Ё
//Ё aC[n][6] : F3                                                Ё
//Ё aC[n][7] : Edita o campo (.T. / .F.)                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Aadd(aC, { "cVendedor", { 20,  10 }, "Vendedor"   , "@!"  ,, "SA3", .F. })
Aadd(aC, { "cDescVend", { 20, 100 }, "Nome Reduz.", "@!"  ,,      , .F. })
Aadd(aC, { "cAno"     , { 20, 250 }, "Ano   "     , "9999",,      , .F. })

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Array com Coordenadas da GetDados na Modelo2.                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aCGD := { 44, 5, 118, 315 }

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Validacoes na GetDados da Modelo 2.                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cLinhaOk := "A013Produto()" //ExecBlock('DFata176',.f.,.f.)
cTudoOk  := "A013Produto()" //ExecBlock('DFata176',.f.,.f.)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Chamada da Modelo2.                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
lRetMod2 := Modelo2(cTitulo,aC,aR,aCGD,nOpcx,cLinhaOk,cTudoOk)

If lRetMod2
	nSX2Del := 0

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Deleta os Registros no Arquivo DAH (Metas do Vendedor).      Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	dbSelectArea("DAH")
	dbSetOrder(1)
	dbSeek(xFilial() + cVendedor + cAno)

	While DAH->DAH_FILIAL == xFilial() .And. DAH->DAH_VEND == cVendedor .And.;
			DAH->DAH_ANO    == cAno .And. !Eof()
		nSX2Del := nSX2Del + 1

		RecLock("DAH", .F.)
		dbDelete()
		MsUnLock()

		dbSkip()
	End

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualiza o Numero de Registros Deletados no SX2.             Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	WriteSX2(xFilial("DAH"), nSX2Del)

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Varre o Array aCols p/ Gravar o Arquivo DAH.                 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	For nA := 1 To Len(aCols)
		If aCols[nA][nUsado + 1]
			Loop
		EndIf

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Grava o Arquivo DAH (Metas do Vendedor).                     Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		dbSelectArea("DAH")
		RecLock("DAH", .T.)

		DAH->DAH_FILIAL := xFilial()
		DAH->DAH_VEND   := cVendedor
		DAH->DAH_ANO    := cAno

		For nB := 1 To Len(aHeader)
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Obtem a Posicao do Campo no Arquivo.                         Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			nPosCampo := FieldPos(aHeader[nB][2])

			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Grava o Campo no Arquivo.                                    Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			FieldPut(nPosCampo, aCols[nA][nB])
		Next nB

		MsUnLock()
	Next nA
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Retorna o Ponteiro do Arquivo.                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("DAH")
dbSetOrder(1)
dbGoto(nRecnoDAH)

Return Nil
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁFun┤┘o    Ё DFATA176 Ё Autor Ё Marcos Cesar          Ё Data Ё 02/07/1999 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Validacao da Linha na GetDados.                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё DFATA176()                                                   Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ                                                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Especifico p/ Distribuidora Antarctica.                      Ё╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Atualizacoes sofridas desde a Construcao Inicial.                       Ё╠╠
╠╠цддддддддддддддбддддддддбддддддбдддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Programador  Ё Data   Ё BOPS Ё  Motivo da Alteracao                     Ё╠╠
╠╠цддддддддддддддеддддддддеддддддедддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё              Ё        Ё      Ё                                          Ё╠╠
╠╠юддддддддддддддаддддддддаддддддадддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function A013Produto()

Local lRet      := .T.
Local cMensagem := ""
Local cVarQtd   := ""
Local cVarVlr   := ""
Local nPosQtd   := ""
Local nPosVlr   := ""
Local nA        := 0

If !aCols[n][Len(aCols[n])]
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se o Codigo do Produto esta preenchido.             Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If Empty(aCols[n][nPosProduto])
		MsgInfo("Codigo do Produto em Branco.","Atencao")
		

		lRet := .F.
	EndIf

	If lRet
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Quando um campo de Quantidade, em um determinado mes, estiverЁ
		//Ё preenchido, o campo de Valor correspondente ao Mes deve estarЁ
		//Ё preenchido tambem, e vice-versa.                             Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		For nA := 1 To 12
			cVarQtd := "nPosQtd" + StrZero(nA,2)
			cVarVlr := "nPosVlr" + StrZero(nA,2)
			nPosQtd := &(cVarQtd)
			nPosVlr := &(cVarVlr)

			If (  Empty(aCols[n][nPosQtd]) .And. !Empty(aCols[n][nPosVlr]) ) .Or.;
				( !Empty(aCols[n][nPosQtd]) .And.  Empty(aCols[n][nPosVlr]) )
				lRet      := .F.
				cMensagem :=  "Os campos de Quantidade e Valor, do Mes " + StrZero(nA,2) +;
									", devem ser preenchidos de forma conjunta, ou seja, " +;
									" os dois campos devem estar preenchidos ou nao."

				MsgInfo(cMensagem, "Atencao")

				Exit
			EndIf
		Next nA
	EndIf
EndIf

Return( lRet )
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁFun┤┘o    Ё DFATA174 Ё Autor Ё Marcos Cesar          Ё Data Ё 02/07/1999 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Exclusao do Arquivo DAH (Metas do Vendedor).                 Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё DFATA174()                                                   Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ                                                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Especifico p/ Distribuidora Antarctica.                      Ё╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Atualizacoes sofridas desde a Construcao Inicial.                       Ё╠╠
╠╠цддддддддддддддбддддддддбддддддбдддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Programador  Ё Data   Ё BOPS Ё  Motivo da Alteracao                     Ё╠╠
╠╠цддддддддддддддеддддддддеддддддедддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё              Ё        Ё      Ё                                          Ё╠╠
╠╠юддддддддддддддаддддддддаддддддадддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function A013Exclui(cAlias, nReg, nOpcx)

Local nRecnoDAH := 0
Local nA			 := 0
aHeader         := {}
aCols           := {}
aC              := {}
aR              := {}
nUsado          := 0
nA              := 0
nB              := 0

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Salva o Ponteiro do Arquivo.                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nRecnoDAH := Recno()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Pesquisa o Arquivo SA3 (Cadastro de Vendedores).             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("SA3")
dbSetOrder(1)
dbSeek(xFilial() + DAH->DAH_VEND)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis do Cabecalho da Modelo 2.                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cVendedor := DAH->DAH_VEND
cDescVend := SA3->A3_NREDUZ
cAno      := DAH->DAH_ANO

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Opcao de Acesso p/ a Modelo 2 : Exclusao.                    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//nOpcx := 1

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Montando aHeader.                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("DAH")

While !Eof() .And. SX3->X3_ARQUIVO == "DAH"
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Verifica se o Campo deve aparecer na GetDados.               Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	nElem := Ascan(aCampos, SX3->X3_CAMPO)

	If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL .And. Empty(nElem)
		nUsado := nUsado + 1

		Aadd(aHeader, {   AllTrim(X3Titulo()),;
								SX3->X3_CAMPO,;
								SX3->X3_PICTURE,;
								SX3->X3_TAMANHO,;
								SX3->X3_DECIMAL,;
								SX3->X3_VALID,;
								SX3->X3_USADO,;
								SX3->X3_TIPO,;
								SX3->X3_ARQUIVO,;
								SX3->X3_CONTEXT } )
	EndIf

	dbSelectArea("SX3")
	dbSkip()
End

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Montando aCols.                                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("DAH")
dbSetOrder(1)
dbSeek(xFilial() + cVendedor + cAno)

While DAH->DAH_FILIAL == xFilial() .And. DAH->DAH_VEND == cVendedor .And.;
		DAH->DAH_ANO    == cAno     .And. !Eof()
	Aadd(aCols, Array(nUsado + 1))

	For nA := 1 To Len(aHeader)
		If aHeader[nA][2] == "DAH_DESC  "
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Pesquisa o Arquivo SB1 (Cadastro de Produtos).               Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			dbSelectArea("SB1")
			dbSetOrder(1)
			dbSeek(xFilial() + DAH->DAH_PROD)

			aCols[Len(aCols)][nA] := SB1->B1_DESC
		Else
			dbSelectArea("DAH")

			aCols[Len(aCols)][nA] := &(aHeader[nA][2])
		EndIf
	Next nA

	aCols[Len(aCols)][nUsado + 1] := .F.

	dbSelectArea("DAH")
	dbSkip()
End

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Titulo da Janela.                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cTitulo := "Metas do Vendedor"

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Array com descricao dos campos do Cabecalho da Modelo 2.     Ё
//Ё Estrutura :                                                  Ё
//Ё                                                              Ё
//Ё aC[n][1] : Nome da Variavel. Ex.: "cCliente"                 Ё
//Ё aC[n][2] : Array com coordenadas, em Pixel, do Get [x,y]     Ё
//Ё aC[n][3] : Titulo do Campo                                   Ё
//Ё aC[n][4] : Picture                                           Ё
//Ё aC[n][5] : Validacao                                         Ё
//Ё aC[n][6] : F3                                                Ё
//Ё aC[n][7] : Edita o campo (.T. / .F.)                         Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Aadd(aC, { "cVendedor", { 20,  10 }, "Vendedor"   , "@!"  ,,, .F. })
Aadd(aC, { "cDescVend", { 20, 100 }, "Nome Reduz.", "@!"  ,,, .F. })
Aadd(aC, { "cAno"     , { 20, 250 }, "Ano   "     , "9999",,, .F. })

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Array com Coordenadas da GetDados na Modelo2.                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aCGD := { 44, 5, 118, 315 }

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Chamada da Modelo2.                                          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
lRetMod2 := Modelo2(cTitulo,aC,aR,aCGD,nOpcx)

If lRetMod2
	nSX2Del := 0

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Deleta os Registros no Arquivo DAH (Metas do Vendedor).      Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	dbSelectArea("DAH")
	dbSetOrder(1)
	dbSeek(xFilial() + cVendedor + cAno)

	While DAH->DAH_FILIAL == xFilial() .And. DAH->DAH_VEND == cVendedor .And.;
			DAH->DAH_ANO    == cAno     .And. !Eof()
		nSX2Del := nSX2Del + 1

		RecLock("DAH", .F.)
		dbDelete()
		MsUnLock()

		dbSkip()
	End

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Atualiza o Numero de Registros Deletados no SX2.             Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	WriteSX2(xFilial("DAH"), nSX2Del)
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Retorna o Ponteiro do Arquivo.                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("DAH")
dbSetOrder(1)
dbGoto(nRecnoDAH)

Return Nil
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁFun┤┘o    Ё DFATA178 Ё Autor Ё Marcos Cesar          Ё Data Ё 02/07/1999 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Copia as Metas do Vendedor selecionado p/ outro Vendedor.    Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё DFATA178()                                                   Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ                                                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Especifico p/ Distribuidora Antarctica.                      Ё╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Atualizacoes sofridas desde a Construcao Inicial.                       Ё╠╠
╠╠цддддддддддддддбддддддддбддддддбдддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Programador  Ё Data   Ё BOPS Ё  Motivo da Alteracao                     Ё╠╠
╠╠цддддддддддддддеддддддддеддддддедддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё              Ё        Ё      Ё                                          Ё╠╠
╠╠юддддддддддддддаддддддддаддддддадддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function A013Cop(cAlias, nReg, nOpcx)

Local nOpcao := 0
Local oDlg1,oGet01,oGet02,oGet03,oGet04,oGet05,oGet06
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Salva o Ponteiro do Arquivo.                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nRecnoDAH := Recno()


//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Pesquisa o Arquivo SA3 (Cadastro de Vendedores).             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("SA3")
dbSetOrder(1)
dbSeek(xFilial() + DAH->DAH_VEND)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Definicao das Variaveis que serao usadas na Dialog.          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cVendDe    := DAH->DAH_VEND
cNReduzDe  := SA3->A3_NREDUZ
cAnoDe     := DAH->DAH_ANO
cVendAte   := Space(6)
cNReduzAte := Space(15)
cAnoAte    := Space(4)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Mostra a Dialog.                                             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DEFINE MSDIALOG oDlg1 FROM 0,0 TO 250,530 TITLE "Copiar Metas do Vendedor" PIXEL
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Copiar do Vendedor + Ano                                     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//	@ 05,010 TO 32,250 TITLE "Copiar de"

	@ 05,010 Say "Copiar de" SIZE 25,07 OF oDlg1 PIXEL

	@ 17,015 SAY "Vendedor" SIZE 25,07 OF oDlg1 PIXEL
	@ 17,044 MSGET oGet01 VAR cVendDe  WHEN .F. PICTURE "@!" SIZE 40,07 OF oDlg1 PIXEL
	@ 17,090 MSGET oGet02 VAR cNReduzDe WHEN .F. PICTURE "@!" SIZE 90,07 OF oDlg1 PIXEL

	@ 17,200 SAY "Ano " SIZE 10,07 OF oDlg1 PIXEL
	@ 17,215 MSGET oGet03 VAR cAnoDe WHEN .F. PICTURE "9999" SIZE 20,07 OF oDlg1 PIXEL

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Para o Vendedor + Ano                                        Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//	@ 52,010 TO 79,250 TITLE "Para"

	@ 52,010 Say "Para" SIZE 15,07 OF oDlg1 PIXEL

	@ 64,015 SAY "Vendedor" SIZE 25,07 OF oDlg1 PIXEL
	@ 64,044 MSGET oGet04 VAR cVendAte   PICTURE "@!" VALID (A013Vend()) F3 "SA3" SIZE 32,07 OF oDlg1 PIXEL
	@ 64,090 MSGET oGet05 VAR cNReduzAte PICTURE "@!" WHEN .F. SIZE 90,07 OF oDlg1 PIXEL

	@ 64,200 SAY "Ano " SIZE 10,07 OF oDlg1 PIXEL
	@ 64,215 MSGET oGet06 VAR cAnoAte PICTURE "9999" VALID (A013Ano()) SIZE 20,07 OF oDlg1 PIXEL

	DEFINE SBUTTON FROM 110,192 TYPE 01 ACTION (nOpcao := 1,oDlg1:End()) ENABLE OF oDlg1
	DEFINE SBUTTON FROM 110,222 TYPE 02 ACTION (oDlg1:End()) ENABLE OF oDlg1
ACTIVATE DIALOG oDlg1 CENTER

If nOpcao == 1
	A013Proc()
EndIf

Return Nil
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁFun┤┘o    Ё A178Vend Ё Autor Ё Marcos Cesar          Ё Data Ё 02/07/1999 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Consistencia do Vendedor digitado.                           Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё A178Vend()                                                   Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ                                                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Especifico p/ Distribuidora Antarctica.                      Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function A013Vend()

lRet := .T.

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Pesquisa o Arquivo SA3 (Cadastro de Vendedores).             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("SA3")
dbSetOrder(1)
dbSeek(xFilial() + cVendAte)

If !Found()
	MsgInfo(OemToAnsi("Vendedor Nao Cadastrado.", "Atencao"),"ATENCAO")

	lRet := .F.
Else
	cNReduzAte := SA3->A3_NREDUZ
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Pesquisa o Arquivo DAH (Metas do Vendedor).                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lRet .And. !Empty(cAnoAte)
	dbSelectArea("DAH")
	dbSetOrder(1)
	dbSeek(xFilial() + cVendAte + cAnoAte)

	If Found()
		MsgInfo(OemToAnsi("Vendedor ja tem Metas Cadastradas."), "ATENCAO")

		lRet := .F.
	EndIf
EndIf

Return(lRet)
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁFun┤┘o    Ё A178Ano  Ё Autor Ё Marcos Cesar          Ё Data Ё 02/07/1999 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Consistencia do Ano digitado.                                Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё A178Ano()                                                    Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ                                                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Especifico p/ Distribuidora Antarctica.                      Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function A013Ano()

lRet := .T.

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё O Ano nao pode estar em branco.                              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If Empty(cAnoAte)
	MsgInfo(OemToAnsi("Ano Invalido."), "ATENCAO")

	lRet := .F.
EndIf

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Pesquisa o Arquivo DAH (Metas do Vendedor).                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If lRet
	dbSelectArea("DAH")
	dbSetOrder(1)
	dbSeek(xFilial() + cVendAte + cAnoAte)

	If Found()
		MsgInfo(OemToAnsi("Vendedor ja tem Metas Cadastradas."), "ATENCAO")

		lRet := .F.
	EndIf
EndIf

Return(lRet)
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁFun┤┘o    Ё A178Proc   Ё Autor Ё Marcos Cesar        Ё Data Ё 02/07/1999 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Chamada do Processamento.                                    Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё A178Proc()                                                   Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ                                                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Especifico p/ Distribuidora Antarctica.                      Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function A013Proc()

Processa( { || A013Copiar() },"Copia as Metas dos Vendedores/Ano p/ o Destino." )

Return Nil
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддддбдддддддбдддддддддддддддддддддбддддддбдддддддддддд©╠╠
╠╠ЁFun┤┘o    Ё A178Copiar Ё Autor Ё Marcos Cesar        Ё Data Ё 02/07/1999 Ё╠╠
╠╠цддддддддддеддддддддддддадддддддадддддддддддддддддддддаддддддадддддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Copia as Metas do Vendedor/Ano origem p/ o Destino.          Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё A178Copiar()                                                 Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁParametrosЁ                                                              Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁUso       Ё Especifico p/ Distribuidora Antarctica.                      Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/
Function A013Copiar()

Local nA      := 0
Local nB      := 0

aHeader := {}
aCols   := {}
nUsado  := 0

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Montando aHeader.                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("DAH")

While !Eof() .And. SX3->X3_ARQUIVO == "DAH"
	If X3Uso(SX3->X3_USADO) .And. cNivel >= SX3->X3_NIVEL .And. SX3->X3_CONTEXT <> "V" .And.;
		SX3->X3_CAMPO <> "DAH_VEND  " .And. SX3->X3_CAMPO <> "DAH_ANO   "
		nUsado := nUsado + 1

		Aadd(aHeader, {   AllTrim(X3Titulo()),;
								SX3->X3_CAMPO,;
								SX3->X3_PICTURE,;
								SX3->X3_TAMANHO,;
								SX3->X3_DECIMAL,;
								SX3->X3_VALID,;
								SX3->X3_USADO,;
								SX3->X3_TIPO,;
								SX3->X3_ARQUIVO,;
								SX3->X3_CONTEXT } )
	EndIf

	dbSelectArea("SX3")
	dbSkip()
End

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Montando aCols com as Metas do Vendedor/Ano Origem.          Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("DAH")
dbSetOrder(1)
dbSeek(xFilial() + cVendDe + cAnoDe)

While DAH->DAH_FILIAL == xFilial() .And. DAH->DAH_VEND == cVendDe .And.;
		DAH->DAH_ANO    == cAnoDe   .And. !Eof()
	Aadd(aCols, Array(nUsado + 1))

	For nA := 1 To Len(aHeader)
		aCols[Len(aCols)][nA] := &(aHeader[nA][2])
	Next nA

	aCols[Len(aCols)][nUsado + 1] := .F.

	dbSelectArea("DAH")
	dbSkip()
End

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Grava o Arquivo DAH com as Metas do Vendedor/Ano Destino.    Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
ProcRegua(Len(aCols))

For nA := 1 To Len(aCols)
	IncProc()

	dbSelectArea("DAH")
	RecLock("DAH", .T.)

	DAH->DAH_FILIAL := xFilial()
	DAH->DAH_VEND   := cVendAte
	DAH->DAH_ANO    := cAnoAte

	For nB := 1 To Len(aHeader)
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Obtem a Posicao do Campo no Arquivo.                         Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		nPosCampo := FieldPos(aHeader[nB][2])

		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Grava o Campo no Arquivo.                                    Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		FieldPut(nPosCampo, aCols[nA][nB])
	Next nB

	MsUnLock()
Next nA

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Retorna o Ponteiro do Arquivo.                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("DAH")
dbSetOrder(1)
dbGoto(nRecnoDAH)

Return Nil