#Include "FiveWin.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao	 ³ DESTA15	³ Autor ³ Octavio Moreira       ³ Data ³ 22/07/1999 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao³ Rotina para manutencao do cadastro de poder de terceiros     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico (DISTRIBUIDORES)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Solicit. ³ Nerimar Mendes                                               ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Objetivos³ Incluir registros de controle de material em/de terceiros,   ³±±
±±³          ³ efetuar baixas nesses controles ou cancelar movimentos de re-³±±
±±³          ³ messa ou de baixas dessas remessas.                          ³±±
±±³          ³ Os registros incluidos por tal rotina sao identificados atra-³±±
±±³          ³ ves do campo B6_ORIGLAN, e sao submetidos aos tratamentos na-³±±
±±³          ³ tivos do sistema quanto a baixas de movimentos.              ³±±
±±³          ³ O proposito basico dessa rotina e' permitir o controle de va-³±±
±±³          ³ silhames de/em terceiros e de material em comodato.          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Observ.  ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao da Revisao                           ³ Responsavel ³   Data   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Conversao para Protheus.                       ³ Robson      ³30.05.00  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ´±±
±±³                                                ³             ³          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function OMSA011()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis proprias da rotina                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCadastro := "Manutencao de Poder de 3os."

aRotina := MenuDef()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
mBrowse( 6, 1,22,75,"SB6",,"B6_ATEND" )

RETURN .T.
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao	 ³ DESTA151	³ Autor ³ Octavio Moreira       ³ Data ³ 22/07/1999 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao³ Rotina para visualizacao dos movimentos de poder de terceiros³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico (DISTRIBUIDORES)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Solicit. ³ Nerimar Mendes                                               ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Objetivos³ Mostra o registro principal de remessa em/de terceiros e na  ³±±
±±³          ³ GetDados abaixo lista todos os movimentos de devolucao que   ³±±
±±³          ³ compoem o saldo atual desse registro.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Observ.  ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao da Revisao                           ³ Responsavel ³   Data   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Conversao para Protheus                        ³ Robson      ³30.05.00  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ´±±
±±³                                                ³             ³          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function a011Visu(cAlias, nReg, nOpcx)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Opcoes de acesso para a Modelo 3                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Local cQTDEMB := ""
Local cCampo  := ""
Local ni      := 0

nUsado       := 0
aHeader      := {}
aCols        := {}
aCpoEnchoice := {}

dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("SB6")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria aHeader e aCols da GetDados                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !Eof().And.(x3_arquivo=="SB6")

	If Alltrim(x3_campo) $ "B6_FILIAL/B6_CLIFOR/B6_LOJA/B6_PRODUTO/B6_LOCAL/B6_SEGUM/B6_UENT/B6_CUSTO1/B6_CUSTO2/B6_CUSTO3/B6_CUSTO4/B6_CUSTO5/B6_UM/B6_QULIB/B6_IDENT/B6_SALDO/B6_ATEND"
		dbSkip()
		Loop
	Endif

	If X3USO(x3_usado) .And. cNivel >= x3_nivel
    	nUsado:=nUsado+1
      Aadd(aHeader,{ TRIM(x3_titulo), x3_campo, x3_picture,;
         	         x3_tamanho, x3_decimal,"AllwaysTrue()",;
    	               x3_usado, x3_tipo, x3_arquivo, x3_context } )
	Endif

   dbSelectArea("SX3")
   dbSkip()
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Salva o posicionamento atual do registro e busca a remessa   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SB6")
nRegAtu  := Recno()
cIdentB6 := SB6->B6_IDENT
cCliente := SB6->B6_CLIFOR
cLojaCli := SB6->B6_LOJA
cProduto := SB6->B6_PRODUTO
nRegReme := 0

dbSetOrder(1)
dbSeek(xFilial("SB6")+cProduto+cCliente+cLojaCli+cIdentB6)

While !Eof() .And. SB6->B6_FILIAL+SB6->B6_PRODUTO+SB6->B6_CLIFOR+SB6->B6_LOJA+SB6->B6_IDENT==xFilial()+;
      cProduto+cCliente+cLojaCli+cIdentB6

   If B6_PODER3 == "R"
      nRegReme := Recno()
	   Else
		AADD(aCols,Array(nUsado+1))
		For ni:=1 to nUsado
         If AllTrim(aHeader[ni][2]) == "B6_QTEMB"
            aCols[Len(aCols),ni]:= A011QtdEmb("SB6->B6_QUANT")
         Else
   			aCols[Len(aCols),ni]:=FieldGet(FieldPos(aHeader[ni,2]))
         EndIf
		Next 
		aCols[Len(aCols),nUsado+1]:=.F.
   EndIf

   dbSkip()

End
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se foi localizado o registro principal              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nRegReme == 0
   Help(" ",1,"DS011MOVTO")
   Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Opcoes de acesso para a Modelo 3                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cOpcao := "VISUALIZAR"
nOpcE  := 2 
nOpcG  := 2

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria variaveis M->????? da Enchoice                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SB6")
dbGoto(nRegReme)

//RegToMemory("SB6",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Cria Variaveis de Memoria da Enchoice                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SX3")
DbSetOrder(1)
DbSeek("SB6")
While ( !Eof() .And. (SX3->X3_ARQUIVO == "SB6") )
	cCampo := SX3->X3_CAMPO
   If !(SX3->X3_CAMPO $ "B6_FILIAL")
		If	( SX3->X3_CONTEXT == "V"  .Or. Inclui )
			M->&(cCampo) := CriaVar(SX3->X3_CAMPO)
		Else
			M->&(cCampo) := SB6->(FieldGet(FieldPos(SX3->X3_CAMPO)))
		EndIf
	EndIf
	DbSelectArea("SX3")
	DbSkip()
EndDo

