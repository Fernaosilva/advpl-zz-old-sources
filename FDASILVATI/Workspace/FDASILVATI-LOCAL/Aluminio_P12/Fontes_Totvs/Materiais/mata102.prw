#Include "Mata102.ch"
#xtranslate bSETGET(<uVar>) => ;
{ | u | If( PCount() == 0, <uVar>, <uVar> := u ) }
#Include "PROTHEUS.CH"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³ FUNCAO   ³ MATA102  ³ AUTOR ³ Leonardo Ruben        ³ DATA ³ 13.09.99     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ DESCRICAO³ Remito de Entrada de Materiais (Compras)                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ USO      ³ Generico - Localizacoes                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR    ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Bruno Sobieski  ³24-01-00³Melhor³Uso de aParalelo para controlde de Pedidos³±±
±±³Bruno Sobieski  ³14.02.00³Melhor³Mudar CM_QTACLA por CM_QTDACLA y pasar    ³±±
±±³                ³        ³      ³parametros para B2AtuComCM, Corrigir o    ³±±
±±³                ³        ³      ³B2_SALPEDI.                               ³±±
±±³Marcello Gabriel³24/03/00³oooooo³Inclusao do codigo do fornecedor na chave ³±±
±±³                ³        ³      ³de busca da remision nas rotinas de       ³±±
±±³                ³        ³      ³visualisacao / exclusao                   ³±±
±±³Leonardo Ruben  ³18/05/00³xxxxxx³Ponto de entrada GQREENT2                 ³±±
±±³Fernando M.     ³19/07/00³xxxxxx³Retornar preco, TES e CFO ao selecionar   ³±±
±±³                ³        ³      ³pedido de origem                          ³±±
±±³Bruno Sobieski  ³21/07/00³xxxxxx³Tirar inclusao de perguntas.              ³±±
±±³Ronny Ctvrtnik  ³02/08/00³xxxxxx³Localizacao Porto Rico e USA.             ³±±
±±³Fernando M.     ³22/08/00³xxxxxx³Calculo do custo p/ remito nao-valorizado ³±±
±±³Marcio Torresson³21/11/00³xxxxxx³Tela de Modelo 2 para Get Dados           ³±±
±±³Lucas		   ³07/01/01³xxxxxx³Get da variavel cSerie, criacao do campo  ³±±
±±³				   ³		³      ³CM_SERIENF, utilizacao do campo CM_SERIE  ³±±
±±³				   ³		³      ³conforme legislacao da DGI Argentina...   ³±±
±±³Thiago Rodrigo  ³05/03/01³      ³Implementacao de Rotina Automatica        ³±±
±±³(Consultoria)   ³        ³      ³                                          ³±±
±±³Percy H.        ³04/04/01³xxxxxx³Geracao do Remito verificando se o pedido ³±±
±±³				   ³		³      ³ja foi aprovado **C7_CONAPRO**.           ³±±
±±³Percy H.        ³02/05/01³xxxxxx³inclusao na funcao a102VRemN o teste do   ³±±
±±³				   ³		³      ³Remito diferente de "0".                  ³±±
±±³Percy H.        ³15/05/01³xxxxxx³inclusao da funcao EnviaCQ(), tratamento  ³±±
±±³				   ³		³      ³de CQs gerados pelo REMITO.               ³±±
±±³Sergio Fuzinaka ³27.09.01³      ³Retirado a Rotina de Exclusao. (SDA e SDB)³±±
±±³Paulo Augusto   ³21.11.01³      ³Acerto na exclusao de Remito com Controle ³±±
±±³                ³        ³      ³de Qualidade                              ³±±
±±³Jose Aurelio    ³04/01/02³      ³Substuicao da chamada da funcao LocBlock  ³±±
±±³                ³        ³      ³por ExecBlock.                            ³±±
±±³Sergio Fuzinaka ³08/01/02³012404³Ajuste no Saldo da Segunda Unid. de Medida³±±
±±³                ³        ³      ³B2_SALPED2                                ³±±
±±³Jose Aurelio    ³07/06/02³016256³Substituicao das declaracoes SetPrvt por  ³±±
±±³                ³        ³      ³Local/Private. Retirei as declaracoes     ³±±
±±³                ³        ³      ³"Store x to" e criei a funcao a102GrvDev. ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³   Rotina automatica                                                    ³
//³   Parametros : xAutoCab    - Dados do Cabecalho do Lancamento (Conduce)³
//³                xAutoItens  - Itens do Lancamento (Conduce)             ³
//³                nOpcAuto    - Opcao a ser executada, conforme menu.     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Function MATA102 (xAutoCab,xAutoItens,nOpcAuto)

Local cCadastro		:= " "
Local nX				:= 0
Private aRotina		:= {}				
Private lDigita 	:= .F.
Private lAglutina	:= .F.
Private lGeraLanc 	:= .F.
Private lF4 		:= .F.
Private cTipoRem 	:= " "
Private aTipoRem 	:= {}
Private lPedBloq 	:= .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³verifica se eh para executar a rotina automatica³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
private l102Auto   := ( ValType(xAutoCab) == "A"  .And. ValType(xAutoItens) == "A" )
Private aParalelo  := {}
private aautocab   := {} // cabecalho do pedido
private aautoitens := {} // itens do pedido
Private cRetTitle  := AllTrim(RetTitle("CM_REMITO"))  //Retorna o titulo do campo
Private aRatAFZ    := {}	//Variavel utilizada pela Funcao PMSDLGRQ - Gerenc. Projetos

lF4 := .f.

lPedBloq:=!(GetMV("MV_RESTNFE")=="S")  //permitir (N) ou nao (S) "remisionar" pedidos bloqueados
                                              
If !ExistBlock( "REMP")
	aRotina := {{ OemToAnsi(STR0001) , "AxPesqui"   , 0 , 1},;  // "Pesquisar"
		{ OemToAnsi(STR0002) , "a102Visual" , 0 , 2},;  // "Visualizar"
		{ OemToAnsi(STR0003) , "a102Inclui" , 0 , 3},;  // "Incluir"
		{ OemToAnsi(STR0005) , "a102Deleta" , 0 , 5},;  // "Excluir"
		{ OemToAnsi(STR0066) , 'a102Devol'  , 0 , 3} }  // "Devoluci¢n"
Else
	aRotina := {{ OemToAnsi(STR0001) , "AxPesqui"   , 0 , 1},;  // "Pesquisar"
		{ OemToAnsi(STR0002) , "a102Visual" , 0 , 2},;  // "Visualizar"
		{ OemToAnsi(STR0003) , "a102Inclui" , 0 , 3},;  // "Incluir"
		{ OemToAnsi(STR0004) , 'ExecBlock("REMP",.F.,.F.)', 0 , 4},;  // "Imprimir" - Era LocBlock / Jose Aurelio
		{ OemToAnsi(STR0005) , "a102Deleta" , 0 , 5},;  // "Excluir"
		{ OemToAnsi(STR0066) , 'a102Devol'  , 0 , 3} }  // "Devoluci¢n"
EndIf
	
cCadastro := cRetTitle

SX3->(dbSetOrder(2))
SX3->(dbSeek("CM_TIPOREM"))
If SX3->(Found())
	cTipoRem := AllTrim(X3CBOX())
	cTipoRem := '{"'+StrTran(cTipoRem,';','","')+'"}'
	aTipoRem := &(cTipoRem)
Else
	aTipoRem := {}
EndIf
SX3->(dbSetOrder(1))
//
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³verifica se eh rotina automatica, caso seja inicia itens e cabecalho³
//³ Ativa tecla F12 para comunicacao com pedidos de compra em aberto.  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !l102Auto
	Set Key VK_F12 To FPergs()
endIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ verifica se eh para executar a rotina automatica, caso seja extrai o valor informado ³
//³ do ultimo acesso.                                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !Pergunte("MTA102", !l102Auto  )
	Set Key VK_F12 To
	set key VK_F4 to
	dbSelectArea("SCM")
	dbSetOrder(1)
	Return
EndIf

lDigita     := If( mv_par01==1,.T.,.F.)
lAglutina   := If( mv_par02==1,.T.,.F.)
lGeraLanc   := If( mv_par03==1,.T.,.F.)
nJuros := 0
nTotal1 := 0
nTotal2 := 0
nTotal3a := 0
nTotal3b := 0
nTotal3c := 0
nVlGeralNf := 0
dBaixa		:= dDataBase

//+--------------------------------------------------------------+
//¦ Pesquisa EspecIfica pelo Nome Reduzido indice 4              ¦
//+--------------------------------------------------------------+
dbSelectArea("SCM")
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³caso seja rotina automatica executar rotina correspondente³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (l102auto)
	Private Inclui := If (nOpcAuto ==3,.T.,.F.)
 	Private Altera := If (nOpcAuto ==4,.T.,.F.)
   	For nX := 1 To Len(xAutoItens)
		AADD(aAutoItens,SCM->(MSArrayXDB(xAutoItens[nX],,nOpcAuto,.T.)))
   	Next nX
	aAutoCab := SCM->(MSArrayXDB(xAutoCab,,nOpcAuto))
   	If !Empty(aAutoCab) .and. !Empty(aAutoItens)
	   	dbSelectArea('SCM')
	   	if ( (nPos := Ascan(aRotina,{|x| x[4]== nOpcAuto})) > 0 )
	      	bBlock := &( "{ |x,y,z| " + aRotina[ nPos,2 ] + "(x,y,z) }" )
	      	Eval( bBlock, Alias(), (Alias())->(Recno()),nPos)
	   	EndIf
   	EndIf
Else

   mBrowse( 6, 1,22,75,"SCM")

endif

Set Key VK_F12 To

set key VK_F4 to

dbSelectArea("SCM")
dbSetOrder(1)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A102Visual³ Autor ³ Jose Lucas            ³ Data ³ 13.05.98 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Visualizacao do Remito de Entrada de Materias.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MATA102 - Remito de Entrada                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Jose Otermin  ³11/02/99³xxxxxx³Agregado de Remito Interno.             ³±±
±±³Jose Otermin  ³17/02/99³xxxxxx³Parametros de Impresion. Nro.Despacho   ³±±
±±³Jose Otermin  ³10/03/99³xxxxxx³Actualizacion de Fuentes de Siga SP.    ³±±
±±³Jose Otermin  ³28/04/99³xxxxxx³Ajustes Pantalla/grabacion nuevos datos ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function a102Visual(cAlias,nReg,nOpcx)

Local cSerie := Space(03)
Local aButVisual := {}
Local bPMSDlgCM	:= {||PmsDlgCM(nOpcx,cRemito,cSerie,cA102For,cLoja,cTipo,"SCM")} // Chamada da Dialog de Gerenc. Projetos
Local dDemissao     := cTod(" ")                     
Local cRToInt		:= " "              
Local cContaIner	:= " "              	
Local cDespacho		:= " "              
Local cDesp			:= " "              
Local cDespLj  		:= " "              
Local nUsado		:= 0                                
Local nCnt			:= 0                            
Local nI			:= 0
Local cCampo   		:= " "              
Local cTitulo       := " "                      
Local cMoeda		:= " "              		
Local nTaxa			:= 0
Local nOpcao		:= 0
Local nX			:= 0
Private cRemito		:= " "              
Private ca102for    := " "                                         
Private cLoja		:= " "              
Private cTransp		:= " "                          
Private cRemSuc     := " "                  
Private cFornec		:= " "              
Private aHeader		:= {}
Private aCols		:= {}
Private nTotalItens	:= 0
Private cTipo		:= " "              
Private cRut		:= " "              
aRatAFZ    := {}
nOpcx:=2
cTipo:="N"

//+--------------------------------------------------------------+
//¦ Variaveis do Cabecalho do Modelo 2                           ¦
//+--------------------------------------------------------------+
cRemito   := SCM->CM_REMITO
dDEmissao := SCM->CM_EMISSAO
ca102for  := SCM->CM_FORNECE
cLoja	  := SCM->CM_LOJA
cRtoInt   := SCM->CM_ORT

if cPaisLoc == "CHI"
	cContainer:= SCM->CM_CONTAIN    // Jose Luis 27/04/99
	cTransp   := SCM->CM_CODTRAN    // Paulo Augusto 16/08/99
	cDESP     := SCM->CM_CODDESP       // Paulo Augusto 16/08/99
	cDESPLJ   := SCM->CM_LOJADes    // Paulo Augusto 16/08/99
	cDespacho := SCM->CM_NUMDESP     // Jose Luis 27-04-99
Else
	cTransp   := SCM->CM_TRANS      // Jose Luis 27-04-99
	cDespacho := SCM->CM_LOTECTL    // Jose Luis 27/04/99
	cDESP     := SCM->CM_DESP       // Jose Luis 27-04-99
	cDESPLJ   := SCM->CM_LOJADP     // Jose Luis 27-04-99
	cDespacho := SCM->CM_NUMDES     // Jose Luis 27-04-99
EndIf

If cPaisLoc != "ARG"    //Marcello 21/12/1999 Denis (12/01/2000)
	cRemSuc:=""
	cRemNum:=SCM->CM_REMITO
Else
	cRemSuc   := SUBSTR(SCM->CM_REMITO,1,4)
	cRemNum   := SUBSTR(SCM->CM_REMITO,5,8)
EndIf

If SCM->(FieldPos("CM_SERIE")) > 0
	If cPaisLoc == "ARG"
		cSerie := SCM->CM_SERIE
	Else
		cSerie := Space(3)
	EndIf
EndIf

cTipoRem := SCM->CM_TIPOREM

SA2->(dbSetOrder(1))
SA2->(dbSeek(xFilial("SA2")+ca102for))

cFornec:=Subs(SA2->A2_NOME,1,30)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega array com as moedas ativs para o Combo.      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aMoeda := {}
For nX	:=	1	To 5
	If(!(Empty(GetMv("MV_MOEDA"+LTrim(STR(nX))))))
		AAdd(aMoeda,GetMv("MV_MOEDA"+LTrim(STR(nX))))
	Else
		Exit
	Endif
Next nX

If SCM->(FieldPos("CM_TXMOEDA")) > 0
	If SCM->CM_MOEDA <> 0 .And.  SCM->CM_MOEDA <= Len(aMoeda)
		nTaxa		:=	SCM->CM_TXMOEDA
		cMoeda	:=	aMoeda[SCM->CM_MOEDA]
	ElseIf SCM->CM_MOEDA == 0
		nTaxa		:=	1
		cMoeda	:=	aMoeda[1]
	Else
		Help(" ",1,"NoMoeda")
	Endif
EndIf

nMoedaCor := SCM->CM_MOEDA

If IntePms()		// Integracao PMS 
	Aadd(aButVisual	, {'PROJETPMS',{||Eval(bPmsDlgCM)},OemToAnsi(STR0133)})	//'Gerenciamento de Projetos'
	SetKey( VK_F10, { || Eval(bPmsDlgCM)} )
EndIf

//+--------------------------------------------------------------+
//¦ Montagem do aHeader                                          ¦
//+--------------------------------------------------------------+
aHeader:={}
nUsado := 0
dbSelectArea("SX3")
dbSeek("SCM")
While !EOF() .And. (x3_arquivo == "SCM")
	If X3USO(x3_usado) .And. cNivel >= x3_nivel .And. Alltrim(X3_CAMPO)<>"CM_REMITO"
		If cPaisLoc <> "CHI"  // Localizacao Chile  -  Denis (11/01/2000)
			nUsado:= nUsado + 1
			AADD(aHeader,{ x3titulo(), x3_campo, x3_picture,;
			x3_tamanho, x3_decimal, x3_valid,;
			x3_usado, x3_tipo, x3_arquivo,x3_context } )
		Else
			If !(ALLTRIM(X3_CAMPO)$"CM_RUTPRO/CM_FORNECE/CM_LOJA/CM_REMITO/CM_ORT/CM_RUTTRA/CM_EMISSAO/CM_CODTRAN/CM_NUMDES/CM_CODDESP/CM_LOJADES")
				nUsado:= nUsado + 1
				AADD(aHeader,{ x3titulo(), x3_campo, x3_picture,;
				x3_tamanho, x3_decimal, x3_valid,;
				x3_usado, x3_tipo, x3_arquivo,x3_context } )
			EndIf
		EndIf
	EndIf
	dbSkip()
Enddo

//+--------------------------------------------------------------+
//¦ Montando aCols                                               ¦
//+--------------------------------------------------------------+
nCnt := 0
dbSelectArea("SCM")
dbSetOrder(5)
dbSeek(xFilial("SCM")+cRemito+ca102for)
While !EOF() .And. CM_FILIAL+CM_REMITO+CM_FORNECE == xFilial("SCM")+cRemito+ca102for
	nCnt:=nCnt+1
	dbSkip()
EndDo

If nCnt == 0
	Help(" ",1,"NOITENS")
	If IntePms()
		Set Key VK_F10 To
	EndIf	
	Return
EndIf

aCOLS := {}

//+--------------------------------------------------------------+
//¦ Montando aCols                                               ¦
//+--------------------------------------------------------------+
nCnt := 0
dbSelectArea("SCM")
dbSetOrder(5)
dbSeek(xFilial("SCM")+cRemito+ca102for)
While !EOF() .And. CM_FILIAL+CM_REMITO+CM_FORNECE == xFilial("SCM")+cRemito+ca102for
	nCnt:=nCnt+1
	AADD(aCOLS,Array(Len(aHeader)+1))
	For nI := 1 to Len(aHeader)
		cCampo:=Alltrim(aHeader[nI,2])
		If aHeader[nI,10] #"V"
			aCOLS[Len(aCOLS)][nI] := FieldGet(FieldPos(cCampo))
		Else
			aCOLS[Len(aCOLS)][nI] := CriaVar(cCampo)
		EndIf
	Next i
	aCOLS[Len(aCOLS)][Len(aHeader)+1] := .F.
	dbSelectArea("SCM")
	dbSkip()
Enddo

If nCnt == 0
	Help(" ",1,"NOITENS")
	If IntePms()
		Set Key VK_F10 To
	EndIf	
	Return
EndIf

//+--------------------------------------------------------------+
//¦ Variaveis do Rodape do Modelo 2                              ¦
//+--------------------------------------------------------------+
nTotalItens:=nCnt

//+--------------------------------------------------------------+
//¦ Titulo da Janela                                             ¦
//+--------------------------------------------------------------+
cTitulo := cRetTitle

DbSelectArea("SX3")
DbSetOrder(1)

//+--------------------------------------------------------------+
//¦ NOVA TELA DE DADOS - MARCIO 21/11/00                         ¦
//+--------------------------------------------------------------+

oBrowse  := GetMBrowse()
Setapilha()
DEFINE MSDIALOG oDlg TITLE cTitulo From 0,0 To 360,650 OF oBrowse  PIXEL //oMainWnd

If cPaisLoc == "COL"
	@16,005 SAY OemtoAnsi(STR0072) SIZE 15,7 PIXEL		//	Tipo
	@14,035 MSGET oTipo VAR cTipo PICTURE "@!" When .f.;
	valid .t. SIZE 05, 07 OF oDlg PIXEL

	@16,050 SAY OemtoAnsi(STR0010) SIZE 30,7 PIXEL 		//	Proveedor
	@14,076 MSGET oFOR VAR ca102for PICTURE "@!" When .f.;
	VALID a102fornec()	F3 "FOR" SIZE 10, 07 OF oDlg PIXEL

	@16,130 SAY OemtoAnsi(STR0011) SIZE 15,7 PIXEL		//	Loja
	@14,145 MSGET oLoja VAR cLoja PICTURE "@!" When .f.;
	VALID a102fornec()	SIZE 10, 07 OF oDlg PIXEL

	@14,163 MSGET oFornec VAR cFornec PICTURE "@!" When .F.;
	valid .t. SIZE 120, 07 OF oDlg PIXEL

Else

	@16,003 SAY OemtoAnsi(STR0010) SIZE 30,7 PIXEL		//	Proveedor
	@14,035 MSGET oFOR VAR ca102for PICTURE "@!" When .f.;
	VALID a102fornec()	F3 "FOR" SIZE 10, 07 OF oDlg PIXEL

	@16,079 SAY OemtoAnsi(STR0011) SIZE 15,7 PIXEL		//	Loja
	@14,094 MSGET oLoja VAR cLoja PICTURE "@!" When .f.;
	VALID a102fornec()	SIZE 05, 07 OF oDlg PIXEL

	@16,120 SAY OemtoAnsi(STR0109) SIZE 30,7 PIXEL		//Nombre
	@14,150 MSGET oFornec VAR cFornec PICTURE "@!" When .F.;
	valid .t. SIZE 171, 07 OF oDlg PIXEL
EndIf

If cPaisLoc == "ARG"
	@29,005 SAY OemtoAnsi(STR0012) SIZE 30,7 PIXEL		//	Remito
	@27,035 MSGET oRemSuc VAR cRemSuc PICTURE "@!" When .F.;
	VALID A102VRemS()	SIZE 05, 07 OF oDlg PIXEL

	@ 29,062 say "-" size 05,07 PIXEL

	@27,065 msget oRemNum var cRemNum picture "@R99999999" when .f.;
	valid a102VRemN() size 15,07 of oDlg PIXEL

	@ 29,110 SAY OemtoAnsi(STR0108) SIZE 20,7 PIXEL		//	Remito
	@ 27,128 MSGET oSerie VAR cSerie Picture PesqPict("SCM","CM_SERIE") ;
	SIZE 15,10 OF oDlg PIXEL WHEN .F.

Else

	@29,005 SAY cRetTitle SIZE 35,7 PIXEL
	@27,045 MSGET oRemNum VAR cRemNum PICTURE PesqPict("SCM","CM_REMITO") When .F.;
	VALID A102VRemN()	SIZE 50, 07 OF oDlg PIXEL

EndIf

If cPaisLoc == "COL"

   @29,091 SAY OemtoAnsi(STR0013) SIZE 30,7 PIXEL		//	N. Interno
   @27,109 MSGET oRtoInt VAR cRtoInt PICTURE "@R999999" When .F.;
   VALID .t. SIZE 10, 07 OF oDlg PIXEL

   @29,143 SAY OemtoAnsi(STR0014) SIZE 30,7 PIXEL		//	Transporte
   @27,163 MSGET oTransp VAR cTransp PICTURE "@!" When .f.;
   VALID a102transp()	F3 "SA4" SIZE 20, 07 OF oDlg PIXEL

   @29,245 SAY OemtoAnsi(STR0015) SIZE 30,7 PIXEL		//Fecha Emision
   @27,271 MSGET odDEmissao VAR dDEmissao PICTURE "@D" When .f.;
   VALID .t. SIZE 40, 07 OF oDlg PIXEL

Else

   @29,170 SAY OemtoAnsi(STR0014) SIZE 30,7 PIXEL		//	Transporte
   @27,190 MSGET oTransp VAR cTransp PICTURE "@!" When .f.;
   VALID a102transp()	F3 "SA4" SIZE 20, 07 OF oDlg PIXEL

   @29,245 SAY OemtoAnsi(STR0015) SIZE 30,7 PIXEL		//Fecha Emision
   @27,281 MSGET odDEmissao VAR dDEmissao PICTURE "@D" When .f.;
   VALID .t. SIZE 40, 07 OF oDlg PIXEL
EndIf

If SCM->(FieldPos("CM_MOEDA"))>0 .and. SCM->(fieldpos("CM_TXMOEDA"))>0
	@ 42,005 SAY OemToAnsi(STR0104) SIZE 25,07 PIXEL		//	Moneda
	@ 40,035 MSCOMBOBOX oMoeda VAR cMoeda ITEMS aMoeda SIZE 50,50 OF oDlg PIXEL WHEN .F.

	@ 42,095 SAY OemToAnsi(STR0105) SIZE 20,07 PIXEL		//	Tasa
	@ 40,110 MSGET nTaxa OF oDlg PICTURE PesqPict("SCM","CM_TXMOEDA") PIXEL When .f. SIZE 45,07
EndIf

If cPaisLoc $ "ARG/URU"
	@ 42,170 SAY OemtoAnsi(STR0013) SIZE 30,7 PIXEL		//	N. Interno
	@ 40,190 MSGET oRtoInt VAR cRtoInt PICTURE "@R999999" When .F.;
	SIZE 27, 10 OF oDlg PIXEL
EndIf

If Len(aTipoRem) > 0
	@ 42,245 SAY OemToAnsi(STR0072) SIZE 25,07 PIXEL		//	Tipo
	@ 40,271 MSCOMBOBOX oTipoRem VAR cTipoRem ITEMS aTipoRem SIZE 50,50 OF oDlg PIXEL WHEN .F.
EndIf

oGet := MSGetDados():New(55,5,165,320,nOpcx,"A102LinOk","A102TudOk","+CM_ITEM",.T.,,,,300)

@169,005 SAY OemtoAnsi(STR0016) SIZE 35,7 PIXEL		//	Total de Itens
@167,040 MSGET oTotalItnes VAR nTotalItens PICTURE "@E 999" When .f.;
VALID .t. SIZE 05, 07 OF oDlg PIXEL

If !__lPyme
   @169,063 SAY OemtoAnsi(STR0017) SIZE 43,7 PIXEL		//	Despachante
   @167,103 MSGET oDesp VAR cDesp PICTURE "@!" When .f.;
   VALID .t. F3 "FOR" SIZE 10, 07 OF oDlg PIXEL

   @169,140 SAY OemtoAnsi(STR0018) SIZE 30,7 PIXEL		//	SUC.
   @167,155 MSGET oDespLj VAR cDespLj PICTURE "@!" When .f.;
   VALID vazio() .or. existcpo("SA2",cDesp+CDespLj) SIZE 10, 07 OF oDlg PIXEL

   @169,200 SAY OemtoAnsi(STR0019) SIZE 40,7 PIXEL		//	N. Despacho
   @167,235 MSGET oDespacho VAR cDespacho PICTURE "@!" When .f.;
   VALID .t. SIZE 10, 07 OF oDlg PIXEL
EndIf

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcao:=1,oGet:TudoOk(),oDlg:End()},{|| nOpcao:= 0 , oDlg:End()},,aButVisual) CENTERED

If IntePms()
	Set Key VK_F10 To
EndIf	

Return

