#INCLUDE "SM2A130.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"
#include "isamqry.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM2A130  ³ Autor ³  Daniel A.M.Moreira   ³ Data ³ 03.10.08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta o arquivo de cotacoes a partir das solicitacoes de     ³±±
±±³          ³compra em aberto.                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function SM2A130
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aArea			:= GetArea()
Local nCntFor		:= 0
Local aGrupo		:= {}
Local cGrupComp 	:= ""
Local cFiltroSC1	:= ""
Local cQuerySC1		:= ""
Local cQueryGrp		:= ""
Local cAuxFil   	:= ""
Local lFiltra		:= .F.
Local aIndexSC1		:= {}
Local aCores    	:= {}
Local aCoresNew 	:= {}
Local aPerg         := {}
Local aCampos 		:=	{{ "C1_OK"    ,, " "         		 , " "  },;
						 { "C1_NUMSOL"  ,, STR0046     , "@!" },; //"Solicitação"
					 	 { "C1_CODPROD" ,, STR0047 	 	 , "@!" },; //"Produto"
					 	 { "C1_DESCRI"  ,, STR0048 	 	 , "@!" },; //"Descrição"
					 	 { "C1_QUANT"   ,, STR0018  	 , FieldDic('C1_QUANT',SD_FPICTURE,'SC1') } } //"Quantidade"
					 	 					 	 
Local cMarca        
Local lRet			:= .T.
Local oDados     := If(Type("__xDados") <> "U", __xDados, SmRestContent())
Local lRestCall := !Empty(oDados)
Local nX
Local aChaveItemSc
Local cChaveItemSc
Local aSupplier := {}

PRIVATE bFiltraBrw:= {|| {"","","",""}}
PRIVATE cCadastro := STR0049 //"Solicitações"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa      ³
//³ ----------- Elementos contidos por dimensao ------------     ³
//³ 1. Nome a aparecer no cabecalho                              ³
//³ 2. Nome da Rotina associada                                  ³
//³ 3. Usado pela rotina                                         ³
//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
//³    2 - Simplesmente Mostra os Campos                         ³
//³    3 - Inclui registros no Bancos de Dados                   ³
//³    4 - Altera o registro corrente                            ³
//³    5 - Remove o registro corrente do Banco de Dados          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE aRotina := MenuDef()

//Abre o Video Treinamento da rotina
M2A130Video(.F.)