If Len(aCols)>0

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Executa a Modelo 3                                           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cTitulo        := "Situacao de Poder de 3os."
	cAliasEnchoice := "SB6"
	cAliasGetD     := "SB6"
	cLinOk         := "AllwaysTrue()"
	cTudOk         := "AllwaysTrue()"
	cFieldOk       := "AllwaysTrue()"

	lRet := Modelo3(cTitulo,cAliasEnchoice,cAliasGetD,,cLinOk,cTudOk,nOpcE,nOpcG,cFieldOk)	

Endif

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao	 ³ DESTA152	³ Autor ³ Octavio Moreira       ³ Data ³ 22/07/1999 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao³ Rotina para inclusao de registros em poder de terceiros      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico (DISTRIBUIDORES)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Solicit. ³ Nerimar Mendes                                               ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Objetivos³ Incluir registros de controle de material em/de terceiros,   ³±±
±±³          ³ caracterizando-os atraves do campo B6_ORIGLAN como movimentos³±±
±±³          ³ manuais, de modo a nao serem confundidos com os gerados auto-³±±
±±³          ³ maticamente pelo sistema, inclusive nao interferindo no pro- ³±±
±±³          ³ cessamento original do Siga.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Observ.  ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao da Revisao                           ³ Responsavel ³   Data   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Conversao para Protheus                        ³ Robson      ³30.05.00  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ´±±
±±³                                                ³             ³          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function a011Inclui(cAlias, nReg, nOpcx)

Local cPictQt   := ""
Local cCadastro := "Inclusao de Poder de 3os." 
Local nOpcao    := 0
Local oDlg1,oGet01,oGet02,oGet03,oGet04,oGet05,oGet06,oGet07
Local oGet08,oGet09,oGet10,oGet11,oGet12,oGet13,oGet14

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa Campos                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTpCliFo := CriaVar("B6_TPCF")
cCliForn := CriaVar("B6_CLIFOR")
cCodLoja := CriaVar("B6_LOJA")
cNomeCli := CriaVar("A1_NOME")
cCodProd := CriaVar("B6_PRODUTO")
cDescPro := CriaVar("B1_DESC")
cUMProdu := CriaVar("B6_UM")
cSegUMPr := CriaVar("B6_SEGUM")
cLocProd := CriaVar("B6_LOCAL")
cDocumen := CriaVar("B6_DOC")
dDataMov := dDataBase
cTipoMov := CriaVar("B6_TIPO")
nQuantPr := CriaVar("B6_QUANT")
nQuantSc := CriaVar("B6_QTSEGUM")
nPrcUnit := CriaVar("B6_PRUNIT")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca Picture para Preenchimento da Qtde de Embalagens       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(2)    
dbSeek("B6_QTEMB")

If Eof()
	Help(" ",1,"DS011QTEMB")
Endif

cPictQt  := ALLTRIM(X3_PICTURE)
cQuantPr := Space(AT("/",cPictQt)-4)+"/"+Space(Len(cPictQt)-AT("/",cPictQt))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Tela                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SB6")
DEFINE MSDIALOG oDlg1 FROM 150,000 TO 350,665 TITLE cCadastro PIXEL

	//@ 004,004 to 026,325
	@ 003,008 Say OemToAnsi("Cliente / Fornecedor") SIZE 50,07 OF oDlg1 PIXEL
	@ 012,008 Say OemToAnsi("Tipo:") SIZE 15,07 OF oDlg1 PIXEL
	@ 012,025 MsGet oGet01 Var cTpCliFo PICTURE "@!" Valid Pertence("CF") SIZE 10,07 OF oDlg1 PIXEL
	@ 012,040 Say OemToAnsi("Codigo:") SIZE 20,07 OF oDlg1 PIXEL
	@ 012,060 MsGet oGet02 Var cCliForn PICTURE "@!" Valid If(Empty(cCliForn),a011ValidCod("C"),a011Valid()) SIZE 36,07 OF oDlg1 PIXEL
	@ 012,100 Say OemToAnsi("/") SIZE 05,07 OF oDlg1 PIXEL
	@ 012,105 MsGet oGet03 Var cCodLoja Valid If(Empty(cCodLoja),a011ValidCod("C"),a011Valid()) SIZE 13,07 OF oDlg1 PIXEL
	@ 012,125 Say OemToAnsi("Nome:") SIZE 15,07 OF oDlg1 PIXEL
	@ 012,145 MsGet oGet04 Var cNomeCli When .F.  SIZE 175,07 OF oDlg1 PIXEL

	//@ 030,004 to 052,325
	@ 029,008 Say OemToAnsi("Produto") SIZE 20,07 OF oDlg1 PIXEL
	@ 038,008 MsGet oGet05 Var cCodProd Valid SB1->(dbSeek(xFilial("SB1")+cCodProd)) .And. ValType(cDescPro:=SB1->B1_DESC)<>"Z" .And. ValType(cUMProdu:=SB1->B1_UM)<>"Z" .And. ValType(cSegUMPr:=SB1->B1_SEGUM)<>"Z" F3 "SB1" SIZE 60,07 OF oDlg1 PIXEL
	@ 038,085 MsGet oGet06 Var cDescPro When .F. SIZE 115,07 OF oDlg1 PIXEL
	@ 038,205 Say OemToAnsi("UM:") SIZE 10,07 OF oDlg1 PIXEL
	@ 038,220 MsGet oGet06 Var cUMProdu When .F. SIZE 14,07 OF oDlg1 PIXEL
	@ 038,240 Say OemToAnsi("Seg.UM:") SIZE 22,07 OF oDlg1 PIXEL
	@ 038,265 MsGet oGet07 Var cSegUMPr When .F. SIZE 14,07 OF oDlg1 PIXEL
	@ 038,285 Say OemToAnsi("Local:")  SIZE 20,07 OF oDlg1 PIXEL
	@ 038,305 MsGet oGet08 Var cLocProd Valid !Empty(cLocProd) SIZE 14,07 OF oDlg1 PIXEL

	//@ 056,004 to 078,325
	@ 055,008 Say OemToAnsi("Movimento") SIZE 30,07 OF oDlg1 PIXEL
	@ 064,008 Say OemToAnsi("Docto.:") SIZE 25,07 OF oDlg1 PIXEL
	@ 064,030 MsGet oGet09 Var cDocumen PICTURE "@!" Valid !Empty(cDocumen) SIZE 36,07 OF oDlg1 PIXEL
	@ 064,075 Say OemToAnsi("Data:") SIZE 15,07 OF oDlg1 PIXEL
	@ 064,090 MsGet oGet10 Var dDataMov Valid !Empty(dDataMov) SIZE 31,07 OF oDlg1 PIXEL
	@ 064,130 Say OemToAnsi("Quant.:") SIZE 20,07 OF oDlg1 PIXEL