/*
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ a101Inclui  ¦ Autor ¦ José Lucas         ¦ Data ¦ 13/05/98 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Inclusao do Remito de Entrada de Materias.                 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦         ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.             ¦¦¦
¦¦+-----------------------------------------------------------------------¦¦¦
¦¦¦Programador ¦ Data   ¦ BOPS ¦  Motivo da Alteracao                     ¦¦¦
¦¦+------------+--------+------+------------------------------------------¦¦¦
¦¦¦Jose Lucas  ¦19/05/99¦xxxxxx¦Apagado das atualizacoes do B2_NAOCLAS    ¦¦¦
¦¦¦Bruno       ¦25.08.99¦Melhor¦Inicializar CM_ITEM, criar aGetSGD[].     ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
Function a102Inclui(cAlias,nreg,nOpcx)

LOCAL cCpoCusto			:= " "
LOCAL lPedido 			:= .F.
LOCAL aButtons 			:= {}
LOCAL bPMSDlgCM			:= {||PmsDlgCM(nOpcx,If(cPaisLoc == "ARG",cRemsuc+cRemNum,cRemNum),cSerie,cA102For,cLoja,cTipo,"SCM")} // Chamada da Dialog de Gerenc. Projetos
Local aRetQIE  			:= {'',''}
Local nRecQEK 			:= 0
Local lEnviaCQ			:= .F. 
Local lFileTmp			:= .F. 
Local cFileTmp 			:= " "
Local aArea 			:= GetArea()
Local lLancPad40 		:= .F.
Local lLancPad55 		:= .F.	
Local lLancPad65 		:= .F.	 
Local lLancPad95 		:= .F.	 
Local cRastro 			:= " " 
Local aGetSgd 			:= {} 
Local nUsado 			:= 0 
Local cTitulo 			:= " "
Local lLanctOk 			:= .F.
Local nX 				:= 0		
Local oSerie
Local cMoeda			:= " "
Local aMoeda			:= {}
Local nOpcao			:= 0
Local dDataFec          := If(FindFunction("MVUlmes"),MVUlmes(),GetMV("MV_ULMES"))
Local i				:= 0
Local nC				:= 0
Local nF				:= 0
Private nContTipoCompra	:= 0
Private cArquivo		:= " "
Private lLancPad50		:= .F.
Private nHdlPrv			:= 0
Private nTotalLanc		:= 0
Private cLoteCom		:= " "
Private nLinha			:= 0
Private nMoedaCor		:= 0
Private aHeader			:= {}
Private aCols			:= {}
Private lItem			:= .F.
Private cCampo			:= " "
Private cRemSuc			:= " "
Private cRemNum			:= " "
Private cRToInt			:= " "
Private cRemito			:= " "
Private dDemissao		:= cTod(" ")
Private cA102for		:= " "	
Private cLoja			:= " "
Private cFornec			:= " "
Private cTransp			:= " "
Private cDesp			:= " "
Private cDespLj			:= " "
Private cDespacho		:= " "
Private nTotalItens		:= 0
Private nMaxArray		:= 0
Private aRecnos			:= {}
Private cCntItem		:= " "
Private nCosSTD			:= 0
Private _cFilEnt		:= " "
Private cCond			:= " "
Private lCusFIFO		:= .F.
Private aCMFF			:= {}
Private nCostPecas		:= 0
Private cLocal			:= " "
Private nQuant			:= 0
Private cPrefixo		:= " "
Private cSerie			:= " "
Private nTotal			:= 0
Private cRUT			:= " "
Private nTaxa			:= 0
Private aRecSF1Ori 		:={}

aParalelo := {}
aRatAFZ    := {}
If dDataFec >= dDataBase
      Help( " ", 1, "FECHTO" )
      Return
EndIf
If __TTSInUse .and. lGeraLanc
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Nao e' permitido utilizar Lancamento On-Line com TTS ativado ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      Help(" ",1,"460TTSLANC")
      Return(.T.)
EndIf
cCpoCusto := GetNewPar("MV_CPOCUS","U")
nOpcx := 3
cTipo := "N"   // Leonardo 14/09/99
cTipoRem:="0"
nContTipoCompra:=0

//+--------------------------------------------------------------+
//¦ Variaveis referentes aos Lancamentos Contabéis...            ¦
//+--------------------------------------------------------------+
cArquivo := ""
cLoteCom := ""
lLancPad40 := .f.
lLancPad50 := .f.
lLancPad55 := .f.
lLancPad60 := .f.
lLancPad65 := .f.
lLancPad95 := .f.
nHdlPrv := 1
nMoedaCor := 1
nTotalLanc := 0
nTotal := 0
nLinha     := 2

cRastro    := GETMV("MV_RASTRO") // Control de rastreabilidad.

//+-----------------------------------------------+
//| Ativar tecla F4 para buscar pedidos em aberto |
//+-----------------------------------------------+
If Type("l102Auto") != "L" .or. !l102Auto
	set key VK_F4 to a102pcf4()
endIf

If IntePms()		// Integracao PMS 
	Aadd(aButtons	, {'PROJETPMS',{||Eval(bPmsDlgCM)},OemToAnsi(STR0133)})	//'Gerenciamento de Projetos'
	SetKey( VK_F10, { || Eval(bPmsDlgCM)} )
EndIf

//+--------------------------------------------------------------+
//¦ Montagem do aHeader                                          ¦
//+--------------------------------------------------------------+
aGetSGD	:=	{}
aHeader	:=	{}
nUsado 	:= 0
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("SCM")
While !EOF() .And. (x3_arquivo == "SCM")
	If X3USO(x3_usado) .And. cNivel >= x3_nivel
		If cPaisLoc <> "CHI"  // Localizacao Chile  -  Denis (12/01/2000)
			If !(Alltrim(x3_campo)$"CM_REMITO,CM_EMISSAO,CM_SERIE")
				nUsado:= nUsado + 1
				AADD(aHeader,{ x3titulo(), x3_campo, x3_picture,;
				x3_tamanho, x3_decimal, x3_valid,;
				x3_usado, x3_tipo, x3_arquivo,x3_context } )
				If !(alltrim(x3_campo)=="CM_ITEM")
					Aadd(aGetSGD,X3_CAMPO)
				EndIf
			EndIf
		Else
			If !(ALLTRIM(X3_CAMPO)$"CM_RUTPRO/CM_FORNECE/CM_LOJA/CM_REMITO/CM_ORT/CM_RUTTRA/CM_EMISSAO/CM_CODTRAN/CM_CONTAIN/CM_NUMDES/CM_CODDESP/CM_LOJADES/CM_CODTRAN/CM_RUTTRA,CM_SERIE")
				nUsado:= nUsado + 1
				AADD(aHeader,{ x3titulo(), x3_campo, x3_picture,;
				x3_tamanho, x3_decimal, x3_valid,;
				x3_usado, x3_tipo, x3_arquivo,x3_context } )
				AADD(aGetSGD,X3_CAMPO)
			EndIf
		EndIf
	EndIf
	dbSkip()
EndDo

aCOLS := Array(1,Len(aHeader)+1)

//+--------------------------------------------------------------+
//¦ Montagem do aCols                                            ¦
//+--------------------------------------------------------------+
lItem := .F.
For i:=1 to Len(aHeader)
	cCampo:=Alltrim(aHeader[i,2])
	If aHeader[i,10] #"V"
		IF aHeader[i,8] == "C"
			If alltrim(aHeader[i,2])=="CM_ITEM"
				lItem   :=      .T.
				aCOLS[1][i] := "01"
			Else
				aCOLS[1][i] := SPACE(aHeader[i,4])
			EndIf
		ElseIf aHeader[i,8] == "N"
			aCOLS[1][i] := 0
		ElseIf aHeader[i,8] == "D"
			if alltrim(aHeader[i,2]) == "CM_DTVALID"
				aCols[1][i] := ctod("")
			else
				aCOLS[1][i] := dDataBase
			endif
		ElseIf aHeader[i,8] == "M"
			aCOLS[1][i] := ""
		Else
			aCOLS[1][i] := .F.
		EndIf
	Else
		aCols[1][i] := CriaVar(cCampo)
	EndIf
Next i
aCOLS[1][Len(aHeader)+1] := .F.

//+--------------------------------------------------------------+
//¦ Variaveis do Cabecalho do Modelo 2                           ¦
//+--------------------------------------------------------------+
If cPaisLoc <> "ARG"
	cRemSuc:=""
	cRemNum:=CriaVar("CM_REMITO",.T.)
Else
	cRemSuc   := Space(4)   // Nro de Punto Emisor
	cRemNum   := Space(8)  // Nro de Remito de Entrada
EndIf

cF3       := "FOR"
cPagto    := Space(3)
cRtoInt   := Space(6)   // Nro Interno de Remito de Entrada - JLO.

cRemito  := space(TamSX3("CM_REMITO")[1])
dDEmissao := dDataBase  // Fecha de Emision Original del Comprobante
ca102for  := Space(06)  // Proveedor
cLoja     := Space(02)  // Cod.Sucursal de Proveedor
cFornec   := Space(30)  // Proveedor
cTransp   := Space(06)  // Codigo del Transportista

cDesp     := Space(06)  // Despachante
cDespLj   := Space(02)  // Sucursal del Despachante
cDespacho := Space(10)  // Nro de Despacho

//--------------------- Marcio 21/11/2000 (multi moneda)
cMoeda:=""
nMoeda:= 0
nTaxa := 1
aMoeda:={}
For nX	:=	1	To 5  // Carrega array com as moedas ativas para o Combo.
	If(!(Empty(GetMv("MV_MOEDA"+Ltrim(STR(nX))))))
		AAdd(aMoeda,GetMv("MV_MOEDA"+Ltrim(STR(nX))))
	Else
		Exit
	EndIf
Next nX

//+--------------------------------------------------------------+
//¦ Inicializar o Ultimo numero do Remito.                       ¦
//+--------------------------------------------------------------+
If cPaisLoc <> "COL" //Denis - Colombia - 02/07
   dbSelectArea("SCM")
   dbSetOrder(1)
   dbSeek(xFilial("SCM")+"zzzzzzzzzzzz")
   If Eof()
	dbSkip(-1)
   EndIf
Else
   dbSelectArea("SCM")
   dbSetOrder(1)
   dbSeek(xFilial("SCM")+"zzzzzzzzzzzzz")
   If Eof()
	dbSkip(-1)
   EndIf
EndIf

If cPaisLoc == "CHI"  // Localizacao Chile  -  Denis(12/01/2000)	
	cRemNum := GetSX8Num("SCM","CM_REMITO")
EndIf

//cRtoInt := GetSX8Num("SCM","CM_ORT")  // Almacena en SX8 Numeracion Automat.
//+--------------------------------------------------------------+
//¦ Variaveis do Rodape do Modelo 2                              ¦
//+--------------------------------------------------------------+
nTotalItens:=0

//+--------------------------------------------------------------+
//¦ Titulo da Janela                                             ¦
//+--------------------------------------------------------------+
cTitulo := cRetTitle
If cPaisLoc $ "ARG/URU"
	cSerie  := "R  "
Else
	cSerie  := "   "
EndIf


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³verificando se eh rotina automatica³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if ( Type("l102Auto") != "L" .or. ! l102auto )

   oBrowse  := GetMBrowse()
   Setapilha()
   DEFINE MSDIALOG oDlg TITLE cTitulo From 0,0 To 360,650 OF oBrowse  PIXEL //oMainWnd
     @16,005 SAY OemtoAnsi(STR0072) SIZE 15,7 PIXEL		//	Tipo


	  @16,005 SAY OemtoAnsi(STR0072) SIZE 15,7 PIXEL		//	Tipo
  	  @14,035 MSGET oTipo VAR cTipo PICTURE "@!" When .T.;
	  Valid Pertence("NBD") .and. a102SetaF3(@oFor) SIZE 05, 07 OF oDlg PIXEL 
	
	  @16,050 SAY OemtoAnsi(STR0010) SIZE 30,7 PIXEL		//	Proveedor
	  @14,076 MSGET oFOR VAR ca102for PICTURE "@!" When .T.;
	  VALID a102fornec()	F3 cF3 SIZE 10, 07 OF oDlg PIXEL
	
	  @16,130 SAY OemtoAnsi(STR0011) SIZE 15,7 PIXEL		//	Loja
	  @14,145 MSGET oLoja VAR cLoja PICTURE "@!" When .T.;
	  VALID a102fornec()	SIZE 10, 07 OF oDlg PIXEL
	
	  @14,163 MSGET oFornec VAR cFornec PICTURE "@!" When .F.;
	  VALID .T. SIZE 120, 07 OF oDlg PIXEL
   If cPaisLoc == "ARG"
	  @29,005 SAY OemtoAnsi(STR0012) SIZE 30,7 PIXEL		//	Remito
	  @27,035 MSGET oRemSuc VAR cRemSuc PICTURE "@!" When .T.;
	  VALID A102VRemS()	SIZE 30, 07 OF oDlg PIXEL
	
	  @ 29,062 SAY "-" SIZE 05,07 PIXEL
	
	  @27,065 MSGET oRemNum VAR cRemNum PICTURE "@R99999999" WHEN .T.;
	  VALID a102VRemN() SIZE 40,07 of oDlg PIXEL
	
	  @ 29,110 SAY OemToAnsi(STR0108) SIZE 20,7 PIXEL
	  @ 27,128 MSGET oSerie Var cSerie PICTURE Pesqpict("SCM","CM_SERIE");
	  WHEN .F. SIZE 15,10 OF oDlg PIXEL
	
   Else
	
	  @29,005 SAY cRetTitle SIZE 35,7 PIXEL		
	  @27,045 MSGET oRemNum VAR cRemNum PICTURE PesqPict("SCM","CM_REMITO") When .T.;
	  VALID A102VRemN()	SIZE 50, 07 OF oDlg PIXEL

   EndIf

   If cPaisLoc == "COL"
		
      @29,091 SAY OemtoAnsi(STR0013) SIZE 30,7 PIXEL		//	N. Interno
      @27,109 MSGET oRtoInt VAR cRtoInt PICTURE "@R999999" When .F.;
      VALID .t. SIZE 10, 07 OF oDlg PIXEL

      @29,143 SAY OemtoAnsi(STR0014) SIZE 30,7 PIXEL		//	Transporte
      @27,163 MSGET oTransp VAR cTransp PICTURE "@!" When .T.;
      VALID a102transp()	F3 "SA4" SIZE 20, 07 OF oDlg PIXEL
	
      @29,245 SAY OemtoAnsi(STR0015) SIZE 30,7 PIXEL		//Fecha Emision
      @27,271 MSGET odDEmissao VAR dDEmissao PICTURE "@D" When .T.;
      VALID .t. SIZE 40, 07 OF oDlg PIXEL

   Else
      @29,170 SAY OemtoAnsi(STR0014) SIZE 30,7 PIXEL		//	Transporte
      @27,190 MSGET oTransp VAR cTransp PICTURE "@!" When .T.;
      VALID a102transp()	F3 "SA4" SIZE 20, 07 OF oDlg PIXEL
	
      @29,245 SAY OemtoAnsi(STR0015) SIZE 30,7 PIXEL		//Fecha Emision
      @27,281 MSGET odDEmissao VAR dDEmissao PICTURE "@D" When .T.;
      VALID .t. SIZE 40, 07 OF oDlg PIXEL
   EndIf
		
   If SCM->(FieldPos("CM_MOEDA"))>0 .and. SCM->(fieldpos("CM_TXMOEDA"))>0
	  @ 42,005 SAY OemToAnsi(STR0104) SIZE 25,07 PIXEL		//	Moneda
	  @ 40,035 MSCOMBOBOX oMoeda VAR cMoeda ITEMS aMoeda SIZE 40,07 OF oDlg PIXEL ON CHANGE (nTaxa:=RecMoeda(dDataBase,oMoeda:nAt),nMoedaCor:=oMoeda:nAt)
	
	  @ 42,095 SAY OemToAnsi(STR0105) SIZE 20,07 PIXEL		//	Tasa
	  @ 40,110 MSGET nTaxa OF oDlg PICTURE PesqPict("SCM","CM_TXMOEDA") PIXEL When .T. SIZE 45,07
   EndIf

   if cPaisLoc == "ARG"
	  @ 42,170 say OemToAnsi(STR0013)size 30,7 pixel     // Nº Int.
	  @ 40,190 msget oRtoInt Var cRtoInt picture "@R999999" when .f.;
	  size 27,10 of oDlg pixel
   endif

   if len(aTipoRem) > 0
      @ 42,220 say OemToAnsi(STR0072) size 25,07 pixel  // Tipo
	   @ 40,240 MSCOMBOBOX oTipoRem VAR cTipoRem ITEMS aTipoRem SIZE 80,50 OF oDlg PIXEL WHEN .T.
   endif

   oGet := MSGetDados():New(55,5,165,320,nOpcx,"A102LinOk","A102TudOk","+CM_ITEM",.T.,,,,300)

   @169,005 SAY OemtoAnsi(STR0016) SIZE 35,7 PIXEL		//	Total de Itens
   @167,040 MSGET oTotalItnes VAR nTotalItens PICTURE "@E 999" When .f.;
   VALID .t. SIZE 05, 07 OF oDlg PIXEL

   If !__lPyme
      @169,065 SAY OemtoAnsi(STR0017) SIZE 35,7 PIXEL		//	Despachante
      @167,103 MSGET oDesp VAR cDesp PICTURE "@!" When .T.;
      VALID .T. F3 "FOR" SIZE 10, 07 OF oDlg PIXEL

      @169,140 SAY OemtoAnsi(STR0018) SIZE 30,7 PIXEL		//	SUC.
      @167,155 MSGET oDespLj VAR cDespLj PICTURE "@!" When .T.;
      VALID Vazio() .Or. Existcpo("SA2",cDesp+CDespLj) SIZE 10, 07 OF oDlg PIXEL

      @169,200 SAY OemtoAnsi(STR0019) SIZE 40,7 PIXEL		//	N. Despacho
      @167,235 MSGET oDespacho VAR cDespacho PICTURE "@!" When .T.;
      VALID .T. SIZE 10, 07 OF oDlg PIXEL    
   EndIf

   ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcao:=1,IIf(oGet:TudoOk(),oDlg:End(),.F.)},{|| nOpcao:= 0 , oDlg:End()},,aButtons) CENTERED

else 

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³simula os gets para a gravacao posterior³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	nOpcA:= 1
	If nOpcX <> 5
	    // atualiza o aCols conforme aAutoItens
		msAuto2Acols(nOpcX,,"CM_ITEM")
		aValidGet := {}
		If nOpcX == 3		
			AADD(aValidGet,{"ca102for"   ,aAutoCab[ProcH("CM_FORNECE"),2], "a102fornec()"                           ,.T.})
			AADD(aValidGet,{"cloja"      ,aAutoCab[ProcH("CM_LOJA")   ,2], "a102fornec()"          			        ,.T.})
			AADD(aValidGet,{"cremnum"    ,aAutoCab[ProcH("CM_REMITO") ,2], "A102VRemN()"          			        ,.T.})
		EndIf											              		
	    AADD(aValidGet,{"ctransp"        ,aAutoCab[ProcH("CM_TRANS")  ,2], "a102transp()"		     				,.T.})
		AADD(aValidGet,{"dDEmissao"      ,aAutoCab[ProcH("CM_EMISSAO"),2], ".t."   	          	                    ,.T.})		
		AADD(aValidGet,{"cmoeda"         ,aAutoCab[ProcH("CM_MOEDA"),2]  , ".t."   	          	                    ,.T.})		
		AADD(aValidGet,{"ntaxa"          ,aAutoCab[ProcH("CM_TXMOEDA"),2], ".t."   	          	                    ,.T.})		
		If ! SCM->(MsVldGAuto(aValidGet)) // consiste os gets	
			nOpcA := 0
		EndIf	
		If nOpcA == 0 //.Or.!A102CabOk(@oCond,@oca120Forn,@oca120Loj,aRefImpos)
			nOpcA := 0
		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Valida os Gets referentes ao rodape³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If nOpcA == 0 .Or. ! SCM->(MsVldAcAuto(aValidGet,"A102LinOk(o)","A102TudOk(o)",,nOpcX,"CM_ITEM"))   // consiste o campos do Acols
			nOpcA := 0
		EndIf
	EndIf          

	nopcao := nopca

endif
If IntePms()
	Set Key VK_F10 To
EndIf	
If nOpcao == 1
	BEGIN TRANSACTION
		A102Grava(aRetQIE,nRecQEK,lEnviaCQ)	
		If ( __lSX8 )
			ConfirmSX8()
		EndIf
		EvalTrigger()
	END TRANSACTION	
	
	If nHdlPrv > 0 .and. (lLancPad40.or.lLancPad50.or.lLancPad60) .and. !__TTSInUse

		//+-----------------------------------------------------+
		//¦ Envia para Lancamento Contabil, se gerado arquivo   ¦
		//+-----------------------------------------------------+
		RodaProva(nHdlPrv,nTotalLanc)
		
		//+-----------------------------------------------------+
		//¦ Envia para Lancamento Contabil, se gerado arquivo   ¦
		//+-----------------------------------------------------+
		lLanctOk := cA100Incl(cArquivo,nHdlPrv,3,cLoteCom,lDigita,lAglutina)
		
		If lLanctOk
			For nC := 1 To Len(aRecnos)
				dbSelectArea("SCM")
				dbGoTo( aRecnos[nC] )
				RecLock("SCM",.F.)
				Replace CM_DTLANC With dDataBase
				MsUnLock()
			Next nC
		EndIf
	EndIf
Else
	If ( __lSX8 )
		RollBackSX8()
	EndIf
	For nF := 1 To Len(aParalelo)
		SC7->(DbGoTo(aParalelo[nF][4]))
		If Alltrim(SC7->C7_ENCER) == "P"
			Reclock("SC7",.F.)
			Replace  C7_ENCER   With  " "
			MsUnLock()
		EndIf
	Next nF
EndIf
RestArea(aArea) 
Return


/*/
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ A102Deleta  ¦ Autor ¦ José Lucas         ¦ Data ¦ 13/05/98 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Exclusao do Remito de Entrada de Materias.                 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦                                                            ¦¦¦
¦¦+-----------------------------------------------------------------------¦¦¦
¦¦¦         ACTUALIZACIONES EFECTUADAS DESDE LA CODIFICACION INICIAL      ¦¦¦
¦¦+-----------------------------------------------------------------------¦¦¦
¦¦¦Programador ¦ Data   ¦ BOPS ¦  Motivo da Alteracao                     ¦¦¦
¦¦+------------+--------+------+------------------------------------------¦¦¦
¦¦¦Jose Otermin¦28/04/99¦xxxxxx¦Ajuste para llevar Remito Interno-Layout  ¦¦¦
¦¦¦Jose Lucas  ¦19/05/99¦xxxxxx¦Apagado das atualizacoes do B2_NAOCLAS    ¦¦¦
¦¦¦Bruno Sobies¦22/12/99¦Melhor¦Control de LOTE e Devolvidas.             ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
/*/
Function a102Deleta(cAlias,nReg,nOpcx)


Local nQtdTot  := 0
Local nQtdOri  := 0
Local nQtdLib  := 0
Local nQtdRej  := 0
Local nQtdEstL := 0 
Local nQtdEstR := 0
Local aAreaAtu 		:= {}
Local lFileTMP 		:= .F.
Local cFileTMP 		:= " "
Local lLancPad40 	:= .F.
Local lLancPad50 	:= .F.
Local lLancPad55 	:= .F.
Local lLancPad65 	:= .F.
Local nMoedaCor 	:= 0
Local dDemissao 	:= cTod(" ")
Local cDesp 		:= " "
Local cDespLj 		:= " "
Local cRToInt 		:= " "
Local cDespacho 	:= " "
Local nUsado 		:= 0 
Local nCnt 			:= 0
Local nI 			:= 0
Local cCampo 		:= " "
Local cTitulo 		:= " "
Local cFilEnt 		:= " "
Local nResiduo 		:= 0
Local cMsg 			:= " "
Local lProcede 		:= .F.
Local aQuants 		:= {}
Local nAchoQuant 	:= 0
Local aArea 		:= {}
Local nRecOrig 		:= 0
Local nOrdOrig 		:= 0
Local nQtdDev 		:= 0
Local cMoeda 		:= " "
Local nTaxa 		:= 0
Local nOpcao 		:= 0
Local aMoeda 		:= {}
Local   cSeekDCF	:= ""
Local aButVisual	:= {}
Local bPMSDlgCM		:= {||PmsDlgCM(nOpcx,cRemito,cSerie,cA102For,cLoja,cTipo,"SCM")} // Chamada da Dialog de Gerenc. Projetos
Local nX			:= 0
Private cSerieRem 	:= ""
Private cArquivo	:= ""  
Private nHdlPrv		:= 0
Private nTotalLanc	:= 0
Private cLoteCom	:= ""  
Private nLinha		:= 0
Private cRemito		:= ""  
Private ca102for	:= ""  	
Private cLoja		:= ""  
Private cTransp		:= ""  
Private cRemSuc		:= ""  
Private cRemNum		:= ""  
Private cFornec		:= ""  
Private aHeader		:= {}
Private aCols		:= {}
Private nTotalItens	:= 0
Private cTes		:= ""  
Private cTipo		:= ""  
aRatAFZ    := {}
If __TTSInUse .and. lGeraLanc
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Nao e' permitido utilizar Lancamento On-Line com TTS ativado ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      Help(" ",1,"460TTSLANC")
      Return(.T.)
EndIf
nOpcx := 5
cTipo := "N"

//+--------------------------------------------------------------+
//¦ Variaveis referentes aos Lancamentos Contabéis...            ¦
//+--------------------------------------------------------------+
cArquivo := ""
cLoteCom := ""
lLancPad40 := .f. 
lLancPad50 := .f. 
lLancPad55 := .f. 
lLancPad60 := .f. 
lLancPad65 := .f. 
lLancPad95 := .f. 
nHdlPrv := 1 
nMoedaCor := 1
nTotalLanc := 0
nLinha     := 2


//+--------------------------------------------------------------+
//¦ Variaveis do Cabecalho do Modelo 2                           ¦
//+--------------------------------------------------------------+
cRemito   := SCM->CM_REMITO
dDEmissao := SCM->CM_EMISSAO
ca102for  := SCM->CM_FORNECE
cLoja     := SCM->CM_LOJA
If cPaisLoc <> "CHI"  // Localizacao Chile  -  Denis
	cDESP     := SCM->CM_DESP
	cDESPLJ   := SCM->CM_LOJADP
	cTransp   := SCM->CM_TRANS      // Jose Luis 27-04-99
	cDespacho := SCM->CM_NUMDES     // Jose Luis 27-04-99
Else
	cDESP     := SCM->CM_CODDESP
	cDESPLJ   := SCM->CM_LOJADES
	cTransp   := SCM->CM_CODTRAN      // Paulo Augusto 16/08/99
	cDespacho := SCM->CM_NUMDESP      // Paulo Augusto   16/08/99
EndIf

cRtoInt   := SCM->CM_ORT        // Jose Luis 27-04-99

If cPaisLoc <> "ARG"  // Localizacao Chile  -  Denis (12/01/2000)
	cRemSuc   := ""
	cRemNum   := SCM->CM_REMITO
Else
	cRemSuc   := SUBSTR(SCM->CM_REMITO,1,4)
	cRemNum   := SUBSTR(SCM->CM_REMITO,5,8)
EndIf

If SCM->(FieldPos("CM_SERIE")) > 0
	IF cPaisloc == "ARG"
		cSerie := SCM->CM_SERIE
	else
		cSerie := space(03)
	endif
endif

cTipoRem := SCM->CM_Tiporem

SA2->(dbSetOrder(1))
SA2->(dbSeek(xFilial("SA2")+ca102for))
cFornec:=Subs(SA2->A2_NOME,1,30)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega array com as moedas ativs para o Combo.      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aMoeda := {}
For nX	:=	1	To 5
	If(!(Empty(GetMv("MV_MOEDA"+LTrim(STR(nX))))))
		AAdd(aMoeda,GetMv("MV_MOEDA"+LTrim(STR(nX))))
	Else
		Exit
	Endif
Next nX

If SCM->(FieldPos("CM_TXMOEDA")) > 0
	If SCM->CM_MOEDA <> 0 .And.  SCM->CM_MOEDA <= Len(aMoeda)
		nTaxa		:=	SCM->CM_TXMOEDA
		cMoeda	:=	aMoeda[SCM->CM_MOEDA]
	ElseIf SCM->CM_MOEDA == 0
		nTaxa		:=	1
		cMoeda	:=	aMoeda[1]
	Else
		Help(" ",1,"NoMoeda")
	Endif
EndIf
nMoedaCor := SCM->CM_MOEDA

//+--------------------------------------------------------------+
//¦ Validando se pode ser apagado //Bruno                        ¦
//+--------------------------------------------------------------+
lProcede := .T.
nCnt := 0
dbSelectArea("SCM")
dbSetOrder(5)
dbSeek(xFilial("SCM")+cRemito+ca102for)
aQuants  := {}
While !EOF() .And. CM_FILIAL+CM_REMITO+CM_FORNECE == xFilial("SCM")+cRemito+ca102for
	If CM_QTDDEV <> 0           
      //"Fue efectuada una devolucion sobre este(a) "+ cRetTitle. "Elimine el(la) "+ cRetTitle +" de Devolucion PRIMERO." , "ATENCION"        	   	
	   MsgStop(OemToAnsi(STR0123 + cRetTitle + CHR(13)+CHR(10) + STR0124 + cRetTitle + STR0125 ), OemToAnsi(STR0025))		   
		lProcede := .F.
		Exit
	ElseIF !Empty(CM_NFISCAL)
	   cMsg  := OemToAnsi(STR0126)+cRetTitle+OemToAnsi(STR0127)	  //"Algun item de este(a) "+cRetTitle+" tiene una Factura Relacionada."       
		cMsg  := cMsg + CHR(13)+CHR(10) + OemToAnsi(STR0024) // "Elimine la Factura PRIMERO."
		MsgStop(cMsg, OemToAnsi(STR0025))  // "ATENCION"
		lProcede := .F.
		Exit
	EndIf
    // Consiste Existencia de OP ja encerrada
	If SCM->(FieldPos('CM_OP')) > 0
		If !Empty(SCM->CM_OP)
	    	aAreaAtu:=GetArea()
    		dbSelectArea("SC2")
   	 	dbSetOrder(1)
	    	If dbSeek(xFilial("SC2")+SCM->CM_OP)
    			If SC2->C2_QUANT <= SC2->C2_QUJE
    				MSGStop(OemToAnsi(STR0131) + SCM->CM_OP,OemToAnsi(STR0025)) //  "Hay una orden de producion cerrada para esta factura. Cancele la producion de la OP. :" ## Atencion
					lProcede := .F.
				EndIf
			EndIf
			RestArea(aAreaAtu)
		Endif		
	Else
		MsgStop(STR0132)
	EndIf			
	//-- Näo consiste Produtos que não atualizam estoque
	If (Rastro(SCM->CM_PRODUTO)) .AND. (SF4->(dbSeek(xFilial('SF4')+SCM->CM_TES, .F.)) .And. ;
		SF4->F4_ESTOQUE == 'S')
		nAchoQuant:=Ascan(aQuants,{|x| x[1] == SCM->CM_PRODUTO+SCM->CM_LOCAL+SCM->CM_LOTECTL+SCM->CM_NUMLOTE})
		If nAchoQuant > 0
			aQuants[nAchoQuant,2] := aQuants[nAchoQuant,2] + SCM->CM_QUANT
		Else
			AADD(aQuants,{SCM->CM_PRODUTO+SCM->CM_LOCAL+SCM->CM_LOTECTL+SCM->CM_NUMLOTE,SCM->CM_QUANT})
			nAchoQuant := Len(aQuants)
		EndIf
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o Servico do WMS.                                   ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If !LocIntDCF('SCM',.F.)
		lProcede := .F.
		Exit
	EndIf
	nCnt:=nCnt+1
	dbSelectArea("SCM")
	dbSkip()
EndDo

If !lProcede
	Return
ElseIf nCnt == 0
	Help(" ",1,"NOITENS")
	Return
EndIf

If IntePms()		// Integracao PMS 
	Aadd(aButVisual	, {'PROJETPMS',{||Eval(bPmsDlgCM)},OemToAnsi(STR0133)})	//'Gerenciamento de Projetos'
	SetKey( VK_F10, { || Eval(bPmsDlgCM)} )
EndIf

//+--------------------------------------------------------------+
//¦ Montagem do aHeader                                          ¦
//+--------------------------------------------------------------+
aHeader:={}
nUsado := 0
dbSelectArea("SX3")
dbSeek("SCM")
While !EOF() .And. (x3_arquivo == "SCM")
	If X3USO(x3_usado) .And. cNivel >= x3_nivel
		If cPaisLoc <> "CHI"  // Localizacao Chile  -  Denis (12/01/2000)
			nUsado:= nUsado + 1
			AADD(aHeader,{ x3titulo(), x3_campo, x3_picture,;
			x3_tamanho, x3_decimal, x3_valid,;
			x3_usado, x3_tipo, x3_arquivo,x3_context } )
		Else
			If !(ALLTRIM(X3_CAMPO)$"CM_RUTPRO/CM_FORNECE/CM_LOJA/CM_REMITO/CM_ORT/CM_RUTTRA/CM_EMISSAO/CM_CODTRAN/CM_NUMDESP/CM_CODDESP/CM_LOJADES")
				nUsado:= nUsado + 1
				AADD(aHeader,{ x3titulo(), x3_campo, x3_picture,;
				x3_tamanho, x3_decimal, x3_valid,;
				x3_usado, x3_tipo, x3_arquivo,x3_context } )
			EndIf
		EndIf
	EndIf
	dbSkip()
EndDo

aCOLS := {}

//+--------------------------------------------------------------+
//¦ Montando aCols                                               ¦
//+--------------------------------------------------------------+
nCnt := 0
dbSelectArea("SCM")
dbSetOrder(5)
dbSeek(xFilial("SCM")+cRemito+ca102for)
While !EOF() .And. CM_FILIAL+CM_REMITO+CM_FORNECE == xFilial("SCM")+cRemito+ca102for
	
	nCnt:=nCnt+1
	
	AADD(aCOLS,Array(Len(aHeader)+1))
	For nI := 1 to Len(aHeader)
		cCampo:=Alltrim(aHeader[nI,2])
		If aHeader[nI,10] #"V"
			aCOLS[Len(aCOLS)][nI] := FieldGet(FieldPos(cCampo))
		Else
			aCOLS[Len(aCOLS)][nI] := CriaVar(cCampo)
		EndIf
	Next i
	aCOLS[Len(aCOLS)][Len(aHeader)+1] := .F.
	
	dbSelectArea("SCM")
	dbSkip()
End

//+--------------------------------------------------------------+
//¦ Variaveis do Rodape do Modelo 2                              ¦
//+--------------------------------------------------------------+
nTotalItens:=nCnt

//+--------------------------------------------------------------+
//¦ Titulo da Janela                                             ¦
//+--------------------------------------------------------------+
cTitulo := cRetTitle
nOpcao := 0

//+--------------------------------------------------------------+
//¦ NOVA TELA DE DADOS - MARCIO 21/11/00                         ¦
//+--------------------------------------------------------------+

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³verifica se eh rotina automatica³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if ( ! l102auto )

   oBrowse  := GetMBrowse()
   Setapilha()
   DEFINE MSDIALOG oDlg TITLE cTitulo From 0,0 To 360,650 OF oBrowse  PIXEL //oMainWnd

   If cPaisLoc == "COL"
	
	  @16,005 SAY OemtoAnsi(STR0072) SIZE 15,7 PIXEL		//	Tipo
  	  @14,035 MSGET oTipo VAR cTipo PICTURE "@!" When .f.;
	  valid .t. SIZE 05, 07 OF oDlg PIXEL
		
	  @16,050 SAY OemtoAnsi(STR0010) SIZE 30,7 PIXEL		//	Proveedor
	  @14,076 MSGET oFOR VAR ca102for PICTURE "@!" When .f.;
	  VALID a102fornec()	F3 "FOR" SIZE 10, 07 OF oDlg PIXEL
	
	  @16,130 SAY OemtoAnsi(STR0011) SIZE 15,7 PIXEL		//	Loja
	  @14,145 MSGET oLoja VAR cLoja PICTURE "@!" When .f.;
	  VALID a102fornec()	SIZE 10, 07 OF oDlg PIXEL
	
	  @14,163 MSGET oFornec VAR cFornec PICTURE "@!" When .F.;
	  valid .t. SIZE 120, 07 OF oDlg PIXEL
	
   Else
	
	  @16,005 SAY OemtoAnsi(STR0010) SIZE 30,7 PIXEL		//	Proveedor
	  @14,035 MSGET oFOR VAR ca102for PICTURE "@!" When .f.;
	  VALID a102fornec()	F3 "FOR" SIZE 40, 07 OF oDlg PIXEL
	
	  @16,079 SAY OemtoAnsi(STR0011) SIZE 15,7 PIXEL		//	Loja
	  @14,094 MSGET oLoja VAR cLoja PICTURE "@!" When .f.;
	  VALID a102fornec()	SIZE 05, 07 OF oDlg PIXEL
	
	  @ 16,120 say OemToAnsi(STR0109) size 30,7 pixel   //Nombre
	  @ 14,150 MSGET oFornec VAR cFornec PICTURE "@!" When .F.;
	  valid .t. SIZE 171, 07 OF oDlg PIXEL
	
   EndIf

   If cPaisLoc == "ARG"
	  @29,005 SAY OemtoAnsi(STR0012) SIZE 30,7 PIXEL		//	Remito
	  @27,035 MSGET oRemSuc VAR cRemSuc PICTURE "@!" When .F.;
	  VALID A102VRemS()	SIZE 05, 07 OF oDlg PIXEL
	
	  @ 29,062 say "-" size 05,07 PIXEL
	
	  @27,065 msget oRemNum var cRemNum picture "@R99999999" when .f.;
	  valid a102VRemN() size 15,07 of oDlg PIXEL
	
	  @ 29,110 say OemToAnsi(STR0108) size 20,7 pixel
	  @27,128 msget oSerie Var cSerie picture PesqPict("SCM","CM_SERIE");
	  size 15,10 of oDlg pixel when .f.
	
   Else
	
	  @29,005 SAY cRetTitle SIZE 35,7 PIXEL		
	  @27,045 MSGET oRemNum VAR cRemNum PICTURE PesqPict("SCM","CM_REMITO") When .F.;
	  VALID A102VRemN()	SIZE 50, 07 OF oDlg PIXEL

   EndIf
	
   If cPaisLoc == "COL"
		
      @29,058 SAY OemtoAnsi(STR0013) SIZE 30,7 PIXEL		//	N. Interno
      @27,076 MSGET oRtoInt VAR cRtoInt PICTURE "@R999999" When .F.;
      VALID .t. SIZE 10, 07 OF oDlg PIXEL

      @29,143 SAY OemtoAnsi(STR0014) SIZE 30,7 PIXEL		//	Transporte
      @27,163 MSGET oTransp VAR cTransp PICTURE "@!" When .f.;
      VALID a102transp()	F3 "SA4" SIZE 20, 07 OF oDlg PIXEL
	
      @29,247 SAY OemtoAnsi(STR0015) SIZE 30,7 PIXEL		//Fecha Emision
      @27,271 MSGET odDEmissao VAR dDEmissao PICTURE "@D" When .f.;
      VALID .t. SIZE 40, 07 OF oDlg PIXEL
   Else
      @29,170 SAY OemtoAnsi(STR0014) SIZE 30,7 PIXEL		//	Transporte
      @27,190 MSGET oTransp VAR cTransp PICTURE "@!" When .f.;
      VALID a102transp()	F3 "SA4" SIZE 20, 07 OF oDlg PIXEL
	
      @29,245 SAY OemtoAnsi(STR0015) SIZE 30,7 PIXEL		//Fecha Emision
      @27,281 MSGET odDEmissao VAR dDEmissao PICTURE "@D" When .f.;
      VALID .t. SIZE 40, 07 OF oDlg PIXEL			
   EndIf

   If SCM->(FieldPos("CM_MOEDA"))>0 .and. SCM->(fieldpos("CM_TXMOEDA"))>0
   	  @ 42,005 SAY OemToAnsi(STR0104) SIZE 25,07 PIXEL		//	Moneda
   	  @ 40,035 MSCOMBOBOX oMoeda VAR cMoeda ITEMS aMoeda SIZE 50,50 OF oDlg PIXEL WHEN .F.
	
	  @ 42,095 SAY OemToAnsi(STR0105) SIZE 20,07 PIXEL		//	Tasa
  	  @ 40,110 MSGET nTaxa OF oDlg PICTURE PesqPict("SCM","CM_TXMOEDA") PIXEL When .f. SIZE 45,07
   EndIf

   If cPaisLoc == "ARG"
   	  @ 42,170 SAY OemToAnsi(STR0013) SIZE 30,07 PIXEL    // Nº Int.
	     @ 40,190 MSGET oRtoInt VAR cRtoInt PICTURE "@R999999" WHEN .f.;
	     SIZE 27,10 of oDlg PIXEL
   EndIf

   If len(aTipoRem) > 0
	 @ 42,245 SAY OemToAnsi(STR0072) SIZE 25,07 PIXEL    // Tipo
   	 @ 40,271 MSCOMBOBOX oTipoRem VAR cTipoRem ITEMS aTipoRem SIZE 50,50 PIXEL WHEN .f.
   EndIf

   oGet := MSGetDados():New(55,5,165,320,nOpcx,"A102LinOk","A102TudOk","+CM_ITEM",.T.,,,,300)

   @169,005 SAY OemtoAnsi(STR0016) SIZE 35,7 PIXEL		//	Total de Itens
   @167,040 MSGET oTotalItnes VAR nTotalItens PICTURE "@E 999" When .f.;
   VALID .t. SIZE 05, 07 OF oDlg PIXEL

   If !__lPyme
      @169,065 SAY OemtoAnsi(STR0017) SIZE 35,7 PIXEL		//	Despachante
      @167,103 MSGET oDesp VAR cDesp PICTURE "@!" When .f.;
      VALID .T. F3 "FOR" SIZE 10, 07 OF oDlg PIXEL

      @169,140 SAY OemtoAnsi(STR0018) SIZE 30,7 PIXEL		//	SUC.
      @167,155 MSGET oDespLj VAR cDespLj PICTURE "@!" When .f.;
      VALID Vazio() .Or. Existcpo("SA2",cDesp+CDespLj) SIZE 10, 07 OF oDlg PIXEL

      @169,200 SAY OemtoAnsi(STR0019) SIZE 40,7 PIXEL		//	N. Despacho
      @167,235 MSGET oDespacho VAR cDespacho PICTURE "@!" When .f.;
      VALID .T. SIZE 10, 07 OF oDlg PIXEL
   EndIf

   ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcao:=1,oGet:TudoOk(),oDlg:End()},{|| nOpcao:= 0 , oDlg:End()},,aButVisual) CENTERED

Else
	nOpcao := 1
endif

If IntePms()
	Set Key VK_F10 To
EndIf	
If (nopcao == 1)
	
	//+--------------------------------------------------------------+
	//¦ Excluir os registros do SCM                                  ¦
	//+--------------------------------------------------------------+
	dbSelectArea("SCM")
	dbSetOrder(5)  // CM_FILIAL + CM_REMITO + CM_FORNECE
	dbSeek(xFilial("SCM")+cRemito+ca102for)
	aArea := GetArea()
	
	//Acumular as quantidades por LOTE
	aQuants  := {}
	While !EOF() .And. CM_FILIAL+CM_REMITO+CM_FORNECE == xFilial("SCM")+cRemito+ca102for
		//-- Näo consiste Produtos que não atualizam estoque
		If (Rastro(SCM->CM_PRODUTO))
			SF4->( dbSetOrder(1) )
			SF4->( dbSeek(xFilial("SF4")+SCM->CM_TES) )
			If SF4->F4_ESTOQUE == "S"
				nAchoQuant:=Ascan(aQuants,{|x| x[1] == SCM->CM_PRODUTO+SCM->CM_LOCAL+SCM->CM_LOTECTL+SCM->CM_NUMLOTE})
				If nAchoQuant > 0
					aQuants[nAchoQuant,2] := aQuants[nAchoQuant,2] + SCM->CM_QUANT
				Else
					AADD(aQuants,{SCM->CM_PRODUTO+SCM->CM_LOCAL+SCM->CM_LOTECTL+SCM->CM_NUMLOTE,SCM->CM_QUANT})
					nAchoQuant := Len(aQuants)
				EndIf                          
			EndIf
		EndIf
		nCnt:=nCnt+1
		dbSelectArea("SCM")
		dbSkip()
	EndDo
	RestArea(aArea)
	
	If !lProcede
		Return
	EndIf
	
	//Vou checkar o Remito iten por iten para controlar o Lote e as Devoluções
	
	While !Eof() .and. CM_FILIAL+CM_REMITO+CM_FORNECE==xFilial("SCM")+cRemito+ca102for
		If CM_QTDDEV <> 0
         //"Fue efectuada una devolucion sobre este(a) "+ cRetTitle. "Elimine el(la) "+ cRetTitle +" de Devolucion PRIMERO." , "ATENCION"        	   			
	      MsgStop(OemToAnsi(STR0123 + cRetTitle + CHR(13)+CHR(10) + STR0124 + cRetTitle + STR0125 ), OemToAnsi(STR0025))		   		
			lProcede := .F.
			Exit
		ElseIF !Empty(CM_NFISCAL)
	      cMsg  := OemToAnsi(STR0126)+cRetTitle+OemToAnsi(STR0127)	//"Algun item de este(a) "+cRetTitle+" tiene una Factura Relacionada."       
			cMsg  := cMsg + CHR(13)+CHR(10) + OemToAnsi(STR0024) // "Elimine la Factura PRIMERO."
			MsgStop(cMsg, OemToAnsi(STR0025))  // "ATENCION"
			lProcede := .F.
			Exit
		EndIf
		If Rastro(SCM->CM_PRODUTO)
			SF4->( dbSetOrder(1) )
			SF4->( dbSeek(xFilial("SF4")+SCM->CM_TES) )
			If SF4->F4_ESTOQUE == "S"
				nAchoQuant:=Ascan(aQuants,{|x| x[1] == SCM->CM_PRODUTO+SCM->CM_LOCAL+SCM->CM_LOTECTL+SCM->CM_NUMLOTE})
				If SaldoLote(SCM->CM_PRODUTO,SCM->CM_LOCAL,SCM->CM_LOTECTL,SCM->CM_NUMLOTE,,,.T.) < aQuants[nAchoQuant,2]
					HELP(" ",1,"A100NOLOTE",,SCM->CM_PRODUTO+"  "+SCM->CM_LOCAL+"    "+SCM->CM_LOTECTL,5,4)
					lProcede := .F.
					Exit
				EndIf
			EndIf
		EndIf
		If SDA->(dbSeek(xFilial("SDA")+SCM->CM_PRODUTO+SCM->CM_LOCAL+SCM->CM_NUMSEQ+SCM->CM_REMITO+IIF(cPaisLoc=="ARG","X  ",SCM->CM_SERIE)+SCM->CM_FORNECE+SCM->CM_LOJA))
			If !(SDA->DA_QTDORI == SDA->DA_SALDO)
				Help(" ",1,"SDAJADISTR")
				lProcede := .F.
				Exit
			EndIf
		EndIf
		
	    nQtdTot  := 0
	    nQtdOri  := 0
	    nQtdLib  := 0
	    nQtdRej  := 0
	    nQtdEstL := 0 
	    nQtdEstR := 0
        
        If !Empty(SCM->CM_NUMCQ)
	        dbSelectArea("SD7")
    	    dbSetOrder(1)
        	dbSeek( xFilial()+SCM->CM_NUMCQ+SCM->CM_PRODUTO+SCM->CM_LOCAL )
	        While !Eof() .And. D7_FILIAL+D7_NUMERO+D7_PRODUTO+D7_LOCAL ==;
    	                    xFilial()+SCM->CM_NUMCQ+SCM->CM_PRODUTO+SCM->CM_LOCAL
        	
            	If SD7->D7_TIPO == 0
    	        	nQtdori  := SD7->D7_SALDO            // Original
        	    ElseIf SD7->D7_TIPO == 1
            	    nQtdLib  += SD7->D7_QTDE             // Liberada
	            ElseIf SD7->D7_TIPO == 2
    	            nQtdRej  += SD7->D7_QTDE             // Rejeitada
        	    ElseIf SD7->D7_TIPO == 6
            	    nQtdEstL += SD7->D7_QTDE             // Estorno Liberacao
	            ElseIf SD7->D7_TIPO == 7
    	            nQtdEstR += SD7->D7_QTDE             // Estorno Rejeicao
        	    EndIf
            	dbSkip()
     	   End

	        nQtdTot := nQtdOri - nQtdLib - nQtdRej + nQtdEstL + nQtdEstR        // Saldo

    	    If ( nQtdOri # nQtdTot ) 
        		Help(" ",1,"A102CQ")
            //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
            //³ Restaura a integridade da janela. Nao Processar a Exclusao.  ³
            //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
           		lProcede := .F.
		   		Exit
			EndIf
		EndIf
		dbSelectArea("SCM")
		DbSkip()
	Enddo
	
	RestArea(aArea)
	If !lProcede
		Return
	EndIf
	
	If lGeraLanc
		//+--------------------------------------------------------------+
		//¦ Nao Gerar os lancamento Contabeis On-Line                    ¦
		//+--------------------------------------------------------------+
		lLancPad55 := VerPadrao("755")
		lLancPad65 := VerPadrao("765")
	EndIf
	
	If (lLancPad55 .or. lLancPad65) .and. !__TTSInUse
		
		//+--------------------------------------------------------------+
		//¦ Posiciona numero do Lote para Lancamentos do Compras         ¦
		//+--------------------------------------------------------------+
		dbSelectArea("SX5")
		dbSeek(xFilial()+"09COM")
		cLoteCom:=IIF(Found(),Trim(X5_DESCRI),"COM ")
		nHdlPrv:=HeadProva(cLoteCom,"MATA102",Subs(cUsuario,7,6),@cArquivo)
		If nHdlPrv <= 0
			Help(" ",1,"A100NOPROV")
		EndIf
	EndIf
	
	dbSelectArea("SCM")
	dbSetOrder(5)  // CM_FILIAL + CM_REMITO + CM_FORNECE
	dbSeek(xFilial("SCM")+cRemito+ca102for)
	If Found()
		//+-------------------------------------------------------+
		//¦ Posicionar no arquivo de Fornecedores, utilizaçäo do  ¦
		//¦ campo A2_CONTA na Contabilizaçäo...                   ¦
		//+-------------------------------------------------------+
		SA2->( dbSetOrder(1) )
		SA2->( dbSeek(xFilial("SA2")+SCM->CM_FORNECE+SCM->CM_LOJA) )
		
		While !Eof() .and. CM_FILIAL+CM_REMITO+CM_FORNECE==xFilial("SCM")+cRemito+ca102for
			//+----------------------------------------------------------+
			//¦ VerIfica se havera movimentaçäo de Estoques...           ¦
			//+----------------------------------------------------------+
			SF4->( dbSetOrder(1) )
			SF4->( dbSeek(xFilial("SF4")+SCM->CM_TES) )
			If SF4->F4_ESTOQUE == "S"
				
				//+-------------------------------------------------------+
				//¦ Estornar Movimentacao de Poder de Terceiros.          ¦
				//+-------------------------------------------------------+
				If SF4->F4_PODER3 != "N"
					Poder3E()
				EndIf

				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Estorna os arquivos de Gerenciamento de Projetos - 2:Estorno,3:Exclusao ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				If IntePms()		// Integracao PMS
					PmsWriteCM(2,"SCM")
					PMsWriteCM(3,"SCM")
				EndIf
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Estorna o Servico do WMS (DCF)                           ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				LocIntDCF('SCM',.T.)
				//+-------------------------------------------------------+
				//¦ Actualizar cosots y lote del SCM.                     ¦
				//+-------------------------------------------------------+
				//Se for remito de devolucao de compra deve somar qtd ao estoque ao invés de subtrair
				If CM_TIPOREM == "5"
     				B2AtuComCM(1,5,CM_TIPOREM)
     			Else
     				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	    			//³ Inverte a TES para que a funcao B2ATUCOMCM entanda como estorno. ³
		    		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
					RecLock("SCM",.F.)
					Replace CM_TES With Str(IIF((Val(CM_TES)+500)>=1000,999,Val(CM_TES)+500),LEN(CM_TES))
					MsUnlock()
	     	        B2AtuComCM(-1,5)                                                                  
    	 			//---
    	 		Endif
    	 		//---	
				//+-------------------------------------------------------+
				//¦ Transferir material do CQ.                            ¦
				//+-------------------------------------------------------+
//      		RetiraCQ()
				// Atualiza os dados para o CQ
				dbSelectArea("SCM")
				A103AtuQuali(SCM->CM_PRODUTO, SCM->CM_REMITO, SCM->CM_SERIE, SCM->CM_FORNECE, SCM->CM_LOJA, SCM->CM_ITEM, cTipo,.T.,2)				
				
				If !Empty(SCM->CM_PEDIDO)
				    IF (SC7->(DbSeek(xFilial("SC7")+SCM->CM_PEDIDO+SCM->CM_ITEMPED)))
					   dbSelectArea("SB2")
					   If DbSeek(xFilial("SB2")+SCM->CM_PRODUTO+SC7->C7_LOCAL)
					      RecLock("SB2",.F.)
					      Replace B2_SALPEDI With B2_SALPEDI + SCM->CM_QUANT
						  Replace B2_SALPED2 With B2_SALPED2 + SCM->CM_QTSEGUM	// Sergio Fuzinaka - 08.01.02
					      MsUnLock()
					   Endif   
					Endif   
				EndIf
				
			EndIf
			
			If !Empty(SCM->CM_PEDIDO)
				//+-------------------------------------------------------+
				//¦ Estorna o Residuo eliminado na Opcao de El. de Res.   ¦
				//+-------------------------------------------------------+
				cFilEnt := xFilial("SC7")
				
				SC7->( dbSetOrder(1) )
				SC7->( dbSeek( xFilEnt(cFilEnt)+SCM->CM_PEDIDO+SCM->CM_ITEMPED ) )
				
				nResiduo := 0
				If !Empty(SC7->C7_RESIDUO)
					nResiduo := SC7->C7_QUANT - (SC7->C7_QUJE + SCM->CM_QUANT)
					RecLock("SC7",.F.)
					Replace C7_RESIDUO With " "
					MsUnLock()
				Else
					RecLock("SC7",.F.)
					Replace C7_QUJE With (SC7->C7_QUJE - SCM->CM_QUANT)
					Replace C7_ENCER        With " "
					MsUnLock()
				EndIf
				
			EndIf
			
			//+--------------------------------------------------+
			//¦ Gera lancamento Contab. a nivel de Itens         ¦
			//+--------------------------------------------------+
			IF lLancPad55 .and. !__TTSInUse
				nTotalLanc := nTotalLanc + DetProva(nHdlPrv,"755","MATA102",cLoteCom,@nLinha)
			EndIf
			If lLancPad65
				nTotalLanc := nTotalLanc + DetProva(nHdlPrv,"765","MATA102",cLoteCom,@nLinha)
			EndIf
			DbSelectArea("SCM")
			If cPaisLoc <> "CHI" .and. ALLTRIM(SCM->CM_TIPO) == "D"
				nRecOrig := Recno()
				nOrdOrig := IndexOrd()
				nQtdDev  := CM_QUANT
				DbSetOrder(4)
				DbSeek(xFilial()+CM_REMORI+CM_ITEMORI+CM_FORNECE+CM_LOJA)
				IF found()
					RecLock("SCM",.F.)
					Replace CM_QTDDEV  With CM_QTDDEV  - nQtdDev
					Replace CM_QTDACLA With CM_QTDACLA + nQtdDev
					MsUnLock()
				EndIf
				DbSetOrder(nOrdOrig)
				DbGoTo(nRecOrig)
			EndIf
			dbSelectArea("SCM")
			RecLock("SCM",.F.)
			dbDelete()
			MsUnLock()
			dbSkip()
		End
	EndIf
	
	If nHdlPrv > 0 .and. (lLancPad55.or.lLancPad65) .and. !__TTSInUse
		
		//+-----------------------------------------------------+
		//¦ Envia para Lancamento Contabil, se gerado arquivo   ¦
		//+-----------------------------------------------------+
		RodaProva(nHdlPrv,nTotalLanc)
		
		//+-----------------------------------------------------+
		//¦ Envia para Lancamento Contabil, se gerado arquivo   ¦
		//+-----------------------------------------------------+
		cA100Incl(cArquivo,nHdlPrv,3,cLoteCom,lDigita,lAglutina)
	EndIf
	
EndIf
Return

/*
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ A102Devol¦ Autor ¦ Bruno/Lucas           ¦ Data ¦ 28/11/99 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ remitos de devoluci¢n.                                     ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦ REMC030 - Generaci¢n de remitos de devoluci¢n.             ¦¦¦
¦¦+-----------------------------------------------------------------------¦¦¦
¦¦¦         ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.             ¦¦¦
¦¦+-----------------------------------------------------------------------¦¦¦
¦¦¦Programador ¦ Data   ¦ BOPS ¦  Motivo da Alteracao                     ¦¦¦
¦¦+------------+--------+------+------------------------------------------¦¦¦
¦¦¦            ¦        ¦      ¦                                          ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/

Function a102Devol()

Local aButVisual := {}
Local bPmsDlgCM	:= {||PmsDlgCM(nOpcx,If(cPaisLoc == "ARG",cRemsuc+cRemNum,cRemNum),cSerie,cA102For,cLoja,cTipo,"SCM")} // Chamada da Dialog de Gerenc. Projetos
Local aRecRemOri	:= {}
Local nMoedaCor 	:= 0
Local cRastro		:= " "
Local aGetSD		:= {}
Local nUsado		:= 0
Local cCampo		:= " "
Local dDemissao		:= cTod(" ")
Local cTitulo		:= " "
Local cCntItem		:= " "
Local nLongLinha	:= 0	
Local nZ			:= 0                     
Local nY            := 0         
Local nCosStd		:= 0
Local aCusto		:= {}
Local nRecno		:= 0
Local nOrder		:= 0
Local cChave		:= " "
Local cItemOri		:= " "
Local nQtdDev		:= 0
Local lLanctOK      := .F.
Local cMoeda		:= " "
Local nTaxa			:= 0
Local nOpcao		:= 0
Local cDesp			:= " "
Local oSerie
Local cSerie		:= " "
Local nTipo			:= 0
Local nX		:= 0
Local i		:= 0
Local nC		:= 0
Private cArquivo	:= " "	
Private nOpcx		:= 0
Private nHdlPrv		:= 0
Private nTotalLanc	:= 0
Private cLoteCom	:= " "
Private nLinha		:= 0
Private cCtremor	:= " "	
Private aHeader		:= {}
Private aCols		:= {}
Private ca102for	:= " "
Private cLoja		:= " "
Private cFornec		:= " "
Private nTotalItens	:= 0
Private nQuant		:= 0
Private cTipo		:= " "
Private cPrefixo	:= " "	
Private cRemito		:= " "
Private cRemSuc		:= " "
Private cRtoInt		:=	Criavar("CM_ORT")
Private cTransp		:=	Criavar("CM_TRANS")
Private aMoeda		:= {}
Private lLancPad50	:= .F.
Private lLancPad60	:= .F.
Private lLancPad65	:= .F.
Private aRecnos		:= {}
aRatAFZ    			:= {}
If __TTSInUse .and. lGeraLanc
      //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
      //³ Nao e' permitido utilizar Lancamento On-Line com TTS ativado ³
      //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      Help(" ",1,"460TTSLANC")
      Return(.T.)
EndIf
For nX	:=	1	To MoedFin()  // Carrega array com as moedas ativas para o Combo.
	If(!(Empty(GetMv("MV_MOEDA"+LTrim(STR(nX))))))
		AAdd(aMoeda,GetMv("MV_MOEDA"+LTrim(STR(nX))))
	Else
		Exit
	EndIf
Next
cDesp     := Space(06)  // Despachante
cDespLj   := Space(02)  // Sucursal del Despachante
cDespacho := Space(10)  // Nro de Despacho

cTipo := "N"
nOpcx := 3
NtIPO := "N"
aRecRemOri  := {}

//+--------------------------------------------------------------+
//¦ Variaveis referentes aos Lancamentos Contabéis...            ¦
//+--------------------------------------------------------------+
cArquivo := ""
cLoteCom := ""
lLancPad40 := .F.
lLancPad50 := .F.
lLancPad55 := .F.
lLancPad60 := .F.
lLancPad65 := .F.
lLancPad95 := .F.
nHdlPrv := 1
nMoedaCor := 1
nTotalLanc := 0 
nTotal := 0
cLoteCom   := ""
nLinha     := 2


//+-----------------------------------------------+
//| Desativar tecla F4 para Remito Devolucao      |
//+-----------------------------------------------+
set key VK_F4 to 



cRastro    := GETMV("MV_RASTRO") // Control de rastreabilidad.
//+--------------------------------------------------------------+
//¦ Controla remito original por:                                ¦
//¦                              'O'-Nro. ORT                    ¦
//¦                              'R'-Nro. Remito                 ¦
//¦                              'N'-Nro controla                ¦
//+--------------------------------------------------------------+
If cPaisLoc <> "COL" // Localizacao Colombia
	cCtRemOr := GETNEWPAR("MV_CTREMOR","O") // Controla remito original (O/R/N)
Else
	cCtRemOr := GETNEWPAR("MV_CTREMOR","R")
EndIf

If IntePms()		// Integracao PMS 
	Aadd(aButVisual	, {'PROJETPMS',{||Eval(bPmsDlgCM)},OemToAnsi(STR0133)})	//'Gerenciamento de Projetos'
	SetKey( VK_F10, { || Eval(bPmsDlgCM)} )
EndIf

//+--------------------------------------------------------------+
//¦ Montagem do aHeader                                          ¦
//+--------------------------------------------------------------+
aGetSD  := {}
aHeader := {}
nUsado  := 0
dbSelectArea("SX3")
dbSeek("SCM")
While !EOF() .And. (x3_arquivo == "SCM")
	IF (X3USO(x3_usado) .And. cNivel >= x3_nivel .AND. Alltrim(X3_CAMPO) #"CM_PEDIDO".AND.Alltrim(X3_CAMPO) # "CM_ITEMPED";
		.AND. Alltrim(X3_CAMPO) #"CM_ORT" .AND. Alltrim(X3_CAMPO) #"CM_REMITO");
		.Or. (Alltrim(X3_CAMPO) $ "CM_REMORI/CM_ITEMORI" .OR. Alltrim(X3_CAMPO)=="CM_ORTORI")
		nUsado:= nUsado + 1
		If Alltrim(X3_CAMPO) $ "CM_REMORI/CM_ITEMORI/CM_ORTORI"
			AADD(aHeader,{ x3titulo(), x3_campo, x3_picture,;
			x3_tamanho, x3_decimal, 'a102VDev()',;
			x3_usado, x3_tipo, x3_arquivo,x3_context } )
			If cCtRemOr!="N"  // somente editar se controla por Remito ou ORT
				AAdd(aGetSd,X3_CAMPO)
			EndIf
		ElseIf !Alltrim(X3_CAMPO) $ "CM_QTDDEV/CM_QTDACLA"
			AADD(aHeader,{ x3titulo(), x3_campo, x3_picture,;
			x3_tamanho, x3_decimal, x3_valid,;
			x3_usado, x3_tipo, x3_arquivo,x3_context } )
		EndIf
		If Alltrim(X3_CAMPO) $ "CM_COD/CM_QUANT/CM_LOCAL/CM_PRODUTO/CM_UM/CM_CFO"
			AAdd(aGetSd,X3_CAMPO)
		EndIf
		If Alltrim(X3_CAMPO) $ "CM_TES"
			aHeader[Len(aHeader)][1] := OemToAnsi(STR0067) // "Tipo salida"
			AAdd(aGetSd,X3_CAMPO)
		EndIf
	EndIf
	dbSkip()
EndDo

aCOLS := Array(1,Len(aHeader)+1)

//+--------------------------------------------------------------+
//¦ Montagem do aCols                                            ¦
//+--------------------------------------------------------------+
For i:=1 to Len(aHeader)
	cCampo:=Alltrim(aHeader[i,2])
	If aHeader[i,10] #"V"
		IF aHeader[i,8] == "C"
			If alltrim(aHeader[i,2])=="CM_ITEM"
				aCOLS[1][i] := "01"
			Else
				aCOLS[1][i] := SPACE(aHeader[i,4])
			EndIf
		ElseIf aHeader[i,8] == "N"
			aCOLS[1][i] := 0
		ElseIf aHeader[i,8] == "D"
			aCOLS[1][i] := dDataBase
		ElseIf aHeader[i,8] == "M"
			aCOLS[1][i] := ""
		Else
			aCOLS[1][i] := .F.
		EndIf
	Else
		aCols[1][i] := CriaVar(cCampo)
	EndIf
Next i
aCOLS[1][Len(aHeader)+1] := .F.

//+--------------------------------------------------------------+
//¦ Variaveis do Cabecalho do Modelo 2                           ¦
//+--------------------------------------------------------------+
cRemito   := space(08)
dDEmissao := dDataBase  // Fecha de Emision Original del Comprobante
ca102for  := Space(06)  // Proveedor
cLoja     := Space(02)  // Cod.Sucursal de Proveedor
cFornec   := Space(30)  // Proveedor
cTipoRem  := "5"        // Remito de Devolucion

//---------------------------------------
// iNICIALIZAR O ÚLTIMO NÚMERO DO REMITO
//---------------------------------------
If cPaisLoc <> "COL" //Denis - Colombia - 02/07
   dbSelectArea("SCM")
   dbSetOrder(1)
   dbSeek(xFilial("SCM")+"zzzzzzzzzzzz")
   If Eof()
	dbSkip(-1)
   EndIf
Else 
   dbSelectArea("SCM")
   dbSetOrder(1)
   dbSeek(xFilial("SCM")+"zzzzzzzzzzzzz")
   If Eof()
	dbSkip(-1)
   EndIf
EndIf

If cPaisLoc<>"ARG"  //  Localizacao Chile  -  Denis (12/01/2000)
	cRemSuc:=""
	cRemNum:=space(TamSX3("CM_REMITO")[1])
Else
	cRemSuc   := "ENTR"   // Nro de Punto Emisor
	cRemNum   := Space(8) // Nro de Remito de Entrada
EndIf

If cPaisLoc == "CHI"  // Localizacao Chile  -  Denis(12/01/2000)	
  	cRemNum := GetSX8Num("SCM","CM_REMITO")
EndIf
//--------------------- Marcio 21/11/2000 (multi moneda)
If SCM->(fieldpos("CM_MOEDA"))>0 .and. SCM->(fieldpos("CM_TXMOEDA"))>0
	nTaxa:=SCM->CM_TXMOEDA
//	cMoeda:=GetMv("MV_MOEDA"+LTrim(str(SCM->CM_MOEDA)))
    cMoeda:= "MV_MOEDA" + str(SCM->CM_MOEDA,1)
	If type(cMoeda)!="U"
		cMoeda:=&(cMoeda)
	Else
		cMoeda:=space(8)
	EndIf
EndIf

//+--------------------------------------------------------------+
//¦ Variaveis do Rodape do Modelo 2                              ¦
//+--------------------------------------------------------------+
nTotalItens:=0
cSerie := space(02)

//+--------------------------------------------------------------+
//¦ Titulo da Janela                                             ¦
//+--------------------------------------------------------------+
cTitulo := cRetTitle

//+--------------------------------------------------------------+
//¦ NOVA TELA DE DADOS - MARCIO 21/11/00                         ¦
//+--------------------------------------------------------------+

oBrowse  := GetMBrowse()
Setapilha()
DEFINE MSDIALOG oDlg TITLE cTitulo From 0,0 To 360,650 OF oBrowse  PIXEL //oMainWnd
	
If cPaisLoc == "COL"
	
	@16,005 SAY OemtoAnsi(STR0072) SIZE 15,7 PIXEL		//	Tipo
	@14,035 MSGET oTipo VAR cTipo PICTURE "@!" When .T.;
	valid .t. SIZE 05, 07 OF oDlg PIXEL
	
	@16,050 SAY OemtoAnsi(STR0010) SIZE 30,7 PIXEL		//	Proveedor
	@14,076 MSGET oFOR VAR ca102for PICTURE "@!" When .T.;
	VALID a102fornec()	F3 "FOR" SIZE 10, 07 OF oDlg PIXEL
	
	@16,130 SAY OemtoAnsi(STR0011) SIZE 15,7 PIXEL		//	Loja
	@14,145 MSGET oLoja VAR cLoja PICTURE "@!" When .T.;
	VALID a102fornec()	SIZE 10, 07 OF oDlg PIXEL
	
	@14,163 MSGET oFornec VAR cFornec PICTURE "@!" When .F.;
	valid .t. SIZE 120, 07 OF oDlg PIXEL
	
Else
	
	@16,005 SAY OemtoAnsi(STR0010) SIZE 30,7 PIXEL		//	Proveedor
	@14,035 MSGET oFOR VAR ca102for PICTURE "@!" When .T.;
	VALID a102fornec()	F3 "FOR" SIZE 10, 07 OF oDlg PIXEL
	
	@16,079 SAY OemtoAnsi(STR0011) SIZE 15,7 PIXEL		//	Loja
	@14,094 MSGET oLoja VAR cLoja PICTURE "@!" When .T.;
	VALID a102fornec()	SIZE 05, 07 OF oDlg PIXEL
	
	@16,120 say OemToAnsi(STR0109) size 30,7 pixel     //Nombre
	@14,150 MSGET oFornec VAR cFornec PICTURE "@!" When .F.;
	valid .t. SIZE 171, 07 OF oDlg PIXEL
	
EndIf

If cPaisLoc == "ARG"
	@29,005 SAY OemtoAnsi(STR0012) SIZE 30,7 PIXEL		//	Remito
	@27,035 MSGET oRemSuc VAR cRemSuc PICTURE "@!" When .T.;
	VALID A102VRemS()	SIZE 05, 07 OF oDlg PIXEL
	
	@ 29,062 say "-" size 05,07 PIXEL
	
	@27,065 msget oRemNum var cRemNum picture "@R99999999" when .T.;
	valid a102VRemN() size 15,07 of oDlg PIXEL
	
	@ 29,110 say OemToAnsi(STR0108) size 20,7 pixel
	@ 27,128 msget oSerie Var cSerie picture PesqPict("SCM","CM_SERIE");
	when .f. size 15,10 of oDlg pixel
	
Else
	
	@29,005 SAY cRetTitle SIZE 35,7 PIXEL		
	@27,045 MSGET oRemNum VAR cRemNum PICTURE PesqPict("SCM","CM_REMITO") When .T.;
	VALID A102VRemN()	SIZE 50, 07 OF oDlg PIXEL

EndIf
	
If cPaisLoc == "COL"		
   @29,091 SAY OemtoAnsi(STR0013) SIZE 30,7 PIXEL		//	N. Interno
   @27,109 MSGET oRtoInt VAR cRtoInt PICTURE "@R999999" When .F.;
   VALID .t. SIZE 10, 07 OF oDlg PIXEL

   @29,143 SAY OemtoAnsi(STR0014) SIZE 30,7 PIXEL		//	Transporte
   @27,163 MSGET oTransp VAR cTransp PICTURE "@!" When .T.;
   VALID a102transp()	F3 "SA4" SIZE 20, 07 OF oDlg PIXEL
	
   @29,245 SAY OemtoAnsi(STR0015) SIZE 30,7 PIXEL		//Fecha Emision
   @27,271 MSGET odDEmissao VAR dDEmissao PICTURE "@D" When .T.;
   VALID .t. SIZE 40, 07 OF oDlg PIXEL		
Else	
   @29,170 SAY OemtoAnsi(STR0014) SIZE 30,7 PIXEL		//	Transporte
   @27,190 MSGET oTransp VAR cTransp PICTURE "@!" When .T.;
   VALID a102transp()	F3 "SA4" SIZE 20, 07 OF oDlg PIXEL
	
   @29,245 SAY OemtoAnsi(STR0015) SIZE 30,7 PIXEL		//Fecha Emision
   @27,281 MSGET odDEmissao VAR dDEmissao PICTURE "@D" When .T.;
   VALID .t. SIZE 40, 07 OF oDlg PIXEL		
EndIf

If SCM->(FieldPos("CM_MOEDA"))>0 .and. SCM->(fieldpos("CM_TXMOEDA"))>0
	@ 42,005 SAY OemToAnsi(STR0104) SIZE 25,07 PIXEL		//	Moneda
	@ 40,035 MSCOMBOBOX oMoeda VAR cMoeda ITEMS aMoeda SIZE 40,07 OF oDlg PIXEL ON CHANGE (nTaxa:=RecMoeda(dDataBase,oMoeda:nAt),nMoedaCor:=oMoeda:nAt)
	
	@ 42,095 SAY OemToAnsi(STR0105) SIZE 20,07 PIXEL		//	Tasa
	@ 40,110 MSGET nTaxa OF oDlg PICTURE PesqPict("SCM","CM_TXMOEDA") PIXEL When .T. SIZE 45,07
EndIf

if cPaisLoc = "ARG"
	@42,170 say OemToAnsi(STR0013) size 30,7 pixel
	@40,190 msget oRtoInt Var cRtoInt picture "@R999999" when .f.;
	size 27,10 of oDlg pixel
endif

if len(aTipoRem) > 0
	@42,245 say OemToAnsi(STR0072) size 25,07 pixel
	@40,271 mscombobox oTipoRem Var cTiporem items aTipoRem size 50,50 of Odlg pixel when .f.
endif

oGet := MSGetDados():New(55,5,165,320,nOpcx,"A102LinOk","A102TudOk","+CM_ITEM",.T.,,,,300)

@169,005 SAY OemtoAnsi(STR0016) SIZE 35,7 PIXEL		//	Total de Itens
@167,040 MSGET oTotalItnes VAR nTotalItens PICTURE "@E 999" When .f.;
VALID .t. SIZE 05, 07 OF oDlg PIXEL

If !__lPyme
   @169,063 SAY OemtoAnsi(STR0017) SIZE 43,7 PIXEL		//	Despachante
   @167,103 MSGET oDesp VAR cDesp PICTURE "@!" When .T.;
   VALID .T. F3 "FOR" SIZE 10, 07 OF oDlg PIXEL

   @169,140 SAY OemtoAnsi(STR0018) SIZE 30,7 PIXEL		//	SUC.
   @167,155 MSGET oDespLj VAR cDespLj PICTURE "@!" When .T.;
   VALID Vazio() .Or. Existcpo("SA2",cDesp+CDespLj) SIZE 10, 07 OF oDlg PIXEL

   @169,200 SAY OemtoAnsi(STR0019) SIZE 40,7 PIXEL		//	N. Despacho
   @167,235 MSGET oDespacho VAR cDespacho PICTURE "@!" When .T.;
   VALID .T. SIZE 10, 07 OF oDlg PIXEL
EndIf

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcao:=1,oGet:TudoOk(),oDlg:End()},{|| nOpcao:= 0 , oDlg:End()},,aButVisual) CENTERED

If IntePms()
	Set Key VK_F10 To
EndIf	
If nOpcao == 1
	
	//+--------------------------------------------------------------+
	//¦ Criacao da A102GrvDev(), José Aurélio 07/06/02...            ¦
	//+--------------------------------------------------------------+	
 	BEGIN TRANSACTION
		A102GrvDev(aRecRemOri,dDemissao,nCosSTD,cSerie)	
		If ( __lSX8 )
			ConfirmSX8()
		EndIf
		EvalTrigger()
	END TRANSACTION	
	
	If nHdlPrv > 0 .and. (lLancPad65.or.lLancPad50.or.lLancPad60) .and. !__TTSInUse
			
		//+-----------------------------------------------------+
		//¦ Envia para Lancamento Contabil, se gerado arquivo   ¦
		//+-----------------------------------------------------+
		RodaProva(nHdlPrv,nTotalLanc)
		
		//+-----------------------------------------------------+
		//¦ Envia para Lancamento Contabil, se gerado arquivo   ¦
		//+-----------------------------------------------------+
		lLanctOk := cA100Incl(cArquivo,nHdlPrv,3,cLoteCom,lDigita,lAglutina)
		
		If lLanctOk
			For nC := 1 To Len(aRecnos)
				dbSelectArea("SCM")
				dbGoTo( aRecnos[nC] )
				RecLock("SCM",.F.)
				Replace CM_DTLANC With dDataBase
				MsUnLock()
			Next nC
		EndIf
	EndIf
Else
	If ( __lSX8 )
		RollBackSX8()
	EndIf		
EndIf

Return

/*
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Fun‡Æo    ¦ RemC031  ¦ Autor ¦ Bruno Sobieski        ¦ Data ¦ 25.11.99 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descri‡Æo ¦ Valida‡äes do Remito de devolu‡Æo.                         ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦ Remc030                                                    ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦  DATA    ¦ BOPS ¦                  ALTERACAO                          ¦¦¦
¦¦+----------+------+-----------------------------------------------------¦¦¦
¦¦¦Leonardo  ¦xxxxxx¦20.12.99 - validação do campo CM_ORTORI              ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
Function a102VDev()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de variaveis utilizadas no programa atraves da funcao    ³
//³ SetPrvt, que criara somente as variaveis definidas pelo usuario,    ³
//³ identIficando as variaveis publicas do sistema utilizadas no codigo ³
//³ Incluido pelo assistente de conversao do AP5 IDE                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local _cVar 	:= " "
Local lAchou	:= .F.
Local nPositOri	:= 0
Local nPosReOri	:= 0
Local nPosOrTor	:= 0
Local aCols		:= {}
Local nPosProd	:= 0
Local cSeek		:= " "
Local nPosQtd	:= 0
Local nPosUm	:= 0
Local nPosSeg	:= 0
Local nPosQSeg	:= 0
Local nPosnLot	:= 0
Local nPoslCtl	:= 0
Local nPoslTvl	:= 0
Local nQacum	:= 0
Local nZ		:= 0
_cVar := ReadVar()
lAchou   := .F.
If Alltrim(_cVar)$"M->CM_REMORI/M->CM_ITEMORI/M->CM_ORTORI"
	nPosItOri:= Ascan(aHeader,{|x| alltrim(X[2])=="CM_ITEMORI"})
	nPosReOri:= Ascan(aHeader,{|x| alltrim(X[2])=="CM_REMORI"})
	nPosORTOr:= Ascan(aHeader,{|x| alltrim(X[2])=="CM_ORTORI"})
	If Alltrim(_cVar) == "M->CM_REMORI" .And. Empty(&(_cVar)) .And.;
		cCtRemOr=="R"  // por Remito
		// Nesta situação, o campo remito original é obrigatório
		HELP("  ",1,"NOREMORI")
		aCols[n][nPosItOri]  := "  "
		lAchou  := .F.
	ElseIf Alltrim(_cVar) == "M->CM_ORTORI" .And. Empty(&(_cVar)) .And.;
		cCtRemOr=="O"  // por ORT
		// o campo ORT original é obrigatório
		HELP("  ",1,"NOORTORI")
		aCols[n][nPosItOri]  := "  "
		lAchou  := .F.
	ElseIf Alltrim(_cVar) $ "M->CM_REMORI/M->CM_ORTORI" .And. Empty(&(_cVar))
		aCols[n][nPosItOri]  := "  "
		lAchou   := .T.
	Else
		nPosProd := Ascan(aHeader,{|x| alltrim(X[2])=="CM_PRODUTO"})
		lAchou   := .T.
		DbSelectArea("SCM")
		If cCtRemOr=="O"
			DbSetOrder(3)   // tipoc+ORT
			cSeek := IIf(Alltrim(_cVar)=="M->CM_ITEMORI",aCols[n][nPosORTOr],&(_cVar))
			DbSeek(xFilial("SCM")+" "+cSeek)
			If Found()
				While !EOF().And.CM_FILIAL+CM_TIPOC+CM_ORT == xFilial()+" "+cSeek
					If  CM_QUANT == CM_QTDDEV .Or. CM_TIPOREM  == '5'.Or.CM_PRODUTO<>aCols[n][nPosProd];
						.Or. IIf(Alltrim(_cVar)=="M->CM_ITEMORI",CM_ITEM#&(_cVar),.F.)
						DbSkip()
						Loop
					Else
						lAchou   := .T.
						Exit
					EndIf
				Enddo
			EndIf
		Else
			SCM->(DbSetOrder(5))   // remito+proveedor+sucursal
			cSeek := IIf(Alltrim(_cVar)=="M->CM_ITEMORI",aCols[n][nPosReOri],M->CM_REMORI)
			
			DbSeek(xFilial("SCM")+cSeek+ca102for+cLoja)
			If Found()
				While !EOF().And.CM_FILIAL+CM_REMITO+CM_FORNECE+CM_LOJA == xFilial()+cSeek+ca102for+cLoja
					If CM_QUANT == CM_QTDDEV .Or. CM_TIPOREM  == '5'.Or.CM_PRODUTO<>aCols[n][nPosProd];
						.Or. IIf(Alltrim(_cVar)=="M->CM_ITEMORI",CM_ITEM#&(_cVar),.F.)
						DbSkip()
						Loop
					Else
						lAchou   := .T.
						Exit
					EndIf
				Enddo
			EndIf
		EndIf
		
		If lAchou
			nPosQtd  := Ascan(aHeader,{|x| alltrim(X[2])=="CM_QUANT"})
			nPosUM   := Ascan(aHeader,{|x| alltrim(X[2])=="CM_UM"})
			nPosSeg  := Ascan(aHeader,{|x| alltrim(X[2])=="CM_SEGUM"})
			nPosQSeg := Ascan(aHeader,{|x| alltrim(X[2])=="CM_QTSEGUM"})
			nPosNLot := Ascan(aHeader,{|x| alltrim(X[2])=="CM_NUMLOTE"})
			nPosLCtl := Ascan(aHeader,{|x| alltrim(X[2])=="CM_LOTECTL"})
			nPosLtVl := Ascan(aHeader,{|x| alltrim(X[2])=="CM_DTVALID"})
			nPosReOri:= Ascan(aHeader,{|x| alltrim(X[2])=="CM_REMORI"})
			nPosORTOr:= Ascan(aHeader,{|x| alltrim(X[2])=="CM_ORTORI"})
			nPosLoc  := Ascan(aHeader,{|x| alltrim(X[2])=="CM_LOCAL"})
			nPosTes  := Ascan(aHeader,{|x| alltrim(X[2])=="CM_TES"})
			
			nQAcum   := 0
			If Alltrim(_cVar)$"M->CM_REMORI/M->CM_ORTORI"
				aCols[n][nPosItOri]  := CM_ITEM
			EndIf
			For nZ:= 1  To Len(aCols)
				If nZ<>n
					If !aCols[nZ][Len(aHeader)+1] .And. IIf( cCtRemOr=="O",aCols[nZ][nPosORTOr],aCols[nZ][nPosReOri]) + aCols[nZ][nPosItOri] == cSeek+IIf(Alltrim(_cVar)=="M->CM_ITEMORI",&(_cVar),aCols[n][nPosItOri])
						nQAcum   := nQAcum   +  aCols[nZ][nPosQtd]
					EndIf
				EndIf
			Next
			If nQAcum  >= (CM_QUANT-CM_QTDDEV)
				HELP("  ",1,"QTDDEV")
				If Alltrim(_cVar)$"M->CM_REMORI/M->CM_ORTORI"
					aCols[n][nPosItOri]  := "  "
				EndIf
				lAchou  := .F.
			Else
				If cCtRemOr=="O"
					aCols[n][nPosReOri] := CM_REMITO
				Else
					If nPosORTor > 0
						aCols[n][nPosORTor] := CM_ORT
					EndIf
				EndIf
				If aCols[n][nPosQtd] > CM_QUANT-(CM_QTDDEV+nQAcum)
					aCols[n][nPosQtd]    := CM_QUANT- (CM_QTDDEV+nQAcum)
					aCols[n][nPosUM]     := CM_UM
					aCols[n][nPosLoc]    := CM_LOCAL
					aCols[n][nPosTes]    := RetFldProd(SB1->B1_COD,"B1_TS")
					If (nPosSeg+nPosQSeg) > 0
						aCols[n][nPosQSeg]    := CM_QTSEGUM
						aCols[n][nPosSeg]     := CM_SEGUM
					EndIf
				EndIf
				If (nPosNLot + nPosLCtl) >  0
					aCols[n][nPosNLot]    := CM_NUMLOTE
					aCols[n][nPosLCtl]    := CM_LOTECTL
					aCols[n][nPosLtVl]    := CM_DTVALID
				EndIf
			EndIf
		EndIf
	EndIf
EndIf

Return(lACHOU)

/*
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ DevAuto()¦ Autor ¦ José Lucas            ¦ Data ¦ 20/06/98 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Devolucao Automatica.                                      ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
// Substituido pelo assistente de conversao do AP5 IDE em 09/09/99 ==> Function DevAuto
Static Function DevAuto()

//+---------------------------------------------------------+
//¦ Gerar Devolucao automatica para acertar os saldos em    ¦
//¦ estoque e tratar o custo.                               ¦
//+---------------------------------------------------------+
dbSelectArea("SB2")
dbSeek(xFilial()+SCM->CM_PRODUTO+SCM->CM_LOCAL)
If EOF()
	CriaSB2(SCM->CM_PRODUTO,SCM->CM_LOCAL)
EndIf
RecLock("SB2",.F.)
//Replace B2_NAOCLAS With B2_NAOCLAS + SCM->CM_QUANT
Replace B2_SALPEDI With B2_SALPEDI - SCM->CM_QUANT

//+------------------------------------------+
//¦ Gera Devolucao automatica                ¦
//+------------------------------------------+
dbSelectArea("SD3")
RecLock("SD3",.T.)
Replace D3_FILIAL       With xFilial("SD3")
Replace D3_DOC          With SCM->CM_REMITO
Replace D3_COD          With SCM->CM_PRODUTO
Replace D3_UM           With SCM->CM_UM
Replace D3_QUANT        With SCM->CM_QUANT
Replace D3_SEGUM        With SCM->CM_SEGUM
Replace D3_QTSEGUM      With SCM->CM_QTSEGUM
Replace D3_EMISSAO      With dDatabase
Replace D3_GRUPO        With SB1->B1_GRUPO
Replace D3_TIPO         With SB1->B1_TIPO
Replace D3_CF           With "DE0"
Replace D3_LOCAL        With SCM->CM_LOCAL
Replace D3_TM           With "499"
Replace D3_USUARIO      With CUSERNAME
Replace D3_NUMSEQ       With SCM->CM_NUMSEQ
Replace D3_CHAVE        With SubStr(D3_CF,2,1)+"0"
If lGeraLanc
	Replace D3_DTLANC       With dDataBase
EndIf
//+---------------------------------------------+
//¦ Baixa o Lote por FIFO ou pelo lote,         ¦
//¦ caso esteja definido no empenho.            ¦
//+---------------------------------------------+
If Rastro(SD3->D3_COD)
	If !IsProdMOD(SD3->D3_COD)
		//      If Empty(SD3->D3_NUMLOTE)
		//              BaixaLote("SD3",NIL,.F.)
		//      Else
		//              BaixaLote("SD3",SD3->D3_NUMLOTE,.T.)
		//              RecLock("SB8",.F.)
		//              Replace B8_EMPENHO With B8_EMPENHO + SCM->CM_QUANT
		//      EndIf
	EndIf
EndIf

//+------------------------------------------------------+
//¦ Criar um Lote para o Produto.                        ¦
//+------------------------------------------------------+
SB1->( dbSetOrder(1) )
SB1->( dbSeek(xFilial("SB1")+SCM->CM_PRODUTO) )

cProduto := SCM->CM_PRODUTO
cLocal   := SCM->CM_LOCAL
nQuant   := SCM->CM_QUANT
dData    := SCM->CM_EMISSAO
dDtValid := SCM->CM_DTVALID

// Origem do Lancto
// "RE" - Remito de Entrada
// "RS" - Remito de Saída
// "CP" - Compras
// "VT" - Vendas

cOrigLan := "001"
nEmp     := CriaVar("B8_EMPENHO")
cLoteFor := SCM->CM_LOTEFOR
cChave   := SCM->CM_REMITO+PAD("X",3)+SCM->CM_FORNECE+SCM->CM_LOJA+SCM->CM_PRODUTO
cLoteCtl := SCM->CM_LOTECTL

//+------------------------------------------------------+
//¦ Descobre o sub-lote                                  ¦
//+------------------------------------------------------+

IF cRastro$"LS" // Si trata por "L"ote o "S"ublote
	
	cLote := NextLote(cProduto,"S")
	
	dbSelectArea("SB8")
	RecLock("SB8",.T.)
	Replace B8_FILIAL  with xFilial("SB8"),;
	B8_NUMLOTE with cLote,;
	B8_PRODUTO with cProduto,;
	B8_LOCAL   with cLocal,;
	B8_DATA    with dData,;
	B8_SALDO   with nQuant,;
	B8_EMPENHO with nEmp,;
	B8_ORIGLAN with cOrigLan,;
	B8_LOTEFOR with cLoteFor,;
	B8_CHAVE   with cChave,;
	B8_QTDORI  with nQuant
	
	//+------------------------------------------------------+
	//¦ Descobre o lote de controle                          ¦
	//+------------------------------------------------------+
	cLoteCtl := If(Empty(cLoteCtl),NextLote(cProduto,"L"),cLoteCtl)
	cLoteCtl := If(Empty(cLoteCtl),"AUTO"+cLote,cLoteCtl)
	
	//+------------------------------------------------------+
	//¦ VerIfica se a data de validade pode ser utilizada    ¦
	//+------------------------------------------------------+
	nRegistro:=Recno()
	If dbSeek(xFilial()+cProduto+cLocal+cLoteCtl+IF(Rastro(cProduto,"S"),cLote,""))
		If dDtValid #SB8->B8_DTVALID
			Help(" ",1,"A240DTVALI")
			dDtValid:=SB8->B8_DTVALID
		EndIf
	EndIf
	
	//+------------------------------------------------------+
	//¦ Grava no registro o Lote e a Data de Validade        ¦
	//+------------------------------------------------------+
	dbGoto(nRegistro)
	RecLock("SB8",.F.)  // SB8 - Saldos por Lote
	Replace B8_LOTECTL with cLoteCtl
	Replace B8_DTVALID with dDtValid
	MsUnLock()
	
	//+------------------------------------------------------+
	//¦ Grava informaçöes em SB8 baseado no Pto de Entrada...¦
	//+------------------------------------------------------+
	If ExistBlock("MGRAVSB8")
		ExecBlock("MGRAVSB8",.F.,.F.)
	EndIf
	
	//+------------------------------------------------------+
	//¦ Faz a Baixa de lote.                                 ¦
	//+------------------------------------------------------+
	dbSelectArea("SD5")  // SD5 - Solicitudes por SubLote
	RecLock("SD5",.T.)
	Replace D5_FILIAL  with xFilial("SD5"),;
	D5_NUMSEQ  with SCM->CM_NUMSEQ,;
	D5_PRODUTO with cProduto,;
	D5_LOCAL   with cLocal,;
	D5_DOC     with SCM->CM_REMITO,;
	D5_SERIE   with SCM->CM_ITEM,;
	D5_DATA    with dData,;
	D5_ORIGLAN with cOrigLan,;
	D5_NUMLOTE with cLote,;
	D5_CLIFOR  with SCM->CM_FORNECE,;
	D5_LOJA    with SCM->CM_LOJA,;
	D5_QUANT   with nQuant,;
	D5_LOTEFOR with cLoteFor,;
	D5_LOTECTL with IF(!Empty(cLoteCtl),cLoteCtl,"AUTO"+cNumLote),;
	D5_DTVALID with dDtValid
	MsUnlock()
	
	dbSelectArea("SCM")
	RecLock("SCM",.F.)
	Replace  CM_NUMLOTE With SB8->B8_NUMLOTE
	Replace  CM_LOTECTL With SB8->B8_LOTECTL
	Replace  CM_DTVALID With SB8->B8_DTVALID
	MsUnlock()
EndIf
//+--------------------------------------------+
//¦ Pega os custos medios atuais               ¦
//+--------------------------------------------+
aCM := PegaCMAtu(SCM->CM_PRODUTO,SCM->CM_LOCAL)
//+--------------------------------------------+
//¦ Grava o custo da movimentacao              ¦
//+--------------------------------------------+
aCusto := GravaCusD3(aCM)
//+-------------------------------------------------------+
//¦ Atualiza o saldo atual (VATU) com os dados do SD3     ¦
//+-------------------------------------------------------+
B2AtuComD3(aCusto)

IF cRastro$"LS"
	dbSelectArea("SD3")
	RecLock("SD3",.F.)
	//+----------------------------------------------------+
	//¦ Grava o numero do lote que foi criado no arquivo   ¦
	//¦ de movimentaçöes.                                  ¦
	//+----------------------------------------------------+
	Replace D3_NUMLOTE With SB8->B8_NUMLOTE
	Replace D3_LOTECTL With SB8->B8_LOTECTL
	Replace D3_DTVALID With SB8->B8_DTVALID
	MsUnlock()
EndIf

Return

/*
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ EnviaCQ  ¦ Autor ¦ José Lucas            ¦ Data ¦ 20/06/98 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Tranferir material para o CQ fazendo o controle de Lotes.  ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
Static Function EnviaCQ()

lControle := .F.

cLocDest  := GetMV("MV_CQ")
cLocProc  := GetMv("MV_LOCPROC")

//+--------------------------------------------------------------+
//¦ VerIficar tratamento de SKIP-LOTE para possivel tranferência ¦
//¦ para um almoxarIfado indisponivel CQ.                        ¦
//+--------------------------------------------------------------+
dbSelectArea("SA5")
dbSetOrder(1)
dbSeek( xFilial("SA5")+SubStr(ca102for,1,6)+cLoja+SCM->CM_PRODUTO )
If Found() .and. (SA5->A5_SKIPLOT > 0 .or. SB1->B1_NOTAMIN > SA5->A5_NOTA)
	
	nRestoSkip := Mod(A5_ENTREGA,A5_SKIPLOT)
	
	If SA5->A5_SKIPLOT > 0
		RecLock("SA5",.F.)
		Replace A5_ENTREGA With A5_ENTREGA + 1
	EndIf
	
	If A5_NOTA >= SB1->B1_NOTAMIN
		If nRestoSkip == 0
			lControle := .T.
		EndIf
	Else
		//+-----------------------------------------------------------------+
		//¦ Se este fornecedor nao tem pontuacao suficiente, mandar para CQ ¦
		//+-----------------------------------------------------------------+
		lControle := .T.
	EndIf
	
EndIf

//+--------------------------------------------------------------+
//¦ VerIficar tratamento de SKIP-LOTE para possivel tranferência ¦
//¦ para um almoxarIfado indisponivel CQ.                        ¦
//+--------------------------------------------------------------+
If lControle
	dbSelectArea("SA5")
	dbSetOrder(1)
	dbSeek( xFilial()+SubStr(ca102for,1,6)+cLoja+SCM->CM_PRODUTO )
	If Found() .and. (SA5->A5_SKIPLOT > 0 .or. SB1->B1_NOTAMIN > SA5->A5_NOTA)
		If A5_NOTA >= SB1->B1_NOTAMIN
			If nRestoSkip == 0
				cIdentD7:=SCM->CM_PRODUTO+SCM->CM_REMITO+SCM->CM_ITEM+SCM->CM_FORNECE+SCM->CM_LOJA
				cChaveD1:=SCM->CM_PRODUTO+SCM->CM_REMITO+SCM->CM_ITEM+SCM->CM_FORNECE+SCM->CM_LOJA
				TransAut( SCM->CM_PRODUTO, SCM->CM_UM, SCM->CM_LOCAL, ;
				SCM->CM_PRODUTO, SCM->CM_UM, cLocDest, SCM->CM_QUANT,;
				SCM->CM_NUMLOTE, SCM->CM_LOTECTL, cIdentD7 )
				
				Pergunte("MTA100",.F.)
				RecLock("SA5",.F.)
				dbSelectArea("SCM")
				RecLock("SCM",.F.)
				Replace CM_LOCAL   With cLocDest
				Replace CM_NUMCQ   With SD7->D7_NUMERO
			EndIf
		Else
			//+-----------------------------------------------------------------+
			//¦ Se este fornecedor nao tem pontuacao suficiente, mandar para CQ ¦
			//+-----------------------------------------------------------------+
			cIdentD7:=SCM->CM_PRODUTO+SCM->CM_REMITO+SCM->CM_ITEM+SCM->CM_FORNECE+SCM->CM_LOJA
			cChaveD1:=SCM->CM_PRODUTO+SCM->CM_REMITO+SCM->CM_ITEM+SCM->CM_FORNECE+SCM->CM_LOJA
			
			TransAut( SCM->CM_PRODUTO, SCM->CM_UM, SCM->CM_LOCAL, ;
			SCM->CM_PRODUTO, SCM->CM_UM, cLocDest, SCM->CM_QUANT,;
			SCM->CM_NUMLOTE, SCM->CM_LOTECTL, cIdentD7 )
			
			Pergunte("MTA100",.F.)
			RecLock("SA5",.F.)
			dbSelectArea("SCM")
			RecLock("SCM",.F.)
			Replace CM_LOCAL   With cLocDest
			Replace CM_NUMCQ   With SD7->D7_NUMERO
		EndIf
	EndIf
EndIf
Return

/*
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ Poder3A  ¦ Autor ¦ José Lucas            ¦ Data ¦ 20/07/98 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Atualizar e Efetuar o Controle de Terceiros.               ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
Static Function Poder3A()

Local aCpoSD:=Array(17)
Local aCustoSB6:=Array(5)
cProduto  := SCM->CM_PRODUTO
cLocal    := SCM->CM_LOCAL


//+----------------------------------------------------------+
//¦ Obter o valor unitario do Item do Remito...              ¦
//+----------------------------------------------------------+

//+----------------------------------------------------------+
//¦ Atualiza o saldo controle de Poder Em/DE Terceiros...    ¦
//+----------------------------------------------------------+
dbSelectArea("SB2")
dbSeek(xFilial()+cProduto+cLocal)
If SF4->F4_ESTOQUE == "S"
	RecLock("SB2",.F.)
	//+-------------------------------------------------------+
	//¦ Recebimento de Terceiros                              ¦
	//+-------------------------------------------------------+
	If SF4->F4_PODER3 == "R"
		Replace B2_QTNP  With B2_QTNP+SCM->CM_QUANT
	ElseIf SF4->F4_PODER3 == "D"
		Replace B2_QNPT  With B2_QNPT-SCM->CM_QUANT
	EndIf
	MsUnLock()
Else
	If SF4->F4_PODER3 $ "DR"
		dbSelectArea("SB2")
		If dbSeek(xFilial()+cProduto+cLocal)
			RecLock("SB2",.F.)
		Else
			CriaSB2(cProduto,cLocal)
		EndIf
		If SF4->F4_PODER3 == "D"
			Replace B2_QTER  With B2_QTER-SCM->CM_QUANT
		Else
			Replace B2_QTER  With B2_QTER+SCM->CM_QUANT
		EndIf
		MsUnLock()
	EndIf
EndIf

If nTotal > 0
	//+----------------------------------------------------------+
	//¦ Gravar o Array de Saldo Em/De Poder de Terceiros         ¦
	//+----------------------------------------------------------+
	aCpoSD[01]:= SCM->CM_FORNECE
	aCpoSD[02]:= SCM->CM_LOJA
	aCpoSD[03]:= SCM->CM_PRODUTO
	aCpoSD[04]:= SCM->CM_LOCAL
	aCpoSD[05]:= SCM->CM_VUNIT
	aCpoSD[06]:= "D"
	aCpoSD[07]:= SCM->CM_REMITO
	aCpoSD[08]:= "REM"
	aCpoSD[09]:= SCM->CM_EMISSAO
	aCpoSD[10]:= SCM->CM_EMISSAO
	aCpoSD[11]:= SF4->F4_CF
	aCpoSD[12]:= SCM->CM_QUANT
	aCpoSD[13]:= SCM->CM_UM
	aCpoSD[14]:= SCM->CM_QTSEGUM
	aCpoSD[15]:= SCM->CM_SEGUM
	aCpoSD[16]:= nTotal
	aCpoSD[17]:= SCM->CM_IDENTB6
	
	//+-----------------------------------------------------------+
	//¦ Gravar as movimentaçöes no Arquivo De/Poder Terceiros.    ¦
	//+-----------------------------------------------------------+
	aCustoSB6[1] := SCM->CM_CUSTO1	
	aCustoSB6[2] := SCM->CM_CUSTO2	
	aCustoSB6[3] := SCM->CM_CUSTO3	
	aCustoSB6[4] := SCM->CM_CUSTO4	
	aCustoSB6[5] := SCM->CM_CUSTO5	
	
	cChaveSB6 := SCM->CM_IDENTB6+cProduto
	aCustoEnt := AtuaSB6(SF4->F4_CODIGO,cChaveSB6,aCpoSD,aCustoSB6,cTipo)
EndIf
Return

/*
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ RemDupl  ¦ Autor ¦ José Lucas            ¦ Data ¦ 20/07/98 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Simular as Duplicatas do Remitos para efeito do calculod do¦¦¦
¦¦¦          ¦ calculo do Custo de Entrada.Montar as Duplicatas do Remitos¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
Static Function RemDupl()

Local i := 0
Local ni	:= 0

nTotVenc := 0.00

//+------------------------------------------------------+
//¦ VerIfica se condicao de pagamento e' valida          ¦
//+------------------------------------------------------+
If Len(aVenc) == 0
	aVenc:={{ctod("  /  /  "),0}}
	Help(" ",1,"A100COND")
	lRet:=.F.
EndIf

nDup := Len(aVenc)

aDupl:= Array(nDup)

If !Empty(Len(aVenc))
	For i:=1 to Len(aVenc)-1
		aVenc[i][2] := Round(aVenc[i][2],2)
		nTotVenc    := nTotVenc + aVenc[i][2]
	Next i
	aVenc[Len(aVenc)][2] := Round(nTotal - nTotVenc,2)
EndIf

//+--------------------------------------------------------------+
//¦ Monta o Array de Duplicatas a Pagar                          ¦
//+--------------------------------------------------------------+
aVencAux:= {}
nMaxDupl:= GetMV("MV_MAXD")
cPrefixo:= "REM"
cNumero := SCM->CM_REMITO
cParcela:= IIF(nDup > 1,GetMV("MV_1DUP"),"1")
cVencmto:= SCM->CM_EMISSAO
nDup    := IIF(nDup > nMaxDupl, nMaxDupl, nDup)
nTotDup := 0
cValor  := 0

For ni:=1 to nDup
	cValor   := cValor + aVenc[ni][2]
	cVencmto := aVenc[ni][1]
	nTotDup  := nTotDup + cValor
	aDUPL[ni] := cPrefixo+"¦"+cNumero+"¦ "+cParcela+" ¦";
	+DTOC(cVencmto)+"¦ "+Transform(cValor,"@E 9,999,999,999,999.99")
	AADD(aVencAux,{cPrefixo,cNumero,cParcela,cVencmto,cValor})
	cParcela := IIF(cParcela==SPACE(1),"A",CHR(ASC(cParcela)+1))
Next ni
Return

/*
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ RemCusto ¦ Autor ¦ José Lucas            ¦ Data ¦ 20/07/98 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Obter o Custo com base nos impostos calculados através da  ¦¦¦
¦¦¦          ¦ Amarraçäo TES X Impostos.                                  ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
// Substituido pelo assistente de conversao do AP5 IDE em 09/09/99 ==> Function RemCusto
Static Function RemCusto()

Local nC := 0

cCalcImpv  := GetMV("MV_GERIMPV")
aImpVarSD1 := Array(6)
aImpVarSF1 := {}

aCpoSD    := Array(17)
aCusto    := Array(1,11)
aCustoSB6 := Array(5)
aCustoEnt := {}
aDupl     := {}
aImpCusto := {}

aImpVarSD1[1] := SCM->CM_QUANT
aImpVarSD1[2] := SCM->CM_TOTAL/SCM->CM_QUANT
aImpVarSD1[3] := SCM->CM_TOTAL
aImpVarSD1[4] := 0.00
aImpVarSD1[5] := 0.00
aImpVarSD1[6] := {}
aImpCusto := {}

//+------------------------------------------------------------------+
//¦ Disparar rotina para executar o RdMake para Calculo dos Impostos ¦
//+------------------------------------------------------------Lucas-+
//A100TesxIp( aImpVarSD1 )

//+------------------------------------------------------------------+
//¦ Acumula os Impostos do Item em "aImpVarSF1" [Totais]             ¦
//¦                                                                  ¦
//¦ aImpVarSD1[6,nC,8] > Cpo.Gravação "Valor do Imposto"             ¦
//¦ aImpVarSD1[6,nC,9] > Cpo.Gravação "Base de Cálc.do Imposto"      ¦
//+------------------------------------------------------------------+
For nC := 1 To Len( aImpVarSD1[6] )
	If aImpVarSD1[6,nC,4] > 0.00
		
		AAdd(aImpCusto,{aImpVarSD1[6,nC,1],aImpVarSD1[6,nC,2],;
		aImpVarSD1[6,nC,3],aImpVarSD1[6,nC,4],;
		aImpVarSD1[6,nC,5],aImpVarSD1[6,nC,11],;
		aImpVarSD1[6,nC,12]})
		
		If (nE := aScan( aImpVarSF1,{|x| x[2] == aImpVarSD1[6,nC,8] } )) == 0
			AAdd( aImpVarSF1, { aImpVarSD1[6,nC,1], aImpVarSD1[6,nC,8], 0.00 } )
			nE := Len( aImpVarSF1 )
		EndIf
		aImpVarSF1[ nE,3 ] := aImpVarSF1[ nE,3 ] + aImpVarSD1[6,nC,4]
		
		If (nE := aScan( aImpVarSF1,{|x| x[2] == aImpVarSD1[6,nC,9] } )) == 0
			AAdd( aImpVarSF1, { aImpVarSD1[6,nC,1],aImpVarSD1[6,nC,9], 0.00 } )
			nE := Len( aImpVarSF1 )
		EndIf
		aImpVarSF1[nE,3] := aImpVarSF1[nE,3] + aImpVarSD1[6,nC,3]
		
		//+---------------------------------------------------------------+
		//¦ Somar o imposto ao Total do Item.                             ¦
		//+---------------------------------------------------------Lucas-+
		If SubStr( aImpVarSD1[6,nC,5],1,1 ) == "1"
			nTotal := nTotal + aImpVarSD1[6,nC,4]
		EndIf
		
	EndIf
Next nC

//+---------------------------------------------------------------------+
//¦ Grava o Custo considerando para os impostos os campos da tabela SFC ¦
//+---------------------------------------------------------------Lucas-+
//+---------------------------------------------------------------------+
//¦ Nova estrutura de aCusto,  considerando  os  impostos  variaveis e  ¦
//¦ permitindo a compatibilidade com o aCusto anterior e as funçöes de  ¦
//¦ tratamento de Custos (SIGACUSX.PRX)                                 ¦
//¦                                                                     ¦
//¦ aCusto[n][01] := Valor total da Nota                                ¦
//¦ aCusto[n][02] := Array com impostos variaveis.                      ¦
//¦   Onde : aCusto[n][2][1] := Código do Imposto                       ¦
//¦          aCusto[n][2][2] := Alíquota do Imposto                     ¦
//¦          aCusto[n][2][3] := Base de Cálculo do Imposto              ¦
//¦          aCusto[n][2][4] := Valor Calculado do Imposto              ¦
//¦          aCusto[n][2][5] := "SSS"                                   ¦
//¦                              +++-> Inclui no Valor da Duplicata     ¦
//¦                               ++-> Inclui no Total da Nota Fiscal   ¦
//¦                                +-> Credita se para cálculo do Custo ¦
//¦          aCusto[n][2][6] := Valor do Frete (Rateado)                ¦
//¦          aCusto[n][2][7] := Imposto sobre o Frete                   ¦
//¦ aCusto[n][03] := 0.00                                               ¦
//¦ aCusto[n][04] := " "                                                ¦
//¦ aCusto[n][05] := " "                                                ¦
//¦ aCusto[n][06] := Nota Fiscal Original                               ¦
//¦ aCusto[n][07] := Serie da Nota Fiscal Original                      ¦
//¦ aCusto[n][08] := Codigo do Produto                                  ¦
//¦ aCusto[n][09] := Array com impostos variaveis.                      ¦
//¦ aCusto[n][10] := Quantidade do item da Nota Fiscal                  ¦
//¦ aCusto[n][11] := 0.00                                               ¦
//+---------------------------------------------------------------Lucas-+
////////////// Cambio aCusto[n][x]  por aCusto [1][x] 30/04/99 Luis
////////////// Cambio aCusto [1][01] para usar costo STD del Producto
////////////// aCusto[1][01] := nTotal
aCusto[1][01] := nCosSTD
aCusto[1][02] := IIf(cCalcImpV=="S",AClone(aImpCusto),0.00)
aCusto[1][03] := 0.00
aCusto[1][04] := "N"
aCusto[1][05] := "N"
aCusto[1][06] := Space(15)
aCusto[1][07] := Space(02)
aCusto[1][08] := cProduto
aCusto[1][09] := cLocal
aCusto[1][10] := SCM->CM_QUANT
aCusto[1][11] := 0.00
Return

/*
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ ReqAuto()¦ Autor ¦ José Lucas            ¦ Data ¦ 20/06/98 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Requisicao Automatica.                                     ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
// Substituido pelo assistente de conversao do AP5 IDE em 09/09/99 ==> Function ReqAuto
Static Function ReqAuto()

//+-------------------------------------------------------+
//¦ Gerar Requisicao automatica para acertar os saldos em ¦
//¦ estoque e tratar o custo.                             ¦
//+-------------------------------------------------------+
dbSelectArea("SB2")
dbSeek(xFilial()+SCM->CM_PRODUTO+SCM->CM_LOCAL)
If EOF()
	CriaSB2(SCM->CM_PRODUTO,SCM->CM_LOCAL)
EndIf
RecLock("SB2",.F.)
Replace B2_QEMP With B2_QEMP - SCM->CM_QUANT
//Replace B2_NAOCLAS With B2_NAOCLAS - SCM->CM_QUANT
Replace B2_SALPEDI With B2_SALPEDI + SCM->CM_QUANT
//If B2_NAOCLAS < 0
//   Replace B2_NAOCLAS With 0.00
//EndIf

//+------------------------------------------+
//¦ Gera Requisicao automatica               ¦
//+------------------------------------------+
dbSelectArea("SD3")
RecLock("SD3",.T.)
Replace D3_FILIAL       With xFilial("SD3")
Replace D3_DOC          With SCM->CM_REMITO
Replace D3_COD          With SCM->CM_PRODUTO
Replace D3_UM           With SCM->CM_UM
Replace D3_QUANT        With SCM->CM_QUANT
Replace D3_SEGUM        With SCM->CM_SEGUM
Replace D3_QTSEGUM      With SCM->CM_QTSEGUM
Replace D3_EMISSAO      With dDatabase
Replace D3_GRUPO        With SB1->B1_GRUPO
Replace D3_TIPO         With SB1->B1_TIPO
Replace D3_CF           With "RE0"
Replace D3_LOCAL        With SCM->CM_LOCAL
Replace D3_TM           With "999"
Replace D3_USUARIO      With CUSERNAME
Replace D3_NUMSEQ       With SCM->CM_NUMSEQ
Replace D3_CHAVE        With SubStr(D3_CF,2,1)+"0"
Replace D3_NUMLOTE      With SCM->CM_NUMLOTE
Replace D3_LOTECTL      With SCM->CM_LOTECTL
Replace D3_DTVALID      With SCM->CM_DTVALID

//+---------------------------------------------+
//¦ Cria o  Lote por FIFO ou pelo lote,         ¦
//¦ caso esteja definido no empenho.            ¦
//+---------------------------------------------+
If Rastro(SD3->D3_COD)
	
	//+--------------------------------------------------+
	//¦ Eliminar Lotes...                                ¦
	//+--------------------------------------------------+
	dbSelectArea("SB8")
	nOrdSB8 := IndexOrd()
	nRecSB8 := RecNo()
	dbSetOrder(2)
	If Rastro(SCM->CM_PRODUTO,"S")
		cChave := xFilial("SB8")+SCM->CM_NUMLOTE+SCM->CM_LOTECTL+SCM->CM_PRODUTO+SCM->CM_LOCAL
		cCompara:="B8_FILIAL+B8_NUMLOTE+B8_LOTECTL+B8_PRODUTO+B8_LOCAL"
		Do While !Eof() .And. ;
			xFilial("SB8")+SCM->CM_NUMLOTE+SCM->CM_LOTECTL+SCM->CM_PRODUTO+SCM->CM_LOCAL==;
			B8_FILIAL+B8_NUMLOTE+B8_LOTECTL+B8_PRODUTO+B8_LOCAL
			RecLock("SB8",.F.,.T.)
			dbDelete()
			dbSkip()
		EndDo
	Else
		SD5->(dbSetOrder(3))
		SD5->(dbSeek(xFilial("SD5")+SD3->D3_NUMSEQ+SCM->CM_COD+SCM->CM_LOCAL))
		dbSetOrder(3)
		cChave := xFilial("SB8")+SCM->CM_COD+SCM->CM_LOCAL+SD5->D5_LOTECTL
		cCompara:=B8_FILIAL+B8_PRODUTO+B8_LOCAL+B8_LOTECTL
		Do While !Eof() .And.;
			xFilial("SB8")+SCM->CM_COD+SCM->CM_LOCAL+SD5->D5_LOTECTL==;
			B8_FILIAL+B8_PRODUTO+B8_LOCAL+B8_LOTECTL
			RecLock("SB8",.F.,.T.)
			dbDelete()
			dbSkip()
		EndDo
	EndIf
	dbSeek(cChave)
	Do While !Eof() .And. cChave == &(cCompara)
		RecLock("SB8",.F.,.T.)
		dbDelete()
		dbSkip()
	EndDo
	
	//+--------------------------------------------------+
	//¦ Requisicao por Lote                              ¦
	//+--------------------------------------------------+
	dbSelectArea("SD5")
	nOrdSD5 := IndexOrd()
	nRecSD5 := RecNo()
	dbSetOrder(3)
	dbSeek(xFilial()+SCM->CM_NUMSEQ+SCM->CM_PRODUTO+SCM->CM_LOCAL+SCM->CM_LOTECTL+IF(Rastro(SCM->CM_PRODUTO,"S"),SCM->CM_NUMLOTE,""))
	While !Eof() .And. xFilial()+SCM->CM_NUMSEQ+SCM->CM_PRODUTO+SCM->CM_LOCAL+SCM->CM_LOTECTL+IF(Rastro(SCM->CM_PRODUTO,"S"),SCM->CM_NUMLOTE,"") == D5_FILIAL+D5_NUMSEQ+D5_PRODUTO+D5_LOCAL+D5_LOTECTL+IF(Rastro(SCM->CM_PRODUTO,"S"),D5_NUMLOTE,"")
		RecLock("SD5",.F.,.T.)
		dbDelete()
		dbSkip()
	End
	If !Empty(nOrdSD5)
		dbSetOrder(nOrdSD5)
		dbGoto(nRecSD5)
	EndIf
	If !Empty(nOrdSB8)
		dbSelectArea("SB8")
		dbSetOrder(nOrdSB8)
		dbGoto(nRecSB8)
	EndIf
	
	//CriaLote("SD3",,IIF(!Empty(SD3->D3_NUMLOTE),SD3->D3_NUMLOTE,NIL))
	//RecLock("SD3",.F.)
	//+----------------------------------------------------+
	//¦ Grava o numero do lote que foi criado no arquivo   ¦
	//¦ de movimentaçöes.                                  ¦
	//+----------------------------------------------------+
	//Replace D3_NUMLOTE With SB8->B8_NUMLOTE
	//Replace D3_LOTECTL With SB8->B8_LOTECTL
	//Replace D3_DTVALID With SB8->B8_DTVALID
	//MsUnlock()
EndIf

//+-------------------------------------------------------+
//¦ Pega os custos medios atuais                          ¦
//+-------------------------------------------------------+
aCM := PegaCMAtu(SCM->CM_PRODUTO,SCM->CM_LOCAL)
//+-------------------------------------------------------+
//¦ Grava o custo da movimentacao                         ¦
//+-------------------------------------------------------+
aCusto := GravaCusD3(aCM)
//+-------------------------------------------------------+
//¦ Atualiza o saldo atual (VATU) com os dados do SD3     ¦
//+-------------------------------------------------------+
B2AtuComD3(aCusto)
Return

/*
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ RetiraCQ ¦ Autor ¦ José Lucas            ¦ Data ¦ 20/06/98 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Tranferir material do CQ fazendo o controle de Lotes.      ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
// Substituido pelo assistente de conversao do AP5 IDE em 09/09/99 ==> Function RetiraCQ
Static Function RetiraCQ()

//+-------------------------------------------------------+
//¦ Transferencia do CQ.                                  ¦
//+-------------------------------------------------------+
dbSelectArea("SD7")
dbSetOrder(1)
dbSeek(xFilial("SD7")+SCM->CM_NUMCQ+SCM->CM_PRODUTO+SCM->CM_LOCAL)
If Found()
	
	//+-------------------------------------------------------+
	//¦ Exclusao da movimentacao no arquivo de transf para CQ ¦
	//+-------------------------------------------------------+
	If D7_NUMLOTE == SCM->CM_NUMLOTE
	 	While !Eof() .And. D7_FILIAL+D7_NUMERO+D7_PRODUTO+D7_LOCAL ==;
    		xFilial()+SCM->CM_NUMCQ+SCM->CM_PRODUTO+SCM->CM_LOCAL
			dbSelectArea("SD7")
			RecLock("SD7",.F.)
			dbDelete()
			MsUnLock()  
			DbSkip()
		EndDo
	EndIf
	
	//+-------------------------------------------------------+
	//¦ Saldo por Lote                                        ¦
	//+-------------------------------------------------------+
	If Rastro(SCM->CM_PRODUTO,"S")
		dbSelectArea("SB8")
		dbSetOrder(2)
		If dbSeek(xFilial("SB8")+SCM->CM_NUMLOTE+SCM->CM_LOTECTL+SCM->CM_PRODUTO+SCM->CM_LOCAL)
			RecLock("SB8",.F.)
			dbDelete()
			MsUnLock()
		EndIf
	Else
		dbSelectArea("SB8")
		dbSetOrder(3)
		dbSeek(xFilial("SB8")+SCM->CM_PRODUTO+SCM->CM_LOCAL+SCM->CM_LOTECTL)
		Do While !Eof() .And. B8_FILIAL == xFilial("SB8");
			.And. B8_PRODUTO== SCM->CM_PRODUTO;
			.And. B8_LOCAL  == SCM->CM_LOCAL;
			.And. B8_LOTECTL== SCM->CM_LOTECTL
			RecLock("SB8",.F.)
			dbDelete()
			MsUnLock()
			dbSkip()
		EndDo
	EndIf
	
	//+-------------------------------------------------------+
	//¦ Requisicao por Lote                                   ¦
	//+-------------------------------------------------------+
	If Rastro(SCM->CM_PRODUTO,"S")
		dbSelectArea("SD5")
		dbSetOrder(3)
		dbSeek(xFilial("SD5")+SCM->CM_NUMSEQ+SCM->CM_PRODUTO+SCM->CM_LOCAL+SCM->CM_LOTECTL+SCM->CM_NUMLOTE)
		If Found()
			While !Eof() .And. D5_FILIAL  == xFilial("SD5");
				.And. D5_NUMSEQ  == SCM->CM_NUMSEQ;
				.And. D5_PRODUTO == SCM->CM_PRODUTO;
				.And. D5_LOCAL   == SCM->CM_LOCAL;
				.And. D5_LOTECTL == SCM->CM_LOTECTL;
				.And. D5_NUMLOTE == SCM->CM_NUMLOTE
				RecLock("SD5",.F.)
				dbDelete()
				MsUnLock()
				dbSkip()
			EndDo
		EndIf
	Else
		
		dbSelectArea("SD5")
		dbSetOrder(3)
		dbSeek(xFilial("SD5")+SCM->CM_NUMSEQ+SCM->CM_PRODUTO+SCM->CM_LOCAL+SCM->CM_LOTECTL)
		If Found()
			While !Eof() .And. D5_FILIAL  == xFilial("SD5");
				.And. D5_NUMSEQ  == SCM->CM_NUMSEQ;
				.And. D5_PRODUTO == SCM->CM_PRODUTO;
				.And. D5_LOCAL   == SCM->CM_LOCAL;
				.And. D5_LOTECTL == SCM->CM_LOTECTL
				RecLock("SD5",.F.)
				dbDelete()
				MsUnLock()
				dbSkip()
			EndDo
		EndIf
	EndIf
EndIf
Return

/*
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ Poder3E  ¦ Autor ¦ José Lucas            ¦ Data ¦ 20/07/98 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Estornar Movimentaçäo de Controle de Terceiros.            ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
// Substituido pelo assistente de conversao do AP5 IDE em 09/09/99 ==> Function Poder3E
Static Function Poder3E()

//+----------------------------------------------------------+
//¦ Obter o Codigo do TES...                                 ¦
//+----------------------------------------------------------+
cTES:=SCM->CM_TES

//+----------------------------------------------------------+
//¦ VerIficar se TES, determina o controle de Terceiros...   ¦
//+----------------------------------------------------------+
dbSelectArea("SF4")
dbSeek(xFilial("SF4")+cTES)
If F4_ESTOQUE != "N"
	
	dbSelectArea("SB2")
	dbSeek(xFilial("SB2")+SCM->CM_PRODUTO+SCM->CM_LOCAL)
	//+--------------------------------------------------+
	//¦ Elimina  lancto no SB6 (Poder de/em Terceiros)   ¦
	//+--------------------------------------------------+
	dbSelectArea("SB6")
	dbSetOrder(3)
	dbGotop()
	If dbSeek(xFilial("SB6")+SCM->CM_IDENTB6+SCM->CM_PRODUTO+"R",.F.)
		If SF4->F4_PODER3=='R'
			RecLock("SB6",.F.,.T.)
			dbDelete()
			MsUnlock()
			dbSelectArea("SB2")
			RecLock("SB2",.F.)
			Replace B2_QTNP With B2_QTNP-SCM->CM_QUANT
			MsUnlock()
		ElseIf SF4->F4_PODER3=='D'
			RecLock("SB2",.F.)
			Replace B2_QNPT With B2_QNPT+SCM->CM_QUANT
			MsUnlock()
			RecLock("SB6",.F.)
			Replace B6_UENT   With cTod('  /  /  ')
			Replace B6_SALDO  With B6_SALDO + SCM->CM_QUANT
			If B6_SALDO <= 0
				Replace B6_ATEND With "S"
			Else
				Replace B6_ATEND With "N"
			EndIf
			//+--------------------------------------------------+
			//¦ Reposiciona ponteiro no primeiro registro        ¦
			//+--------------------------------------------------+
			dbSeek(xFilial("SB6")+SCM->CM_IDENTB6+SCM->CM_PRODUTO,.F.)
			While !Eof() .And. B6_IDENT == SCM->CM_IDENTB6
				If SCM->CM_REMITO+"REM" == B6_DOC+B6_SERIE
					RecLock("SB6",.F.,.T.)
					dbDelete()
					Exit
				EndIf
				dbSkip()
			End
			MsUnlock()
		EndIf
	EndIf
	
Else
//+-------------------------------------------------------+
//¦ Estornar Poder Terceiro quando nao Afeta Estoque      ¦
//+-------------------------------------------------------+
	dbSelectArea("SB6")
	dbSetOrder(3)
	dbGotop()
	dbSeek(xFilial("SB6")+SCM->CM_IDENTB6+SCM->CM_PRODUTO+"R")
	If SF4->F4_PODER3=='R'
		dbSelectArea("SB2")
		dbSeek(xFilial("SB2")+SCM->CM_PRODUTO+SCM->CM_LOCAL)
		RecLock("SB2",.F.)
		Replace B2_QTER With B2_QTER-SCM->CM_QUANT
		RecLock("SB6",.F.,.T.)
		dbDelete()
		MsUnLock()
	ElseIf SF4->F4_PODER3 == "D"
		//+---------------------------------------------------------+
		//¦ Estorno de Devolucao de Beneficiamento                  ¦
		//+---------------------------------------------------------+
		dbSelectArea("SB2")
		dbSeek(xFilial("SB2")+SCM->CM_PRODUTO+SCM->CM_LOCAL)
		RecLock("SB2",.F.)
		Replace B2_QTER With B2_QTER+SCM->CM_QUANT
		MsUnLock()
		
		RecLock("SB6",.F.)
		Replace B6_UENT   With cTod('  /  /  ')
		Replace B6_SALDO  With B6_SALDO + SCM->CM_QUANT
		If B6_SALDO <= 0
			Replace B6_ATEND With "S"
		Else
			Replace B6_ATEND With "N"
		EndIf
		
		//+--------------------------------------------------+
		//¦ Reposiciona ponteiro no primeiro registro        ¦
		//+--------------------------------------------------+
		dbSeek(xFilial("SB6")+SCM->CM_IDENTB6+SCM->CM_PRODUTO,.F.)
		While !Eof() .And. B6_IDENT == SCM->CM_IDENTB6
			If SCM->CM_REMITOS+"REM" == B6_DOC+B6_SERIE
				RecLock("SB6",.F.,.T.)
				dbDelete()
				Exit
			EndIf
			dbSkip()
		End
		MsUnLock()
	EndIf
EndIf
Return


/*
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦GravaSBD  ¦ Autor ¦ Marcos / Rosane       ¦ Data ¦ 19/08/97 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Grava SBD com Movimentacoes                                ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦ MATA330                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
// Substituido pelo assistente de conversao do AP5 IDE em 12/01/00 ==> Function xGrvCusFIFO
Static Function xGrvCusFIFO()

nNumero := Val(GetMv("MV_SEQFIFO")) + 1

//+--------------------------------------------------------------+
//¦ Atualiza o SBD FIFO com os dados do SCM                      ¦
//+--------------------------------------------------------------+
aCMFF:=Array(5)
aCustoFF:=Array(5)
aApropFF:=Array(5)
aAprIndFF:=Array(5)
aAprDirFF:=Array(5)

AFILL(aCMFF,0)
AFILL(aCustoFF,0)
AFILL(aApropFF,0)
AFILL(aAprIndFF,0)
AFILL(aAprDirFF,0)

//+-------------------------------------------------------+
//¦ Posiciona no local a ser atualizado                   ¦
//+-------------------------------------------------------+
dbSelectArea("SBD")
RecLock("SBD",.T.)

//+-------------------------------------------------------+
//¦ Pega o custo do campo e soma o custo da entrada       ¦
//+-------------------------------------------------------+
Replace BD_FILIAL  With xFilial("SBD")
Replace BD_PRODUTO With SCM->CM_PRODUTO
Replace BD_LOCAL   With SCM->CM_LOCAL
Replace BD_QUANT   With SCM->CM_QUANT
Replace BD_DATA    With SCM->CM_EMISSAO
Replace BD_CUSFIM1 With SCM->CM_CUSFF1
Replace BD_CUSFIM2 With SCM->CM_CUSFF2
Replace BD_CUSFIM3 With SCM->CM_CUSFF3
Replace BD_CUSFIM4 With SCM->CM_CUSFF4
Replace BD_CUSFIM5 With SCM->CM_CUSFF5
Replace BD_QFIM    With SCM->CM_QUANT
Replace BD_SEQ     With StrZero(nNumero,6)
Replace BD_DTPROC  With dDataBase
Replace BD_DTCALC  With dDataBase
MsUnlock()

dbSelectArea("SX6")
GetMv("MV_SEQFIFO")
Reclock("SX6",.F.)
Replace X6_CONTEUDO with StrZero(nNumero,6)
MsUnlock()

nNumero := Val(GetMv("MV_SEQFIFO")) + 1

//+-------------------------------------------------------+
//¦ Posiciona no local a ser atualizado                   ¦
//+-------------------------------------------------------+
dbSelectArea("SD8")
RecLock("SD8",.T.)
Replace D8_FILIAL  With xFilial("SD8")
Replace D8_PRODUTO With SCM->CM_PRODUTO
Replace D8_LOCAL   With SCM->CM_LOCAL
Replace D8_QUANT   With SCM->CM_QUANT
Replace D8_DATA    With SCM->CM_EMISSAO
Replace D8_CUSTO1  With SCM->CM_CUSFF1
Replace D8_CUSTO2  With SCM->CM_CUSFF2
Replace D8_CUSTO3  With SCM->CM_CUSFF3
Replace D8_CUSTO4  With SCM->CM_CUSFF4
Replace D8_CUSTO5  With SCM->CM_CUSFF5
Replace D8_SEQ     With StrZero(nNumero,6)
Replace D8_CF      With SCM->CM_CF
Replace D8_TIPONF  With "N"
Replace D8_DOC     With SCM->CM_REMITO
Replace D8_OP      With ""
Replace D8_SEQCALC With StrZero(nNumero,6)
Replace D8_DTPROC  With dDataBase
Replace D8_DTCALC  With dDataBase
Replace D8_TM      With "499"
Replace D8_SERIE   With "X"
Replace D8_ITEM    With SCM->CM_ITEM
MsUnlock()
Return


/*
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ FPergs   ¦ Autor ¦ Jose Lucas            ¦ Data ¦ 26.10.98 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Dispara chamada da funçäo Pergunte().                      ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦ Mata102 - Remito de Entrada                                ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
Static Function FPergs()
Pergunte("MTA102",.T.)
Return


/*
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦A102VRemN ¦ Autor ¦ Jose Luis Otermin     ¦ Data ¦05.02.99  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Completa con ceros en el Numero de Remito de Entrada       ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
Function a102VRemN()

Local _lRet := .T.

Local nOrden := 0

If !(cPaisLoc$"ARG|POR")  // Localizacao Mexico / Colombia
	cRemNum :=StrZero(Val(cRemNum),TamSX3("CM_REMITO")[1])
Elseif cPaisLoc $ "POR"
	cRemNum := cRemNum //Localizacao Porto Rico	
Else
	cRemNum := StrZero(Val(cRemNum),8)
EndIf

If cPaisLoc == "ARG" // Localizacao Chile  -  Denis (11/01/2000)
	If Empty(cRemSuc)      //             Mexico -  Marcello (01/02/2000)
		cRemSuc := "0000"
	EndIf
Else
	If Empty(cRemNum) .Or. Val(cRemNum) <= 0
		_lRet   := .F.
	EndIf
EndIf

nOrden := INDEXORD()
SCM->(DBSetOrder(5))
If _lRet  // Uso de _lRet
	If DBSeek(xFilial('SCM')+cRemNum+cRemSuc+ca102for)
	   // "El(La) "+cRetTitle+" que usted esta ingressando YA EXISTE" , "Corrija sus datos"
	   MsgStop(OemToAnsi(STR0128)+cRetTitle+OemToAnsi(STR0129),OemToAnsi(STR0031))  		
		_lRet := .F.
	EndIf
EndIf
DBSetOrder(nOrden)
Return _lRet


/*
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦A102VRemS ¦ Autor ¦ Jose Luis Otermin     ¦ Data ¦05.02.99  ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Pone ceros en el Numero de Punto de Venta del Remito de Ent¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦ En la Pantalla de Remito de Entrada                        ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Llamado   ¦ Mata102 - Remito de Entrada                                ¦¦¦
¦¦+-----------------------------------------------------------------------¦¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
Function a102VRemS()

Local _lRet := .T.
Local aGetArea := GetArea()

Local cRemSuc := " "
Local nOrden  := 0
IF !Empty(cRemSuc)
	cRemSuc := StrZero(val(cRemSuc),4)
EndIf	

nOrden := INDEXORD()
SCM->(DBSetOrder(5))
If DBSeek(xFilial('SCM')+cRemSuc+cRemNum+ca102for)
	// "El(La) "+cRetTitle+" que usted esta ingressando YA EXISTE" , "Corrija sus datos"
	MsgStop(OemToAnsi(STR0128)+cRetTitle+OemToAnsi(STR0129),OemToAnsi(STR0031))  			
EndIf
DBSetOrder(nOrden)
// Substituido pelo assistente de conversao do AP5 IDE em 09/09/99 ==> __Return( _lRet )
Return( _lRet )        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99


/*
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ A102Fornec|Autor ¦ José Lucas            ¦ Data ¦ 14/05/98 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Validacion de digitacion del codigo de proveedor y remito  ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
Function a102fornec()

Local cVar:= ReadVar()
Local _lRet := .T.

// Faz chaveamento de alias para validaçao de acordo com o tipo do REMITO
If cTipo$"DB"
	cAlias:="SA1"
	cPrefixo:="SA1->A1_"
Else
	cAlias:="SA2"
	cPrefixo:="SA2->A2_"
EndIf
If cPaisLoc == "CHI"  // Localizacao Chile  -  Denis (13/01/2000)
	If Upper(cVar) == "CRUT"
		If Empty(cRut)
			_lRet := .F.
		Else
			(cAlias)->(dbSetOrder(3))
			(cAlias)->(dbSeek(xFilial(cAlias)+cRut),.T.)
			If ! (cAlias)->( Found() )
				Help(" ",1,"REMC016")
				_lRet := .F.
			EndIf
			ca102for := &(cPrefixo+"COD")
			cFornec:=subs(&(cPrefixo+"NOME"),1,25)
			cLoja:=&(cPrefixo+"LOJA")
		EndIf
	EndIf
EndIf
If Empty(ca102for) .and. EMPTY(cLOJA)
	_lRet := .F.
Else
	If Upper(cVar) != "CLOJA"
		If Empty(cLoja)
			(cAlias)->(dbSetOrder(1))
			(cAlias)->(dbSeek(xFilial(cAlias)+ca102for),.T.)
			If ! (cAlias)->( Found() )
				Help(" ",1,"MATA102")
				_lRet := .F.
			EndIf
			cFornec:=&(cPrefixo+"NOME")
		EndIf
	Else
		(cAlias)->(dbSetOrder(1))
		(cAlias)->(dbSeek(xFilial(cAlias)+ca102for+cLoja),.T.)
		If ! (cAlias)->( Found() )
			Help(" ",1,"MATA102")
			_lRet := .F.
		EndIf
		cFornec:=&(cPrefixo+"NOME")
	EndIf
EndIf

If !EmpTy(cRemito)
	SCM->(dbSetOrder(5))
	SCM->(dbSeek(xFilial("SCM")+cRemito+ca102for))
	If SCM->(FOUND())
		//"El(La) "+cRetTitle+" "+cRemito+" de "+Alltrim(cFornec)+" ya fue ingresado !!!!"	
	   ALERT(OemToAnsi(STR0128)+cRetTitle+" "+cRemito+OemToAnsi(STR0035)+alltrim(cfornec)+OemToAnsi(STR0036))	
		_lRet := .T.
	EndIf
EndIf

Return( _lRet )


/*
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ A102Transp|Autor ¦ José Luis Otermin     ¦ Data ¦ 14/02/98 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Validacion de digitacion del codigo de Transportadora      ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
Function a102transp()

Local _lRet := .T.
Local cTrnRSoc	:= " "
Local cTrnCUIT	:= " "

If .not. Empty(cTransp)
   SA4->(dbSetOrder(1))
   SA4->(dbSeek(xFilial("SA4")+cTransp))
   If ! SA4->( Found() )
      Help(OemToAnsi(STR0038),1,"REMC0TR") // Transportista no definido
      _lRet := .F.
   EndIf
   cTrnRSoc:=SA4->A4_NOME
   cTrnCUIT:=SA4->A4_CGC
EndIf

Return( _lRet )

/*
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ A102PCF4 ¦ Autor ¦ José Lucas            ¦ Data ¦ 03/06/98 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Consulta F4 para disponibilizar os Pedidos em Aberto.      ¦¦¦
¦¦+-----------------------------------------------------------------------¦¦¦
¦¦¦         ACTUALIZACIONES EFECTUADAS DESDE LA CODIFICACION INICIAL      ¦¦¦
¦¦+-----------------------------------------------------------------------¦¦¦
¦¦¦Programador ¦ Data   ¦ BOPS ¦  Motivo da Alteracao                     ¦¦¦
¦¦+------------+--------+------+------------------------------------------¦¦¦
¦¦¦Bruno Sobies¦25/06/99¦xxxxxx¦Acierto para que no sea  ingresado  dos   ¦¦¦
¦¦¦            ¦        ¦      ¦veces el mismo pedido cuando hay rastrea- ¦¦¦
¦¦¦            ¦        ¦      ¦bilidade.                                 ¦¦¦
¦¦¦Bruno Sobies¦28/06/99¦xxxxxx¦Acierto en la suma del total del saldo .  ¦¦¦
¦¦¦            ¦        ¦      ¦Mude la validacion para el campo del Pro- ¦¦¦
¦¦¦            ¦        ¦      ¦ducto.                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
Function a102Pcf4()

Local nPTes				:= 0
Local cTes1				:= " "
Local cCfo				:= " "
Local oDlg1
Local lRet 				:= .T.
Local nPProduto			:= 0
Local cProduto 			:= " "
Local nPLocal			:= 0
Local cLocal  			:= " "
Local aArea				:= {}
Local nX				:= 0
Local _cCpoVar			:= " "
Local _nPosProd			:= 0
Local _cProd			:= " "
Local _cRastroProd		:= " "
Local _cRastro			:= " "
Local _nPosQuant		:= 0
Local nPosPedido		:= 0
Local nPosItemPC		:= 0
Local lAlcada			:= .F.
Local lConsLoja			:= .F.
Local aArrayF4			:= {}
Local bKeyF4
Local cFilENT			:= " "
Local cSeek				:= " "
Local _nProdsAnt		:= 0
Local _nLinhaProd		:= 0
Local aCab				:= {}
Local cCadastro			:= " "
Local nOpca				:= 0
Local cDescr			:= " "
Local oLbx
Local nContTipoCompra	:= 0
Local nLbxNat			:= 0
Local nPosLocal			:= 0
//+--------------------------------------------------------------+
//¦ Recebimento dos parametros.                                  ¦
//+--------------------------------------------------------------+
_cCpoVar  	:= ReadVar()
_nPosProd   := 0
nLbxnAT     := 0

if _cCpoVar == "CA102FOR" .or. _cCpoVar == "CLOJA"
   if empty(CA102FOR) .or. empty(cLoja)
      return
   endif
	a102ped2()
	return
endif

nPProduto:= aScan(aHeader,{|x| AllTrim(x[2])=="CM_PRODUTO"})
_cProd := aCols[n][nPProduto]	

If _cCpoVar == "M->CM_QUANT"

	aArea:=GetArea()
	// Faz a verificacao do aHeader para verificar se todos os campos necessários 
	// para consulta saldo do SB6 estao presentes no aHeader
	nPLocal   := aScan(aHeader,{|x| AllTrim(x[2])=="CM_LOCAL"})
	cLocal    := aCols[n][nPLocal]
	nPTes     := aScan(aHeader,{|x| AllTrim(x[2])=="CM_TES"})
	cTes1     := aCols[n][nPTes]
	dbSelectArea("SF4")
	dbSetOrder(1)
	MsSeek(xFilial("SF4")+cTes1)

	
	aCpos:={}
	AADD(aCpos,"CM_VUNIT")
	AADD(aCpos,"CM_REMORI")
	If !(cPaisLoc $ "CHI|POR|EUA|COL")
		AADD(aCpos,"CM_SERIE")
	Endif	
	AADD(aCpos,"CM_IDENTB6")
	AADD(aCpos,"CM_QUANT")
	AADD(aCpos,"CM_LOCAL") 
	AADD(aCpos,"CM_LOTECTL")
	AADD(aCpos,"CM_NUMLOTE")
	AADD(aCpos,"CM_DTVALID") 
	
	For nX:=1 to Len(aCpos)                     
		If aScan(aHeader,{|x| AllTrim(x[2])==aCpos[nX]}) == 0
			Alert(OemToAnsi(STR0120)+ aCpos[nX] + OemtoAnsi(STR0121),OemToAnsi(STR0122))   // O campo # " deve estar em uso para este tipo de Conduce" # "Campos"
	        Return .T.
	  	Endif
	Next
	// Faz a chamada para a rotina de consulta
	If ( cTipo $ "BN" )
		A440F4( "SB6",_cProd,cLocal,"B6_PRODUTO","E",ca102For,cLoja,Altera,.F.)
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Restaura a entrada da rotina                                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	RestArea(aArea)
	
	Return(.T.)
EndIf
SB1->( dbSetOrder(1) )
SB1->( dbSeek(xFilial("SB1")+_cProd) )
_cRastroProd 	:= SB1->B1_RASTRO
_cRastro 		:= GetMV("MV_RASTRO")

_nPosProd  := Ascan(aHeader,{|X| Alltrim(x[2]) == "CM_PRODUTO"})
_nPosQuant := Ascan(aHeader,{|X| Alltrim(x[2]) == "CM_QUANT"})
nPosPedido := Ascan(aHeader,{|x| AllTrim(x[2]) == "CM_PEDIDO"})
nPosItemPC := Ascan(aHeader,{|x| AllTrim(x[2]) == "CM_ITEMPED"})
nPosLocal  := Ascan(aHeader,{|x| AllTrim(x[2]) == "CM_LOCAL"})
//+--------------------------------------------------------------+
//¦ Definicao das variaveis.                                     ¦
//+--------------------------------------------------------------+
Pergunte("MTA100",.F.)

nOpca    := 0
lAlcada  := .F.
lConsLoja:= (mv_par08==1)
aArrayF4 := {}
bKeyF4  	:= SetKey( VK_F4 )

//+--------------------------------------------------------------+
//¦ VerIficar o arquivo de Pedidos.                              ¦
//+--------------------------------------------------------------+
cFilEnt := xFilial("SC7")
dbSelectArea("SC7")
dbSetOrder(6)
If lConsLoja
	dbSeek(xFilEnt(cFilEnt)+_cProd+ca102for+cLoja)
Else
	dbSeek(xFilEnt(cFilEnt)+_cProd+ca102for)
EndIf

cSeek := xFilEnt(cFilEnt)+_cProd+ca102for+cLoja

If !Found()
	Help(" ",1,"REMF4PC")
	dbSetOrder(1)
	SetKey( VK_F4,bKeyF4 )
	lRet := .F.
EndIf
If lRet
	If lConsLoja
		While !Eof() .And. C7_FILIAL==xFilEnt(cFilEnt);
			.And. C7_PRODUTO+C7_FORNECE+C7_LOJA == _cProd+ca102for+cLoja
			If Empty(C7_RESIDUO) .AND. nPosPedido >0 .AND. If(lPedBloq,.T.,C7_CONAPRO!="B")
				
				_nProdsAnt		:=	0.00
				_nLinhaProd		:=	Ascan(aCols,{|X| x[_nPosProd]==_cProd.and.x[nPosPedido]==C7_NUM.And.x[nPosItemPC]==C7_ITEM})
				While _nLinhaProd	<> 0
					If _nLinhaProd<>n
						_nProdsAnt	:=	_nProdsAnt + aCols[_nLinhaProd][_nPosQuant]
					EndIf
					_nLinhaProd	:=	Ascan(aCols,{|X| x[_nPosProd]==_cProd.and.x[nPosPedido]==C7_NUM.And.x[nPosItemPC]==C7_ITEM},_nLinhaProd+1)
				Enddo
				If (C7_QUANT-C7_QUJE-_nProdsAnt) > 0
					AAdd( aArrayF4,{C7_LOJA,C7_NUM,C7_ITEM,padr(C7_QUANT-C7_QUJE-_nProdsAnt,11),Dtoc(C7_DATPRF),PADR(C7_PRECO,14),PADR(C7_TOTAL,14),C7_TIPO})
				EndIf
			EndIf
			dbSkip()
		EndDo
	Else
		While !Eof() .And. C7_FILIAL==xFilEnt(cFilEnt);
			.And. C7_PRODUTO+C7_FORNECE == _cProd+ca102for
			If Empty(C7_RESIDUO) .AND. If(lPedBloq,.T.,C7_CONAPRO!="B")
				//+--------------------------------------------------------------+
				//¦Es posible tener que ingresar el item de un pedido mas de una ¦
				//¦ves en el mismo remito, entonces debo mantener actualizado el ¦
				//¦saldo en la ventana F4 de los pedidos, procurando restar de   ¦
				//¦datosdel SC7, las cantidades usadas en algun otro item del    ¦
				//¦mismo remito.(nQuant=C7_QUANT-C7_QUJE-ACUMULADO DEL MISMO REM)¦
				//+--------------------------------------------------------------+
				_nProdsAnt		:=	0.00
				_nLinhaProd		:=	Ascan(aCols,{|X| x[_nPosProd]==_cProd.and.x[nPosPedido]==C7_NUM.And.x[nPosItemPC]==C7_ITEM})
				While _nLinhaProd	<> 0
					If _nLinhaProd<>n
						_nProdsAnt	:=	_nProdsAnt + aCols[_nLinhaProd][_nPosQuant]
					EndIf
					_nLinhaProd	:=	Ascan(aCols,{|X| x[_nPosProd]==_cProd.and.x[nPosPedido]==C7_NUM.And.x[nPosItemPC]==C7_ITEM},_nLinhaProd+1)
				Enddo
				If (C7_QUANT-C7_QUJE-_nProdsAnt) > 0
					AAdd( aArrayF4,{C7_LOJA,C7_NUM,C7_ITEM,PADR(C7_QUANT-C7_QUJE-_nProdsAnt,11),Dtoc(C7_DATPRF),PADR(C7_PRECO,14),PADR(C7_TOTAL,14),C7_TIPO})
				EndIf
			EndIf
			dbSkip()
		Enddo
	EndIf
	
	If !Empty(aArrayF4)
		aCab := { OemToAnsi(STR0039),;  // Sucursal
		OemToAnsi(STR0040),;  // Pedido
		OemToAnsi(STR0041),;  // Item
		OemToAnsi(STR0042),;  // Saldo
		OemToAnsi(STR0043),;  // Entrega
		OemToAnsi(STR0044),;  // Precio
		OemToAnsi(STR0045) }  // Total
		
		cCadastro := OemToAnsi(STR0046)  // Pedidos de Compras
		
		SB1->( dbSetOrder(1) )
		SB1->( dbSeek(xFilial("SB1")+_cProd))
		cDescr := Substr(SB1->B1_DESC,1,20)
		cTes1  := RetFldProd(SB1->B1_COD,"B1_TE")
		SF4->( dBSeek(xFilial("SF4")+cTes1))
		cCfo   := SF4->F4_CF
		DEFINE MSDIALOG oDlg1 FROM  0,0 TO 160,400  TITLE cCadastro PIXEL
		
		@ 0,3 TO 18.2,160 LABEL "" PIXEL
		
		@ 5  , 6 SAY OemToAnsi(STR0047) PIXEL   // Producto
		@ 6.3,38 MSGET cDescr When .F. of oDlg1 PIXEL
		
		oLbx := RDListBox(1.6, .4, 157, 52, aArrayF4, aCab)
		
		DEFINE SBUTTON FROM  03,168  TYPE 1 ACTION (nOpca:=1,nLbxnAt:=oLBX:nAt,oDlg1:End()) ENABLE
		DEFINE SBUTTON FROM 17.5,168 TYPE 2 ACTION (oDlg1:End()) ENABLE
		
		ACTIVATE DIALOG oDlg1 CENTERED
		
		If nOpca == 1
			dbSelectArea("SC7")
			dbSetOrder(10)
			dbSeek(xFilial("SC7")+STR(aArrayF4[nLbxnAT][8],1)+aArrayF4[nLbxnAT][2]+aArrayF4[nLbxnAT][3])
			If !Found()
				dbSetOrder(6)
				dbSeek(xFilEnt(cFilEnt)+_cProd+Substr(ca102for,1,6)+cLoja+aArrayF4[nLbxnAT][2])
				While !Eof() .And. xFilEnt(cFilEnt)+_cProd+Substr(ca102for,1,6)+cLoja+aArrayF4[nLbxnAT][2] == ;
					C7_FILENT+C7_PRODUTO+C7_FORNECE+C7_LOJA+C7_NUM
					If C7_ITEM #aArrayF4[nLbxnAT][3]
						dbSkip()
						Loop
					EndIf
					Exit
				Enddo
			EndIf
			
			//+----------------------------------------------------------+
			//¦ Inicializar colunas da GetDados.                         ¦
			//+----------------------------------------------------------+
			For nX := 1 To Len(aHeader)
				Do Case
					Case Trim(aHeader[nX][2]) == "CM_PEDIDO"
						aCols[n][nX] := SC7->C7_NUM
					Case Trim(aHeader[nX][2]) == "CM_ITEMPED"
						aCols[n][nX] := SC7->C7_ITEM
					Case Trim(aHeader[nX][2]) == "CM_LOCAL"
						aCols[n][nX] := SC7->C7_LOCAL
					Case Trim(aHeader[nX][2]) == "CM_QUANT"
						//aCols[n][nX] := ( SC7->C7_QUANT - SC7->C7_QUJE )
						aCols[n][nX]   := Val(aArrayF4[nLbxnAT][4])
					Case Trim(aHeader[nX][2]) == "CM_UM"
						aCols[n][nX] := SC7->C7_UM
					Case Trim(aHeader[nX][2]) == "C7_SEGUM"
						aCols[n][nX] := SC7->C7_SEGUM
					Case Trim(aHeader[nX][2]) == "CM_QTSEGUM"
						aCols[n][nX] := SC7->C7_QTSEGUM
					Case Trim(aHeader[nX][2]) == "CM_TOTAL"
						aCols[n][nX] := SC7->C7_TOTAL
					Case Trim(aHeader[nX][2]) == "CM_TES"
						aCols[n][nX] := If (Empty(SC7->C7_TES),cTes1,SC7->C7_TES)
					Case Trim(aHeader[nX][2]) == "CM_VUNIT"
						aCols[n][nX] := SC7->C7_PRECO
					Case Trim(aHeader[nX][2]) == "CM_CF"
						aCols[n][nX] := cCfo
				EndCase
			Next nX
			nContTipoCompra:=SC7->C7_TIPO
		EndIf
	EndIf
EndIf
SetKey( VK_F4,bKeyF4 )

SysRefresh()

If nOpca == 1
	lF4 := .t.
	M->CM_PEDIDO := SC7->C7_NUM
	If nPosPedido > 0 .and. nPosItemPC > 0
		aCols[n][nPosPedido] := SC7->C7_NUM
		aCols[n][nPosItemPC] := SC7->C7_ITEM
		KeyBoard CHR(13) + CHR(13)
	EndIf
EndIf
If ExistBlock("MTA10205")
   ExecBlock("MTA10205",.F.,.F.)
Endif

Return( lRet )

/*
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦REMLinOk  ¦ Autor ¦ José Lucas            ¦ Data ¦ 05/05/98 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Critica se a linha de Totais digitada esta' Ok             ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Parametros¦ ExpC1 = Objeto a ser verIficado.                           ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦ MatA100                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
Static Function Remlinok()

Local lRet 		:= .T.
Local nX		:= 0	
Local nTotMerc	:= 0	
Local nValFrete	:= 0	
Local nValDesp	:= 0	
Local nValDesc	:= 0	
Local nBaseDup	:= 0	
For nx:= 1 To Len(aHeader)
	Do Case
		Case AllTrim(aHeader[nx][2]) == "F1_VALMERC"
			nTotMerc  := aCols[n][nx]
		Case AllTrim(aHeader[nx][2]) == "F1_FRETE"
			nValfrete := aCols[n][nx]
		Case AllTrim(aHeader[nx][2]) == "F1_DESPESA"
			nValDesp  := aCols[n][nx]
		Case AllTrim(aHeader[nx][2]) == "F1_DESCONT"
			nValDesc  := aCols[n][nx]
		Case AllTrim(aHeader[nx][2]) == "F1_VALBRUT"
			nBaseDup  := aCols[n][nx]
	EndCase
Next nx

Return( lRet )



/*/
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦REMTudOk   ¦ Autor ¦ José Lucas           ¦ Data ¦ 05/05/98 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Critica se os totais estäo Ok                              ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Parametros¦ ExpC1 = Objeto a ser verIficado.                           ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦ MatA100                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
Static Function Remtudok()
Return(.T.)