Aadd(aPerg,{"M2A130","01","Dt Emissao Inicial    ?","¿A Fecha Emision       ?","Initial Issue Date    ?","mv_ch1","D",8,0,0,"G"," ","mv_par01"," "," "," ","'01/01/02'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M2A130","02","Dt Emissao Final      ?","¿A Fecha Emision       ?","Final Issue Date      ?","mv_ch2","D",8,0,0,"G"," ","mv_par02"," "," "," ","'31/12/05'"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M2A130","03","Num.dias p/ validade  ?","¿Num. dias p/ validez  ?","Nr.of Days for Val.   ?","mv_ch3","N",3,0,0,"G"," ","mv_par03"," "," "," ","10 "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M2A130","04","Solicitacao De        ?","¿De Solicitud          ?","From request          ?","mv_ch4","C",6,0,0,"G"," ","mv_par04"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M2A130","05","Solicitacao Ate       ?","¿A Solicitud           ?","To request            ?","mv_ch5","C",6,0,0,"G"," ","mv_par05"," "," "," ","ZZZZZZ"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})
Aadd(aPerg,{"M2A130","06","Altera Amar.ProdXForn ?","¿Altera Amar.ProdXForn ?","Altera Amar.ProdXForn ?","mv_ch6","N",1,0,2,"C"," ","mv_par06","Sim","Si","Yes",""," ","Não","No","No"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "})

CreateSX1(aPerg)

If lRestCall .Or. Pergunte("M2A130",.T.)
	If lRestCall
		MV_PAR01 := Stod(oDados[#"iniIssueDate"])
		MV_PAR02 := Stod(oDados[#"endIssueDate"])
		MV_PAR03 := Val(cValToChar(oDados[#"daysToExpiration"]))
		MV_PAR04 := oDados[#"iniPurchaseRequestId"] // SC De
		MV_PAR05 := oDados[#"endPurchaseRequestId"] // SC Até
		MV_PAR06 := Val(cValToChar(oDados[#"changeBindingProductxSupplier"]))
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega as perguntas selecionadas                            ³
	//³                                                              ³
	//³ mv_par01 // data de emissao inicial                          ³
	//³ mv_par02 // data de emissao final                            ³
	//³ mv_par03 // Num.dias p/validade                              ³
	//³ mv_par04 // Solicitação De                                   ³
	//³ mv_par05 // Solicitação Até                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Posiciona Registros                                                     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SC1")
	dbSetOrder(1)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Montagem do Filtro                                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cFiltroSC1+= "C1_FILIAL=='"+xFilial("SC1")+"' "
	cFiltroSC1+= ".And. C1_NUMSOL >= '"+MV_PAR04+"' "
	cFiltroSC1+= ".And. C1_NUMSOL <= '"+MV_PAR05+"' "
	cFiltroSC1+= ".And. Dtos(C1_DATPRF)>='"+Dtos(MV_PAR01)+"' "
	cFiltroSC1+= ".And. Dtos(C1_DATPRF)<='"+Dtos(MV_PAR02)+"' "
	cFiltroSC1+= ".And. EMPTY(C1_COTACAO) .And. C1_QUJE < C1_QUANT "//.And. C1_APROV $ ' ,L'"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Realiza filtragem                                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	//bFiltraBrw := {|x| FilBrowse("SC1",@aIndexSC1,@cFiltroSC1) }
	bFiltraBrw := {|x| IIf(x==Nil,FilBrowse("SC1",@aIndexSC1,@cFiltroSC1),{cFiltroSC1,cQuerySC1,cAuxFil,aIndexSC1}) }
	
	If lRestCall
		Set Filter To &cFiltroSC1
		dbGotop()
	Else
		Eval(bFiltraBrw)
		dbGotop()	
	Endif

	cMarca        := GetMark()
	
	If lRestCall .Or. !SC1->(Eof())
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Endereca a funcao de MarkBrowse                              ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !lRestCall
			MarkBrowse("SC1",cCadastro,aRotina,"C1_OK",,aCampos,.T.,cMarca,"A130AllMark('"+cMarca+"')",,,)
		Else
			If !SC1->(Eof())
				cMarca        := GetMark()
			    // Marco as cotações que devem ser processadas
				For nX := 1 To Len(oDados[#"purchaseRequestItemIds"])
					aChaveItemSc := oDados[#"purchaseRequestItemIds"][nX][#"purchaseRequestItemId"]
					aChaveItemSc := SmParentKey(aChaveItemSc,"PurchaseRequestItem")
					cChaveItemSc := Pad(aChaveItemSc[1],Len(SC1->C1_NUMSOL))+;
									  Pad(aChaveItemSc[2],Len(SC1->C1_ITEM))+;
									  Pad(aChaveItemSc[3],Len(SC1->C1_CODPROD))
					// Numero SC, Item SC e Produto
					Aadd(aSupplier, { cChaveItemSc, oDados[#"purchaseRequestItemIds"][nX][#"supplierIds"] } )
					If SC1->(DbSeek(xFilial("SC1") + cChaveItemSc))
						If SC1->C1_DATPRF >= MV_PAR01 .And.;
							SC1->C1_DATPRF <= MV_PAR02 .And.;
							EMPTY(SC1->C1_COTACAO) .And. SC1->C1_QUJE < SC1->C1_QUANT
							If RecLock("SC1",.F.)
								SC1->C1_OK := cMarca
								MsUnlock()
							Endif
						Endif
					Else
						HELP(2,"","Item da solicitação de compra não encontrado","Verifique os parâmetros enviados") //"Não existem registros com o filtro informado"###"Verifique os parâmetros da rotina"
						lContinua := .F.
						lRet := .F.
						Exit
					Endif
				Next
				If lRet
					lRet := A130Gera(,,,cMarca,,lRestCall,oDados,aSupplier,cFiltroSC1)
			   Endif
			Else
				HELP(2,"",STR0050,STR0051) //"Não existem registros com o filtro informado"###"Verifique os parâmetros da rotina"
				lContinua := .F.
				lRet := .F.
			Endif			    
		Endif	
	Else
		HELP(2,"",STR0050,STR0051) //"Não existem registros com o filtro informado"###"Verifique os parâmetros da rotina"
		lContinua := .F.
		lRet := .F.
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Restaura as condicoes de Entrada                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	EndFilBrw("SC1",aIndexSC1)

EndIf

dbSelectArea("SC1")
dbClearFilter()
RetIndex("SC1")

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M2A130Video(lForce)
Faz chamada ao youtube abrindo o vídeo de treinamento da rotina

@Param lForce, lógico, Se .T. força a abertura do vídeo sem a verificar a tabela USRWIZ

@author Rafael Machado
@since 25/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function M2A130Video(lForce)
Local aPage := {}

Default lForce     := .F.

aPage:= {STR0003, "SMWIZARDCOMPONENT", "001",{ ;
			{"URL", "www.youtube.com/embed/VQjCAG1SPq0"},;
			{"SHARE","http://www.youtube.com/watch?v=VQjCAG1SPq0"},;
			{"FORCE",lForce}}}

WizVideo(aPage)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A130LinOk ³ Autor ³Daniel A.M. Moreira    ³ Data ³ 03.10.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao da Linha Ok                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Expressao Logica                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function A130LinOk()

Local nPosForn :=ASCAN(aHeader,{|x|x[2] = "A5_FORNECE"})
Local lRet		:= .T.
Local nx		:= 0
Local lDeleted	:= .T.
Local lContinua := .T.

If ( oGetGrd:nAt == 1 .And. Empty(aCols[oGetGrd:nAt][nPosForn]) )
	lRet := .T.
	lContinua := .F.
EndIf
If ValType(aCols[oGetGrd:nAt,Len(aCols[oGetGrd:nAt])]) == "L"
	lDeleted := aCols[oGetGrd:nAt,Len(aCols[oGetGrd:nAt])]      /// Se esta Deletado
EndIf
If !lDeleted .And. lContinua
	
	If Empty(aCols[oGetGrd:nAt][nPosForn])
		HELP(2,"OBRIGAT",STR0063) //"O campo Fornecedor (A5_FORNECE) não foi preenchido"
		lRet := .F.
	EndIf
	
	dbSelectArea("SA1")
	dbSetOrder(1)
	If lRet .And. !MsSeek(xFilial("SA1")+aCols[oGetGrd:nAt][nPosForn])
		Help(2,"REGNOIS",STR0064) //"Não existe registro relacionado ao código de Fornecedor"
		lret := .F.
	EndIf
	
	For nx := 1 to (Len(aCols)-1)
		If ValType(aCols[nx,Len(aCols[nx])]) == "L"
			lDeleted := aCols[nx,Len(aCols[nx])]      /// Se esta Deletado
		End
		If aCols[nx][nPosForn] == aCols[oGetGrd:nAt][nPosForn] .And. !lDeleted .And. nx != oGetGrd:nAt
			Help (2,"A130FOR",STR0065) //"Já existe uma linha com esse Fornecedor"
			lret := .F.
		EndIf
	Next

EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A130TudOk ³ Autor ³Daniel A.M.Moreira     ³ Data ³ 03.10.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao da TudoOk                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Expressao Logica                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A130TudOk()

Local lRet := .T.
Local nx
Local nPosForn :=ASCAN(aHeader,{|x|x[2] = "A5_FORNECE"})

For nx := 1 to Len(aCols)
	If ValType(aCols[nx,Len(aCols[nx])]) == "L"
		lDeleted := aCols[nx,Len(aCols[nx])]      /// Se esta Deletado
	EndIf
	If !lDeleted
		If (Empty(aCols[nx][nPosForn]) ) .Or. (!Empty(aCols[nx][nPosForn]))
			lRet := .F.
		EndIf
	EndIf
next
If !lRet
	Help("  ",1,"OBRIGAT")
EndIf
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A130FORNEC³ Autor ³Daniel A.M. Moreira    ³ Data ³ 06.10.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida linha da GetDados na selecao dos Fornecedores.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A130Fornece()

Local lRet := .T.
Local nxI  := 0
Local nPosForn :=	ASCAN(aHeader,{|x|x[2] = "A5_FORNECE"})

//aHeader :
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ 1 --> Codigo do Fornecedor                                   ³
//³ 2 --> Nome                                                   ³
//³ 3 --> Critica                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

dbSelectArea("SA1")
dbSetOrder(1)
If MsSeek(xFilial("SA1")+M->A5_FORNECE)
	If SA1->A1_FORNEC == "N"	
		Help(2,"OBRIGAT",STR0052,STR0053) //"Pessoa não é um fornecedor"###"Informe um Fornecedor"
		lRet := .F.
	EndIf
Else
	Help(2,"VALIDA",STR0054,STR0055) //"Fornecedor inexistente"###"Informe um Fornecedor válido"
	lRet := .F.
EndIf

//Verifico se já existe o fornecedor informado no Grid
For nxI:=1 To Len(aCols)
	If n <> nxI
		If M->A5_FORNECE == aCols[nxI][nPosForn]
			Help(2,"VALIDA",STR0056,STR0055) //"Fornecedor já informado na tela"###"Informe um Fornecedor válido"
			lRet := .F.			
		EndIf		
	EndIf
Next nxI

If ( lRet )
	aCols[n][ASCAN(aHeader,{|x|x[2] == "_CRITICA"})] := STR0057 //"INCLUSÃO DE FORNECEDOR MANUAL"
	aCols[n][ASCAN(aHeader,{|x|x[2] == "_NOME"})] := SA1->A1_NOME
EndIf

Return lRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A130Lock  ³ Autor ³Daniel A.M. Moreira    ³ Data ³ 03.10.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Tratamento do Bloqueio da Geracao das Cotacoes              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Indica se foi possivel efetuar o travamento          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpL1: Indica se a operacao eh de bloqueio ou nao           ³±±
±±³          ³ExpA2: Locks dos grupos de compra                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A130Lock( lTrava , aLocks )

Local aArea		:= GetArea()
Local lRetorno  := .F.
Local nLimite   := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona no SX6 para efetuar o Travamento                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea( "SX6" )
DbSetorder( 1 )
If ( !MsSeek( xFilial("SC4")+"MV_LOCKCT",.F. ) )
	RecLock( "SX6",.T. )
	SX6->X6_FIL     :=  xFilial("SC4")
	SX6->X6_VAR     := "MV_LOCKCT"
	SX6->X6_TIPO    := "C"
	SX6->X6_DESCRIC := STR0035 //"Controle de Geracao de Cotacoes por Filial"
	MsUnLock()
EndIf
If ( lTrava )
	While ( !lRetorno .And. nLimite <= 5 )
		lRetorno := MsRLock()
		If ( !lRetorno )
			nLimite++
			Inkey(nLimite)
		EndIf
	EndDo
	If ( !lRetorno )
		HELP(" ",1,"A130NGERA")
	EndIf
Else
	MsRUnLock()
EndIf

RestArea(aArea)

Return( lRetorno )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A130Gera  ³ Autor ³Daniel A.M.Moreira     ³ Data ³03.10.08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gera Cotacoes atraves da Solicitacoes marcadas              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cExpC1: Alias do Arquivo                                    ³±±
±±³          ³cExpC2: Campo do Arquivo                                    ³±±
±±³          ³cExpN3: Opcao selecionada                                   ³±±
±±³          ³cExpC4: Marca realizada no campo                            ³±±
±±³          ³cExpL5: Indica se a marca esta invertida                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A130Gera(cAlias,cCampo,nOpcE,cMarca,lInverte,lRestCall,oDados,aSupplier,cFiltroPar)

Local aArea		  := GetArea()
Local aLocks      := {}
Local dValidade	  := dDataBase
Local nDiasVal    := MV_PAR03
Local lRet		  := .F.

Default lRestCall := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se nenhum outro usuario esta gerando cotacao.                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ( A130Lock(.T.,@aLocks) )

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Calcula a Data de Validade da Cotacao                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While ( nDiasVal > 0 )
		If ( Dow(dValidade)!=1 .And. Dow(dVAlidade)!=7 ) //Sabado ou Domingo
			nDiasVal--
		EndIf
		dValidade ++
	EndDo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Inicia o Processamento de geracao das cotacoes                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lRestCall
		Processa({|lEnd| lRet := a130Proces(dValidade,lRestCall)})
	Else
		lRet := a130Proces(dValidade,lRestCall,cMarca,oDados,aSupplier,cFiltroPar)
	Endif	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Desbloqueia a geracao de Cotacao                                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	A130Lock(.F.,aLocks)
EndIf

RestArea(aArea)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso nenhuma ordem esteja selecionada, seleciona a ordem 1   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty( SC1->( IndexOrd() ) )
	SC1->( dbSetOrder( 1 ) )
EndIf 	

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A130Proces³ Autor ³Daniel A.M.Moreira     ³ Data ³06.10.08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Rotina de processamento da solicitacoes de compra que devem ³±±
±±³          ³gerar cotacao.                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³³ExpD1: Data de Validade da Cotacao                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A130Proces(dValidade,lRestCall,cMarca,oDados,aSupplier,cFiltroPar)

Local aArea		:= GetArea()
Local aAreaSC1  := SC1->(GetArea())
Local aRegSC	:= {}
Local aSC4Num	:= {}
Local aFiltro   := If(lRestCall, {cFiltroPar}, Eval(bFiltraBrw,1))
Local aStruSC1  := SC1->(dbStruct())
Local aQuebra   := {}
Local cFiltro	:= aFiltro[1]
Local cQuery	:= ""
Local cAliasSC1 := "SC1"
Local cAliasSC4 := "SC4"
Local cIndex	:= ""
Local cKey		:= ""
Local cQuebra	:= ""
Local cNumCot	:= ""
Local cItem		:= ""
Local cIdent	:= ""
Local nIndex	:= 0
Local nQtdSC	:= 0
Local nCntFor	:= 0
Local nRegSC4   := 0
Local lProcessa	:= .F.
Local lQuery	:= .F.
Local lLast     := .F.
Local bQuebra	:= {|| C1_CODPROD+C1_DESCRI+Dtos(C1_DATPRF)}
Local aScMono   := {}
Local cNumScs   := ""
Local nX := 0
Local lPrdxForn := .T.
Local lRet		:= .T.
Local cPesq		:= ""
Local lInvertido := .F.

Default lRestCall := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica a melhor ordem de processamento                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lRestCall .Or. ( ThisInv() )
	cKey := "C1_FILIAL+C1_CODPROD+C1_DESCRI+DTOS(C1_DATPRF)"
	lInvertido := .T.
Else
	cKey := "C1_FILIAL+C1_OK+C1_CODPROD+C1_DESCRI+DTOS(C1_DATPRF)"
	lInvertido := .F.
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta a Query para Processamento das SCs                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SC1")

If ( Empty(cFiltro) )
	cFiltro := "C1_FILIAL=='"+xFilial("SC1")+"'"
EndIf

cFiltro += ".And.Dtos(C1_DATPRF)>='"+Dtos(MV_PAR01)+"'"
cFiltro += ".And.Dtos(C1_DATPRF)<='"+Dtos(MV_PAR02)+"'"

If ( !"C1_COTACAO"$cFiltro )
	cFiltro += ".And.C1_COTACAO=='"+Space(Len(SC1->C1_COTACAO))+"'.And.C1_QUJE<C1_QUANT"//.And.C1_APROV$' ,L'"
EndIf

cIndex := CriaTrab(,.F.)
dbSelectArea("SC1")
IndRegua("SC1",cIndex,cKey,,cFiltro,STR0006) //"Selecionando Registros..."
nIndex := RetIndex("SC1")
#IFNDEF TOP
	dbSetOrder(1)
	Eval(bFiltraBrw)
	nIndex += Len(aFiltro[4])
	dbSetIndex(cIndex+OrdBagExt())
#ENDIF
dbSelectArea("SC1")
dbSetOrder(nIndex+1)

If lInvertido
	cPesq := ""
Else
	cPesq := If(lRestCall,cMarca,ThisMark())
Endif
	
MsSeek(xFilial("SC1")+cPesq)

If !lRestCall
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta a Query para Processamento das SCs                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ProcRegua(SC1->(LastRec()))
Endif

While ( !Eof() .And. (cAliasSC1)->C1_FILIAL	== xFilial("SC1") .And.;
		((lRestCall .And. (cAliasSC1)->C1_OK == cMarca) .Or. (ThisMark() == (cAliasSC1)->C1_OK .Or. lInvertido)))
		
	If  (lRestCall .And. (cAliasSC1)->C1_OK == cMarca) .Or.;
		( IsMark("C1_OK",ThisMark(), ThisInv() ) ) 
		nQtdSC += ( (cAliasSC1)->C1_QUANT - (cAliasSC1)->C1_QUJE )
		aadd(aRegSC,(cAliasSC1)->(IIf(lQuery,SC1RECNO,RecNo())))
	EndIf
	
	dbSelectArea(cAliasSC1)
	cQuebra := Eval(bQuebra)
	
	dbSkip()
	If !lRestCall 
		IncProc()
	Endif	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Testa a quebra da solicitacao de compra                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ( cQuebra != (cAliasSC1)->(Eval(bQuebra)) .Or. Len(aRegSC)>4000 )
		If ( !Empty(cQuebra) .And. nQtdSC > 0)
			If ( lRet := a130Grava(aRegSC,nQtdSC,dValidade,@cNumCot,@cItem,@cIdent,@aQuebra,@lPrdxForn,lRestCall,oDados,aSupplier) )
				If ( aScan(aSc4Num,cNumCot)==0 )
					aadd(aSc4Num,cNumCot)
				EndIf
			EndIf
			aRegSC := {}
			nQtdSc := 0
		EndIf
	EndIf
EndDo

If !lPrdxForn
	If !lRestCall
		Aviso(STR0058,STR0031,{STR0030}, 2) //"Atenção"###"As solicitações de compras que não geraram cotações, não possuem amarração Produto/Grupo X Fornecedor. Verifique o cadastro de amarração."###"OK"
	Endif	
Endif

If ( lQuery )
	dbSelectArea(cAliasSC1)
	dbCloseArea()
	dbSelectArea("SC1")
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Restaura o SC1                                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SC1")
	dbClearFilter()
	RetIndex("SC1")
	Ferase(cIndex+OrdBagExt())
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera Nro Sequencial dos Itens                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nCntFor := 1 To Len(aSC4Num)
	cItem := StrZero(1,Len(SC4->C4_ITEM))	
	dbSelectArea("SC4")
	dbSetOrder(1)
	dbSeek(xFilial("SC4")+aSC4Num[nCntFor])

	Begin Transaction
		lLast := .F.
		While ( !Eof() .And. xFilial("SC4") 	== (cAliasSC4)->C4_FILIAL .And.;
				aSC4Num[nCntFor]	== (cAliasSC4)->C4_NUMCOT )

			cQuebra := (cAliasSC4)->C4_FORNECE
			If ( !lQuery )
				dbSelectArea("SC4")
				dbSkip()
				If !(!Eof() .And. xFilial("SC4") 	== (cAliasSC4)->C4_FILIAL .And.;
						aSC4Num[nCntFor]	== (cAliasSC4)->C4_NUMCOT)
					lLast := .T.
				EndIf
				nRegSC4 := SC4->(RecNo())
				dbSkip(-1)
			Else
				SC4->(MsGoto((cAliasSC4)->SC4RECNO))
			EndIf
			RecLock("SC4")
			SC4->C4_ITEM := cItem
			MsUnLock()

			If ( !lQuery )
				//MaAvalCOT("SC4",1,,,,,lLast) VER DANIEL
				SC4->(MsGoto(nRegSC4))
			Else
				(cAliasSC4)->(dbSkip())
				//MaAvalCOT("SC4",1,,,,,(cAliasSC4)->(Eof()))
			EndIf
			If ( cQuebra != (cAliasSC4)->C4_FORNECE )
				cItem := StrZero(1,Len(SC4->C4_ITEM))
			Else
				cItem := Soma1(cItem,Len(SC4->C4_ITEM))
			EndIf
			dbSelectArea(cAliasSC4)
		EndDo
	End Transaction
	If ( lQuery )
		dbSelectArea(cAliasSC4)
		dbCloseArea()
		dbSelectArea("SC4")	
	EndIf
Next nCntFor


If ( bFiltraBrw != Nil )
	dbSelectArea("SC1")
	dbSetOrder(1)
	Eval(bFiltraBrw)
EndIf

RestArea(aAreaSc1)
RestArea(aArea)

If lRestCall .And. lRet
	cJson := '{"message":' + SmTrimJson("Cotaçõe(s) gerada(s) com sucesso")
	cJson += ',"quotationIds": [ ' 
	For nX := 1 To Len(aSC4Num)
		If nX > 1
			cJson += ','
		EndIf
		cJson += '{"id":' + SmTrimJson(aSC4Num[nX]) + '}'
	Next
	cJson += ']'
	cJson += '}'
	SmRestResponse(cJson)
Endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³GetNumSC4 ³ Autor ³Daniel A.M.Moreira     ³ Data ³ 03.10.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Inicializa o Numero das Cotacoes de Compra                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Numero da Cotacao de Compra                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³lConfirma : Confirma a utilizacao do Numero                 ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GetNumSC4(lConfirma)

Local aArea	   := GetArea()
Local aAreaSC4 := SC4->(GetArea())
Local cNumCot  := GetSx8Num("SC4","C4_NUMCOT")
Local nSaveSX8 := GetSX8Len()

lConfirma := IIf(lConfirma==Nil,.F.,lConfirma)

dbSelectArea("SC4")
dbSetOrder(1)                
While .T.
	SC4->(dbSeek(xFilial("SC4")+cNumCot))
	If SC4->(Eof())
		ConfirmSX8()
		Exit
	EndIf
	cNumCot := GetSx8Num("SC4","C4_NUMCOT")
	ConfirmSX8()
EndDo               

/*While ( SC4->(MsSeek(xFilial("SC4")+cNumCot)) )
	While ( GetSX8Len() > nSaveSX8 )
		ConfirmSX8()
	EndDo                                  	
	cNumCot := GetSx8Num("SC4","C4_NUMCOT")
EndDo   */

/*If ( lConfirma )
	While ( GetSX8Len() > nSaveSX8 )
		ConfirmSx8()
	EndDo	
EndIf*/

RestArea(aAreaSC4)
RestArea(aArea)

Return(cNumCot)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A130UlForn³ Autor ³Daniel A.M.Moreira     ³ Data ³03.10.08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Localizar os ultimos fornecimentos de um Produto            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpA1: Array com os ultimos fornecimentos                   ³±±
±±³          ³       [1] Codigo do Fornecedor                             ³±±
±±³          ³       [2] Loja do Fornecedor                               ³±±
±±³          ³       [3] Emissao da Nota Fiscal                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Numero de Fornecedores a serem avaliados             ³±±
±±³          ³ExpC2: Codigo do Produto                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A130UlForn(cProduto)

Local aArea		:= GetArea()
Local aAreaSD1 := SD1->(GetArea())
Local aUltFor	:= {}

dbSelectArea("SA5")
dbSetOrder(2)
MsSeek(xFilial("SA5")+cProduto)

While ( !Eof() .And. SA5->A5_PRODUTO == cProduto )

	AADD(aUltFor,{SA5->A5_FORNECE, , })
	
	SA5->(dbSkip())
EndDo

RestArea(aAreaSD1)
RestArea(aArea)

Return(aUltFor)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A130Grava ³ Autor ³Daniel A.M.Moreira     ³ Data ³03.10.08  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Efetua a Gravacao das Cotacoes                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ExpL1: Indica se efetuou a gravacao                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±³          ³ExpA1: Array com as cotacoes a serem consideradas           ³±±
±±³          ³ExpN2: Numero de Fornecedores a serem escolhidos            ³±±
±±³          ³ExpD3: Data de Validade da Cotacao                          ³±±
±±³          ³ExpC4: Numero da Cotacao  [Referencia]                      ³±±
±±³          ³ExpC5: Item da Cotacao    [Referencia]                      ³±±
±±³          ³ExpC6: Identificador da Cotacao [Referencia]                ³±±
±±³          ³ExpC7: Controle de quebra da cotacao                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao Efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A130Grava(aSCs,nQtdSC,dValidade,cNumCot,cItem,cIdent,aQuebra,lPrdxForn,lRestCall,oDados,aSupplier)

Local aArea			:= GetArea()
Local aAreaSC1		:= SC1->(GetArea())
Local aAreaSB1		:= SB1->(GetArea())
Local aAreaSA5		:= SA5->(GetArea())
Local aStruSA5		:= SA5->(dbStruct())
Local aFornec		:= {}
Local aFornecAux	:= {}
Local aUltFor		:= {}
Local aAlter		:= {}
Local aDelItems   := {}
Local nCntFor		:= 0
Local nOpcA			:= 0
Local nCont			:= 0
Local nSaveSX8      := GetSX8Len()
Local lContinua		:= .T.
Local lGravou		:= .F.
Local lQuery		:= .F.
Local cQuery		:= ""
Local cAliasSA5		:= "SA5"
Local cCodTab       := ""
Local oDlg
Local oGet
Local aButtons      :={},nInd
Local nUsado        := 0
Local nX            := 0
Local aHeadUser     := {}
Local aColsUser     := {}
Local oScroll
Local nMode         := VM_UPDATE
Local nAscan		:= 0
Local lRet			:= .T.

PRIVATE aHeader	    := {}
PRIVATE aCols	    := {}


Default lRestCall := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posiciona Registros                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SC1")
dbSetOrder(1)
MsGoto(aSCs[1])

dbSelectArea("SB1")
dbSetOrder(1)
MsSeek( xFilial("SB1")+SC1->C1_CODPROD)

dbSelectArea("SA5")
dbSetOrder(2)
MsSeek(xFilial("SA5")+SC1->C1_CODPROD)

dbSelectArea(cAliasSA5)
While ( !Eof() .And. xFilial("SA5") == (cAliasSA5)->A5_FILIAL .And.;
		SC1->C1_CODPROD == (cAliasSA5)->A5_PRODUTO)

	aadd(aFornec,{(cAliasSA5)->A5_FORNECE,,""})

	dbSelectArea(cAliasSA5)
	dbSkip()
EndDo

If ( lQuery )
	dbSelectArea(cAliasSA5)
	dbCloseArea()
	dbSelectArea("SA5")
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se deve permitir escolher fornecedores                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If MV_PAR06 == 1
	aUltFor := a130UlForn(SC1->C1_CODPROD)
	For nCntFor := 1 To Len(aUltFor)
		nCont := aScan(aFornec,{|x| x[1]==aUltFor[nCntFor][1] .And. x[2]==aUltFor[nCntFor][2]})
		If ( nCont == 0 )
			aadd(aFornec,{ aUltFor[nCntFor][1],aUltFor[nCntFor][2],aUltFor[nCntFor][3] })
		Else
			aFornec[nCont][3] := aUltFor[nCntFor][3]
		EndIf
	Next nCntFor
	nCont := Len(aFornec)
	aadd(aAlter,"A5_FORNECE")
	aadd(aHeader,{STR0014,"A5_FORNECE" ,"@!", Len( SA5->A5_FORNECE ),0,"A130Fornece()"," ","C","SAO"," ", " ", " ", " ", .F., " ", {} }) //"Fornecedor"
	aadd(aHeader,{STR0059,"_NOME"      ,"@!", 30                    ,0,""             ," ","C"," "  ," ", " ", " ", " ", .T., " ", {} }) //"Nome do Fornecedor"
	aadd(aHeader,{STR0060,"_CRITICA"   ,"@!", 34                    ,0,""             ," ","C"," "  ," ", " ", " ", " ", " ", " ", {} }) //"Critério"
	
	nUsado := Len(aHeader)+1
	
	For nCntFor :=1 To Len(aFornec)
	
		dbSelectArea("SA1")
		dbSetOrder(1)
		MsSeek(xFilial("SA1")+aFornec[nCntFor][1])
	
		aadd(aCols,Array(3))
	
		aCols[nCntFor][1]:= aFornec[nCntFor][1]
		aCols[nCntFor][2]:= SA1->A1_NOME
		aCols[nCntFor][3]:= PadR(aFornec[nCntFor][3],35)
		
		aadd(aCols[nCntFor],.T.)
	
	Next nCntFor
	
	nCntFor := Len(aCols)
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Preenche a Acols caso nao haja fornecedores                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If ( Len(Acols) == 0 )
		aadd(aCols,Array(4))
	
		aCols[Len(aCols)][1]:= CriaVar("SA1","A1_PESSOA")
		aCols[Len(aCols)][2]:= CriaVar("SA1","A1_NOME")
		aCols[Len(aCols)][3]:= Space(30)
		aCols[Len(aCols)][4]:= .F.
	
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Guarda os itens excluidos no Array auxiliar e desmarca excluidos do acols ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	aDelItems := {}
	AEval( aCols, { |x,y| AAdd( aDelItems, x[nUsado] ), aCols[ y, nUsado ] := .F. } )
		
	If !lRestCall
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Permite a alteracao da selecao randomica                                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0061) FROM 09,00 To 28,80 OF oMainWnd  //"Seleção dos Fornecedores"
		oScroll := TScrollBox():New( oDlg, 015, 100, 25,210)	
		@ 015,001 SAY   OemToAnsi(STR0027)   SIZE 030,009 OF oDlg PIXEL //"Produto: "
		@ 015,035 MSGET SC1->C1_CODPROD		 SIZE 060,009 OF oDlg PIXEL WHEN .F.
		@ 002,002 SAY OemToAnsi("") PROMPT SC1->C1_DESCRI SIZE 300,300 PIXEL Of oScroll 
		@ 050,001 SAY OemToAnsi(STR0018+":") SIZE 030,009 OF oDlg PIXEL //"Quantidade"
		@ 050,035 MSGET nQtdSc					 SIZE 060,009 OF oDlg PIXEL WHEN .F. PICTURE "@E 999,999,999.99"
		@ 050,100 SAY OemToAnsi(STR0019+":") SIZE 040,009 OF oDlg PIXEL //"Data Valid."
		@ 050,145 MSGET dValidade				 SIZE 040,009 OF oDlg PIXEL WHEN .F.
		
		oGetGrd  := MsGetDados():New(078,001,143,315,aHeader,3,aAlter,,"A130LinOK","A130Tudok",,,,,,,,,)  
		oGetGrd:aCols:=aCols
		
		oScroll:Reset()
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Re-exclui os itens excluidos na getdados ( paliativo para erro na getdados) ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		ACTIVATE MSDIALOG oDlg ON INIT ( EnchoiceBar(oDlg,{||nOpcA:=1,oDlg:End()},{||oDlg:End()},,aButtons))
			
	Else
		nOpcA := 1
		nAscan := Ascan(aSupplier, { |e| e[1] == SC1->(C1_NUMSOL+C1_ITEM+C1_CODPROD) })
		If nAscan > 0
			// Se for enviada lista de fornecedores para amarração Produto x Fornecedor
			If ValType(aSupplier[nAscan,2]) == "A"
				For nX := 1 To Len(aSupplier[nAscan,2]) // Len(oDados[#"supplierIds"])
					Aadd(aCols, { /*oDados[#"supplierIds"][nX][#"supplierId"]*/ aSupplier[nAscan,2,nX][#"supplierId"],"","", .F.} )
				    M->A5_FORNECE := aTail(aCols)[1]
				    n := Len(aCols) 	
					If ! A130Fornece()
						aCols := {}
						lGravou := .F.
						lRet	:= .F.
						Exit
					Endif
				Next
			Else
				Help(2, "COTACAO", "Foi informada que deve ser efetuada amrração de produtoxfornecedor, mas não foram enviados os fornecedores", "")	
			Endif
		Else
			lGravou := .F.
			lRet	:= .F.
			Help(2, "COTACAO", "Chave não encontrada na amarração de fornecedores", "")		
		Endif		
	Endif
	
	If !lRestCall
		aFornec := {}
	EndIf	
	
	If ( nOpcA == 1 )
		aEval(aCols,{|x| IIf(!x[nUsado].And.!Empty(x[1]),aadd(aFornec,{ x[1] , x[2] , x[3] }),Nil)})
	EndIf

EndIf	

If ( Len(aFornec) > 0 )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Ajusta o numero da Cotacao                                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("SC4")
	If ( Empty(cIdent) )
		cIdent   := StrZero(1,Len(SC4->C4_IDENT))
	EndIf
	If ( Len(aQuebra)>999 .Or. Empty(cNumCot) ) // Aqui eh previsto ate 150 fornecedores
		cNumCot	:= GetNumSc4(.F.)
		cItem	 	:= StrZero(1,Len(SC4->C4_ITEM))
		aQuebra  := {}
	EndIf
	Begin Transaction
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Atualiza as solicitacoes de compra                                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nQtdSC := 0
		nQtdSC2:= 0
		dbSelectArea("SC1")
		dbSetOrder(1)
		For nCont := 1 To Len(aSCs)
			MsGoto(aSCs[nCont])
			RecLock("SC1",.F.)
			SC1->C1_COTACAO := cNumCot
			SC1->C1_IDENT	:= cIdent
			nQtdSC			+= SC1->C1_QUANT - SC1->C1_QUJE									
			MsUnLock()
			
			If SC0->(DbSeek(xFilial("SC0")+SC1->C1_NUMSOL))
				Reclock("SC0",.F.)
				SC0->C0_STATUS  := "4" //SC com Processo de Cotação
				MsUnlock()	
			EndIf
						
			dbSelectArea("SC1")
			dbSetOrder(1)
			//MaAvalSC("SC1",4)
		Next nCont
		For nCntFor := 1 To Len(aFornec)
			lGravou := .T.
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Posiciona Registros                                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If ( cItem <= Repl("Z",Len(SC4->C4_ITEM)) )
				
				dbSelectArea("SA1")
				dbSetOrder(1)
				MsSeek(xFilial("SA1")+aFornec[nCntFor,1])
				
				dbSelectArea("SA5")
				dbSetOrder(1)
				MsSeek(xFilial("SA5")+aFornec[nCntFor,1]+SC1->C1_CODPROD)

				cCodTab := SA5->A5_CODTAB

				RecLock("SC4",.T.)
				SC4->C4_FILIAL  := xFilial("SC4")
				//SC4->C4_FILENT  := SC1->C1_FILENT
				SC4->C4_NUMCOT  := cNumCot
				SC4->C4_ITEM    := cItem
				SC4->C4_EMISSAO := dDataBase
				SC4->C4_CONTATO := SA1->A1_CONTATO
				//SC4->C4_GRUPCOM := SC1->C1_GRUPCOM
				SC4->C4_COND    := SA1->A1_COND
				SC4->C4_FORNECE := SA1->A1_PESSOA
				SC4->C4_PRODUTO := SC1->C1_CODPROD
				SC4->C4_DESCRI  := Posicione("SB1",1,SC1->C1_CODPROD,"B1_DESCRI")
				//SC4->C4_PRAZO   := RetFldProd(SB1->B1_COD,"B1_PE")
				SC4->C4_UM      := SC1->C1_CODUM
				SC4->C4_VALIDA  := dValidade
				SC4->C4_QUANT   := nQtdSC
				SC4->C4_NUMPRO  := "01"
				SC4->C4_DATPRF  := Max(SC1->C1_DATPRF,dDataBase) // Verificar
				SC4->C4_NUMSC   := SC1->C1_NUMSOL
				SC4->C4_ITEMSC  := SC1->C1_ITEM
				SC4->C4_OBS     := ALLTRIM(SC1->C1_OBS)+" "+aFornec[nCntFor,3]
				SC4->C4_IDENT   := cIdent
				SC4->C4_SEGUM	  := SC1->C1_SEGUM
				SC4->C4_UNSVEN  := SC1->C1_UNSVEN
				//SC4->C4_CODTAB:= cCodTab
				//SC4->C4_ORIGEM:= SC1->C1_ORIGEM
				SC4->C4_PICM    := SB1->B1_PICM
				SC4->C4_ALIIPI  := SB1->B1_IPI
				SC4->C4_OP      := SC1->C1_OP
				SC4->C4_UPRC    := SmGatPrcUn(SC4->C4_FORNECE, SC4->C4_PRODUTO)
				MsUnLock()
				cItem	:= Soma1(cItem)
				
			EndIf
		Next nCntFor
		If aScan(aQuebra,SC1->C1_CODPROD) == 0
			aadd(aQuebra,SC1->C1_CODPROD)
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Incrementa o Identificador de cotacao                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		cIdent := Soma1(cIdent)
	End Transaction
Else
	lPrdxForn := .F.
	If lRestCall
		lRet := .F.
		Help(2, "COTACAO", "Não foi possível realizar a amarração produtoxfornecedor. Cotação não gerada", "")
	Endif
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Confirma a utilizacao do SX8                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While ( GetSX8Len() > nSaveSX8 )
	ConfirmSx8()
EndDo
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Restaura a Entrada                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RestArea(aAreaSC1)
RestArea(aAreaSB1)
RestArea(aAreaSA5)
RestArea(aArea)
Return( If(lRestCall, lRet, lGravou) )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A130Impri³ Autor ³ Sergio Silveira       ³ Data ³12/09/2001³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a chamada do relatorio padrao ou do usuario         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpX1 := A130Impri( ExpC1 )                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 -> Numero da cotacao                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpX1 -> Retorno do relatorio                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA110                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function A130Impri( cNumero )

Local cPrinter := GetMV("MV_COTIMPR" ,, "" )
Local xRet     := .T.

If !Empty( cPrinter ) .And. Existblock( cPrinter )
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz a chamada do relatorio de usuario                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	ExecBlock( cPrinter, .F., .F., { cNumero } )
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz a chamada do relatorio padrao                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	xRet := MATR150( cNumero ) 		
EndIf

dbSelectArea("SC7")

Return( xRet )




/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Daniel A.M.Moreira    ³ Data ³03/10/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function MenuDef()

PRIVATE aRotina	:= {	{ OemToAnsi(STR0002),"AxPesqui",1},; //"Pesquisar"
						{ OemToAnsi(STR0025),"PesqM2130",2},; //"Visualiza"
						{ OemToAnsi(STR0003),"A130Gera",4},; //"Gera Cotacao"
						{ OemToAnsi(STR0066),"M2A130Video(.T.)" ,3}}	//"Vídeo de Treinamento" 

Return(aRotina)


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³PesqM2130³ Autor ³ Daniel A.M.Moreira    ³ Data ³03/10/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Visualiza Solicitação de Compras                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PesqM2130

Local aAreOLD := GetArea()
Local aAreSC0 := {}

dbSelectArea("SC0")
aAreSC0:=GetArea()
dbSetOrder(1)
dbSeek(xFilial("SC0")+SC1->C1_NUMSOL)

M2010Dlg("SC0",STR0062,2) //"Solicitacao Compra"

RestArea(aAreOLD)
RestArea(aAreSC0)

Return Nil

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A130AllMark³ Autor ³WILSON JORGE TEDOKON ³ Data ³ 13/10/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Marca todos os Registros da MarkBrowse()                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cMarca    = Caracter de Marcacao                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SM2A130                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function A130AllMark(cMarca)
Local cCpoMarca    := 'C1_OK'
Local cAlias       := Alias()
Local nRecno       := Recno()

dbSelectArea(cAlias)
dbSetOrder(1)
dbGoTop()

Do While !Eof()
	Reclock(cAlias, .F.)
	//-- Verifica se Marca ou Desmarca Todos
	If !(&(cCpoMarca)==cMarca)
		//-- Marca registro posicionado
		Fieldput(Fieldpos(cCpoMarca), cMarca)
	Else 
		//-- Desmarca registro posicionado
		Fieldput(Fieldpos(cCpoMarca), '')
	EndIf	
	MsUnlock()
	dbSkip()
EndDo

dbGoto(nRecno)
Return