//   @ 064,155 MsGet oGet11 Var nQuantPr When SB1->B1_TIPO<>"PV" PICTURE "999999.99" Valid nQuantPr<>0 SIZE 30,07 OF oDlg1 PIXEL
//   @ 064,190 MsGet oGet12 Var cQuantPr When SB1->B1_TIPO=="PV" PICTURE cPictQt Valid a011ValidCod("Q") SIZE 30,07 OF oDlg1 PIXEL
   @ 064,155 MsGet oGet11 Var nQuantPr When SB1->B1_QTDUPAD==0 PICTURE "999999.99" Valid nQuantPr<>0 SIZE 30,07 OF oDlg1 PIXEL
   @ 064,190 MsGet oGet12 Var cQuantPr When SB1->B1_QTDUPAD<>0 PICTURE cPictQt Valid a011ValidCod("Q") SIZE 30,07 OF oDlg1 PIXEL
	@ 064,230 Say OemToAnsi("Valor:") SIZE 20,07 OF oDlg1 PIXEL
	@ 064,250 MsGet oGet13 Var nPrcUnit PICTURE "9999999.99" SIZE 40,07 OF oDlg1 PIXEL
	@ 064,295 Say OemToAnsi("Tipo:") SIZE 15,07 OF oDlg1 PIXEL
	@ 064,310 MsGet oGet14 Var cTipoMov PICTURE "@!" Valid Pertence("ED") SIZE 09,07 OF oDlg1 PIXEL

	DEFINE SBUTTON FROM 085,268 TYPE 1 ACTION( nOpcao := 1,oDlg1:End() ) ENABLE OF oDlg1
	DEFINE SBUTTON FROM 085,298 TYPE 2 ACTION( oDlg1:End())              ENABLE OF oDlg1
ACTIVATE MSDIALOG oDlg1 CENTERED

If nOpcao == 1
	a011Grava1(cAlias, nReg, nOpcx)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a integridade da janela                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cAlias)

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao	 ³ DESTA155	³ Autor ³ Octavio Moreira       ³ Data ³ 22/07/1999 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao³ Execblock de validacao do codigo e da loja de cliente/fornec.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico (DISTRIBUIDORES)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Solicit. ³ Nerimar Mendes                                               ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Objetivos³ Valida o codigo de cliente/fornecedor ou loja digitados e,ca-³±±
±±³          ³ so esses campos estejam em branco, abre a CONPAD1.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Observ.  ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao da Revisao                           ³ Responsavel ³   Data   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Conversao para Protheus                        ³ Robson      ³30.05.00  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ´±±
±±³                                                ³             ³          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function a011ValidCod(cTipCod)

Local cVarGet := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valid os campos de cliente e loja                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTipCod == "C"
   cVarGet := &(ReadVar())

   If Empty(cVarGet)
      ConPad1(,,,If(cTpCliFo=="C","SA1","SA2"))
   Else
      If cTpCliFo == "C"
         dbSelectArea("SA1")
      Else
         dbSelectArea("SA2")
      EndIf
      dbSetOrder(1)
      dbSeek(xFilial()+cCliForn+cCodLoja)
   EndIf

   If cTpCliFo == "C"
      If !SA1->(Eof())
         cCliForn := SA1->A1_COD
         cCodLoja := SA1->A1_LOJA
         cNomeCli := SA1->A1_NOME
         lRet     := .t.
      Else

         cCliForn := Space(06)
         cCodLoja := Space(02)
         cNomeCli := CriaVar("A1_NOME")
         lRet     := .f.
      EndIf
   Else
      If !SA2->(Eof())
         cCliForn := SA2->A2_COD
         cCodLoja := SA2->A2_LOJA
         cNomeCli := SA2->A2_NOME
         lRet     := .t.
      Else
         cCliForn := Space(06)
         cCodLoja := Space(02)
         cNomeCli := CriaVar("A2_NOME")
         lRet     := .f.
      EndIf
   EndIf
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Valida o campo de quantidade com mascara                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If cTipCod $ "QB"
   lRet := .t.

   dbSelectArea("SB1")
   dbSetOrder(1)
   dbSeek(xFilial()+cCodProd)
   
   cQuantPr := StrZero(Val(Left(cQuantPr,At("/",cQuantPr)-1)),At("/",cQuantPr)-1) + "/" + StrZero(Val(Right(cQuantPr,Len(cQuantPr)-At("/",cQuantPr))),Len(cQuantPr)-At("/",cQuantPr))
   nQuantPr := Val(Left(cQuantPr,At("/",cQuantPr)-1)) * If(SB1->B1_QTDUPAD==0,1,SB1->B1_QTDUPAD) + Val(Right(cQuantPr,Len(cQuantPr)-At("/",cQuantPr)))

   If cTipCod == "B" .And. nQuantPr > nSaldoOr
      Help(" ",1,"DS011MAIOR")
      lRet := .f.
      nQuantPr := 0
   EndIf
   
EndIf