/*/
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ A102LinOK¦ Autor ¦ José Lucas            ¦ Data ¦ 05/05/98 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Validar se a linha da GetDados digitada esta' Ok.          ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Parametros¦ ExpC1 = Objeto a ser verIficado.                           ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦ Mata102 - Remito de Entrada                                ¦¦¦
¦¦+-----------------------------------------------------------------------¦¦¦
¦¦¦         ACTUALIZACIONES EFECTUADAS DESDE LA CODIFICACION INICIAL      ¦¦¦
¦¦+-----------------------------------------------------------------------¦¦¦
¦¦¦Programador ¦ Data   ¦ BOPS ¦  Motivo da Alteracao                     ¦¦¦
¦¦+------------+--------+------+------------------------------------------¦¦¦
¦¦¦Bruno Sobies¦25/06/99¦xxxxxx¦Validar que se haya digitado el item del  ¦¦¦
¦¦¦            ¦        ¦      ¦pedido, cuando el pedido no estuviera en  ¦¦¦
¦¦¦            ¦        ¦      ¦blanco.                                   ¦¦¦
¦¦+------------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
Function a102LinOk()
Local lRet 			:= .T.
Local lRemOri		:= .F.
Local lOrTOri		:= .F.
Local lItem			:= .F.
Local nQuant		:= 0
Local _cRastro		:= " "
Local _cProduto		:= " "
Local _cRastroProd	:= " "
Local cCtremor		:= " "
Local nProd			:= 0
Local _nPosPedido	:= 0
Local nX			:= 0
Local nPosQuant		:= 0
Local nLocal		:= 0
Local nItemOri		:= 0
Local nRemOri		:= 0
Local nOrtOri		:= 0
Local cAliasAnt		:= " "
Local nOrder		:= 0
Local nRecno		:= 0
Local cSeek			:= " "
Local lAchou		:= .F.
Local nQacum		:= 0
Local nZ			:= 0

If cPaisLoc <> "CHI"
	lRemori := .F.
	lORTori := .F.
	lItem   := .F.
	nQuant  := 0
	cCtRemOr := IIf( Type("CCTREMOR")=="U","N",cCtRemOr)
EndIf
_cRastro := GetMV("MV_RASTRO")
_cProduto := Space(15)
_cRastroProd := Space(1)

If !aCols[n,Len(aCols[n])] /// VerIfico se posso Deletar (1)
	nProd  := Ascan(aHeader,{|X| Alltrim(X[2])=="CM_PRODUTO"})
	_cProduto := aCols[n][nProd]
	
	// Valida a digitacao do valor para notas tipo B ou D
	If cTipo$"BD"
		nPosVlUnit := Ascan(aHeader,{|X| Alltrim(X[2])=="CM_VUNIT"})
		If !nPosVlUnit>0 
			Alert(OemToAnsi(STR0118),OemToAnsi(STR0119))	
		    lRet:=.F.
		Else
			_nValor := aCols[n][nPosVlUnit]
		    If _nValor == 0
				Help("",,"SEMVALOR")
				lRet:=.F.
			EndIf
        EndIf
    EndIf
	If Empty(aCols[n][nProd])// (2)
		Help(" ",1,"CPOPROD")
		lRet := .F.
	EndIf               //        (2)
	If lRet // (3)     = aberto 1
		_nPosPedido := Ascan(aHeader,{|X| Alltrim(x[2])=="CM_PEDIDO"})
		
		SB1->( dbSetOrder(1) )
		SB1->( dbSeek(xFilial("SB1")+_cProduto) )
		_cRastroProd := SB1->B1_RASTRO
		
		For nx := 1 To Len(aHeader)
			If Trim(aHeader[nx][2]) == "CM_UM".and.Empty(aCols[n][nx]) // .AND. n == Len(aCols)
				Help(" ",1,"CPOUM")
				lRet := .F.
				Exit
			EndIf
			If Trim(aHeader[nx][2]) == "CM_QUANT" //.AND. n == Len(aCols)
				If Empty(aCols[n][nx])
					Help(" ",1,"CPOQTDE")
					lRet := .F.
					Exit
				Else
					nQuant      := aCols[n][nX]
					nPosQuant   := nX
				EndIf
			EndIf
			If Trim(aHeader[nx][2]) == "CM_LOCAL"
				IF Empty(aCols[n][nx])//.AND. n == Len(aCols)
					Help(" ",1,"CPOLOCAL")
					lRet := .F.
					Exit
				ELSE
					nlocal   := nX
				EndIf
			EndIf
			If Trim(aHeader[nx][2]) == "CM_TES" // .AND. n == Len(aCols)
				If Empty(aCols[n][nx])
					Help(" ",1,"CPOTES")
					lRet := .F.
					Exit
				Else
					If aCols[n][nx] > "500"
						If (Type("CTIPOREM")=="U" .Or. cTipoRem<>"5")
							Help(" ",1,"TESINV")
							lRet  := .F.
							Exit
						EndIf
					ElseIf (Type("CTIPOREM")<>"U" .And. cTipoRem=="5")
						Help(" ",1,"TESINV")
						lRet  := .F.
						Exit
					EndIf
				EndIf
			EndIf
			If Trim(aHeader[nx][2]) == "CM_ITEMPED"
				If _nPosPedido > 0
					If (Empty(aCols[n][nX]).And.!Empty(aCols[n][_nPosPedido])) .or.;
						(!Empty(aCols[n][nX]).And.Empty(aCols[n][_nPosPedido]))
						Help(" ",1,"CPOITPED")
						lRet := .F.
						Exit
					EndIf
				EndIf
			EndIf
			If cPaisLoc <> "CHI" // Localizacao Chile  -  Denis (13/01/2000) = aberto 2
				If Trim(aHeader[nx][2]) == "CM_ITEMORI" // .AND. n == Len(aCols)
					If Empty(aCols[n][nx])
						lItem := .F.
					Else
						lItem    := .T.
						nItemOri := nX
					EndIf
				EndIf
				If Trim(aHeader[nx][2]) == "CM_REMORI" // .AND. n == Len(aCols)
					If !Empty(aCols[n][nx])
						lRemori  := .T.
						nRemOri  := nX
					EndIf
				EndIf
				If Trim(aHeader[nx][2]) == "CM_ORTORI" // .AND. n == Len(aCols)
					If !Empty(aCols[n][nx])
						lORTori  := .T.
						nORTOri  := nX
					EndIf
				EndIf
			EndIf
		Next nx
		If cPaisLoc <> "CHI"  // Localizacao Chile  -  Denis (13/01/2000)
			If (lRemori.And.!lItem .And. cCtRemOr=='R') .or.;
				(lORTori.And.!lItem .And. cCtRemOr=='O')
				Help(" ",1,"ItemRemori")
				lRet  := .F.
			EndIf
		EndIf
	EndIf
	If cPaisLoc <> "CHI"  // Localizacao Chile  -  Denis (13/01/2000) = aberto 1
		If lRet .And. (lRemOri.or.lORTOri) .and. cCtRemOr$"RO"       // aberto 2
			cAliasAnt:= Alias()
			nOrder   := IndexOrd()
			nRecno   := Recno()
			
			DbSelectArea("SCM")
			If cCtRemOr=="O"
				DbSetOrder(3)   // tipoc+ORT
				cSeek := aCols[n][nORTOri]
				DbSeek(xFilial("SCM")+" "+cSeek)
				If Found()
					While !EOF().And.CM_FILIAL+CM_TIPOC+CM_ORT == xFilial()+" "+cSeek
						If  CM_QUANT == CM_QTDDEV .Or. CM_TIPOREM  == '5'.Or.CM_PRODUTO<>aCols[n][nProd];
							.Or. CM_ITEM<>aCols[n][nItemOri]
							DbSkip()
							Loop
						Else
							lAchou   := .T.
							Exit
						EndIf
					Enddo
				EndIf
			Else
				DbSetOrder(1)   // remito+item
				cSeek := aCols[n][nRemOri]+aCols[n][nItemOri]
				DbSeek(xFilial("SCM")+cSeek)
				If Found()
					While !EOF().And.CM_FILIAL+CM_REMITO+CM_ITEM == xFilial()+cSeek
						If CM_QUANT == CM_QTDDEV .Or. CM_TIPOREM  == '5'.Or.CM_PRODUTO<>aCols[n][nProd]
							DbSkip()
							Loop
						Else
							lAchou   := .T.
							Exit
						EndIf
					Enddo
				EndIf
			EndIf
			
			If lAchou
				If nQuant > (CM_QUANT-CM_QTDDEV)
					HELP("  ",1,"QTDDEV")
					lRet  := .F.
				Else
					nQAcum   := 0
					For nZ:= 1  To Len(aCols)
						If !aCols[nZ][Len(aHeader)+1] .And. IIf( cCtRemOr=="R",aCols[n][nRemori],aCols[n][nORTori])+aCols[n][nItemOri] == IIf( cCtRemOr=="R",aCols[nZ][nRemOri],aCols[nZ][nORTOri])+aCols[nZ][nItemOri]
							nQAcum   := nQAcum   +  aCols[nZ][nPosQuant]
						EndIf
					Next
					If nQAcum > (CM_QUANT-CM_QTDDEV)
						HELP("  ",1,"QTDDEV")
						lRet  := .F.
					EndIf
				EndIf
			Else
				HELP("  ",1,"NoREMORI")
				lRet  := .F.
			EndIf
			DbSelectArea(cAliasAnt)
			DbSetOrder(nOrder)
			DbGoTo(nRecno)
		EndIf
	Else  // cPaisLoc == "CHI"
		If lRet
			ntotalitens:=ntotalitens+1
		EndIf
	EndIf
EndIf
Return(lRet)

/*/
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦A102TudOk  ¦ Autor ¦ José Lucas           ¦ Data ¦ 05/05/98 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Validar se as linhas da GetDados digitadas estäo Ok.       ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Parametros¦ ExpC1 = Objeto a ser verIficado.                           ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦ Mata102 - Remito de Entrada...                             ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
Function a102TudOk()