Return( lRet )
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Grv152   ³ Autor ³ Octavio Moreira       ³ Data ³ 22/07/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao que efetivamente gera registro no SB6               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico (DISTRIBUIDORES)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³ Conversao para Protheus                  ³ Data ³30.05.00  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function a011Grava1(cAlias, nReg, nOpcx)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa o processo de gravacao do registro                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Begin Transaction

 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pega os 5 custos medios atuais do almoxarifado de processo. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   aCM := PegaCMAtu(cCodProd,cLocProd)
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Seleciona o TES adequado a operacao                          ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cVarTES := "MV_TES"+cTipoMov+"R"
   cVarTES := GetMv(cVarTES)
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Grava o registro no SB6                                      ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   dbSelectArea("SB6")
   Reclock("SB6",.t.)

   SB6->B6_FILIAL   := xFilial("SB6")
   SB6->B6_CLIFOR   := cCliForn
   SB6->B6_LOJA     := cCodLoja
   SB6->B6_PRODUTO  := cCodProd
   SB6->B6_LOCAL    := cLocProd
   SB6->B6_SEGUM    := cSegUMPr
   SB6->B6_DOC      := cDocumen
   SB6->B6_EMISSAO  := dDataMov
   SB6->B6_QUANT    := nQuantPr
   SB6->B6_PRUNIT   := nPrcUnit
   SB6->B6_TES      := cVarTES
   SB6->B6_TIPO     := cTipoMov
   SB6->B6_CUSTO1   := aCM[1] * SB6->B6_QUANT
   SB6->B6_CUSTO2   := aCM[2] * SB6->B6_QUANT
   SB6->B6_CUSTO3   := aCM[3] * SB6->B6_QUANT
   SB6->B6_CUSTO4   := aCM[4] * SB6->B6_QUANT
   SB6->B6_CUSTO5   := aCM[5] * SB6->B6_QUANT
   SB6->B6_DTDIGIT  := dDataMov
   SB6->B6_UM       := cUMProdu
   SB6->B6_QTSEGUM  := ConvUm(cCodProd,nQuantPr,1,2)
   SB6->B6_IDENT    := ProxNum()
   SB6->B6_TPCF     := cTpCliFo
   SB6->B6_SALDO    := SB6->B6_QUANT
   SB6->B6_PODER3   := "R"
   SB6->B6_ORIGLAN  := "AJ"
   MsUnlock()
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Atualiza os acumulados do SB2                                ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   dbSelectArea("SB2")
   dbSetOrder(1)
   dbSeek(xFilial("SB2")+SB6->B6_PRODUTO+SB6->B6_LOCAL)

   If Eof()
      Reclock("SB2",.t.)
      SB2->B2_FILIAL  := xFilial()
      SB2->B2_COD     := SB6->B6_PRODUTO
      SB2->B2_LOCAL   := SB6->B6_LOCAL
   Else
      Reclock("SB2")
   EndIf
   
   If cTipoMov == "E"
      SB2->B2_QNPT := SB2->B2_QNPT + SB6->B6_QUANT
   Else
      SB2->B2_QTNP := SB2->B2_QTNP + SB6->B6_QUANT
   EndIf
   MsUnlock()

End Transaction

Return Nil
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A152Valid³ Autor ³ Robson Alves          ³ Data ³ 15/03/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida o get do cliente/fornecedor.                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico (DISTRIBUIDORES)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³Conversao para Protheus                   ³ Data ³30.05.00  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function a011Valid()

*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
*³ Salva area original.                                         ³
*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAmb := {Alias(), IndexOrd()}	

If cTpCliFo == "C" // Cliente
	dbSelectArea("SA1")
	dbSetOrder(1)
Else // Fornecedor
	dbSelectArea("SA2")
	dbSetOrder(1)
EndIf						

dbSeek(xFilial()+cCliForn+If(!Empty(cCodLoja),cCodLoja,""))

If !(Found())
	OemToAnsi(MsgInfo(If(cTpCliFo == "C","Cliente ","Fornecedor ")+cCliForn+If(!Empty(cCodLoja),"/"+cCodLoja,"")+" nao cadastrado.","Atencao"))
	*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	*³ Restaura area original.                                      ³
	*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea(aAmb[1])
	dbSetOrder(aAmb[2])

	Return( .F. ) 
EndIf	

If cTpCliFo == "C"
	If !Empty(cCodLoja)
		cNomeCli := SA1->A1_NOME		
	EndIf		
	cCodLoja := SA1->A1_LOJA
Else
	If !Empty(cCodLoja)
		cNomeCli := SA2->A2_NOME		
	EndIf		
	cCodLoja := SA2->A2_LOJA
EndIf	

*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
*³ Restaura area original.                                      ³
*ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(aAmb[1])
dbSetOrder(aAmb[2])

Return( .T. )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao	 ³ DESTA153	³ Autor ³ Octavio Moreira       ³ Data ³ 27/07/1999 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao³ Rotina para baixa de registros em poder de terceiros         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico (DISTRIBUIDORES)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Solicit. ³ Nerimar Mendes                                               ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Objetivos³ Faz baixas parciais ou totais de material em/de terceiros,   ³±±
±±³          ³ caracterizando-os atraves do campo B6_ORIGLAN como movimentos³±±
±±³          ³ manuais, de modo a nao serem confundidos com os gerados auto-³±±
±±³          ³ maticamente pelo sistema, inclusive nao interferindo no pro- ³±±
±±³          ³ cessamento original do Siga.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Observ.  ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao da Revisao                           ³ Responsavel ³   Data   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Conversao para Protheus                        ³ Robson      ³30.04.00  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ´±±
±±³                                                ³             ³          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function a011Baixa(cAlias, nReg, nOpcx)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa Variaveis                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//cAlias := "SB6"
Local nOpcao := 0
Local oDlg1,oGet01,oGet02,oGet03,oGet04,oGet05,oGet06,oGet07
Local oGet08,oGet09,oGet10,oGet11,oGet12,oGet13,oGet14

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o movimento posicionado pode sofrer baixas       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !(SB6->B6_SALDO <> 0 .And. SB6->B6_ATEND <> "S" .And. SB6->B6_PODER3 == "R")
   Help(" ",1,"DS011BAIXA")
   Return
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa Campos                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTpCliFo := SB6->B6_TPCF
cCliForn := SB6->B6_CLIFOR
cCodLoja := SB6->B6_LOJA
cCodProd := SB6->B6_PRODUTO
cUMProdu := SB6->B6_UM
cSegUMPr := SB6->B6_SEGUM
cLocProd := SB6->B6_LOCAL
cDocumen := CriaVar("B6_DOC")
dDataMov := dDataBase
dDataOri := SB6->B6_EMISSAO
cTipoMov := SB6->B6_TIPO
nQuantPr := CriaVar("B6_QUANT")
nQuantSc := SB6->B6_QTSEGUM
nPrcUnit := SB6->B6_PRUNIT
nSaldoOr := SB6->B6_SALDO

If cTpCliFo == "C"
   dbSelectArea("SA1")
Else
   dbSelectArea("SA2")
EndIf

dbSetOrder(1)
dbSeek(xFilial()+SB6->B6_CLIFOR+SB6->B6_LOJA)
cNomeCli := If(cTpCliFo=="C",SA1->A1_NOME,SA2->A2_NOME)

dbSelectArea("SB1")
dbSetOrder(1)
dbSeek(xFilial("SB1")+SB6->B6_PRODUTO)

cDescPro := SB1->B1_DESC

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca Picture para Preenchimento da Qtde de Embalagens       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SX3")
dbSetOrder(2)    
dbSeek("B6_QTEMB")
If Eof()
	Help(" ",1,"DS011QTEMB")
Endif

cPictQt  := ALLTRIM(X3_PICTURE)
cQuantPr := Space(AT("/",cPictQt)-4)+"/"+Space(Len(cPictQt)-AT("/",cPictQt))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Tela                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SB6")

DEFINE MSDIALOG oDlg1 FROM 150,000 TO 350,665 TITLE "Baixa de Poder de 3os." PIXEL

//	@ 004,004 to 026,325
	@ 003,008 Say OemToAnsi("Cliente / Fornecedor") SIZE 50,07 OF oDlg1 PIXEL
	@ 012,008 Say OemToAnsi("Tipo:") SIZE 15,07 OF oDlg1 PIXEL
	@ 012,025 MsGet oGet01 Var cTpCliFo When .F. SIZE 10,07 OF oDlg1 PIXEL
	@ 012,040 Say OemToAnsi("Codigo:") SIZE 20,07 OF oDlg1 PIXEL
	@ 012,060 MsGet oGet02 Var cCliForn When .F.  SIZE 36,07 OF oDlg1 PIXEL
	@ 012,100 Say OemToAnsi("/") SIZE 05,07 OF oDlg1 PIXEL
	@ 012,105 MsGet oGet03 Var cCodLoja When .F. SIZE 13,07 OF oDlg1 PIXEL
	@ 012,125 Say OemToAnsi("Nome:") SIZE 15,07 OF oDlg1 PIXEL
	@ 012,145 MsGet oGet04 Var cNomeCli When .F.  SIZE 175,07 OF oDlg1 PIXEL

//	@ 030,004 to 052,325
	@ 029,008 Say OemToAnsi("Produto") SIZE 20,07 OF oDlg1 PIXEL
	@ 038,008 MsGet oGet05 Var cCodProd When .F.  SIZE 60,07 OF oDlg1 PIXEL
	@ 038,085 MsGet oGet06 Var cDescPro When .F. SIZE 115,07 OF oDlg1 PIXEL
	@ 038,205 Say OemToAnsi("UM:") SIZE 10,07 OF oDlg1 PIXEL
	@ 038,220 MsGet oGet07 Var cUMProdu When .F. SIZE 14,07 OF oDlg1 PIXEL
	@ 038,240 Say OemToAnsi("Seg.UM:") SIZE 22,07 OF oDlg1 PIXEL
	@ 038,265 MsGet oGet08 Var cSegUMPr When .F. SIZE 14,07 OF oDlg1 PIXEL
	@ 038,285 Say OemToAnsi("Local:") SIZE 20,07 OF oDlg1 PIXEL
	@ 038,305 MsGet oGet09 Var cLocProd When .F. SIZE 14,07 OF oDlg1 PIXEL

//	@ 056,004 to 078,325
	@ 055,008 Say OemToAnsi("Movimento") SIZE 30,07 OF oDlg1 PIXEL
	@ 064,008 Say OemToAnsi("Docto.:") SIZE 25,07 OF oDlg1 PIXEL
	@ 064,030 MsGet oGet10 Var cDocumen PICTURE "@!" Valid !Empty(cDocumen) SIZE 36,07 OF oDlg1 PIXEL
	@ 064,075 Say OemToAnsi("Data:") SIZE 15,07 OF oDlg1 PIXEL
	@ 064,090 MsGet oGet11 Var dDataMov Valid !Empty(dDataMov) .And. dDataMov >= dDataOri  SIZE 31,07 OF oDlg1 PIXEL
	@ 064,130 Say OemToAnsi("Quant.:") SIZE 20,07 OF oDlg1 PIXEL
//   @ 064,155 MsGet oGet12 Var nQuantPr When SB1->B1_TIPO<>"PV" PICTURE "999999.99" Valid nQuantPr<>0.And.nSaldoOr>=nQuantPr  SIZE 30,07 OF oDlg1 PIXEL
//   @ 064,190 MsGet oGet13 Var cQuantPr When SB1->B1_TIPO=="PV" PICTURE cPictQt Valid a011ValidCod("B") SIZE 30,07 OF oDlg1 PIXEL
   @ 064,155 MsGet oGet12 Var nQuantPr When SB1->B1_QTDUPAD==0 PICTURE "999999.99" Valid nQuantPr<>0.And.nSaldoOr>=nQuantPr  SIZE 30,07 OF oDlg1 PIXEL
   @ 064,190 MsGet oGet13 Var cQuantPr When SB1->B1_QTDUPAD<>0 PICTURE cPictQt Valid a011ValidCod("B") SIZE 30,07 OF oDlg1 PIXEL
	@ 064,230 Say OemToAnsi("Valor:") SIZE 20,07 OF oDlg1 PIXEL
	@ 064,250 MsGet oGet13 Var nPrcUnit PICTURE "9999999.99" SIZE 40,07 OF oDlg1 PIXEL
	@ 064,250 MsGet oGet14 Var nPrcUnit When .F. PICTURE "9999999.99" SIZE 40,07 OF oDlg1 PIXEL
	@ 064,295 Say OemToAnsi("Tipo:") SIZE 15,07 OF oDlg1 PIXEL
	@ 064,310 MsGet oGet14 Var cTipoMov PICTURE "@!" Valid Pertence("ED") SIZE 09,07 OF oDlg1 PIXEL
	@ 064,310 MsGet oGet15 Var cTipoMov When .F. PICTURE "@!" Valid Pertence("ED") SIZE 09,07 OF oDlg1 PIXEL

	DEFINE SBUTTON FROM 085,268 TYPE 1 ACTION (nOpcao := 1,oDlg1:End()) ENABLE OF oDlg1
	DEFINE SBUTTON FROM 085,298 TYPE 2 ACTION (oDlg1:End()) ENABLE OF oDlg1