Local lRet			:= .T.
Local nC			:= 0
Local nX			:= 0
Local nY			:= 0
Local nPQtSegum		:= 0
Local nPProd		:= 0
Local _cRastro		:= " "
Local _cProduto		:= " "
Local _cRastroProd	:= " "
Local lDeleted		:= .F.
Local aGrupos		:= {}

aGrupos := {}
_cRastro := GetMV("MV_RASTRO")
_cProduto := Space(15)
_cRastroProd := Space(1)
lRet := !Empty(cRemNum)
If lRet
	For nC := 1 To Len(aCols)
		
		For nx:= 1 To Len(aHeader)
			If ValType(aCols[nC,Len(aCols[nC])]) == "L"  /// VerIfico se posso Deletar
				lDeleted := aCols[nC,Len(aCols[nC])]      /// Se esta Deletado
			End
		Next nx
		
		If ! lDeleted
			DbSelectArea("SCM")
			SCM->(DBSetOrder(5))
			If DBSeek(xFilial('SCM')+cRemSuc+cRemNum+ca102for)  
				If Inclui .Or. Altera
		 			// "El(La) "+cRetTitle+" que usted esta ingressando YA EXISTE" , "Corrija sus datos"
   					MsgStop(OemToAnsi(STR0128)+cRetTitle+OemToAnsi(STR0129),OemToAnsi(STR0031))  		
   				Endif	
   				lRet := .F.
			EndIf
			
			For nY := 1 To Len(aHeader)
				If Trim(aHeader[nY][2]) == "CM_PRODUTO"
					_cProduto := aCols[nC][nY]
					Exit
				EndIf
			Next nY
			
			SB1->( dbSetOrder(1) )
			SB1->( dbSeek(xFilial("SB1")+_cProduto) )
			_cRastroProd := SB1->B1_RASTRO
			
			For nx := 1 To Len(aHeader)
				If Empty(aCols[nC][nx])
					If Trim(aHeader[nx][2]) == "CM_PRODUTO"
						Help(" ",1,"CPOPROD")
						lRet := .F.
						Exit
					EndIf
					If Trim(aHeader[nx][2]) == "CM_QUANT"
						Help(" ",1,"CPOQTDE")
						lRet := .F.
						Exit
					EndIf
					If Trim(aHeader[nx][2]) == "CM_LOCAL"
						Help(" ",1,"CPOLOCAL")
						lRet := .F.
						Exit
					EndIf
					If Trim(aHeader[nx][2]) == "CM_TES"
						Help(" ",1,"CPOTES")
						lRet := .F.
						Exit
					EndIf
					If Trim(aHeader[nx][2]) == "CM_VUNIT" .and. cTipo$"BD"
						Help(" ",1,"SEMVALOR")
						lRet := .F.
						Exit
					EndIf
				Else
					If Trim(aHeader[nx][2]) == "CM_LOCAL"
						If SX5->(DbSeek(xFilial()+"74"))
							While !SX5->(EOF()).And.SX5->X5_TABELA=="74"
								If aCols[nC][nX] $ SX5->X5_DESCRI
									nPsGrup  := Ascan(aGrupos,SX5->X5_CHAVE)
									If nPsGrup == 0
										Aadd(aGrupos,SX5->X5_CHAVE)
									EndIf
								EndIf
								If Len(aGrupos) > 1
									Help(" ",1,"Deposito")
									lRet  := .F.
									Exit
								EndIf
								SX5->(DbSkip())
							Enddo
						EndIf
					EndIf
				EndIf
				If Empty(aCols[nC][nx])
					If Trim(aHeader[nx][2]) == "CM_LOTECTL"
						If ( _cRastro == "S" .And. _cRastroProd == "S" )
							Help(" ",1,"CPOLOTE")
							lRet := .F.
							Exit
						EndIf
					EndIf
				Else
					If Trim(aHeader[nx][2]) == "CM_LOTECTL"
						If ( _cRastro == "N" .Or. _cRastroProd == "N" )
							Help(" ",1,"NAORASTRO")
							lRet := .F.
							Exit
						EndIf
					EndIf
					If Trim(aHeader[nx][2]) == "CM_QUANT"		// Sergio Fuzinaka - 08.01.02
						nPProd    := Ascan(aHeader,{|x| Alltrim(x[2])=="CM_PRODUTO"})
						nPQtSegum := Ascan(aHeader,{|x| Alltrim(x[2])=="CM_QTSEGUM"})	
						If VerUnid2(aCols[nC][nPProd])
							aCols[nC][nPQtSegum] := ConvUm(aCols[nC][nPProd],aCols[nC][nX],aCols[nC][nPQtSegum],2)
						EndIf
					EndIf					
				EndIf
			Next nx
		EndIf
		If !lRet
			Exit
		EndIf
	Next nC