ACTIVATE MSDIALOG oDlg1 CENTERED

If nOpcao == 1
	A011Grava2(cAlias, nReg, nOpcx)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a integridade da janela                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cAlias)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Grv153   ³ Autor ³ Octavio Moreira       ³ Data ³ 27/07/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao que efetivamente gera registro no SB6               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico (DISTRIBUIDORES)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³                                          ³ Data ³          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A011Grava2(cAlias, nReg, nOpcx)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa o processo de gravacao do registro                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Begin Transaction

 	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pega os 5 custos medios do movimento original               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   nCusto1  := SB6->B6_CUSTO1
   nCusto2  := SB6->B6_CUSTO2
   nCusto3  := SB6->B6_CUSTO3
   nCusto4  := SB6->B6_CUSTO4
   nCusto5  := SB6->B6_CUSTO5
   cIdentB6 := SB6->B6_IDENT
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Baixa o saldo do movimento original                          ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   RecLock("SB6")
   SB6->B6_SALDO := SB6->B6_SALDO - nQuantPr
   If SB6->B6_SALDO == 0
      SB6->B6_ATEND := "S"
   EndIf
   SB6->B6_UENT  := dDataMov
   MsUnlock()
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Seleciona o TES adequado a operacao                          ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   cVarTES := "MV_TES"+cTipoMov+"D"
   cVarTES := GetMv(cVarTES)
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Grava o registro no SB6                                      ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   dbSelectArea("SB6")
   Reclock("SB6",.t.)

   SB6->B6_FILIAL   := xFilial("SB6")
   SB6->B6_CLIFOR   := cCliForn
   SB6->B6_LOJA     := cCodLoja
   SB6->B6_PRODUTO  := cCodProd
   SB6->B6_LOCAL    := cLocProd
   SB6->B6_SEGUM    := cSegUMPr
   SB6->B6_DOC      := cDocumen
   SB6->B6_EMISSAO  := dDataMov
   SB6->B6_QUANT    := nQuantPr
   SB6->B6_PRUNIT   := nPrcUnit
   SB6->B6_TES      := cVarTES
   SB6->B6_TIPO     := cTipoMov
   SB6->B6_CUSTO1   := nCusto1
   SB6->B6_CUSTO2   := nCusto2
   SB6->B6_CUSTO3   := nCusto3
   SB6->B6_CUSTO4   := nCusto4
   SB6->B6_CUSTO5   := nCusto5
   SB6->B6_DTDIGIT  := dDataMov
   SB6->B6_UM       := cUMProdu
   SB6->B6_QTSEGUM  := ConvUm(cCodProd,nQuantPr,1,2)
   SB6->B6_IDENT    := cIdentB6
   SB6->B6_TPCF     := cTpCliFo
   SB6->B6_SALDO    := SB6->B6_QUANT
   SB6->B6_PODER3   := "D"
   SB6->B6_ORIGLAN  := "AJ"
   MsUnlock()
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Atualiza os acumulados do SB2                                ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   dbSelectArea("SB2")
   dbSetOrder(1)
   dbSeek(xFilial("SB2")+SB6->B6_PRODUTO+SB6->B6_LOCAL)

   If Eof()
      Reclock("SB2",.t.)
      SB2->B2_FILIAL  := xFilial()
      SB2->B2_COD     := SB6->B6_PRODUTO
      SB2->B2_LOCAL   := SB6->B6_LOCAL
   Else
      Reclock("SB2")
   EndIf
   
   If cTipoMov == "E"
      SB2->B2_QNPT := SB2->B2_QNPT - SB6->B6_QUANT
   Else
      SB2->B2_QTNP := SB2->B2_QTNP - SB6->B6_QUANT
   EndIf
   MsUnlock()

End Transaction

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ Funcao	 ³ DESTA154	³ Autor ³ Octavio Moreira       ³ Data ³ 28/07/1999 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao³ Rotina para exclusao de registro de poder de terceiros       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico (DISTRIBUIDORES)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Solicit. ³ Nerimar Mendes                                               ³±±
±±³          ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Objetivos³ Exclui movimentos de poder de terceiros, desde que tenham si-³±±
±±³          ³ do gerados pela rotina de manutencao manual. Registros de    ³±±
±±³          ³ baixa podem ser excluidos diretamente, mas os principais so  ³±±
±±³          ³ podem ser excluidos caso nao tenham nenhuma baixa a eles as- ³±±
±±³          ³ sociadas.                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Observ.  ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Descricao da Revisao                           ³ Responsavel ³   Data   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ´±±
±±³                                                ³             ³          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ´±±
±±³                                                ³             ³          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function a011Exclui(cAlias, nReg, nOpcx)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa Variaveis                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//cAlias := "SB6"
Local nOpcao := 0
Local oDlg1,oGet01,oGet02,oGet03,oGet04,oGet05,oGet06,oGet07
Local oGet08,oGet09,oGet10,oGet11,oGet12,oGet13,oGet14

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa Campos                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cTpCliFo := SB6->B6_TPCF
cCliForn := SB6->B6_CLIFOR
cCodLoja := SB6->B6_LOJA
cCodProd := SB6->B6_PRODUTO
cUMProdu := SB6->B6_UM
cSegUMPr := SB6->B6_SEGUM
cLocProd := SB6->B6_LOCAL
cDocumen := SB6->B6_DOC
dDataMov := SB6->B6_EMISSAO
cTipoMov := SB6->B6_TIPO
nQuantPr := SB6->B6_QUANT
nQuantSc := SB6->B6_QTSEGUM
nPrcUnit := SB6->B6_PRUNIT
nSaldoOr := SB6->B6_SALDO

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o movimento posicionado pode sofrer baixas       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (SB6->B6_PODER3 == "R" .And. SB6->B6_SALDO <> SB6->B6_QUANT) .Or. ;
   SB6->B6_ORIGLAN <> "AJ"
   Help(" ",1,"DS011NEXCL")
   Return