Else
	Help(" ",1,"cRemNum")
	oRemNum:SetFocus()
EndIf
Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ A102Rut	 ³ Autor ³ Lucas	    	      ³ Data ³ 06/01/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Validar o Rut digitado para tornar compativel a tela da fac- ³±±
±±³          ³ turas com os Remitos de Compras...							³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MATA102	                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A102Rut(oDlg,oCliFor)
Local lRet := .T.
Local aAreaAnt := GetArea()

dbSelectArea("SA2")
dbSetOrder(3)
If dbSeek(xFilial("SA2")+cRut)
	cA467Cli := SA2->A2_COD
	cLoja := SA2->A2_LOJA
	cFornec := SA2->A2_NOME
Else
	Help("",1,"A102RUT")
	lRet := .F.
EndIf
RestArea( aAreaAnt )
Return( lRet )

/*
______________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+------------------------------------------------------------------------+¦¦
¦¦¦Funcion   ¦ A102Prod ¦ Autor ¦ José Lucas            ¦ Fecha¦ 14/05/98  ¦¦¦
¦¦+----------+-------------------------------------------------------------¦¦¦
¦¦¦Descripc. ¦ Validacao da digitacao do Codigo do Produto.                ¦¦¦
¦¦+----------+-------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦ Remito de Entrada                                           ¦¦¦
¦¦+------------------------------------------------------------------------¦¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
Function a102prod()

Local nColProd 		:= 0
Local _lRet 		:= .T.
Local _cVar			:= " "
Local _cRastro		:= " "
Local nPosPedido	:= 0
Local nPosItPed		:= 0
Local nPosUm		:= 0	
Local nPosSegum		:= 0
Local nPosLocal		:= 0
Local nPosTes		:= 0
Local nPosCf		:= 0
Local nPosConta		:= 0
Local nPosCC		:= 0
Local _cRastroProd	:= " "
Local _nPos			:= 0
Local nTotaliten	:= 0	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao utilizada para verificar a ultima versao dos fontes      ³
//³ SIGACUS.PRW, SIGACUSA.PRX e SIGACUSB.PRX, aplicados no rpo do   |
//| cliente, assim verificando a necessidade de uma atualizacao     |
//| nestes fontes. NAO REMOVER !!!							        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF !(FindFunction("SIGACUS_V") .and. SIGACUS_V() >= 20050512)
    Final("Atualizar SIGACUS.PRW !!!")
Endif
IF !(FindFunction("SIGACUSA_V") .and. SIGACUSA_V() >= 20060321)
    Final("Atualizar SIGACUSA.PRX !!!")
Endif
IF !(FindFunction("SIGACUSB_V") .and. SIGACUSB_V() >= 20050512)
    Final("Atualizar SIGACUSB.PRX !!!")
Endif

_cVar    := M->CM_PRODUTO
_cRastro := GetMV("MV_RASTRO")

nPosPedido:= Ascan(aHeader,{|x| AllTrim(x[2]) == "CM_PEDIDO"})
nPosItPed := Ascan(aHeader,{|x| AllTrim(x[2]) == "CM_ITEMPED"})
nPosUM    := Ascan(aHeader,{|x| AllTrim(x[2]) == "CM_UM"})
nPosSegUM := Ascan(aHeader,{|x| AllTrim(x[2]) == "CM_SEGUM"})
nPosLocal := Ascan(aHeader,{|x| AllTrim(x[2]) == "CM_LOCAL"})
nPosTES   := Ascan(aHeader,{|x| AllTrim(x[2]) == "CM_TES"})
nPosCF    := Ascan(aHeader,{|x| AllTrim(x[2]) == "CM_CF"})
nPosCONTA := Ascan(aHeader,{|x| AllTrim(x[2]) == "CM_CONTA"})
nPosCC    := Ascan(aHeader,{|x| AllTrim(x[2]) == "CM_CC"})

If Empty(_cVar)
	_lRet := .F.
Else
	If !lF4
		SB1->(dbSetOrder(1))
		SB1->(dbSeek(xFilial("SB1")+_cVar))
		If ! SB1->( Found() )
			Help(OemToAnsi(STR0073),1,"REMC017")   // "Producto Inexistente"
			_lRet := .F.
		EndIf
		_cRastroProd := SB1->B1_RASTRO
		If _lRet
			If nPosLocal > 0
				aCOLS[n][nPosLocal] := RetFldProd(SB1->B1_COD,"B1_LOCPAD")
			EndIf
			If nPosUM    > 0
				aCOLS[n][nPosUM]    := SB1->B1_UM
			EndIf
			If nPosSEGUM > 0
				aCOLS[n][nPosSegUM] := SB1->B1_SEGUM
			EndIf
			If nPosTES   > 0
				If Type("CTIPOREM")<>"U" .And. cTipoRem=="5"  //devolu‡Æo
					aCOLS[n][nPosTES]   := RetFldProd(SB1->B1_COD,"B1_TS")
				Else
					aCOLS[n][nPosTES]   := RetFldProd(SB1->B1_COD,"B1_TE")
				EndIf
			EndIf
			SF4->( dbSetOrder(1) )
			SF4->( dbSeek(xFilial("SF4")+aCOLS[n][nPosTES]) )
			If nPosCF    > 0
				aCOLS[n][nPosCF]     := SF4->F4_CF
			EndIf
			If nPosCONTA > 0
				aCOLS[n][nPosCONTA] := SB1->B1_CONTA
			EndIf
			If nPosCC    > 0
				aCOLS[n][nPosCC]    := SB1->B1_CC
			EndIf
		EndIf
	EndIf
EndIf
nTotalItens := Len(aCOLS)

If nPosPedido > 0 .And. _lRet .And. !lF4
	aCols[n][nPosPedido] := SPACE(6)
	nPed  := Ascan(aParalelo,{|X| X[3]==n})
	If nPed  > 0
		SC7->(DbGoTo(aParalelo[nPed][4]))
		If  Alltrim(SC7->C7_ENCER)=="P"
			Reclock("SC7",.F.)
			Replace  C7_ENCER WITH ""
			MsUnLock()
			nNewTam              := Len(aParalelo)-1
			aParalelo            := aSize(aDel(aParalelo,nPed), nNewTam)
			aCOls[n][nPosItPed]  := "  "
		EndIf
	EndIf
ElseIf lF4
	lF4 := .f.
EndIf

Return( _lRet )

/*
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ A102TES  ¦ Autor ¦ José Lucas            ¦ Data ¦ 26/10/98 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Validacao do Código do TES...                              ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
Function a102tes()

Local _lRet 	:= .T.
Local _cVar		:= " "
Local nPosCf	:= 0

_cVar := M->CM_TES

If Empty(_cVar) // .or. _cVar > "500"
	Help(" ",1,"REMC020")
	_lRet := .F.
Else
	If _cVar > "500"
		If (Type("CTIPOREM")=="U" .Or. cTipoRem<>"5")
			_lRet  := .F.
		EndIf
	ElseIf (Type("CTIPOREM")<>"U" .And. cTipoRem=="5")
		_lRet  := .F.
	EndIf
	If _lRet
		SF4->( dbSetOrder(1) )
		SF4->( dbSeek(xFilial("SF4")+_cVar))
		If ! SF4->(Found())
			Help(" ",1,"REMC020")
			_lRet := .F.
		Else
			nPosCF := Ascan(aHeader,{|x| AllTrim(x[2]) == "CM_CF"})
			If nPosCF > 0
				aCOLS[n][nPosCF] := SF4->F4_CF
			EndIf
		EndIf
	EndIf
EndIf
Return( _lRet )

/*/
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ A102Pedido| Autor ¦ José Lucas           ¦ Data ¦ 23/01/99 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Validar o Item do Pedido de Compras.                       ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Parametros¦ ExpC1 = Objeto a ser verIficado.                           ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦ Remito de Entrada - Mata102                                ¦¦¦
¦¦+-----------------------------------------------------------------------¦¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
Function a102pedido()

Local lRet := .T.
Local nPosCodPed 	:= 0
Local nPosItPed		:= 0
Local nPosProdu		:= 0
Local _cCodPed		:= " "
Local _cCodProdu	:= " "	
Local _cRastroProd	:= " "
Local _cRastro		:= " "
Local _cItemPed		:= " "
Local _cFilEnt		:= " "
Local _nLinhaPed	:= 0

nPosCodPed := Ascan(aHeader,{|x| AllTrim(x[2]) == "CM_PEDIDO"})
nPosItPed := Ascan(aHeader,{|x| AllTrim(x[2]) == "CM_ITEMPED"})
nPosProdu := Ascan(aHeader,{|x| AllTrim(x[2]) == "CM_PRODUTO"})
If nPosCodPed > 0
	_cCodPed := aCols[n][nPosCodPed]
EndIf
If nPosProdu > 0
	_cCodProdu := aCols[n][nPosProdu]
EndIf
SB1->( dbSetOrder(1) )
SB1->( dbSeek(xFilial("SB1")+_cCodProdu) )
_cRastroProd 	:= SB1->B1_RASTRO
_cRastro 		:= GetMV("MV_RASTRO")

_cItemPed := M->CM_ITEMPED

_cFilEnt := xFilial("SC7")

SC7->( dbSetOrder(4) )
SC7->( dbSeek(xFilEnt(_cFilEnt)+_cCodProdu+_cCodPed+_cItemPed) )