EndIf

If cTpCliFo == "C"
   dbSelectArea("SA1")
Else
   dbSelectArea("SA2")
EndIf

dbSetOrder(1)
dbSeek(xFilial()+SB6->B6_CLIFOR+SB6->B6_LOJA)
cNomeCli := If(cTpCliFo=="C",SA1->A1_NOME,SA2->A2_NOME)

dbSelectArea("SB1")
dbSetOrder(1)
dbSeek(xFilial("SB1")+SB6->B6_PRODUTO)

cDescPro := SB1->B1_DESC

cQuantPr := A011QtdEmb("SB6->B6_QUANT")//Desta04

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Tela                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SB6")
DEFINE MSDIALOG oDlg1 FROM 150,000 TO 350,665 TITLE "Exclusao de Poder de 3os." PIXEL

	//@ 004,004 to 026,325
	@ 003,008 Say OemToAnsi("Cliente / Fornecedor") SIZE 50,07 OF oDlg1 PIXEL
	@ 012,008 Say OemToAnsi("Tipo:") SIZE 15,07 OF oDlg1 PIXEL
	@ 012,025 MsGet oGet01 Var cTpCliFo When .F. SIZE 10,07 OF oDlg1 PIXEL
	@ 012,040 Say OemToAnsi("Codigo:") SIZE 20,07 OF oDlg1 PIXEL
	@ 012,060 MsGet oGet02 Var cCliForn When .F. SIZE 36,07 OF oDlg1 PIXEL
	@ 012,100 Say OemToAnsi("/") SIZE 05,07 OF oDlg1 PIXEL
	@ 012,105 MsGet oGet03 Var cCodLoja When .F. SIZE 13,07 OF oDlg1 PIXEL
	@ 012,125 Say OemToAnsi("Nome:") SIZE 15,07 OF oDlg1 PIXEL
	@ 012,145 MsGet oGet04 Var cNomeCli When .F.  SIZE 175,07 OF oDlg1 PIXEL
	@ 012,145 MsGet oGEt04 Var cNomeCli When .F.  SIZE 175,07 OF oDlg1 PIXEL

	//@ 030,004 to 052,325
	@ 029,008 Say OemToAnsi("Produto")  SIZE 20,07 OF oDlg1 PIXEL
	@ 038,008 MsGet oGet05 Var cCodProd When .F.  SIZE 60,07 OF oDlg1 PIXEL
	@ 038,085 MsGet oGet06 Var cDescPro When .F. SIZE 115,07 OF oDlg1 PIXEL
	@ 038,205 Say OemToAnsi("UM:") SIZE 10,07 OF oDlg1 PIXEL
	@ 038,220 MsGet oGet07 Var cUMProdu When .F. SIZE 14,07 OF oDlg1 PIXEL
	@ 038,240 Say OemToAnsi("Seg.UM:") SIZE 22,07 OF oDlg1 PIXEL
	@ 038,265 MsGet oGet08 Var cSegUMPr When .F. SIZE 14,07 OF oDlg1 PIXEL
	@ 038,285 Say OemToAnsi("Local:") SIZE 20,07 OF oDlg1 PIXEL
	@ 038,305 MsGet oGet09 Var cLocProd When .F. SIZE 14,07 OF oDlg1 PIXEL

	//@ 056,004 to 078,325
	@ 055,008 Say OemToAnsi("Movimento") SIZE 30,07 OF oDlg1 PIXEL
	@ 064,008 Say OemToAnsi("Docto.:") SIZE 25,07 OF oDlg1 PIXEL
	@ 064,030 MsGet oGet10 Var cDocumen When .F. SIZE 36,07 OF oDlg1 PIXEL
	@ 064,075 Say OemToAnsi("Data:") SIZE 15,07 OF oDlg1 PIXEL
	@ 064,090 MsGet oGet11 Var dDataMov When .F.  SIZE 31,07 OF oDlg1 PIXEL
	@ 064,130 Say OemToAnsi("Quant.:") SIZE 20,07 OF oDlg1 PIXEL
	@ 064,155 MsGet oGet12 Var nQuantPr  When .F. PICTURE "999999.99" SIZE 30,07 OF oDlg1 PIXEL
	@ 064,190 MsGet oGEt13 Var cQuantPr When .F.  SIZE 30,07 OF oDlg1 PIXEL
	@ 064,230 Say OemToAnsi("Valor:") SIZE 20,07 OF oDlg1 PIXEL
	@ 064,250 MsGet oGet13 Var nPrcUnit PICTURE "9999999.99" SIZE 40,07 OF oDlg1 PIXEL
	@ 064,295 Say OemToAnsi("Tipo:") SIZE 15,07 OF oDlg1 PIXEL
	@ 064,310 MsGet oGet14 Var cTipoMov When .F. PICTURE "@!" Valid Pertence("ED") SIZE 09,07 OF oDlg1 PIXEL

	DEFINE SBUTTON FROM 085,268 TYPE 1 ACTION (nOpcao := 1,oDlg1:End()) ENABLE OF oDlg1
	DEFINE SBUTTON FROM 085,298 TYPE 2 ACTION (oDlg1:End()) ENABLE OF oDlg1	