If ! SC7->( Found())
	Help("",1,"SEMPED")
	lRet := .F.
Else
	If ( SC7->C7_QUANT == SC7->C7_QUJE )
		Help("",1,"PEDENCER")
		aCols[n][nPosCodPed] := Space(6)
		lRet := .F.
	Else
		IF (_cRastroProd=="N" .Or._cRastro=="N")
			_nLinhaPed	:=	Ascan(aCols,{|X| x[nPosCodPed]==_cCodPed.And.x[nPosItPed] ==_cItemPed})
			If _nLinhaPed	> 0 .And. _nLinhaPed <> n
				Help("",1,"PEDREP")
				aCols[n][nPosCodPed] := Space(6)
				lRet := .F.
			EndIf
		EndIf
	EndIf
EndIf
Return( lRet )

/*/
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ A102LoteCTL ¦ Autor ¦ José Lucas         ¦ Data ¦ 23/01/99 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Validar o Código do Lote do Fornecedor.                    ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Parametros¦ ExpC1 = Objeto a ser verIficado.                           ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦ Remito de Entrada - Mata102                                ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
Function a102lotectl()

Local lRet 			:= .T.
Local nX			:= 0
Local _cRastro		:= " "
Local _cProduto		:= " "
Local _cRastroProd	:= " "

_cRastro := GetMV("MV_RASTRO")
_cProduto := Space(15)
_cRastroProd := Space(1)

For nx := 1 To Len(aHeader)
	If ! Empty(aCols[n][nx])
		If Trim(aHeader[nx][2]) == "CM_PRODUTO" .AND. n == Len(aCols)
			_cProduto := aCols[n][nx]
			Exit
		EndIf
	EndIf
Next nx

SB1->( dbSetOrder(1) )
SB1->( dbSeek(xFilial("SB1")+_cProduto) )
_cRastroProd := SB1->B1_RASTRO

If ( _cRastro == "N" .Or. _cRastroProd == "N" )
	Help("",1,"NAORASTRO")
	lRet := .F.
EndIf
Return( lRet )

/*/
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ REMC026  ¦ Autor ¦ José Lucas            ¦ Data ¦ 23/01/99 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Validar o Código do Lote de Controle.                      ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Parametros¦ ExpC1 = Objeto a ser verIficado.                           ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦ Remito de Entrada - REMC010                                ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
Function a102CLOC()

Local lRet := .T.
Local _cVar			:= " "
Local _cConteudo	:= " "
Local nPosCod 		:= 0
Local nPosTes		:= 0
Local nPosLocal		:= 0
Local nPosLote		:= 0
Local nPosLotCtl	:= 0	
Local nPosDValid	:= 0
Local _cCod			:= " "
Local _cTes			:= " "
Local _cLocal		:= " "
Local _cLote		:= " "
Local _cLoteCtl		:= " "
Local _cLoteDigi	:= " "	
Local lRefresh		:= .F.
_cVar      := "M->CM_LOTECTL"

_cConteudo := M->CM_LOTECTL

nPosCod := Ascan(aHeader,{|x| AllTrim(x[2]) == "CM_PRODUTO"})
nPosTES := Ascan(aHeader,{|x| AllTrim(x[2]) == "CM_TES"})
nPosLocal := Ascan(aHeader,{|x| AllTrim(x[2]) == "CM_LOCAL"})
nPosLote := Ascan(aHeader,{|x| AllTrim(x[2]) == "CM_NUMLOTE"})
nPosLotCtl := Ascan(aHeader,{|x| AllTrim(x[2]) == "CM_LOTECTL"})
nPosDValid := Ascan(aHeader,{|x| AllTrim(x[2]) == "CM_DTVALID"})

If nPosCod > 0 .and. nPosTES > 0 .and. nPosLocal > 0 .and.;
	nPosLote > 0 .and. nPosLotCtl > 0 .and. nPosDValid > 0
	_cCod      := aCols[n,nPosCod]
	_cTES      := aCols[n,nPosTES]
	_cLocal    := aCols[n,nPosLocal]
	_cLote     := aCols[n,nPosLote]
	_cLoteCtl  := aCols[n,nPosLotCtl]
	_cLoteDigi := aCols[n,nPosDValid]
Else
	lRet := .F.
EndIf

If lRet
	If !Rastro(_cCod)
		aCols[n,nPosLote] := CriaVar("CM_NUMLOTE")
		aCols[n,nPosLotCtl] := CriaVar("CM_LOTECTL")
		aCols[n,nPosDValid] := CriaVar("CM_DTVALID")
		Help(" ",1,"NAORASTRO")
		Return .F.
	EndIf
	If _cVar == "M->CM_LOTECTL"
		If !Empty(_cLote)
			dbSelectArea("SB8")
			dbSetOrder(2)
			If dbSeek(xFilial()+_cLote+_cCod) .And. _cConteudo != SB8->B8_LOTECTL
				Help(" ",1,"A240LOTCTL")
				lRet:=.F.
			EndIf
		Else
			dbSelectArea("SB8")
			dbSetOrder(3)
			If dbSeek(xFilial()+_cConteudo)
				Help(" ",1,"A240CTLEX")
				lRet:=.F.
			EndIf
		EndIf
	ElseIf _cVar == "M->CM_NUMLOTE"
		If !Empty(_cConteudo)
			dbSelectArea("SB8")
			dbSetOrder(2)
			If dbSeek(xFilial()+_cConteudo+_cCod)
				M->CM_LOTECTL:=SB8->B8_LOTECTL
				aCols[n,nPosLote] := _cConteudo
				aCols[n,nPosLotCtl] := SB8->B8_LOTECTL
			Else
				M->CM_NUMLOTE := CriaVar("CM_NUMLOTE")
				M->CM_LOTECTL := CriaVar("CM_LOTECTL")
				M->CM_DTVALID := CriaVar("CM_DTVALID")
				aCols[n,nPosLote] := CriaVar("CM_NUMLOTE")
				aCols[n,nPosLotCtl] := CriaVar("CM_LOTECTL")
				aCols[n,nPosdValid] := CriaVar("CM_DTVALID")
			EndIf
			lRefresh:=.T.
		EndIf
	EndIf
EndIf
dbSelectArea("SCM")
dbSetOrder(1)
Return( lRet )

/*
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ A102NumLote ¦Autor¦Jose Lucas            ¦ Data ¦ 27/01/99 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Zerar os campos de Lote caso seja digitado Numero do Lote. ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦ REMC010                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
Function a102numlote()

Local lRet		 := .T.
Local nPosLote	 := 0
Local nPosLotCtl := 0
Local nPosDValid := 0

If ! Empty(M->CM_NUMLOTE)
	nPosLote   := Ascan(aHeader,{|x| AllTrim(x[2]) == "CM_NUMLOTE"})
	nPosLotCtl := Ascan(aHeader,{|x| AllTrim(x[2]) == "CM_LOTECTL"})
	nPosDValid := Ascan(aHeader,{|x| AllTrim(x[2]) == "CM_DTVALID"})
	
	If nPosLote > 0 .and. nPosLotCtl > 0 .and. nPosDValid > 0
		aCols[n,nPosLote]   := CriaVar("CM_NUMLOTE")
		aCols[n,nPosLotCtl] := CriaVar("CM_LOTECTL")
		aCols[n,nPosDValid] := CriaVar("CM_DTVALID")
	EndIf
	M->CM_NUMLOTE := CriaVar("CM_NUMLOTE")
EndIf
Return( lRet )

/*
_____________________________________________________________________________
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ A102DtVld   ¦Autor¦Jose Lucas            ¦ Data ¦ 27/01/99 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ So permite digitar a data de validade do lote apos usuario ¦¦¦
¦¦¦          ¦ digitar o Lote de Controle.                                ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦ Uso      ¦ REMC010                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
Function a102dtvld()

Local lRet		 :=.T.
Local nPosLotCtl := 0
nPosLotCtl := Ascan(aHeader,{|x| AllTrim(x[2]) == "CM_LOTECTL"})

If nPosLotCtl > 0
	If Empty(aCols[n,nPosLotCtl])
		Help(" ",1,"NDIGITLOTE")
		lRet:=.F.
	EndIf
	If lRet .And. M->CM_DTVALID < dDataBase
		Help(" ",1,"DTVALIDINV")
		lRet:=.F.
	EndIf
EndIf
Return lRet

/*
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ PegaNum  ¦ Autor ¦ Armando T. Buchina    ¦ Data ¦ 10.02.98 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Dat GET para o Primeiro Numero de Remito Valida            ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦ MatARem                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
Static Function PegaNum()
lOpcRem  := .F.
DbSelectArea("SX5")
cGrupRem := "REMSAI"
If DbSeek(xFilial()+"74")
	nPosLocal   := Ascan(aHeader,{|X| Alltrim(X[2])=="CM_LOCAL"})
	While X5_TABELA=="74" .And. !EOF()
		If aCols[n][nPosLocal] $ X5_DESCRI
			cGrupRem := "RE"+Alltrim(X5_CHAVE)
			Exit
		EndIf
		DbSkip()
	Enddo
EndIf
If ! DbSeek(xFilial("SX5")+"99"+cGrupRem,.F.)
	RecLock("SX5", .t.)
	SX5->X5_TABELA := '99'
	SX5->X5_FILIAL := xFilial("SX5")
	SX5->X5_CHAVE  := cGrupRem
	If !(cPaisLoc=="ARG")
		SX5->X5_DESCRI:= IIF(Subs(cGrupRem,3,4)=="MSAI",'0000',Subs(cGrupRem,3,4))+strzero(1,tamsx3("CM_REMITO")[1])
	Else
		SX5->X5_DESCRI := IIF(Subs(cGrupRem,3,4)=="MSAI",'0000',Subs(cGrupRem,3,4))+'00000001'
	EndIf
EndIf

If !(cPaisLoc=="ARG") // Localizacoes Mexico - 02/02/2000
	cRemito := StrZero(Val(X5_DESCRI),TamSX3("CM_REMITO")[1])
Else
	cRemito := StrZero(Val(X5_DESCRI),12)
EndIf

While .t.
   cCadastro := cRetTitle
	
	DEFINE MSDIALOG oDlg1 FROM 96,42 to 190,350 TITLE cCadastro PIXEL
   //"Informe el n£mero del(de la) pr¢ximo(a) +cRetTitle "	
   @ 05,5 TO 27,150 LABEL OemToAnsi(STR0130)+cRetTitle PIXEL	   
	@ 15.1,36.3 MSGET cRemito pixel
	DEFINE SBUTTON FROM 30,090 TYPE 1  Action (nOpca:=1,oDlg1:End()) ENABLE
	DEFINE SBUTTON FROM 30,120 TYPE 2 ACTION (nOpca:=2,oDlg1:End()) ENABLE // Substituido pelo assistente de conversao do AP5 IDE em 23/12/99 ==>    @ 30,120 BMPBUTTON TYPE 2 ACTION Execute(fCancel)
	ACTIVATE DIALOG oDlg1 CENTERED
	IF (nOpca != 1)
		MsUnLock()
		Return .F.
	EndIf
	
	//+---------------------------------------------------------------------+
	//¦ Consistencia para existencia do numero do Remito em SCM ou SCM      ¦
	//¦ Para isso devem existir chaves C?_FILIAL+C?_REMITO para dar seek    ¦
	//+------------------------------------------------------------------Leo+
	
	DbCommitAll()
	myIndexM := SCM->( IndexOrd())
	myIndexN := SCM->( IndexOrd())
	nRecnoM := SCM->( Recno())
	nRecnoN := SCM->( Recno())
	SCM->( DbSetOrder(1))
	SCM->( DbSetOrder(1))
	If SCM->( dbSeek( xFilial("SCM") + cRemito )) .OR.;
		SCM->( dbSeek( xFilial("SCM") + cRemito ))
		HELP(" ",1,"NUMEXIST")
		cRemito  := Soma1(cRemito)
		SCM->( DbSetOrder( myIndexM ))
		SCM->( DbGoTo( nRecnoM ))
		SCM->( DbSetOrder( myIndexN ))
		SCM->( DbGoTo( nRecnoN ))
		LOOP
	EndIf
	SCM->( DbSetOrder( myIndexM ))
	SCM->( DbGoTo( nRecnoM ))
	SCM->( DbSetOrder( myIndexN ))
	SCM->( DbGoTo( nRecnoN ))
	Exit
EndDo
lOpcRem  := .T.
Return


/*
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦Funçào    ¦ AtuaSX5  ¦ Autor ¦ Armando T. Buchina    ¦ Data ¦ 10.02.98 ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Descriçào ¦ Atualiza o Ultimo numero gerado em SX5                     ¦¦¦
¦¦+----------+------------------------------------------------------------¦¦¦
¦¦¦Uso       ¦ MatARem                                                    ¦¦¦
¦¦+-----------------------------------------------------------------------+¦¦
¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦¦
¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯¯
*/
Static Function AtuaSX5()

_Alias := Alias()
DBSelectArea("SX5")

If DbSeek( xFilial("SX5")+"99REMENT",.F.)
	cRemito := StrZero( Val(cRemito)+1, 12 )
	RecLock("SX5",.F.)
	Replace X5_DESCRI With cRemito
	MsUnLock()
Else
	MsUnLock()
	Return(.f.)
EndIf

DbSelectArea( _Alias )
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ a102ped  ³ Autor ³ Bruno Sobieski        ³ Data ³ 01/01/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Vincular pedido con remito                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ REMC011 -                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function A102Ped(cPedido)
Local nT		 := 0
Local oDlgPed
Local oDlgTran
Private aColsPed := {}
Private aRecnos  := {}
Private _lReturn := .T.
Private lConfirmo   := .F.
Private nPosCod  := Ascan(aHeader,{|X| Trim(x[2])=="CM_PRODUTO"})
Private nPosPed  := Ascan(aHeader,{|X| Trim(x[2])=="CM_PEDIDO"})
Private nPosIt   := Ascan(aHeader,{|X| Trim(x[2])=="CM_ITEMPED"})
Private nPosItRe := Ascan(aHeader,{|X| Trim(x[2])=="CM_ITEM"})
Private nPosQtd  := Ascan(aHeader,{|X| Trim(x[2])=="CM_QUANT"})
Private nPosQtSeg:= Ascan(aHeader,{|X| Trim(x[2])=="CM_QTSEGUM"})
Private nPosDesc := Ascan(aHeader,{|X| Trim(x[2])=="CM_DESCRI"})

Private nPosUm   := Ascan(aHeader,{|X| Trim(x[2])=="CM_UM"})
Private nPosSgUm := Ascan(aHeader,{|X| Trim(x[2])=="CM_SEGUM"})
Private nPosLocal:= Ascan(aHeader,{|X| Trim(x[2])=="CM_LOCAL"})
Private nPosTes  := Ascan(aHeader,{|X| Trim(x[2])=="CM_TES"})
Private nPosCF   := Ascan(aHeader,{|X| Trim(x[2])=="CM_CF"})

Private nPed	 := 0
Private nTarget	 := 0
Private aTarget	 := {}
Private nSource	 := 0
Private aSource	 := {}

If Empty(cPedido) .or. cPedido == Nil
	cPedido := &(ReadVar())
endif

If !Empty(cPedido)
	DbSelectArea("SC7")
	DbSetOrder(1)
	If DbSeek(xFilial()+cPedido)
		While cPedido==C7_NUM .and.!EOF()
			If (C7_QUANT-C7_QUJE) > 0 .AND.C7_ENCER <> "E"  .AND. If(lPedBloq,.T.,C7_CONAPRO<>"B")

				If Len(aParalelo)>0
					nPed  := Ascan(aParalelo,{|X| X[1]==SC7->C7_NUM.And.X[2]==SC7->C7_ITEM })
				Else
					nPed  := 0
				EndIf
				If nPed == 0
					If Empty(aCols[n][nPosCod])
						Aadd(aColsPed,{C7_NUM,C7_ITEM,C7_PRODUTO,C7_QUANT,C7_QUJE})
						AAdd(aRecnos,RECNO())
					ElseIf aCols[n][nPosCod] == C7_PRODUTO
						Aadd(aColsPed,{C7_NUM,C7_ITEM,C7_PRODUTO,C7_QUANT,C7_QUJE})
						AAdd(aRecnos,RECNO())
					EndIf
				Else
					If aParalelo[nPed][3]   == n
						Aadd(aColsPed,{C7_NUM,C7_ITEM,C7_PRODUTO,C7_QUANT,C7_QUJE})
						Aadd(aRecnos,Recno())
					EndIf
				EndIf
			EndIf
			DbSkip()
		Enddo
	Else
		_lReturn := .F.
	EndIf
	If _lReturn .And. Len(aColsPed) >  0
		If Len(aColsPed)==1
			SC7->(DbGoTo(aRecnos[1]))
			RecLock("SC7",.F.)
			Replace  C7_ENCER With "P" //FLAG PARA MARCAR QUE ESTAO EM P
			MsUnLock()
			Aadd(aPAralelo,{C7_NUM,C7_ITEM,n,Recno()})
			SB1->(DbSetOrder(1))
			SB1->(DbSeek(xFilial()+SC7->C7_PRODUTO))
			SF4->(DbSetOrder(1))
			If Empty(SC7->C7_TES)
				SF4->(DbSeek(xFilial()+RetFldProd(SB1->B1_COD,"B1_TE")))
			Else
				SF4->(DbSeek(xFilial()+SC7->C7_TES))
			EndIf
			If SB1->(FOUND())
				If nPosQtSeg   >  0
					aCols[n][nPosQtSeg]  := ConvUM(SB1->B1_COD,(C7_QUANT-C7_QUJE),0,2)
				EndIf
				If SF4->(FOUND())
					If Empty(SC7->C7_TES)
						aCols[n][nPosTes]  := RetFldProd(SB1->B1_COD,"B1_TE")
					Else 
						aCols[n][nPosTes]  := SC7->C7_TES						
					EndIf
					aCols[n][nPosCF]   := SF4->F4_CF
				EndIf
			EndIf
			IF nPosDesc	>	0
				aCols[n][nPosDesc]:= C7_DESCRI
			EndIf
			aCols[n][nPosCod] := C7_PRODUTO
			aCols[n][nPosiT]  := C7_ITEM
			aCols[n][nPosPed] := C7_NUM
			aCols[n][nPosQtd] := C7_QUANT-C7_QUJE
			aCols[n][nPosUm]   := C7_UM
			aCols[n][nPosLocal]:= C7_LOCAL
			
			If nPosItRe >  0
				aCols[n][nPosItRe]:= STRZERO(n,2)
			EndIf
			If nPosSgUm*nPosQtSeg >  0
				aCols[n][nPosSgUm] := C7_SEGUM
			EndIf
		Else
			aColsPed := ASort(aColsPed,,,{ |x, y| x[1]+x[2]+x[3] < y[1]+y[2]+y[3] })
			nSource  := 0
			nTarget  := 0
			aSource  := {}
			aTarget  := {}
			For nT   := 1  To Len(aColsPed)
				SB1->(DbSetOrder(1))
				SB1->(DbSeek(xFilial()+aColsPed[nT][3]))
				Aadd(aSource,aColsPed[nT][1]+" /"+aColsPed[nT][2]+Transform(aColsPed[nT][4]-aColsPed[nT][5],"@R 999,999.99")+" "+Trim(SB1->B1_DESC)+" ("+AllTrim(aColsPed[nT][3])+")")
			Next
			_lReturn    := .F.
			If Len(aSource)  >  0
				lConfirmo   := .F.
				oFntBox := TFont():New( "Courier New", 6,0)
				cCab    := STR0094   //"Pedido  Item Producto           Saldo"
				DEFINE MSDIALOG oDlgPed FROM 105,074 To 300,712 TITLE STR0093 PIXEL//"Seleccione el pedido"
				@ 001,002 To 81,314
				oCab1 := TSay():New(006,005,{||cCab},oDlgPed,,oFntBox,,,,.t.)
				oCab2 := TSay():New(006,167,{||cCab},oDlgPed,,oFntBox,,,,.t.)
				oSource := TListBox():New( 014,004,{|u| If(PCount()==0,nSource,nSource:=u)},aSource,145,65,,oDlgPed,,,,.T.,,,oFntBox)
				oTarget := TListBox():New( 014,166,{|u| If(PCount()==0,nTarget,nTarget:=u)},aTarget,145,65,,oDlgPed,,,,.T.,,,oFntBox)
				@ 020,151 Button OemToAnsi(STR0095) Size 12,12 Action AddDemo() of oDlgPed PIXEL    //"_Incluir >>"
				@ 034,151 Button OemToAnsi(STR0096) Size 12,12 Action RemoveDemo() of oDlgPed PIXEL  //"<< _Sacar"
				@ 048,151 Button OemToAnsi(STR0097) Size 12,12 Action AddTodas() of oDlgPed PIXEL  //"Todos ->"
				@ 062,151 Button OemToAnsi(STR0098) Size 12,12 Action SacTodas() of oDlgPed PIXEL  //"<- Todos"
				DEFINE SBUTTON FROM 083,250  Type 1 Action (lConfirmo   := .T.,_lReturn := .T.,oDlgPed:End()) enable
				DEFINE SBUTTON FROM 083,280  Type 2 Action oDlgPed:End() enable
				Activate DIALOG oDlgPed CENTERED
				oFntBox:End()
			Else
				Help(" ",1,"NoPed")
			EndIf
		EndIf
		If lConfirmo
			Processa({|| Cargar()},,OemToAnsi(STR0099))  //"Cargando Pedidos..."
		EndIf
	Else
		Help(" ",1,"NoPed")
		_lReturn := .F.
	EndIf
Else
	nPed  := Ascan(aParalelo,{|X| X[3]==n})
	If nPed  > 0
		SC7->(DbGoTo(aParalelo[nPed][4]))
		If  Alltrim(SC7->C7_ENCER)=="P"
			Reclock("SC7",.F.)
			Replace  C7_ENCER WITH ""
			MsUnLock()
			nNewTam     := Len(aParalelo)-1
			aParalelo   := aSize(aDel(aParalelo,nPed), nNewTam)
			aCOls[n][nPosIt]  := "  "
		EndIf
	EndIf
EndIf
nTotalItens := Len(aCols)

Return(_lReturn)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ A102Ped2 ³ Autor ³ Marcio Torresson      ³ Data ³ 01/01/00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Vincular pedido con remito filtrado pelo Proveedor         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ MATA102 - Remito de Compras                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcio      ³09/01/01³000000³Solicitação de Porto Rico                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A102Ped2()
Local cChave:= ""
Local cListBox	 := " "
Local nEscolha	 :=0
Local nPosaQual := 0
Local cPedTransp := space(06)
Local oDlgped        
Local oListBox
Local nI := 0

if empty(cLoja) .or. cLoja == Space(02)
	cChave := CA102FOR
else
	cChave := CA102For + cLoja
endif

cChave := (xFilial("SC7")+ cChave)

dbSelectArea("SC7")
DbSetOrder(3)
DbSeek(cChave)
if eof()
	Help(" ",1,"NOITENS")
	return
endif

//+--------------------------------------------------------------+
//¦ Montagem do aHeader                                          ¦
//+--------------------------------------------------------------+
aHeaderped:={}
nUsadoped := 0
dbSelectArea("SX3")
dbSeek("SC7")
While !EOF() .And. (x3_arquivo == "SC7")
	If Alltrim(X3_CAMPO)$"C7_NUM|C7_PRODUTO"
		nUsadoped:= nUsadoped + 1
		AADD(aHeaderped,{ TRIM(X3Titulo()), x3_campo, x3_picture,;
		x3_tamanho, x3_decimal, x3_valid,;
		x3_usado, x3_tipo, x3_arquivo,x3_context } )
	Endif
	dbSkip()
Enddo

//+--------------------------------------------------------------+
//¦ Montando aCols                                               ¦
//+--------------------------------------------------------------+
nCntped := 0
aCOLSped := {}
dbSelectArea("SC7")
dbSetOrder(3)
DbSeek(cChave)
if cLoja == space(02)
	cLoja := SC7->C7_LOJA
	cChave := cChave + SC7->C7_LOJA
endif

While !EOF() .And. C7_FILIAL+C7_FORNECE+C7_LOJA == cChave
	If (C7_QUANT-C7_QUJE) > 0 .AND.C7_ENCER <> "E" .AND. If(lPedBloq,.T.,C7_CONAPRO!="B")
		AADD(aCOLSped,Array(Len(aHeaderped)))
		For nI := 1 to Len(aHeaderped)
			cCampo:=Alltrim(aHeaderped[nI,2])
			IF cCampo$"C7_NUM|C7_PRODUTO"
				aCOLSped[Len(aCOLSped)][nI] := FieldGet(FieldPos(cCampo))
			Endif
		Next nI
		dbSelectArea("SC7")
		nCntped:=nCntped+1
	EndIf	
	dbSkip()
Enddo

If nCntped == 0
	Help(" ",1,"NOITENS")
	Return
EndIf

DEFINE MSDIALOG oDlgPed2 FROM 95,074 To 320,330 TITLE STR0093 PIXEL//"Seleccione el pedido"

@ 1,1 LISTBOX oQual VAR cCodPed Fields HEADER OemToAnsi(STR0047),OemToAnsi(STR0040) SIZE 110,80
oQual:SetArray(aColsped)
oQual:bLine	:=	{|| {aColsPed[oQual:nAt][1],aColsPed[oQual:nAt][2]} }

DEFINE SBUTTON FROM 095,60  Type 1 Action (nEscolha := 1,nPosaQual:=oQual:nAT,oDlgPed2:End()) enable
DEFINE SBUTTON FROM 095,90  Type 2 Action oDlgPed2:End() enable
Activate DIALOG oDlgPed2 CENTERED

if nEscolha == 1
	If nPosaQual > 0
		cPedTransp := aColsPed[nPosaQual][2]
		a102ped(cPedTransp)
	EndIf
endif

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³ ADDDEMO  º Autor ³ Luiz Carlos Vieira º Data ³Wed  23/09/98º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Adiciona o item da lista Source para a lista Target        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso		 ³ Espec¡fico para clientes Microsiga						  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function AddDemo
Local nNewTam := 0
If nSource != 0
	aAdd(aTarget,aSource[nSource])
	aSort(aTarget)
	oTarget:SetItems(aTarget)
	nNewTam := Len(aSource) - 1
	aSource := aSize(aDel(aSource,nSource),nNewTam)
	If nSource   >  Len(aSource)
		nDown  := Len(aSource)
	Else
		nDown := nSource
	EndIf
	oSource:SetItems(aSource)
	If nDown  >  0
		oSource:Select(nDown)
	EndIf
	oSource:SetFocus()
EndIf
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³REMOVEDEMOº Autor ³ Luiz Carlos Vieira º Data ³Wed  23/09/98º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Remove um item da lista Target e adiciona na lista Source  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso		 ³ Espec¡fico para clientes Microsiga						  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static function RemoveDemo
Local nNewTam := 0
If nTarget != 0
	aAdd(aSource,aTarget[nTarget])
	aSort(aSource)
	oSource:SetItems(aSource)
	nNewTam := Len(aTarget) - 1
	aTarget := aSize(aDel(aTarget,nTarget), nNewTam)
	If nTarget   >  Len(aTarget)
		nDown  := Len(aTarget)
	Else
		nDown := nTarget
	EndIf
	oTarget:SetItems(aTarget)
	If nDown  >  0
		oTarget:Select(nDown)
	EndIf
	oTarget:SetFocus()
EndIf
Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³ AddTodas º Autor ³ Bruno Sobieski     º Data ³Wed  16/12/99º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Remove um item da lista Target e adiciona na lista Source  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso		 ³ Espec¡fico para clientes Microsiga						  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function AddTodas
//aTarget  := aSucs
//aSource  := {}
Local nB := 0
For nB   := 1 To Len(aSource)
	Aadd(aTarget,aSource[nB])
Next
ASORT(aTarget)
aSource  := {}
oSource:SetItems(aSource)
oTarget:SetItems(aTarget)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³ SacTodas º Autor ³ Bruno Sobieski     º Data ³Wed  16/12/99º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Remove um item da lista Target e adiciona na lista Source  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso		 ³ Espec¡fico para clientes Microsiga						  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function SacTodas

//aSource  := aSucs
//aTarget  := {}
Local nB := 0
For nB   := 1 To Len(aTarget)
	Aadd(aSource,aTarget[nB])
Next
ASORT(aSource)
aTarget  := {}
oSource:SetItems(aSource)
oTarget:SetItems(aTarget)

Return


//Carga el Acols
Static Function Cargar
Local nB 		:= 0
Local i			:= 0		
Local cItemRem	:= " "
ProcRegua(Len(aTarget))
If nPosItRe>0
	nB:=Len(aCols)
	If nB==0
	   cItemRem:="01"
	Else
	    cItemRem:=aCols[nB][nPosItRe]
	Endif
Endif
For nB   := 1  To Len(aTarget)
	IncProc()
	nRecPed   :=  Ascan(aColsPed,{ |X| X[1]+X[2]==Subs(aTarget[nB],1,6)+Subs(aTarget[nB],9,2)})
	DbGoto(aRecnos[nRecPed])
	If nB == 1
		RecLock("SC7",.F.)
		Replace  C7_ENCER With "P"
		MsUnLock()
		Aadd(aPAralelo,{C7_NUM,C7_ITEM,n,Recno()})
		
		aCols[Len(aCols)][nPosTes]  := SC7->C7_TES
		SB1->(DbSetOrder(1))
		SB1->(DbSeek(xFilial("SB1")+SC7->C7_PRODUTO))
		If SB1->(FOUND())
			If nPosQtSeg   >  0
				aCols[n][nPosQtSeg]  := ConvUM(SB1->B1_COD,(C7_QUANT-C7_QUJE),0,2) 
			EndIf
		EndIf
		SF4->(DbSetOrder(1))
		If Empty(SC7->C7_TES)
			SF4->(DbSeek(xFilial("SF4")+RetFldProd(SB1->B1_COD,"B1_TE")))
		Else
			SF4->(DbSeek(xFilial("SF4")+SC7->C7_TES))
		Endif
		If SF4->(FOUND())
			aCols[n][nPosTes]  := SF4->F4_CODIGO
			aCols[n][nPosCF]   := SF4->F4_CF
		EndIf
		aCols[n][nPosPed]  := C7_NUM
		aCols[n][nPosiT]   := C7_ITEM
		aCols[n][nPosCod]  := C7_PRODUTO
		aCols[n][nPosQtd]  := C7_QUANT-C7_QUJE
		aCols[n][nPosUm]   := C7_UM
		aCols[n][nPosLocal]:= C7_LOCAL
		
		IF nPosDesc >  0
			aCols[n][nPosDesc] := C7_DESCRI
		EndIf
		If nPosSgUm >  0
			aCols[n][nPosSgUm] := C7_SEGUM
		EndIf
		IF nPosItRe >  0
			aCols[n][nPosItRe] := cItemRem
		EndIf
	Else
		AAdd(aCols,Array(Len(aHeader)+1))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Montagem do aCols                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		For i:=1 to Len(aHeader)
			cCampo:=Alltrim(aHeader[i,2])
			If aHeader[i,10] # "V"
				IF aHeader[i,8] == "C"
					aCOLS[Len(aCols)][i] := SPACE(aHeader[i,4])
				ElseIf aHeader[i,8] == "N"
					aCOLS[Len(aCols)][i] := 0
				ElseIf aHeader[i,8] == "D"
					aCOLS[Len(aCols)][i] := dDataBase
				ElseIf aHeader[i,8] == "M"
					aCOLS[Len(aCols)][i] := ""
				Else
					aCOLS[Len(aCols)][i] := .F.
				EndIf
			Else
				aCols[Len(aCols)][i] := CriaVar(cCampo)
			EndIf
		Next i
		
		RecLock("SC7",.f.)
		Replace  C7_ENCER With "P"
		MsUnLock()
		
		Aadd(aParalelo,{C7_NUM,C7_ITEM,Len(aCols),Recno()})
		
		aCols[Len(aCols)][nPosTes]  := SC7->C7_TES
		SB1->(DbSetOrder(1))
		SB1->(DbSeek(xFilial("SB1")+SC7->C7_PRODUTO))
		
		If SB1->(FOUND())
			If nPosQtSeg   >  0
				aCols[Len(aCols)][nPosQtSeg]  := ConvUM(SB1->B1_COD,(C7_QUANT-C7_QUJE),0,2)
			EndIf
			EndIf
		SF4->(DbSetOrder(1))
		If Empty(SC7->C7_TES)
			SF4->(DbSeek(xFilial("SF4")+RetFldProd(SB1->B1_COD,"B1_TE")))
		Else
			SF4->(DbSeek(xFilial("SF4")+SC7->C7_TES))
		Endif
		If SF4->(FOUND())
			aCols[Len(aCols)][nPosTes]  := SF4->F4_CODIGO
			aCols[Len(aCols)][nPosCF]   := SF4->F4_CF
		EndIf
		IF nPosDesc >  0
			aCols[Len(aCols)][nPosDesc]:=C7_DESCRI
		EndIf
		aCols[Len(aCols)][nPosPed]  := C7_NUM
		aCols[Len(aCols)][nPosiT]   := C7_ITEM
		aCols[Len(aCols)][nPosCod]  := C7_PRODUTO
		aCols[Len(aCols)][nPosQtd]  := C7_QUANT-C7_QUJE
		aCols[Len(aCols)][nPosUm]   := C7_UM
		aCols[Len(aCols)][nPosLocal]:= C7_LOCAL
		If nPosSgUm >  0
			aCols[Len(aCols)][nPosSgUm] := C7_SEGUM
		EndIf
		IF nPosItRe >  0
			If EMPTY(cItemRem)
				cItemRem:=aCols[Len(aCols)-1][nPosItRe]
			Endif
			cItemRem := Soma1(cItemRem)
			aCols[Len(aCols)][nPosItRe]:= cItemRem
		EndIf
		aCols[Len(aCols)][Len(aHeader)+1]   := .F.
	EndIf
Next
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³A102IEGrava³ Autor ³ Fernando Machima      ³ Data ³ 13.11.00 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava impostos de combustiveis no SB8(Loc. Chile)           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATA102                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A102IEGrava(lin)

Local nPosFEPP   :=Ascan(aHeader,{|x| Alltrim(x[2])=="CM_FEPP"})
Local nPosIE     :=Ascan(aHeader,{|x| Alltrim(x[2])=="CM_IE"})
Local nPosSbLote :=Ascan(aHeader,{|x| Alltrim(x[2])=="CM_NUMLOTE"})
Local cSeekB8	 := " "

If (nPosFEPP*nPosSbLote) > 0
	If aCols[lin][nPosFEPP] <> 0
		If !(Empty(aCols[lin][nPosSbLote]))
			cSeekB8 := xFilial()+SCM->CM_PRODUTO+SCM->CM_LOCAL+SCM->CM_LOTECTL+SCM->CM_NUMLOTE
		Else
			cSeekB8 := xFilial()+SCM->CM_PRODUTO+SCM->CM_LOCAL+SCM->CM_LOTECTL
		EndIf
		SB8->(dbSetOrder(3))
		If SB8->(dbSeek(cSeekB8))
			If nPosFEPP > 0
				RecLock("SB8",.F.)
				Replace SB8->B8_FEPP with SB8->B8_FEPP + aCols[lin][nPosFEPP]
				MsUnlock()
			EndIf
		EndIf
	EndIf
Endif
If (nPosIE*nPosSbLote) > 0
	If aCols[lin][nPosIE] <> 0
		If !(Empty(aCols[lin][nPosSbLote]))
			cSeekB8 := xFilial()+SCM->CM_PRODUTO+SCM->CM_LOCAL+SCM->CM_LOTECTL+SCM->CM_NUMLOTE
		Else
			cSeekB8 := xFilial()+SCM->CM_PRODUTO+SCM->CM_LOCAL+SCM->CM_LOTECTL
		EndIf
		SB8->(dbSetOrder(3))
		If SB8->(dbSeek(cSeekB8))
			If nPosIE > 0
				RecLock("SB8",.F.)
				Replace SB8->B8_IE with SB8->B8_IE + aCols[lin][nPosIE]
				MsUnlock()
			EndIf
		EndIf
	EndIf
ENDIF
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ ProcH     ³ Autor ³ Thiago                ³ Data ³ 19.03.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retora a posicao do campo dentro do aHeader                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Rotina automatica                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProcH(cCampo)
Return aScan(aAutoCab,{|x|Trim(x[1])== cCampo })


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºProgram   ³MATA102   ºAuthor ³Armando P. Waiteman º Date ³  04/26/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao para chavear a consulta padrao do campo de codigo do º±±
±±º          ³fornecedor de acordo com o tipo da nota                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUse       ³ AP5                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function a102SetaF3(oForn)

If cTipo$"DB"
	cF3:="SA1"
Else
	cF3:="FOR"
EndIf

oForn:cF3:=cF3
oForn:Refresh()
SysRefresh()

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VerUnid2  ºAutor  ³Sergio S. Fuzinaka  ºFecha ³  08/01/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se o Produto possui a segunda Unidade de Medida    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºParametros³cParam1 => Codigo do Produto a ser pesquisado               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MATA102                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VerUnid2(cProduto)

Local aArea := GetArea()
Local lRet  := .f.

dbSelectArea("SB1")
dbSetOrder(1)
If dbSeek(xFilial()+cProduto)
	If !Empty(B1_SEGUM)
	   lRet := .t.
	Endif
Endif
RestArea(aArea)

Return(lRet)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³A102Grava  ºAutor  ³Jose Aurelio        ºFecha ³  03/06/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava registros do remito (SCM)                              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MATA102                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A102Grava(aRetQIE,nRecQEK,lEnviaCQ)	
Local cCpoCusto := " "
Local lPedido   := .F.
Local ny := 0
Local nZ := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao utilizada para verificar a ultima versao dos fontes      ³
//³ SIGACUS.PRW, SIGACUSA.PRX e SIGACUSB.PRX, aplicados no rpo do   |
//| cliente, assim verificando a necessidade de uma atualizacao     |
//| nestes fontes. NAO REMOVER !!!							        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF !(FindFunction("SIGACUS_V") .and. SIGACUS_V() >= 20050512)
    Final("Atualizar SIGACUS.PRW !!!")
Endif
IF !(FindFunction("SIGACUSA_V") .and. SIGACUSA_V() >= 20060321)
    Final("Atualizar SIGACUSA.PRX !!!")
Endif
IF !(FindFunction("SIGACUSB_V") .and. SIGACUSB_V() >= 20050512)
    Final("Atualizar SIGACUSB.PRX !!!")
Endif

//+--------------------------------------------------------------+
//¦ posiciona no cliente escolhido                               ¦
//+--------------------------------------------------------------+
DbSelectArea("SA2")
DbSeek(xFilial("SA2")+Subs(ca102for,1,6))
	
If Existblock("MTA10201")
	Execblock("MTA10201",.F.,.F.)
Endif
	
//+--------------------------------------------------------------+
//¦ Atualiza o Corpo do Remito                                   ¦
//+--------------------------------------------------------------+
DbSelectArea("SCM")
nMaxArray := Len(aCols)
	
If lGeraLanc
	//+--------------------------------------------------------------+
	//¦ Nao Gerar os lancamento Contabeis On-Line                    ¦
	//+--------------------------------------------------------------+
	lLancPad50 := VerPadrao("750")
	lLancPad60 := VerPadrao("760")
EndIf
	
If (lLancPad50 .or. lLancPad60) .and. !__TTSInUse
		
	//+--------------------------------------------------------------+
	//¦ Posiciona numero do Lote para Lancamentos do Compras         ¦
	//+--------------------------------------------------------------+
	DbSelectArea("SX5")
	DbSeek(xFilial()+"09COM")
	cLoteCom:=IIF(Found(),Trim(X5_DESCRI),"COM ")
	nHdlPrv:=HeadProva(cLoteCom,"MATA102",Subs(cUsuario,7,6),@cArquivo)
	If nHdlPrv <= 0
		Help(" ",1,"A100NOPROV")
	EndIf
EndIf
	
aRecnos := {}
cCntItem:= "01"
cRemito := cRemSuc + cRemNum   // J.L.Otermin 27/04/99
	
For nZ := 1 To Len(aCols)

	//+--------------------------------------------------------------+
	//¦ Verificar se item do aCols esta apagado...                   ¦
	//+--------------------------------------------------------------+
	If ! aCols[nZ][Len(aCols[nZ])]
			
		//+--------------------------------------------------------------+
		//¦ Atualiza dados do Remito.                                    ¦
		//+--------------------------------------------------------------+
		DbSelectArea("SCM")
		RecLock("SCM",.T.)
		Replace CM_FILIAL  	With xFilial("SCM")
		Replace CM_REMITO  	With If(cPaisLoc<>"COL",cRemito,cRemNum)
		Replace CM_FORNECE 	With cA102For
		Replace CM_EMISSAO 	With dDEmissao
		Replace CM_LOJA    	With cLoja
		Replace CM_TIPOREM 	With cTipoRem
		Replace CM_TIPO    	With cTipo
		
		If SCM->(FieldPos("CM_SERIE")) > 0
			Replace CM_SERIE 	With cSerie
		Endif
		If SCM->(FieldPos("CM_ORT")) > 0
			Replace CM_ORT     With cRtoInt
		EndIf
		
		If cPaisLoc <> "CHI"   					// Localizacao Chile  -  Denis (12/01/2000)
			Replace CM_TRANS   With cTransp
			Replace CM_DESP    With cDESP
			Replace CM_LOJADP  With cDESPLJ
			Replace CM_NUMDES  With cDespacho
		Else
			Replace CM_CODTRAN With cTransp     // J.L.Otermin 11/02/99
			Replace CM_CODDESP With cDESP      	// Paulo Augusto 16/08/99
			Replace CM_LOJADES With cDESPLJ   	// Paulo Augusto 16/08/99
			Replace CM_NUMDESP With cDespacho  	// Paulo Augusto 13/08/99
		EndIf
		
		If SCM->(FieldPos("CM_MOEDA")) > 0 .and. SCM->(Fieldpos("CM_TXMOEDA")) > 0
			Replace CM_MOEDA 		With nMoedaCor
			Replace CM_TXMOEDA   	With nTaxa
		EndIf
	
		//+--------------------------------------------------------------+
		//¦ Atualiza dados do corpo do Remito.                           ¦
		//+--------------------------------------------------------------+
		For ny := 1 to Len(aHeader)
			If aHeader[ny][10] #"V" .and. Alltrim(aHeader[nY][2]) <> "CM_TIPO"
				cCampo := AllTrim(aHeader[ny][2])
				FieldPut(FieldPos(cCampo),aCols[nZ][ny])
			EndIf
		Next ny
		Replace CM_QTDACLA With CM_QUANT
		
		SB1->( dbSetOrder(1) )
		SB1->( dbSeek(xFilial("SB1")+SCM->CM_PRODUTO) )
			
		//+---------------------------------------------------------------------+
		//¦ Agrego variable nCosSTD Costo STD del Producto para mover a aCusto. ¦
		//+-Luis Sabella--------------------------------------------------------+
		nCosSTD := RetFldProd(SB1->B1_COD,"B1_CUSTD")
			
		//+----------------------------------------------------------+
		//¦ Grava sempre o numero do item sequencial                 ¦
		//+----------------------------------------------------------+
		Replace CM_ITEM    With cCntItem
		Replace CM_NUMSEQ  With ProxNum()

		If Rastro(SCM->CM_PRODUTO) .and. Empty(CM_DTVALID)
			Replace CM_DTVALID With SCM->CM_EMISSAO + SB1->B1_PRVALID
		EndIf
			
		AADD(aRecnos,Recno())
			
		//+-------------------------------------------------------------------+
		//¦ Baixar Quantidades do Pedido de Compras/Contrato de Parcerias...  ¦
		//+-------------------------------------------------------------------+
		_cFilEnt := xFilial("SC7")

		SC7->( dbSetOrder(1) )
		SC7->( dbSeek(xFilEnt(_cFilEnt)+SCM->CM_PEDIDO+SCM->CM_ITEMPED) )
		If SC7->( Found() )
		   lPedido := .T.
		   RecLock("SC7",.F.)
		   Replace SC7->C7_QUJE With ( SC7->C7_QUJE + SCM->CM_QUANT )
		   If (SC7->C7_QUANT-SC7->C7_QUJE)<=0
		      Replace SC7->C7_ENCER with "E"
		   Else
		      Replace SC7->C7_ENCER with " "
		   Endif
		   MSUnLock()
        EndIf
			
	  	dbSelectArea("SCM")
		If cCpoCusto == "M"
			SB2->(DBSetOrder(1))
			If SB2->(DBSeek(xFilial("SB2")+SCM->CM_PRODUTO+SCM->CM_LOCAL)) .and. (SB2->B2_CM1>0)
				Replace CM_TOTAL With ( SCM->CM_QUANT * SB2->B2_CM1)
			Else
				Replace CM_TOTAL with ( SCM->CM_QUANT * SCM->CM_VUNIT)
            Endif
		Else
            If lPedido
			    Replace CM_TOTAL   With ( SCM->CM_QUANT * SC7->C7_PRECO )
            	cCond := SC7->C7_COND               
            Else
				If SCM->CM_VUNIT > 0    //ARMANDO 22/05/01
        	      	Replace CM_TOTAL   With ( SCM->CM_QUANT * SCM->CM_VUNIT)
				  	cCond := SPACE(3) // "   "
				Else
                	Replace CM_TOTAL   With ( SCM->CM_QUANT * RetFldProd(SB1->B1_COD,"B1_UPRC"))
				    cCond := SPACE(3) // "   "
                Endif
            Endif
		EndIf
		nTotal := CM_TOTAL
		nTotal := xmoeda(nTotal,nMoedaCor,1,,msdecimais(nMoedaCor)+1,ntaxa)
		If SF4->F4_PODER3 != "N"
			If Empty(CM_IDENTB6)
				Replace CM_IDENTB6 With CM_NUMSEQ
			EndIf
		EndIf
			
		//+--------------------------------------------------------------+
		//¦ VerIficar qual método utilizaremos para valorizar el costo   ¦
		//¦ do Remito por FIFO, PPP ou STANDARD.                         ¦
		//+--------------------------------------------------------------+
		lCusFIFO := GetMV("MV_CUSFIFO")
		If lCusFIFO
			//+-----------------------------------------------------------+
			//¦ Valorizar o Remito pelo ultimo Preco de Compras           ¦
			//¦ base B1_UPRC.                                             ¦
			//+-----------------------------------------------------------+
			If SCM->CM_TOTAL == 0
				If cCpoCusto=="M"
					Replace CM_TOTAL With ( SB2->B2_CMFF1 * CM_QUANT )
				Else
					Replace CM_TOTAL With ( RetFldProd(SB1->B1_COD,"B1_UPRC") * CM_QUANT )
				EndIf
			EndIf
		Else
			//+-----------------------------------------------------------+
			//¦ Caso o Remito nao seja vinculado a um Pedido de Compras   ¦
			//¦ e tambem nao haja Preco da Ultima Compras tomará como     ¦
			//¦ base B1_CUSTD.                                            ¦
			//+-----------------------------------------------------------+
			If SCM->CM_TOTAL == 0
				Replace CM_TOTAL With ( RetFldProd(SB1->B1_COD,"B1_CUSTD") * CM_QUANT )
			EndIf
		EndIf
		//+-----------------------------------------------------------+
		//¦ Acumular total para efeito de asientos contables.         ¦
		//+-----------------------------------------------------------+
		nTotal += SCM->CM_TOTAL
		
		//+----------------------------------------------------------+
		//¦ Grava o Custo da Movimentacao nos Remitos - SCM.         ¦
		//+----------------------------------------------------------+
		If SF4->F4_PODER3=="D"  // Se for devolucao de poder3 deve pegar o custo do SB6
           
       		dbSelectArea("SB6")
			dbSetOrder(3)
			dbSeek(xFilial("SB6")+SCM->CM_IDENTB6+SCM->CM_PRODUTO+"R")
				
			aCMFF    := Array(5)
			aCMFF[1] := SB6->B6_CUSTO1 / SB6->B6_QUANT
			aCMFF[2] := SB6->B6_CUSTO2 / SB6->B6_QUANT
			aCMFF[3] := SB6->B6_CUSTO3 / SB6->B6_QUANT
			aCMFF[4] := SB6->B6_CUSTO4 / SB6->B6_QUANT
			aCMFF[5] := SB6->B6_CUSTO5 / SB6->B6_QUANT
		Else
			aCMFF    := Array(5)
			nCostPecas := ( SCM->CM_TOTAL/SCM->CM_QUANT )
			aCMFF[1] := xmoeda(nCostPecas,nMoedaCor,1,,msdecimais(nMoedaCor)+1,ntaxa)
			aCMFF[2] := xmoeda(nCostPecas,nMoedaCor,2,,msdecimais(nMoedaCor)+1,ntaxa)
			aCMFF[3] := xmoeda(nCostPecas,nMoedaCor,3,,msdecimais(nMoedaCor)+1,ntaxa)
			aCMFF[4] := xmoeda(nCostPecas,nMoedaCor,4,,msdecimais(nMoedaCor)+1,ntaxa)
			aCMFF[5] := xmoeda(nCostPecas,nMoedaCor,5,,msdecimais(nMoedaCor)+1,ntaxa)
		Endif
  
		GravaCusCM(aCMFF,IIf(cPaisLoc=="CHI",,SCM->CM_TIPO),aCMFF)
			
		If ExistBlock("MREM002")
			ExecBlock("MREM002",.F.,.F.)
		EndIf
			
		//+----------------------------------------------------------+
		//¦ VerIfica se havera movimentaçäo de Estoques...           ¦
		//+----------------------------------------------------------+
		SF4->( dbSetOrder(1) )
		SF4->( dbSeek(xFilial("SF4")+SCM->CM_TES) )
		
		If SF4->F4_ESTOQUE == "S"
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Abre o Arquivo Temporario utilizado pelo QIEA181          ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			lFileTmp := A103QieTmp(1, 'IMPTMP', @cFileTmp, aCols, aHeader)
			//Checa se deve mandar para o CQ
			lEnviaCQ :=	A103ChkQuali(SCM->CM_PRODUTO, SCM->CM_REMITO, SCM->CM_SERIE, SCM->CM_FORNECE, SCM->CM_LOJA, SCM->CM_ITEM, cTipo, @nRecQEK, Nil, @aRetQIE)				//Altera os campos ref. a LOCAL se o prod. for p/ CQ

			//Altera os campos ref. a LOCAL se o prod. for p/ CQ
			If lEnviaCQ
				A103PreQuali(SCM->CM_PRODUTO, SCM->CM_REMITO, SCM->CM_SERIE, SCM->CM_FORNECE, SCM->CM_LOJA, SCM->CM_ITEM, SCM->CM_TES, lEnviaCQ,cLocal)
	 		EndIf
				
			//+---------------------------------------------------------+
			//¦ Gera requisicao caso seja informado o numero da OP      ¦
			//+---------------------------------------------------------+
			If !Empty(SCM->CM_OP) .and. !lEnviaCQ
				dbSelectArea("SCM")
				a100GerRE5()
			EndIF
				
			//+---------------------------------------------------------+
			//¦ Gerar Devolucao automatica para acertar os saldos em    ¦
			//¦ estoque e tratar o custo.                               ¦
			//+---------------------------------------------------------+
			B2AtuComCM()
			lCusFIFO := GetMV("MV_CUSFIFO",.F.)
			If lCusFIFO
				xGrvCusFIFO()
			EndIf
				
			//+---------------------------------------------------------+
			//¦ Atualizar e Controlar Saldo em/de Poder de Terceiros... ¦
			//+---------------------------------------------------------+
			If SF4->F4_PODER3 != "N"
				Poder3A()
			EndIf
				
			If SB2->(dbSeek(xFilial('SB2')+SCM->CM_PRODUTO+SC7->C7_LOCAL,.F.))
				Reclock("SB2",.F.)
				Replace B2_SALPEDI With SB2->B2_SALPEDI - SCM->CM_QUANT
				Replace B2_SALPED2 With SB2->B2_SALPED2 - SCM->CM_QTSEGUM	// Sergio Fuzinaka - 08.01.02
				MsUnlock()
			EndIf
			If cPaisLoc == "CHI"
				A102IeGrava(nZ)
			EndIf
								
			// Atualiza os dados para o CQ
			If lEnviaCQ
				dbSelectArea("SCM")
				A103AtuQuali(SCM->CM_PRODUTO, SCM->CM_REMITO, SCM->CM_SERIE, SCM->CM_FORNECE, SCM->CM_LOJA, SCM->CM_ITEM, cTipo, nRecQEK, lEnviaCQ, 1, aRecSF1Ori, aRetQIE)
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Fecha o Arquivo Temporario utilizado pelo QIEA181         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If lFileTmp
				A103QieTmp(2, 'IMPTMP', cFileTmp )
			EndIf
			//+--------------------------------------------------------------+
			//¦ Permitir ao Usuario efetuar alteracoes ao Costo calculado... ¦
			//+--------------------------------------------------------------+
			If ExistBlock("MT102SB2")
				ExecBlock("MT102SB2",.F.,.F.)
			EndIf	
					
			DbSelectArea("SCM")
		EndIf

		//+--------------------------------------------------+
		//¦ Gera lancamento Contab. a nivel de Itens         ¦
		//+--------------------------------------------------+
		If lLancPad50
			nTotalLanc := nTotalLanc + DetProva(nHdlPrv,"750","MATA102",cLoteCom,@nLinha)
		EndIf
			
		cCntItem := SomaIt(cCntItem)
	EndIf
	dbSelectArea("SCM")
	MsUnlock()
Next nZ

//+--------------------------------------------------+
//¦ PE após gravacao dos Itens de SCM                ¦
//+--------------------------------------------------+
If ExistBlock("MTA10202")
	ExecBlock("MTA10202",.f.,.f.)
EndIf

If nHdlPrv > 0 .and. lLancPad60 .and. !__TTSInUse
		
	//+--------------------------------------------------+
	//¦ Gera Lancamento Contab. para Totais da N.Fiscal  ¦
	//+--------------------------------------------------+
	If lLancPad60
		nTotalLanc := nTotalLanc + DetProva(nHdlPrv,"760","MATA102",cLoteCom,@nLinha)
	EndIf
EndIf
		
// Integracao com a CELERINA
If (existblock("GQREENT2"))
	ExecBlock("GQREENT2",.f.,.f.)
EndIf
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³a102GrvDev ºAutor  ³Jose Aurelio        ºFecha ³  07/06/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava registros do remito de devolucao                       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³MATA102                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function a102GrvDev(aRecRemOri,dDemissao,nCosSTD,cSerie)

Local cCampo		:= " "
Local cCntItem		:= " "
Local nLongLinha    := 0                                                         	
Local aCusto		:= {}
Local nRecno		:= 0
Local nOrder		:= 0
Local cChave		:= " "
Local cItemOri		:= " "
Local nQtdDev		:= 0
Local ny := 0
Local nZ := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Funcao utilizada para verificar a ultima versao dos fontes      ³
//³ SIGACUS.PRW, SIGACUSA.PRX e SIGACUSB.PRX, aplicados no rpo do   |
//| cliente, assim verificando a necessidade de uma atualizacao     |
//| nestes fontes. NAO REMOVER !!!							        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF !(FindFunction("SIGACUS_V") .and. SIGACUS_V() >= 20050512)
    Final("Atualizar SIGACUS.PRW !!!")
Endif
IF !(FindFunction("SIGACUSA_V") .and. SIGACUSA_V() >= 20060321)
    Final("Atualizar SIGACUSA.PRX !!!")
Endif
IF !(FindFunction("SIGACUSB_V") .and. SIGACUSB_V() >= 20050512)
    Final("Atualizar SIGACUSB.PRX !!!")
Endif

cRemito := cRemSuc+cRemNum
	
dbSelectArea("SCM")
dbSetOrder(1)
If dbSeek(xFilial("SCM")+cRemito)
	Return
Endif
	
//+--------------------------------------------------------------+
//¦ posiciona no cliente escolhido                               ¦
//+--------------------------------------------------------------+
dbSelectArea("SA2")
dbSeek(xFilial("SA2")+ca102for+cLoja)
	
If lGeraLanc
	//+--------------------------------------------------------------+
	//¦ Nao Gerar os lancamento Contabeis On-Line                    ¦
	//+--------------------------------------------------------------+
	lLancPad50 := VerPadrao("750")
	lLancPad60 := VerPadrao("760")
	lLancPad65 := VerPadrao("765")
EndIf

If ExistBlock("MTA10203")
	ExecBlock("MTA10203",.f.,.f.)
Endif
	
If (lLancPad50 .or. lLancPad60 .or. lLancPad65) .and. !__TTSInUse
		
	//+--------------------------------------------------------------+
	//¦ Posiciona numero do Lote para Lancamentos do Compras         ¦
	//+--------------------------------------------------------------+
	dbSelectArea("SX5")
	dbSeek(xFilial()+"09COM")
	cLoteCom:=IIF(Found(),Trim(X5_DESCRI),"COM ")
	nHdlPrv:=HeadProva(cLoteCom,"REMC030",Subs(cUsuario,7,6),@cArquivo)
	If nHdlPrv <= 0
		Help(" ",1,"A100NOPROV")
	EndIf
EndIf
	
aRecnos := {}
cCntItem := "01"
nLongLinha := Len(aCols[1])
	
For nZ := 1 to Len(aCols)
	
	IF !(aCols[nZ][nLongLinha])  // Si no esta Deleted()
			
		//+--------------------------------------------------------------+
		//¦ Atualiza dados do Remito.                                    ¦
		//+--------------------------------------------------------------+
		dbSelectArea("SCM")
		RecLock("SCM",.T.)
		Replace CM_FILIAL   With xFilial("SCM"),;
		CM_REMITO   With cRemito,;
		CM_FORNECE  With ca102for,;
		CM_EMISSAO  With dDEmissao,;
		CM_LOJA     With cLoja,;
		CM_TIPO     With "D",;
		CM_TIPOREM  With cTipoRem
		if SCM->(FieldPos("CM_SERIE"))> 0
			replace CM_SERIE with cSerie
		endif
		
		//+--------------------------------------------------------------+
		//¦ Atualiza dados do corpo do Remito.                           ¦
		//+--------------------------------------------------------------+
		For ny := 1 to Len(aHeader)
			If aHeader[ny][10] #"V"
				cCampo := AllTrim(aHeader[ny][2])
				FieldPut(FieldPos(cCampo),aCols[nZ][ny])
			EndIf
		Next ny
			
		SB1->( dbSetOrder(1) )
		SB1->( dbSeek(xFilial("SB1")+SCM->CM_PRODUTO) )
			
		// Agrego variable nCosSTD Costo STD del Producto para mover a aCusto  Luis
		nCosSTD := RetFldProd(SB1->B1_COD,"B1_CUSTD")
			
		//+----------------------------------------------------------+
		//¦ Grava sempre o numero do item sequencial                 ¦
		//+----------------------------------------------------------+
		Replace CM_ITEM    With cCntItem
		Replace CM_TOTAL   With ( CM_QUANT * RetFldProd(SB1->B1_COD,"B1_UPRC") )
		Replace CM_NUMSEQ  With ProxNum()
		If Rastro(SCM->CM_PRODUTO)
			Replace CM_DTVALID With SCM->CM_EMISSAO + SB1->B1_PRVALID
		EndIf
			
		AADD(aRecnos,Recno())
		If SF4->F4_PODER3 != "N"
			If Empty(CM_IDENTB6)
				Replace CM_IDENTB6 With CM_NUMSEQ
			EndIf
		EndIf
			
		aCusto   := {}
		AADD(aRecnos,Recno())
		
		nRecno   := Recno()
		nOrder   := IndexOrd()
		If cCtRemOr == 'R'  // por nro.remito
			cChave   := CM_REMORI+CM_FORNECE+CM_LOJA
			cItemOri := CM_ITEMORI
			nQtdDev  := CM_QUANT
			SCM->(DbSetOrder(5))
			DbSeek(xFilial("SCM")+cChave)
			While !EOF().And. CM_REMITO+CM_FORNECE+CM_LOJA == cChave
				If cItemOri <> CM_ITEM .Or. CM_TIPOREM == '5'
					DbSkip()
					Loop
				EndIf
				RecLock("SCM",.F.)
				Replace CM_QTDDEV  With (CM_QTDDEV + nQtdDev)
				Replace CM_QTDACLA With (CM_QTDACLA- nQtdDev)
				MsUnLock()
				If !Empty(CM_PEDIDO+CM_ITEMPED)
					SC7->(DbSetOrder(1))
					If SC7->(DbSeek(xFilial()+ SCM->CM_PEDIDO+SCM->CM_ITEMPED))
						Reclock("SC7",.F.)
						Replace C7_QUJE   With (C7_QUJE - nQtdDev)
						Replace C7_ENCER  With " "
						MsUnlock()
						
						Criasb2(SCM->CM_PRODUTO,SCM->CM_LOCAL)
						RecLock("SB2",.F.)
						Replace B2_SALPEDI   With (B2_SALPEDI + nQtdDev)
						MsUnLock()
						
					EndIf
				EndIf
				DbSelectArea("SCM")
				aCusto   := {CM_CUSTO1/CM_QUANT,CM_CUSTO2/CM_QUANT,CM_CUSTO3/CM_QUANT,CM_CUSTO4/CM_QUANT,CM_CUSTO5/CM_QUANT}
				AAdd(aRecRemOri,{Recno(),nQtdDev})
				Exit
			Enddo
		ElseIf cCtRemOr == 'O'   // por nro. ORT
			cChave   := " "+CM_ORTORI
			cItemOri := CM_ITEMORI
			nQtdDev  := CM_QUANT
			DbSetOrder(3)
			DbSeek(xFilial("SCM")+cChave)
			While !EOF().And. " "+CM_ORT == cChave
				If cItemOri <> CM_ITEM .Or. CM_TIPOREM == '5'
					DbSkip()
					Loop
				EndIf
				RecLock("SCM",.F.)
				Replace CM_QTDDEV  With (CM_QTDDEV + nQtdDev)
				Replace CM_QTDACLA With (CM_QTDACLA- nQtdDev)
				MsUnLock()
				If !Empty(CM_PEDIDO+CM_ITEMPED)
					SC7->(DbSetOrder(1))
					If SC7->(DbSeek(xFilial()+ SCM->CM_PEDIDO+SCM->CM_ITEMPED))
						Reclock("SC7",.F.)
						Replace C7_QUJE   With (C7_QUJE - nQtdDev)
						Replace C7_ENCER  With " "
						MsUnlock()
						
						Criasb2(SCM->CM_PRODUTO,SCM->CM_LOCAL)
						RecLock("SB2",.F.)
						Replace B2_SALPEDI   With (B2_SALPEDI + nQtdDev)
						MsUnLock()
							
					EndIf
				EndIf
				DbSelectArea("SCM")
				aCusto := {CM_CUSTO1/CM_QUANT,CM_CUSTO2/CM_QUANT,CM_CUSTO3/CM_QUANT,CM_CUSTO4/CM_QUANT,CM_CUSTO5/CM_QUANT}
				AAdd(aRecRemOri,{Recno(),nQtdDev})
				Exit
			Enddo
		EndIf
		DbSetOrder(nOrder)
		DbGoTo(nRecno)
		
		If Len(aCusto)==0
			aCusto   := PegaCMAtu(CM_PRODUTO,CM_LOCAL)
		EndIf
		RecLock("SCM",.F.)
		Replace  CM_CUSTO1 With  aCusto[1]* CM_QUANT,;
		CM_CUSTO2 With  aCusto[2]* CM_QUANT,;
		CM_CUSTO3 With  aCusto[3]* CM_QUANT,;
		CM_CUSTO4 With  aCusto[4]* CM_QUANT,;
		CM_CUSTO5 With  aCusto[5]* CM_QUANT
			
		//+----------------------------------------------------------+
		//¦ VerIfica se havera movimentaçäo de Estoques...           ¦
		//+----------------------------------------------------------+
		dbSelectArea("SF4")
		dbSetOrder(1)
		dbSeek(xFilial("SF4")+SCM->CM_TES)
		If SF4->F4_ESTOQUE == "S"
				
			B2AtuComCM()
			//+--------------------------------------------------+
			//¦ Gera lancamento Contab. a nivel de Itens         ¦
			//+--------------------------------------------------+
			If lLancPad50 .and. !__TTSInUse
				nTotalLanc := nTotalLanc + DetProva(nHdlPrv,"750","REMV030",cLoteCom,@nLinha)
			EndIf
			If lLancPad65
				nTotalLanc := nTotalLanc + DetProva(nHdlPrv,"765","REMV030",cLoteCom,@nLinha)
			EndIf
				
		EndIf
			
		cCntItem:= SomaIt(cCntItem)
			
	EndIf
	dbSelectArea("SCM")
	MSUnlock()
Next nZ
	
AtuaSx5()
	
If ExistBlock("RMTSCM04")
	ExecBlock("RMTSCM04")
EndIf
	
if ExistBlock("MTA10204")
	ExecBlock("MTA10204",.f.,.f.)
endif

If nHdlPrv > 0 .and. lLancPad60 .and. !__TTSInUse
		
		//+--------------------------------------------------+
		//¦ Gera Lancamento Contab. para Totais da N.Fiscal  ¦
		//+--------------------------------------------------+
		If lLancPad60
			nTotalLanc := nTotalLanc + DetProva(nHdlPrv,"760","REMC030",cLoteCom,@nLinha)
		EndIf

Endif
Return