ACTIVATE MSDIALOG oDlg1 CENTERED

If nOpcao == 1
	a011Grava3(cAlias, nReg, nOpcx)
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a integridade da janela                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cAlias)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ Grv154   ³ Autor ³ Octavio Moreira       ³ Data ³ 28/07/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao que efetivamente exclui o registro do SB6           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico (DISTRIBUIDORES)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³ Conversao para Protheus                  ³ Data ³ 31.05.00 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function a011Grava3(cAlias, nReg, nOpcx)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicializa o processo de gravacao do registro                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Begin Transaction

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Se for um movimento de baixa, estorna o saldo do original    ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   dbSelectArea("SB6")
   nRegAtu := Recno()

   If SB6->B6_PODER3 == "D"
      cIdentB6 := SB6->B6_IDENT
      cCliente := SB6->B6_CLIFOR
      cLojaCli := SB6->B6_LOJA
      cProduto := SB6->B6_PRODUTO

      dbSetOrder(1)
      dbSeek(xFilial("SB6")+cProduto+cCliente+cLojaCli+cIdentB6)

      While !Eof() .And. B6_FILIAL+B6_PRODUTO+B6_CLIFOR+B6_LOJA+B6_IDENT==xFilial()+;
            cProduto+cCliente+cLojaCli+cIdentB6

         If B6_PODER3 == "R"
            RecLock("SB6")
            SB6->B6_SALDO := SB6->B6_SALDO + nQuantPr
            SB6->B6_ATEND := " "
            MsUnlock()
            Exit
         EndIf

         dbSkip()
      End
   EndIf

   dbSelectArea("SB6")
   dbGoto(nRegAtu)
   
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Atualiza os acumulados do SB2                                ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   dbSelectArea("SB2")
   dbSetOrder(1)
   dbSeek(xFilial("SB2")+SB6->B6_PRODUTO+SB6->B6_LOCAL)

   If Eof()
      Reclock("SB2",.t.)
      SB2->B2_FILIAL  := xFilial()
      SB2->B2_COD     := SB6->B6_PRODUTO
      SB2->B2_LOCAL   := SB6->B6_LOCAL
   Else
      Reclock("SB2")
   EndIf
   
   If cTipoMov == "E"
      SB2->B2_QNPT := SB2->B2_QNPT - SB6->B6_QUANT
   Else
      SB2->B2_QTNP := SB2->B2_QTNP - SB6->B6_QUANT
   EndIf
   MsUnlock()

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Deleta o registro no SB6                                     ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   dbSelectArea("SB6")
   Reclock("SB6")
   dbDelete()
   MsUnlock()


End Transaction

Return Nil
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ DESTA04  ³ Autor ³Andrea Marques Federson³ Data ³ 30/06/99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Inicializador Padrao Qtde Unidades x Qtde Embalagem        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Especifico (DISTRIBUIDORES)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Revis„o  ³Conversao para Protheus.                  ³ Data ³31.05.00  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A011QtdEmb(cCpo)

Local aAmb := {Alias(),IndexOrd()}

IF INCLUI
	cQTDEMB := ""
ELSE
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ QUALQUER ALTERA€ÇO NOS CµLCULOS ABAIXO RELACIONADOS PRECISA  ³
   //³ SER REPLICADA NO PROGRAMA DESTA12.PRW !!!                    ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa Variaveis                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cCampo  := cCpo							 // Parametro ExecBlock (Campo)
	cProd:= SUBST(cCampo,1,8)+If(Subs(cCampo,6,2)=="B6","PRODUTO","COD")
	cCod    := &(cProd)                // Produto
	nQuant  := &(cCampo)						 // Quantidade
	cQTDEMB := ""

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona Cadastro de Produtos                               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbselectarea ("SB1")
	dbsetorder(1)
	dbseek(xFilial("SB1") + cCod)	
	If eof()
		HELP(" ",1,"REGNOIS")	
	ELSE
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica o Tipo de Produto e Calcula Qtde.em Embalagens      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//      IF SB1->B1_TIPO == "PV"                 
      IF SB1->B1_QTDUPAD <> 0                  
			cBusca   := ALLTRIM(SUBST(cCAMPO,6,3))+"QTEMB"
			dbSelectArea("SX3")
			dbSetOrder(2)    
			dbSeek(cBusca)
			If EOF()
				Help(" ",1,"A260X3")
			ENDIF
			cPict 	 := ALLTRIM(X3_PICTURE)
         nPOS1    := AT("/",cPict)-3
         nPOS2    := LEN(cPict)-3
			nPOS3    := nPOS2 - nPOS1
			nQTD1    := INT(nQuant / SB1->B1_QTDUPAD)
			nQTD2    := INT(nQuant % SB1->B1_QTDUPAD)
			cQTDEMB  := STRZERO(nQTD1,nPOS1-1)+"/"+STRZERO(nQTD2,nPOS3)
		ENDIF
	ENDIF
ENDIF

dbSelectArea(aAmb[1])
dbSetOrder(aAmb[2])
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorna Quantidade em Formato Embalagem "9999/999"           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(cQTDEMB)				

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Marco Bianchi         ³ Data ³01/09/2006³±±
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
     
Private aRotina := {	{ "Pesquisar" ,"AxPesqui"   , 0 , 1,0,.F.},;	
							{ "Visualizar",'a011Visu'   , 0 , 2,0,NIL},;	//EXECBLOCK("DESTA151",.F.,.F.)'
							{ "Incluir"   ,'a011Inclui' , 0 , 3,0,NIL},;	//EXECBLOCK("DESTA152",.F.,.F.)'
							{ "Baixar"    ,'a011Baixa'  , 0 , 4,0,NIL},;	//EXECBLOCK("DESTA153",.F.,.F.)'
							{ "Excluir"   ,'a011Exclui' , 0 , 5,0,NIL} }	//EXECBLOCK("DESTA154",.F.,.F.)'


If ExistBlock("OM011MNU")
	ExecBlock("OM011MNU",.F.,.F.)
EndIf

Return(aRotina)
