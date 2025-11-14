#INCLUDE "sm4m080.ch"
#INCLUDE "SDIC.ch"
#INCLUDE "PROTHEUS.CH"                  

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM4M080  ³ Autor ³ Julio Cesar           ³ Data ³ 19-03-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa para geracao de Remitos/Facturas automaticas.       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function SM4M080()

Local aPerg   := {}
Local lRet    := .T.
Local cRemito := FieldDic("D2_REMITO",SD_FTITLE,"SD2")

AAdd(aPerg,{"M4M080","01","De Pedido          ?","¨De Pedido         ?","From Order         ?","mv_ch1","C",6,0,0,"G","","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AAdd(aPerg,{"M4M080","02","Ate Pedido         ?","¨Hasta Pedido      ?","To Order           ?","mv_ch2","C",6,0,0,"G","","","","","","ZZZZZZ","","","","","","","","","","","","","","","","","","","","",""})
AAdd(aPerg,{"M4M080","03","Cliente            ?","¨Cliente           ?","Customer           ?","mv_ch3","C",6,0,1,"G","VldPessoa(mv_par03,'1')","","","","","","","","","","","","","","","","","","","","","","","","","","SA1"})
AAdd(aPerg,{"M4M080","04","De Emissao         ?","¨De Emision        ?","From Issue         ?","mv_ch4","D",8,0,0,"G","","","","","","01/01/02","","","","","","","","","","","","","","","","","","","","",""})
AAdd(aPerg,{"M4M080","05","Ate Emissao        ?","¨A Emision         ?","To Issue           ?","mv_ch5","D",8,0,0,"G","","","","","","31/12/05","","","","","","","","","","","","","","","","","","","","",""})
AAdd(aPerg,{"M4M080","06","Gera               ?","¨Genera            ?","Generates          ?","mv_ch6","N",1,0,1,"C","","",cRemito,cRemito,cRemito,"","","Nota Fiscal","Factura","Invoice","","",cRemito+"/Nota Fiscal",cRemito+"/Factura",cRemito+"/Invoice","","","","","","","","","","","",""})
AAdd(aPerg,{"M4M080","07","Qual Moeda         ?","¨Cual moneda       ?","Which currency     ?","mv_ch7","N",1,0,1,"C","","","Moeda 1","Moneda 1","Currency 1","","","Moeda 2","Moneda 2","Currency 2","","","Moeda 3","Moneda 3","Currency 3","","","Moeda 4","Moneda 4","Currency 4","","","Moeda 5","Moneda 5","Currency 5","",""})
AAdd(aPerg,{"M4M080","08","Taxa               ?","¨Tasa              ?","Tax                ?","mv_ch8","N",11,4,0,"G","","","","","","1","","","","","","","","","","","","","","","","","","","","",""})

//Cria o grupo de perguntas no SX1
CreateSX1(aPerg)
                                  
//Chama o grupo de perguntas para que o usuario parametrize a rotina
While lRet 
	If !Pergunte("M4M080",.T.)
		lRet := .F.
	Else                  
		SA1->(dbSetOrder(1))
		SA1->(dbSeek(xFilial("SA1")+MV_PAR03))
		If Empty(MV_PAR03) .or. SA1->(Eof()) .or. SA1->A1_IDENT <> "1"
			HELP(2,"INVACLI",STR0030,STR0031) //"Nao foi informado um codigo de cliente valido"#"Informe um codigo de cliente valido"
		Else
			If !A080SelPed()
			   lRet   := .F.
			EndIf
		EndIf
	EndIf
End

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A080SelPed³ Autor ³ Julio Cesar           ³ Data ³ 19-03-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Cria o Form e os Folders com os pedidos para a selecao.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A080SelPed()

Local aObj[20]
Local cRemito   := FieldDic("D2_REMITO",SD_FTITLE,"SD2")
Local cTitulos  := ""
Local cTabela   := ""
Local aSize		:= {}
Local aObjects	:= {}
Local aInfo		:= {}
Local oWnd		:= GetMainWnd()
Local aFolders  
Local nFoldFin  := 0
Local lOk       := .F.
Local cNum      := ""
Local cSerie    := ""
Local cNumRem   := ""
Local cSerRem   := ""
Local cTipo     := ""
Local cEspecie  := ""
Local nItem     := 0
Local lRet      
Local _lInclui   
Local nX		:= 0
Local nI		:= 0

Private oOk	    := LoadBitMap(GetResources(), "LBOK")
Private oNo	    := LoadBitMap(GetResources(), "LBNO")
Private oNever  := LoadBitMap(GetResources(), "DISABLE")
Private aRegSC5 := {}
Private oListPed //Objeto ListBox dos Pedidos
Private oListRem //Objeto ListBox dos Remitos                     
Private oListFac //Objeto ListBox das Facturas
Private oListFin //Objeto ListBox do Financeiro
Private cCondicao := CriaVar("SC5","C5_COND")
Private cNatureza := CriaVar("SED","ED_CODCAT")
Private nTotDupl  := 0 //Valor Total das Duplicatas
Private nBaseDup  := 0 //Valor Total das Duplicatas - Exibicao no Folder
Private nTotValRem:= 0 //Valor Total do Remito
Private nTotValMer:= 0 //Valor Total das Mercadorias
Private nTotValImp:= 0 //Valor Total dos Impostos
Private nTotQtde  := 0 //Total dos Itens
Private nQtdeDupl := 0 //Quantidade de Duplicatas
Private nTotNF    := 0 //Total da NF 
Private cMoedaCor := "1" //Moeda Corrente para geracao da duplicata
Private nTaxaCor  := 1   //Taxa Corrente para geracao de duplicata
Private bDoRefresh:= {|| Nil } // Efetua o Refresh da Tela de Dados Financeiros
Private aDupl     := {} //Array que contem as duplicatas geradas
Private aPosGet
             
//Determino qual sera a moeda e taxa correntes
cMoedaCor := AllTrim(Str(MV_PAR07))
nTaxaCor  := If(cMoedaCor<>"1" .and. MV_PAR08<>1,MV_PAR08,1)
                             
//Titulos dos Folders
If MV_PAR06 == 1
	aFolders := {STR0001,STR0002+cRemito} //"Pedidos de Venda"###"Itens do "
ElseIf MV_PAR06 == 2
	aFolders := {STR0001,STR0003,STR0004} //"Itens da Nota Fiscal"###"Contas a Receber"
Else
	aFolders := {STR0001,STR0002+cRemito,STR0003,STR0004}
EndIF


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Faz o calculo automatico de dimensoes de objetos     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aSize := MsAdvSize(,.F.)
aObjects := {}
AAdd( aObjects, { 110,050, .T., .F.} )
AAdd( aObjects, { 090,093, .T., .T.} )
AAdd( aObjects, { 000,075, .T., .F.} )

aInfo	:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
aPosObj	:= MsObjSize( aInfo, aObjects )

aPosGet := MsObjGetPos(aSize[3]-aSize[1],310,;
		{{5,70,160,205,295},;
		{6,34,200,215},;
		{6,34,80,113,160,175},;
		{6,34,245,268,260},;
		{11,50,150,190},;
		{273,130,190,293,205}})

DEFINE MSDIALOG oDlg TITLE STR0005+cRemito+"/"+STR0006 From aSize[7],0 to aSize[6],aSize[5] of oWnd PIXEL //"Documento de Saida" //"Geracao de "###"/NF"
	
oDlg:lMaximized := .F.	
		
oFolder := TFolder():New(aPosObj[1,1],aPosObj[1,2],aFolders,{},oDlg,,,, .T., .F.,aPosObj[3,4]-aPosObj[3,2],(aPosObj[3,4]-aPosObj[3,3])+15,)
For nX := 1 to Len(oFolder:aDialogs)
	DEFINE SBUTTON FROM 5000,5000 TYPE 5 ACTION Allwaystrue() ENABLE OF oFolder:aDialogs[nX]
Next nX			

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folder dos Pedidos                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oFolder:aDialogs[1]:oFont := oDlg:oFont	
aObj[01] := A080Ped(oFolder:aDialogs[1],( aPosObj[3,4]-aPosObj[3,2] )-10,aObj)

//Executa Funcao para exibicao de Totais
A080DispTot(1,"P",@aObj)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Folders do Remito e Nota Fiscal                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If MV_PAR06 == 1
	oFolder:aDialogs[2]:oFont := oDlg:oFont	
	aObj[2]  := A080Rem(oFolder:aDialogs[2],( aPosObj[3,4]-aPosObj[3,2] )-10)
	oFolder:bChange := {|| If(oFolder:nOption==2,A080AtuRem(),Nil)}
	nFoldFin := 0

	//Executa Funcao para exibicao de Totais
	A080DispTot(2,"R",@aObj)
ElseIf MV_PAR06 == 2
	oFolder:aDialogs[2]:oFont := oDlg:oFont	
	aObj[02] := A080Fact(oFolder:aDialogs[2],( aPosObj[3,4]-aPosObj[3,2] )-10)
	oFolder:bChange := {|| If(oFolder:nOption==2,A080AtuFac(),Nil)}
	nFoldFin := 03

	//Executa Funcao para exibicao de Totais
	A080DispTot(2,"N",@aObj)
Else
	oFolder:aDialogs[2]:oFont := oDlg:oFont	
	aObj[2]  := A080Rem(oFolder:aDialogs[2],( aPosObj[3,4]-aPosObj[3,2] )-10)
	
	oFolder:aDialogs[3]:oFont := oDlg:oFont	
	aObj[03] := A080Fact(oFolder:aDialogs[3],( aPosObj[3,4]-aPosObj[3,2] )-10)
	oFolder:bChange := {||	If(oFolder:nOption==2,A080AtuRem(),;
	                        If(oFolder:nOption==3,A080AtuFac(),Nil))}

	nFoldFin := 04
	
	//Executa Funcao para exibicao de Totais
	A080DispTot(2,"R",@aObj)
	
	//Executa Funcao para exibicao de Totais
	A080DispTot(3,"N",@aObj)
EndIF

If nFoldFin > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Folder do Financeiro                                         ³
 	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	oFolder:aDialogs[nFoldFin]:oFont := oDlg:oFont	
	aObj[nFoldFin] := A080Financ(@cCondicao,oFolder:aDialogs[nFoldFin],.F.,( aPosObj[3,4]-aPosObj[3,2] ) - 101,aObj)

	//Executa Funcao para exibicao de Totais
	A080DispTot(nFoldFin,"F",@aObj)
EndIf

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{|| If(M4M080TudOk(nFoldFin,@cSerie,@cNum),(lOk:=.T.,	oDlg:End()),lOk:=.F.)},{|| lOk:=.F.,oDlg:End()},,)

If lOk   
	//Verifica se existe taxa cadastrada para a moeda selecionada. Caso nao
	//exista a rotina eh abortada. 
	If !Empty(GetMV("MV_MOEDA"+cMoedaCor))
		If (cMoedaCor <> "1") .and. ((nTaxaCor == 1) .or. (nTaxaCor == 0))
			If RecMoeda(dDataBase(),cMoedaCor) == 0
				HELP(2,"TAXAMOED",STR0024,STR0025) //"Nao existe taxa cadastrada para a moeda informada"#"Va a rotina de moedas e cadastre a taxa para a moeda selecionada."
				Return
			EndIf
		EndIf
	Else
		HELP(2,"EXISTMOED",STR0026,STR0027) //"Nao existe a moeda informada"#"Cadastre a moeda e sua respectiva taxa."
		Return
	EndIf
	
	//Verifica se algum pedido foi selecionado. Caso nao tenha nenhum pedido
	//selecionado a rotina eh abortada.                                
	For nI := 1 To Len(aRegSC5)
		If aRegSC5[nI][2] == 1
			Exit
		Else
			If nI == Len(aRegSC5)
				Return
			EndIf
		EndIF
	Next
	
	//Verifica se os pedidos trabalham com a mesma tabela de precos
	For nI := 1 to Len(aRegSC5)
	   SC5->(DbGoto(aRegSC5[nI][3]))
	   If !Empty(cTabela) .And. cTabela != SC5->C5_TABELA
	      If MsgYesNo(STR0032+CHR(13)+; //"Atencao! Os pedidos selecionados possuem mais de um tipo de tabela de precos!"
	                  STR0033)	                   //"Deseja gerar mesmo assim?"
	         Exit
	      Else            
	         Return
	      EndIf   
	   Else
	      cTabela := SC5->C5_TABELA
	   EndIf
	Next nI
	
	If MV_PAR06 == 1 .or. MV_PAR06 == 3
		//Gera Remito
		cTipo    := "4" 
		cEspecie := "REM"                

		If SmallNumRem(@cSerRem,@cNumRem)
			_lInclui  := .T.
				
			Begin Transaction				
			For nI := 1 To Len(aRegSC5)
				If aRegSC5[nI][2] == 1
					M080GerSF2(aRegSC5[nI][3],cNumRem,cSerRem,_lInclui,cTipo,cEspecie,@nItem,nI)
					If _lInclui
						_lInclui := .F.
					EndIf				
				EndIf
			Next nI
			End Transaction		
		EndIf
	EndIf

	If MV_PAR06 == 2 .or. MV_PAR06 == 3    
		//As variaveis sao valorizadas para a geracao da NF...
		_lInclui  := .T.
		cTipo    := "1" 
		cEspecie := "NF"
		nItem    := 0
		
		If SmallNxtNF(cSerie,cNum)
			cNum := SubStr(cNum,1,FieldDic("F2_DOC",SD_FSIZE,"SF2")) 
			Begin Transaction
			For nI := 1 To Len(aRegSC5)
				If aRegSC5[nI][2] == 1
					M080GerSF2(aRegSC5[nI][3],cNum,cSerie,_lInclui,cTipo,cEspecie,@nItem,nI,cNumRem,cSerRem)
					If _lInclui
						_lInclui := .F.
					EndIf				
				EndIf
			Next nI
			If !_lInclui
				M080GerSE1(cNum,cSerie)
			EndIf
			End Transaction
		EndIf
	EndIf
Else 
	//Controle de lock no arquivo SC5. Caso o usuario abandone a rotina eh 
	//necessario verificar se existe algum arquivo com "Lock". Caso exista 
	//o mesmo eh liberado para os demais usuarios.
	dbSelectArea("SC5")
	dbSetOrder(1)
	For nI := 1 To Len(aRegSC5)
		If aRegSC5[nI][4]
			dbGoTo(aRegSC5[nI][3])
			MsRUnLock(RecNo())
			aRegSC5[nI][4] := .F.
		EndIF
	Next
EndIf

Return (lOk)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A080Ped   ³ Autor ³ Julio Cesar           ³ Data ³19.03.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de tratamento do folder de Pedidos                    ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto da Janela principal                            ³±±
±±³          ³ExpN2: Indica a posicao X de referencia p/ criacao da Janela ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³oListPed                                                     ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo exibir/controlar o folder de   ³±±
±±³          ³Pedidos.                                                     ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A080Ped(oDlg,nPosX)

Local aTemp     := {} //{{-1,"","",CTOD("  /  /  "),0,0,"",""}}
Local aTam      := {20}
Local aCpos     := {"","SC5->C5_NUM","SE6->E6_DESCRI","SC5->C5_EMISSAO","SC5->C5_VALMERC",;
 				 	"SC5->C5_VALBRUT","SC5->C5_BASEDUP","SC5->C5_PESSOA","SA1->A1_NOME",;
 				 	"SC5->C5_MOEDA","SC5->C5_TXMOEDA","SC5->C5_TABELA"}
Local aCabec    := {" "} //{" ","Pedido","Cond. Pgto","Emissao","Val. Merc.","Val. Bruto","Base Dupl.","Cliente","Nome do Cliente"}
Local cCampo    := ""
Local cAlias    := ""
Local cTitulo   := ""
Local nTam      := 0
Local nI        := 0
                      
//Monta o Array com o Titulo dos campos e o tamanho da celula no ListBox
For nI := 2 To Len(aCpos)
	cCampo := AllTrim(SubStr(aCpos[nI],6,10))
	cAlias := AllTrim(SubStr(aCpos[nI],1,03))
	cTitulo:= Trim(FieldDic(cCampo,SD_FTITLE,cAlias))
	nTam   := FieldDic(cCampo,SD_FSIZE,cAlias)

	AAdd(aCabec,cTitulo)
	AAdd(aTam,Iif(nTam > Len(Trim(cTitulo)),nTam*4.1,Len(Trim(cTitulo))*4.1))
Next nI

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o array com os Pedidos                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SC5")
dbSetOrder(4)
//So podera ser gerado remito/NF quando informado um cliente valido
If !Empty(MV_PAR03)
	dbSeek(xFilial("SC5")+Dtos(MV_PAR04)+MV_PAR01,.T.) //Emissao+Num. Pedido
	If !Eof()           
		While !Eof() .and. (Dtos(SC5->C5_EMISSAO) <= Dtos(MV_PAR05)) .And. SC5->C5_FILIAL == xFilial("SC5")
			//So considera pedidos pendentes
			If (SC5->C5_STATUS <> "1")
				dbSkip()
				Loop
			EndIf
			
			//Caso nao seja o cliente informado vai para o proximo registro.
		    If (SC5->C5_NUM < MV_PAR01) .or. (SC5->C5_NUM > MV_PAR02)
		    	dbSkip()
		    	Loop
		    EndIf
		    
			//Caso nao seja o cliente informado vai para o proximo registro.
			If SC5->C5_PESSOA <> MV_PAR03
				dbSkip()
				Loop
			EndIf
			
			SA1->(dbSetOrder(1))
			SA1->(dbSeek(xFilial("SA1")+SC5->C5_PESSOA))
			SE6->(dbSetOrder(1))  
			SE6->(dbSeek(xFilial("SE6")+SC5->C5_COND))
			cLin := "{-1"
			For nI := 2 To Len(aCpos)   
		   		cLin := cLin+","+aCpos[nI]
			Next nI   
			cLin := cLin+"}"
			AAdd(aTemp,&(cLin))
			AAdd(aRegSC5,{SC5->C5_NUM,-1,SC5->(RecNo()),.F.})
			dbSkip()
		End  
	EndIf
EndIf		

//Caso nao tenha sido encontrado nenhum registro valido e inserido um 
//registro nulo.
If Empty(aTemp)
	AAdd(aTemp,{0,"","",CTOD("  /  /  "),0,0,0,"","","",0,""})
	HELP(2,"SEMPED",STR0028,STR0029) //"Nao foi encontrado nenhum pedido, com base nos parametros informados"##"Verifique os parametros informados"
EndIf

oListPed := TWBrowse():New(004,005,nPosX,150,,aCabec,aTam,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,, )  //"Numero"###"Serie"###"Parc."###"Vencto"###"Valor"
oListPed:SetArray(aTemp)                  
oListPed:lColDrag   := .T.
oListPed:nFreeze    := 1  
oListPed:bLine      := {|| A080Lin(oListPed,aTemp,aCpos,"P")}
oListPed:bLDblClick := {|| A080DbClick(oListPed,aTemp)}

Return oListPed
                      
/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A080Lin ³ Autor ³  Julio Cesar            ³ Data ³05.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualiza a linha do ListBox.                               ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A080Lin(oList,aTemp,aCpos,cTipo,aObj)
                                            
Local nLinIni := 0
Local nI      := 0
Local nValor  := 0
Local nTxMoeda:= 0
Local cCampo  := ""
Local cAlias  := ""
Local cPict   := ""
Local aRet    := {}
                                                          
If cTipo == "P"
	AADD(aRet,If(aTemp[oList:nAt][1]>0,oOk,If(aTemp[oList:nAt][1]<0,oNo,oNever)))
	nLinIni := 2
Else
	nLinIni := 1
EndIf

For nI := nLinIni To Len(aCpos)
	cCampo := AllTrim(SubStr(aCpos[nI],6,10))
	cAlias := AllTrim(SubStr(aCpos[nI],1,03))
	cPict  := FieldDic(cCampo,SD_FPICTURE,cAlias)
	
	If FieldDic(cCampo,SD_FTYPE,cAlias) == "N"
		If cTipo$"P/N/R"
			nPosMoeda  := aScan(aCpos,"SC5->C5_MOEDA")
			nPosTxMoeda:= aScan(aCpos,"SC5->C5_TXMOEDA")
					
			nValor := xMoeda(aTemp[oList:nAt][nI],Val(aTemp[oList:nAt][nPosMoeda]),;
			                 Val(cMoedaCor),dDataBase(),,aTemp[oList:nAt][nPosTxMoeda],nTaxaCor)
		Else 
			nValor := aTemp[oList:nAt][nI]
		EndIf  
		AAdd(aRet,TransForm(nValor,cPict))
	Else
		AAdd(aRet,aTemp[oList:nAt][nI])
	EndIf
Next nI

If cTipo == "F"
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calcula o total da duplicata                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nBaseDup := 0
	nQtdeDupl:= 0 
	aEval(aTemp,{|x| If(x[3]>0,(nBaseDup+=x[3],nQtdeDupl++),(nBaseDup:=0,nQtdeDupl:=0)) })
	aObj[14]:Refresh()
	aObj[15]:Refresh()
EndIf

Return aRet

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A080DbClick³ Autor ³  Julio Cesar            ³ Data ³05.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualiza o status da linha e as variaveis totalizadoras.      ³±±
±±³          ³                                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A080DbClick(oListPed,aTemp)                                   

//Taxa da moeda do pedido de venda
Local n        := oListPed:nAt
Local nNumReg  := 0
Local aArea    := GetArea()
Local aAreaSC5 := SC5->(GetArea())

If aTemp[n][1] <> 0       
    nNumReg   := aRegSC5[n][3]                         
	dbSelectArea("SC5")
	dbSetOrder(1)
	//Controle de Lock no arquivo SC5. Caso o registro esteja locado eh
	//exibida uma mensagem e o pedido nao podera ser selecionado, caso contrario
	//o registro eh locado.
	If aTemp[n][1] == -1  
		dbGoTo(nNumReg)
		If MsRLock(RecNo())
			aRegSC5[n][4] := .T.
		Else
			Alert(OemToAnsi(STR0023)) //"O registro esta em uso por outra estacao."
			Return
		Endif
	Else
		dbGoTo(nNumReg)
		MsRUnLock(RecNo())
		aRegSC5[n][4] := .F.
	EndIf	
	
	//Modifica o status da linha (Marca/Desmarca)
	// -1 => Nao marcado
	// 1  => Marcado
	aTemp[n][1] := (aTemp[n][1] * -1)
	
	//Atualiza o array aRegSC5, com os pedidos que irao gerar Remito/Factura
	// -1 => Nao Gera 
	// 1  => Gera
	aRegSC5[n][2] := (aRegSC5[n][2] * -1)
	
	//Calcula o valor da duplicata que sera gerada.
	If aTemp[n][1] == 1          
		nTotDupl  += aTemp[n][7]
		nTotValRem+= aTemp[n][5]
		nTotValMer+= aTemp[n][5]
	  	nTotNF    += aTemp[n][6]
	Else
		nTotDupl  -= aTemp[n][7]
	    nTotValRem-= aTemp[n][5]
	   	nTotValMer-= aTemp[n][5]
	   	nTotNF    -= aTemp[n][6]
	EndIf
	
	//Acerta o Valor para exibicao no Folder Financeiro
	nBaseDup := nTotDupl

	//Retorna para Area padrao     
	RestArea(aAreaSC5)
	RestArea(aArea)
	
	//Caso exista o Folder financeiro as duplicatas sera atualizadas, conforme os
	//pedidos escolhidos.
	Eval(bDoRefresh)
EndIf

Return Nil

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A080Rem   ³ Autor ³ Julio Cesar           ³ Data ³19.03.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de tratamento do folder de Remitos                    ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto da Janela principal                            ³±±
±±³          ³ExpN2: Indica a posicao X de referencia p/ criacao da Janela ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³oListRem                                                     ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo exibir/controlar o folder de   ³±±
±±³          ³Remitos.                                                     ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A080Rem(oDlg,nPosX)

Local aTemp     := {}
Local aTam      := {}
Local aCpos     := {"SC6->C6_ITEM","SC6->C6_CODPROD","SB1->B1_DESCRI","SC6->C6_CODUM","SC6->C6_QUANT",;
 				 	"SC6->C6_PRCUNI","SC6->C6_TOTAL","SC5->C5_MOEDA","SC5->C5_TXMOEDA"}
Local aCabec    := {}
Local cCampo    := ""
Local cAlias    := ""
Local cTitulo   := ""
Local nTam      := 0
Local nI:=0,nX:=0
                                  
//Monta o Array com o Titulo dos campos e o tamanho da celula no ListBox
For nI := 1 To Len(aCpos)
	cCampo := AllTrim(SubStr(aCpos[nI],6,10))
	cAlias := AllTrim(SubStr(aCpos[nI],1,03))
	cTitulo:= Trim(FieldDic(cCampo,SD_FTITLE,cAlias))
	nTam   := FieldDic(cCampo,SD_FSIZE,cAlias)
	
	AAdd(aCabec,cTitulo)
	AAdd(aTam,Iif(nTam > Len(Trim(cTitulo)),nTam*4.1,Len(Trim(cTitulo))*4.1))
Next nI

If Empty(aTemp)
	AAdd(aTemp,{0,"","","",0,0,0,"",0})
EndIf

oListRem := TWBrowse():New(004,005,nPosX,150,,aCabec,aTam,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,, )
oListRem:SetArray(aTemp)                  
oListRem:lColDrag := .T.
oListRem:nFreeze  := 1  
oListRem:bLine    := {|| A080Lin(oListRem,aTemp,aCpos,"R")}

Return oListRem

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A080AtuRem ³ Autor ³  Julio Cesar            ³ Data ³05.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualiza o ListBox dos Remitos.                               ³±±
±±³          ³                                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A080AtuRem()

Local aTemp     := {}
Local nItemRem  := 0
Local aCpos     := {"SC6->C6_ITEM","SC6->C6_CODPROD","SB1->B1_DESCRI","SC6->C6_CODUM","SC6->C6_QUANT",;
 				 	"SC6->C6_PRCUNI","SC6->C6_TOTAL","SC5->C5_MOEDA","SC5->C5_TXMOEDA"}
Local nI:=0,nX:=0
             
//Zera o total de Itens do Remito
nTotQtde := 0
  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o array com os Itens do Remito                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SC5")
dbSetOrder(4)
dbSelectArea("SC6")
dbSetOrder(1)
//Eh verificado se existe algum pedido valido
If !Empty(aRegSC5)
	For nX := 1 To Len(aRegSC5)
		SC5->(dbGoTo(aRegSC5[nX][03]))
		If aRegSC5[nX][02] == 1
			dbSeek(xFilial("SC6")+aRegSC5[nX][01])
			While !Eof() .and. (SC6->C6_NUM == aRegSC5[nX][01]) .And. SC6->C6_FILIAL == xFilial("SC6")
				SB1->(dbSetOrder(1))
				SB1->(dbSeek(xFilial("SB1")+SC6->C6_CODPROD))
				//nItemRem := Soma1(nItemRem,2)
				nItemRem++
				cLin := "{'"+StrZero(nItemRem,2)+"'"
				For nI := 2 To Len(aCpos)   
					//Totaliza a quantidade de itens do remito
					If (aCpos[nI] == "SC6->C6_QUANT")
						nTotQtde += &(aCpos[nI])
					EndIf					
		   			cLin := cLin+","+aCpos[nI]
				Next nI   
				cLin := cLin+"}"
				AAdd(aTemp,&(cLin))
				dbSkip()
			End  
		EndIf
	Next nX
EndIf		
//Caso nao tenha sido encontrado nenhum registro valido e inserido um 
//registro nulo.
If Empty(aTemp)
	AAdd(aTemp,{0,"","","",0,0,0,"",0})
EndIf

oListRem:SetArray(aTemp)                  
oListRem:bLine := {|| A080Lin(oListRem,aTemp,aCpos,"R")}
oListRem:Refresh()

Return  

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A080Fact  ³ Autor ³ Julio Cesar           ³ Data ³19.03.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de tratamento do folder de NF                         ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpO1: Objeto da Janela principal                            ³±±
±±³          ³ExpN2: Indica a posicao X de referencia p/ criacao da Janela ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³oListFac                                                     ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo exibir/controlar o folder de   ³±±
±±³          ³Notas Fiscais.                                               ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A080Fact(oDlg,nPosX)

Local aTemp     := {}
Local aTam      := {}
Local aCabec    := {}
Local cCampo    := ""
Local cAlias    := ""
Local cTitulo   := ""
Local nTam      := 0
Local nI:=0,nX:=0
Local aCpos     

//Cria array com os campos que serao exibidos no ListBox
aCpos := {"SC6->C6_ITEM","SC6->C6_CODPROD","SB1->B1_DESCRI","SC6->C6_CODUM",;
          "SC6->C6_QUANT","SC6->C6_PRCUNI","SC6->C6_TOTAL",;
	      "SC6->C6_BASIMP1","SC6->C6_VALIMP1","SC6->C6_BASIMP2","SC6->C6_VALIMP2",; 
	      "SC6->C6_BASIMP2","SC6->C6_VALIMP2","SC6->C6_BASIMP4","SC6->C6_VALIMP4",;
		  "SC6->C6_BASIMP5","SC6->C6_VALIMP5","SC6->C6_BASIMP6","SC6->C6_VALIMP6",;	          
		  "SC5->C5_MOEDA","SC5->C5_TXMOEDA"}

If cPaisLoc == "ARG"
   Aadd(aCpos,"SC6->C6_BASIMP7")
   Aadd(aCpos,"SC6->C6_VALIMP7")   
   Aadd(aCpos,"SC6->C6_BASIMP8")
   Aadd(aCpos,"SC6->C6_VALIMP8")   
   Aadd(aCpos,"SC6->C6_BASIMP9")
   Aadd(aCpos,"SC6->C6_VALIMP9")      
EndIf
//Cria o Array aTemp com base nos campos informados
aTemp := Array(1,Len(aCpos))			  
                                  
//Monta o Array com o Titulo dos campos e o tamanho da celula no ListBox
For nI := 1 To Len(aCpos)
   cCampo := AllTrim(SubStr(aCpos[nI],6,10))
   cAlias := AllTrim(SubStr(aCpos[nI],1,03))
   cTitulo:= Trim(FieldDic(cCampo,SD_FTITLE,cAlias))
   nTam   := FieldDic(cCampo,SD_FSIZE,cAlias)
	
   AAdd(aCabec,cTitulo)
   AAdd(aTam,Iif(nTam > Len(Trim(cTitulo)),nTam*4.1,Len(Trim(cTitulo))*4.1))
   aTemp[Len(aTemp)][nI] := CriaVar(cAlias,cCampo)
Next nI

oListFac := TWBrowse():New(004,005,nPosX,150,,aCabec,aTam,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,, )
oListFac:SetArray(aTemp)                  
oListFac:lColDrag := .T.
oListFac:nFreeze  := 1  
oListFac:bLine    := {|| A080Lin(oListFac,aTemp,aCpos,"N")}

Return oListFac

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A080AtuFact³ Autor ³  Julio Cesar            ³ Data ³05.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³ Atualiza o ListBox das Notas Fiscais.                         ³±±
±±³          ³                                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A080AtuFact()

Local cCampo    := ""
Local cAlias    := ""
Local aTemp     := {}
Local nItemFac  := 0
Local nI:=0,nX:=0
Local aCpos

//Zera o total dos Itens da NF e os Impostos
nTotQtde   := 0
nTotValImp := 0

//Cria array com os campos que serao exibidos no ListBox
aCpos := {"SC6->C6_ITEM","SC6->C6_CODPROD","SB1->B1_DESCRI","SC6->C6_CODUM",;
          "SC6->C6_QUANT","SC6->C6_PRCUNI","SC6->C6_TOTAL",;
	      "SC6->C6_BASIMP1","SC6->C6_VALIMP1","SC6->C6_BASIMP2","SC6->C6_VALIMP2",; 
	      "SC6->C6_BASIMP2","SC6->C6_VALIMP2","SC6->C6_BASIMP4","SC6->C6_VALIMP4",;
		  "SC6->C6_BASIMP5","SC6->C6_VALIMP5","SC6->C6_BASIMP6","SC6->C6_VALIMP6",;	          
		  "SC5->C5_MOEDA","SC5->C5_TXMOEDA"}

If cPaisLoc == "ARG"
   Aadd(aCpos,"SC6->C6_BASIMP7")
   Aadd(aCpos,"SC6->C6_VALIMP7")   
   Aadd(aCpos,"SC6->C6_BASIMP8")
   Aadd(aCpos,"SC6->C6_VALIMP8")   
   Aadd(aCpos,"SC6->C6_BASIMP9")
   Aadd(aCpos,"SC6->C6_VALIMP9")      
EndIf
  
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o array com os Itens do Remito                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SC5")
dbSetOrder(4)
dbSelectArea("SC6")
dbSetOrder(1)
//Eh verificado se existe algum pedido valido
If !Empty(aRegSC5)
	For nX := 1 To Len(aRegSC5)
		SC5->(dbGoTo(aRegSC5[nX][03]))
		If aRegSC5[nX][02] == 1
			dbSeek(xFilial("SC6")+aRegSC5[nX][01])
			While !Eof() .and. (SC6->C6_NUM == aRegSC5[nX][01]) .And. SC6->C6_FILIAL == xFilial("SC6")
				SB1->(dbSetOrder(1))
				SB1->(dbSeek(xFilial("SB1")+SC6->C6_CODPROD))
//				nItemFac := Soma1(nItemFac,2)
				nItemFac++
				cLin := "{'"+StrZero(nItemFac,2)+"'"
				For nI := 2 To Len(aCpos)
					//Totaliza a quantidade de itens do remito/NF
					If (aCpos[nI] == "SC6->C6_QUANT")
						nTotQtde += &(aCpos[nI])
					EndIf
					//Totaliza os Impostos
					If (SubStr(aCpos[nI],1,14)== "SC6->C6_VALIMP")
						nTotValImp += &(aCpos[nI])
					EndIf
		   			cLin := cLin+","+aCpos[nI]
				Next nI   
				cLin := cLin+",SC5->C5_MOEDA,SC5->C5_TXMOEDA}"
				AAdd(aTemp,&(cLin))
				dbSkip()
			End                              
		EndIf
	Next nX
EndIf		

//Caso nao tenha sido encontrado nenhum registro valido e inserido um 
//registro nulo.
If Empty(aTemp)
	//Cria o Array aTemp com base nos campos informados
	aTemp := Array(1,Len(aCpos))			  
	For nI := 1 To Len(aCpos)
		cCampo := AllTrim(SubStr(aCpos[nI],6,10))
		cAlias := AllTrim(SubStr(aCpos[nI],1,03))
	
		aTemp[Len(aTemp)][nI] := CriaVar(cAlias,cCampo)
	Next nI	
EndIf

oListFac:SetArray(aTemp)                  
oListFac:bLine := {|| A080Lin(oListFac,aTemp,aCpos,"N")}
oListFac:Refresh()

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A080Financ³ Autor ³ Julio Cesar           ³ Data ³19.03.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina de tratamento do folder de Contas a Receber.          ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Condicao de Pagamento                                 ³±±
±±³          ³ExpO2: Objeto da Janela principal                            ³±±
±±³          ³ExpL3: Variavel de controle para visualizacao                ³±±
±±³          ³ExpN4: Indica a posicao X de referencia p/ criacao da Janela ³±± 
±±³          ³ExpA5: Array contendo os objetos de tela                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³oListFin                                                     ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo exibir/controlar o folder de   ³±±
±±³          ³Contas a Receber.                                            ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A080Financ(cCondicao,oDlg,lVisual,nPosX,aObj)

Local aTemp
Local aTam      := {}		
Local nTam      := 0
Local cMoeda    := ""
Local cDescri 	:= ""
Local nx        := 0
Local dDatCont	:= dDataBase()
Local lDoVisual	:= !lVisual
Local oNatu
Local oDescri
Local oCond  
Local aCpos := {"SE1->E1_PARCELA","SE1->E1_VENCTO","SE1->E1_VALOR","SE1->E1_MOEDA"} 
Local cCampo    := ""
Local cAlias    := ""
Local aCabec    := {}
Local nI		:= 0

//Cria o Array aTemp com base nos campos informados
aTemp := Array(1,Len(aCpos))			  
                                  
//Monta o Array com o Titulo dos campos e o tamanho da celula no ListBox
For nI := 1 To Len(aCpos)
	cCampo := AllTrim(SubStr(aCpos[nI],6,10))
	cAlias := AllTrim(SubStr(aCpos[nI],1,03))
	cTitulo:= Trim(FieldDic(cCampo,SD_FTITLE,cAlias))
	nTam   := FieldDic(cCampo,SD_FSIZE,cAlias)
	
	AAdd(aCabec,cTitulo)
	AAdd(aTam,Iif(nTam > Len(Trim(cTitulo)),nTam*4.1,Len(Trim(cTitulo))*4.1))
	aTemp[Len(aTemp)][nI] := CriaVar(cAlias,cCampo,.T.)
Next nI

bDoRefresh	:= {||  A080Dupl(cCondicao,@aTemp,oListFin,@oNatu,@oDescri,@oCond,aCpos,aObj)}

If MaFisFound("NF")
	cNatureza := ""
	lDoVisual := IIF(nTotDupl>0,.T.,.F.)
	dbSelectArea("SE6")
	dbSetOrder(1)
	If dbSeek(xFilial("SE6")+cCondicao)
		cDescri := SE6->E6_DESCRI
	Else
		cDescri := CriaVar("SE6","E6_DESCRI")
	EndIf
EndIf

@ 05,04  SAY STR0009 Of oDlg PIXEL SIZE 39 ,9 //"Condicao"
@ 04,31  MSGET oCond VAR cCondicao  PICTURE "@!" F3 "SE6";
	When A080Cond(@cCondicao,oDescri,@cDescri) .And. lDoVisual;
	Valid Vazio().Or.(A080Cond(cCondicao,@oDescri,@cDescri) .And. Eval(bDoRefresh));
	OF oDlg PIXEL SIZE 22 ,9
@ 19,04  SAY STR0010 Of oDlg PIXEL SIZE 19 ,9    //"Descr."
@ 18,31  MSGET oDescri VAR cDescri  PICTURE "@!" When .F. OF oDlg PIXEL SIZE 54 ,9	

@ 33,04  SAY STR0011 Of oDlg PIXEL SIZE 41 ,9 //"Categoria"
@ 33,31  MSGET oNatu VAR cNatureza  PICTURE "@!" F3 "SED" When lDoVisual VALID Vazio(cNatureza).Or.(ExistCpo('SED',cNatureza)) OF oDlg PIXEL SIZE 54,9

oListFin:= TWBrowse():New( 4,95,nPosX,54,,aCabec,aTam,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,, )  //"Numero"###"Serie"###"Parc."###"Vencto"###"Valor"
oListFin:SetArray(aTemp)
oListFin:bLDblClick := {|| A080EditDupl(oListFin,aTemp)}
oListFin:bLine      := {|| A080Lin(oListFin,aTemp,aCpos,"F",aObj) }
oListFin:lAutoEdit	:= !lVisual

Return oListFin

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A080Cond  ³ Autor ³ Julio Cesar           ³ Data ³19.03.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Pesquisa e atualiza a descricao de pagamento informada.      ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Condicao de Pagamento                                 ³±±
±±³          ³ExpO2: Objeto da descricao de pagamento                      ³±±
±±³          ³ExpC3: Descricao da condicao de pagamento                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³lRet -> Indica se a condicao de pagamento existe.            ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo exibir/controlar o folder finan³±±
±±³          ³ceiro.                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SMALLERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A080Cond(cCondicao,oDescri,cDescri)
Local lRet := Empty(cCondicao).Or.SE6->(dbSeek(xFilial("SE6")+cCondicao))
If lRet
	cDescri	:= SE6->E6_DESCRI
	oDescri:Refresh()
Else
	cDescri	:= ""
	oDescri:Refresh()
EndIf

Return(lRet)

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³A080Dupl  ³ Autor ³ Julio Cesar           ³ Data ³19.03.2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³Rotina para o calculo das duplicatas.                        ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³ExpC1: Condicao de pagamento para tratamento das duplicatas  ³±±
±±³          ³ExpA2: Array com as duplicatas a serem demonstradas          ³±±
±±³          ³ExpO3: Objeto do ListBox da lista de duplicata               ³±±
±±³          ³ExpO4: Objeto do Get da Natureza                             ³±±
±±³          ³ExpO5: Objeto do Get da Descricao                            ³±±
±±³          ³ExpO6: Objeto do Get da Condicao de Pagamento                ³±±
±±³          ³ExpC7: Codigo da Natureza                                    ³±± 
±±³          ³ExpA8: Array com os campos da ListBox                        ³±±
±±³          ³ExpO9: Array contendo os obejtos de tela                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Esta rotina tem como objetivo exibir/controlar o folder finan³±±
±±³          ³ceiro.                                                       ³±±
±±³          ³                                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ SmallErp                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function A080Dupl(cCondicao,aRet,oList,oNatu,oDescri,oCond,aCpos,aObj)

Local aVenc		:= {}
Local a103Cnd2  := {}
Local nX		:= 0
Local cParcela	:= ""
Local nValDup   := nTotDupl

DEFAULT cNatureza := ""

If !Empty(cCondicao) .And. nValDup > 0
	aVenc	:= 	Condicao(nValDup,cCondicao,0,dDataBase(),0)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se condicao de pagamento e' valida          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Len(aVenc)==0
		aVenc:={{Ctod("  /  /  "),0}}
	EndIf	
	cParcela:= IIF(Len(aVenc)>1,"01","  ")
	aRet := {}
	For nX := 1 To Len(aVenc)
		If nX == Len(aVenc)
			aADD(aRet,{cParcela,aVenc[nX][1],nValDup,cMoedaCor})
		Else
			aADD(aRet,{cParcela,aVenc[nX][1],aVenc[nX][2],cMoedaCor})
			nValDup -= aVenc[nX][2]			
		EndIf
		cParcela := IIF(cParcela=="  ","01",SmParcela(cParcela))
	Next nX
Else
	aRet := {{" ",CTOD("  /  /  "),0,cMoedaCor}}
EndIf                     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o array utilizado na geracao das duplicatas    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aDupl := aClone(aRet)

oNatu:Refresh()
oDescri:Refresh()
oCond:Refresh()
oListFin:SetArray(aRet)
oListFin:bLine := {|| A080Lin(oListFin,aRet,aCpos,"F",aObj) }
oListFin:Refresh()

Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A080EditDupl³ Autor ³ Julio Cesar         ³ Data ³19.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Permite a edicao doa valores das duplicatas                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A080EditDupl(oList,aTemp)
Local dVenctoAnt	:= aTemp[oList:nAT][2]
Local dVencto		:= dVenctoAnt
Local nValorAnt		:= aTemp[oList:nAT][3]
Local nValor		:= nValorAnt
Local cMoedaAnt     := aTemp[oList:nAT][4]
Local cMoedaParc	:= cMoedaAnt
Local nPosCols      := oList:ColPos
           
oList:ColPos := 1
MaFisEditCell(@dVencto,oList,'',2,'A080VldDupl(1)')
                 
oList:ColPos := 2
MaFisEditCell(@nValor,oList,FieldDic("E1_VALOR",SD_FPICTURE,"SE1"),3,'A080VldDupl(2)')
                 
oList:ColPos := 3
MaFisEditCell(@cMoedaParc,oList,'',4,'A080VldDupl(3)')
                        
//Retorna para a coluna na qual estava posionado o foco...
oList:ColPos := nPosCols                                 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o array utilizado na geracao das duplicatas    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aDupl	:= aClone(aTemp)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A080VldDupl³ Autor ³ Julio Cesar          ³ Data ³19.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida os dados digitados pelo usuario na Duplicata         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function A080VldDupl(nCpo)

Local lRet	:= .T.

Do Case
Case nCpo == 1
	If M->CELL < dDataBase()
		lRet := .F.
	EndIf
Case nCpo == 2
	If !Positivo()
		lRet := .F.
	EndIf
Case nCpo == 3
    If !Entre("1","5")
		lRet := .F.
	EndIf               
EndCase

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³A080DispTot³ Autor ³ Julio Cesar          ³ Data ³19.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Exibe o total para todos os Folders                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                

Function A080DispTot(nFolder,cTipo,aObj)

Local cRemito := FieldDic("D2_REMITO",SD_FTITLE,"SD2")

If cTipo == "P"
	@ 155,aPosGet[1,1] SAY STR0012 Of oFolder:aDialogs[nFolder] PIXEL SIZE 38 ,9 //"Cliente"
	@ 157,(aPosGet[1,2]-50) MSGET aObj[5] VAR MV_PAR03 PICTURE FieldDic("A1_PESSOA",SD_FPICTURE,"SA1") OF oFolder:aDialogs[nFolder] PIXEL When .F. SIZE 80 ,9
	
	SA1->(dbSetOrder(1))
	SA1->(dbSeek(xFilial("SA1")+MV_PAR03))
	
	@ 155,(aPosGet[1,3]) SAY FieldDic("A1_CGC",SD_FTITLE,"SA1") Of oFolder:aDialogs[nFolder] PIXEL SIZE 38 ,9
	@ 157,(aPosGet[1,4]-20) MSGET aObj[6] VAR SA1->A1_CGC PICTURE FieldDic("A1_CGC",SD_FPICTURE,"SA1") OF oFolder:aDialogs[nFolder] PIXEL When .F. SIZE 80 ,9                                                              
	
	@ 167,aPosGet[1,1] SAY STR0013 Of oFolder:aDialogs[nFolder] PIXEL SIZE 38 ,9 //"Nome"
	@ 170,(aPosGet[1,2]-50) MSGET aObj[7] VAR SA1->A1_NOME  PICTURE FieldDic("A1_PESSOA",SD_FPICTURE,"SA1") OF oFolder:aDialogs[nFolder] PIXEL When .F. SIZE 160 ,9
ElseIf cTipo == "R"	
	@ 155,aPosGet[1,1] SAY STR0014+cRemito Of oFolder:aDialogs[nFolder] PIXEL SIZE 58 ,9 //"Total do "
	@ 157,aPosGet[1,2] MSGET aObj[8] VAR nTotValRem  PICTURE FieldDic("D2_TOTAL",SD_FPICTURE,"SD2") OF oFolder:aDialogs[nFolder] PIXEL When .F. SIZE 80 ,9

	@ 155,aPosGet[1,3] SAY STR0015 Of oFolder:aDialogs[nFolder] PIXEL SIZE 58 ,9 //"Total de Itens"
	@ 157,aPosGet[1,4] MSGET aObj[9] VAR nTotQtde  PICTURE FieldDic("D2_QUANT",SD_FPICTURE,"SD2") OF oFolder:aDialogs[nFolder] PIXEL When .F. SIZE 80 ,9
ElseIf cTipo == "N"
	@ 155,aPosGet[1,1] SAY STR0016 Of oFolder:aDialogs[nFolder] PIXEL SIZE 58 ,9 //"Total das Mercadorias"
	@ 157,aPosGet[1,2] MSGET aObj[10] VAR nTotValMer PICTURE FieldDic("F2_VALBRUT",SD_FPICTURE,"SF2") OF oFolder:aDialogs[nFolder] PIXEL When .F. SIZE 80 ,9

	@ 155,aPosGet[1,3] SAY STR0015 Of oFolder:aDialogs[nFolder] PIXEL SIZE 58 ,9 //"Total de Itens"
	@ 157,aPosGet[1,4] MSGET aObj[11] VAR nTotQtde  PICTURE FieldDic("D2_QUANT",SD_FPICTURE,"SD2") OF oFolder:aDialogs[nFolder] PIXEL When .F. SIZE 80 ,9

	@ 167,aPosGet[1,1] SAY STR0017 Of oFolder:aDialogs[nFolder] PIXEL SIZE 58 ,9 //"Total dos Impostos"
	@ 170,aPosGet[1,2] MSGET aObj[12] VAR nTotValImp PICTURE FieldDic("F2_VALBRUT",SD_FPICTURE,"SF2") OF oFolder:aDialogs[nFolder] PIXEL When .F. SIZE 80 ,9
    
	@ 167,aPosGet[1,3] SAY STR0018 Of oFolder:aDialogs[nFolder] PIXEL SIZE 58 ,9 //"Total da NF"
	@ 170,aPosGet[1,4] MSGET aObj[13] VAR nTotNF PICTURE FieldDic("F2_VALBRUT",SD_FPICTURE,"SF2") OF oFolder:aDialogs[nFolder] PIXEL When .F. SIZE 80 ,9
ElseIf cTipo == "F"
	@ 155,aPosGet[1,1] SAY STR0019 Of oFolder:aDialogs[nFolder] PIXEL SIZE 58 ,9 //"Total das Duplicatas"
	@ 157,aPosGet[1,2] MSGET aObj[14] VAR nBaseDup PICTURE FieldDic("E1_VALOR",SD_FPICTURE,"SE1") OF oFolder:aDialogs[nFolder] PIXEL When .F. SIZE 80 ,9
	
	@ 155,aPosGet[1,3] SAY STR0020 Of oFolder:aDialogs[nFolder] PIXEL SIZE 58 ,9 //"Qtde. de Duplicatas"
	@ 157,aPosGet[1,4] MSGET aObj[15] VAR nQtdeDupl PICTURE FieldDic("D2_QUANT",SD_FPICTURE,"SD2") OF oFolder:aDialogs[nFolder] PIXEL When .F. SIZE 80 ,9

	@ 150,3 TO 153,aPosGet[1,5] LABEL '' OF oFolder:aDialogs[nFolder] PIXEL
EndIf

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³M080GerSF2³ Autor ³Julio Cesar            ³ Data ³19.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava os Arquivos SF2 e SD2 para a remitos e NF.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpN1: Registro do SC5                                      ³±± 
±±³          ³ExpC2: Numero da NF/Remito                                  ³±± 
±±³          ³ExpC3: Serie da NF/Remito                                   ³±± 
±±³          ³ExpL4: Indica se eh inclusao ou alteracao do SF2            ³±± 
±±³          ³ExpC5: Tipo da NF/Remito                                    ³±±
±±³          ³ExpC6: Especie da NF/Remito                                 ³±±
±±³          ³ExpN7: Numero do Item da NF/Remito                          ³±± 
±±³          ³ExpN8: Linha do Array aRegSC5 que esta sendo lida           ³±± 
±±³          ³ExpC9:  Numero do Remito                                    ³±± 
±±³          ³ExpC10: Serie do Remito                                     ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M080GerSF2(nRecSC5,cNum,cSerie,_lInclui,cTipo,cEspecie,nItem,nLin,cNumRem,cSerRem)
Local lRet     := .F.
Local aArea	   := GetArea()
Local nTxMoeda := 0
Local nX, nY
Local nPosCampo
Local nValor,nValorF2

dbSelectArea("SC5")
dbGoto(nRecSC5)   
nTxMoeda := If(SC5->C5_TXMOEDA > 0,SC5->C5_TXMOEDA,0)
SA1->(dbSetOrder(1))
SA1->(dbSeek(xFilial("SC5")+SC5->C5_PESSOA))
If _lInclui
	RecLock("SF2",.T.)
Else
	dbSelectArea("SF2")
	dbSetOrder(3)
	dbSeek(xFilial("SF2")+cTipo+cNum+cSerie)
	RecLock("SF2",.F.)
EndIf  
SF2->F2_FILIAL	:= xFilial("SF2")
SF2->F2_TIPO	:= cTipo
SF2->F2_DOC		:= cNum
SF2->F2_PESSOA	:= SC5->C5_PESSOA
SF2->F2_SERIE	:= cSerie
SF2->F2_EMISSAO	:= dDataBase()
SF2->F2_COND	:= cCondicao
SF2->F2_EST		:= SA1->A1_EST
SF2->F2_FRETE	+= xMoeda(If(cEspecie=="NF",SC5->C5_FRETE,0),Val(SC5->C5_MOEDA),Val(cMoedaCor),dDataBase(),,nTxMoeda,nTaxaCor)
SF2->F2_DESPESA	+= xMoeda(If(cEspecie=="NF",SC5->C5_DESPESA,0),Val(SC5->C5_MOEDA),Val(cMoedaCor),dDataBase(),,nTxMoeda,nTaxaCor)
SF2->F2_VALDESC	+= xMoeda(If(cEspecie=="NF",SC5->C5_VALDESC,0),	Val(SC5->C5_MOEDA),Val(cMoedaCor),dDataBase(),,nTxMoeda,nTaxaCor)
SF2->F2_VALMERC	+= xMoeda(SC5->C5_VALMERC,Val(SC5->C5_MOEDA),Val(cMoedaCor),dDataBase(),nTxMoeda,,nTaxaCor)
SF2->F2_VALBRUT	+= xMoeda(If(cEspecie=="NF",SC5->C5_VALBRUT,SC5->C5_VALMERC),Val(SC5->C5_MOEDA),Val(cMoedaCor),dDataBase(),,nTxMoeda,nTaxaCor)
SF2->F2_BASEDUP	+= xMoeda(If(cEspecie=="NF",SC5->C5_BASEDUP,0),Val(SC5->C5_MOEDA),Val(cMoedaCor),dDataBase(),,nTxMoeda,nTaxaCor)
SF2->F2_ESPECIE	:= cEspecie  
SF2->F2_MOEDA	:= cMoedaCor
SF2->F2_TXMOEDA := RecMoeda(dDataBase(),cMoedaCor)
SF2->F2_TABELA	:= SC5->C5_TABELA
SF2->F2_DTDIGIT := dDataBase()
	
If cEspecie == "NF"
   	For nX := 1 to 9
   	   If SC5->(FieldPos("C5_BASIMP"+Str(nX,1))) > 0
    	  nValor     := xMoeda(SC5->(FieldGet(FieldPos("C5_BASIMP"+Str(nX,1)))),Val(SC5->C5_MOEDA),Val(cMoedaCor),dDataBase(),,nTxMoeda,nTaxaCor)
      	  nValorF2   := SF2->(FieldGet(FieldPos("F2_BASIMP"+Str(nX,1))))
      	  nPosCampo  := SF2->(FieldPos("F2_BASIMP"+Str(nX,1)))
	      If nPosCampo > 0 .And. nValor > 0
			  SF2->(FieldPut(nPosCampo,nValor+nValorF2))
	      EndIf   
	   EndIf

   	   If SC5->(FieldPos("C5_VALIMP"+Str(nX,1))) > 0	      
	      nValor     := xMoeda(SC5->(FieldGet(FieldPos("C5_VALIMP"+Str(nX,1)))),Val(SC5->C5_MOEDA),Val(cMoedaCor),dDataBase(),,nTxMoeda,nTaxaCor)
   	      nValorF2   := SF2->(FieldGet(FieldPos("F2_VALIMP"+Str(nX,1))))
	      nPosCampo  := SF2->(FieldPos("F2_VALIMP"+Str(nX,1)))
	      If nPosCampo > 0 .And. nValor > 0
	    	 SF2->(FieldPut(nPosCampo,nValor+nValorF2))
	      EndIf   	   
	   EndIf   
	Next nX
EndIf
MsUnlock()
dbSelectArea("SC6")
dbSetOrder(1)
dbSeek(xFilial("SC6")+SC5->C5_NUM)
nY  := 1
While !Eof() .And. (SC5->C5_NUM == SC6->C6_NUM) .And. SC5->C5_FILIAL == xFilial("SC6")
//	nItem := Soma1(nItem,2)
	nItem++
	RecLock("SD2",.T.)
	SD2->D2_FILIAL	:= xFilial("SD2")
	SD2->D2_TIPO	:= cTipo
	SD2->D2_DOC		:= cNum
	SD2->D2_SERIE	:= cSerie
	SD2->D2_PESSOA	:= SC5->C5_PESSOA
	SD2->D2_ITEM	:= StrZero(nItem,2)
	SD2->D2_CODPROD	:= SC6->C6_CODPROD
	SD2->D2_CODUM	:= SC6->C6_CODUM
	SD2->D2_QUANT	:= SC6->C6_QUANT
	SD2->D2_PRCUNI	:= xMoeda(SC6->C6_PRCUNI,Val(SC5->C5_MOEDA),Val(cMoedaCor),dDataBase(),,nTxMoeda,nTaxaCor)
	SD2->D2_TOTAL	:= xMoeda(SC6->C6_TOTAL,Val(SC5->C5_MOEDA),Val(cMoedaCor),dDataBase(),,nTxMoeda,nTaxaCor)
	SD2->D2_TES		:= SC6->C6_TES
	SD2->D2_CFOP	:= SC6->C6_CFOP
	SD2->D2_VALDESC	:= xMoeda(SC6->C6_VALDESC,Val(SC5->C5_MOEDA),Val(cMoedaCor),dDataBase(),,nTxMoeda,nTaxaCor)
	SD2->D2_LOCAL	:= SC6->C6_LOCAL
	SD2->D2_NUMPED	:= If(MV_PAR06<>3,SC6->C6_NUM,If(cEspecie=="REM",SC6->C6_NUM,Space(Len(SC6->C6_NUM))))
	SD2->D2_ITEMPV	:= If(MV_PAR06<>3,SC6->C6_ITEM,If(cEspecie=="REM",SC6->C6_ITEM,Space(Len(SC6->C6_ITEM))))
	SD2->D2_FRETE	:= xMoeda(If(cEspecie=="NF",SC6->C6_FRETE,0),Val(SC5->C5_MOEDA),Val(cMoedaCor),dDataBase(),,nTxMoeda,nTaxaCor)
	SD2->D2_DESPESA	:= xMoeda(If(cEspecie=="NF",SC6->C6_DESPESA,0),Val(SC5->C5_MOEDA),Val(cMoedaCor),dDataBase(),,nTxMoeda,nTaxaCor)
	SD2->D2_EMISSAO	:= dDataBase() 
	SD2->D2_DTDIGIT	:= dDataBase()
	If cEspecie == "NF"		
		For nX := 1 to 9
		   If SC6->(FieldPos("C6_BASIMP"+Str(nX,1))) > 0
        	  nValor     := xMoeda(SC6->(FieldGet(FieldPos("C6_BASIMP"+Str(nX,1)))),Val(SC5->C5_MOEDA),Val(cMoedaCor),dDataBase(),,nTxMoeda,nTaxaCor)
         	  nPosCampo  := SD2->(FieldPos("D2_BASIMP"+Str(nX,1)))
          	  If nPosCampo > 0 .And. nValor > 0
            	 SD2->(FieldPut(nPosCampo,nValor))
          	  EndIf   
           EndIf	  
		   If SC6->(FieldPos("C6_VALIMP"+Str(nX,1))) > 0           
         	  nValor     := xMoeda(SC6->(FieldGet(FieldPos("C6_VALIMP"+Str(nX,1)))),Val(SC5->C5_MOEDA),Val(cMoedaCor),dDataBase(),,nTxMoeda,nTaxaCor)
          	  nPosCampo  := SD2->(FieldPos("D2_VALIMP"+Str(nX,1)))
          	  If nPosCampo > 0 .And. nValor > 0
          		 SD2->(FieldPut(nPosCampo,nValor))
          	  EndIf   	   
           EndIf	  
		   If SC6->(FieldPos("C6_ALQIMP"+Str(nX,1))) > 0           
	          nValor     := SC6->(FieldGet(FieldPos("C6_ALQIMP"+Str(nX,1))))
	          nPosCampo  := SD2->(FieldPos("D2_ALQIMP"+Str(nX,1)))
	          If nPosCampo > 0 .And. nValor > 0
	        	 SD2->(FieldPut(nPosCampo,nValor))
	          EndIf   	   	       
	       EndIf   
	 	Next nX		
    EndIf
 	If (MV_PAR06 == 3) .and. (cEspecie == "NF")
		SD2->D2_REMITO  := cNumRem         
	    SD2->D2_SERIREM := cSerRem
	    SD2->D2_ITEMREM := StrZero(nItem,2)
	EndIf    
	MsUnlock()
	lRet := M4M080AvalNF("SD2",cEspecie) .Or. lRet
	nY++					
	dbSelectArea("SC6")
	dbSkip()
End
If lRet
	SmIntegEst()//Envia Saldo em Estoque dos produtos para PDV
EndIf

dbSelectArea("SC5")
dbGoto(nRecSC5)   
If cEspecie == "NF"
	SC5->C5_NUMNF	:= SF2->F2_DOC
	SC5->C5_SERNF	:= SF2->F2_SERIE
	SC5->C5_STATUS	:= "3"
Else 
	SC5->C5_STATUS	:= "4"
EndIf

//Controle de Lock no SC5. O Registro ja foi locado quando foi selecionado
//no folder de pedidos.
If (MV_PAR06 == 3) .and. (cEspecie == "NF")
	MsRUnlock(RECNO())
	aRegSC5[nLin][04] := .F.
ElseIf (MV_PAR06 <> 3)
	MsRUnlock(RECNO())
	lLock := .F.
	//aRegSC5[nLin][04]
EndIf

RestArea(aArea)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³M080GerSE1³ Autor ³Julio Cesar            ³ Data ³19.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava o Arquivo SE1.                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpC1: Numero da duplicata                                  ³±± 
±±³          ³ExpC2: Serie da duplicata                                   ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M080GerSE1(cNum,cSerie)

Local nX := 0

dbSelectArea("SF2")
dbSetOrder(1)
dbSeek(xFilial("SF2")+cNum+cSerie)

SA1->(dbSetOrder(1))
SA1->(dbSeek(xFilial("SA1")+SF2->F2_PESSOA))

For nX := 1 To Len(aDupl)
	RecLock("SE1",.T.)
	SE1->E1_FILIAL		:= xFilial("SE1")
	SE1->E1_SERIE		:= cSerie
	SE1->E1_NUM 		:= cNum
	SE1->E1_TIPO		:= "2"
	SE1->E1_CODCAT		:= cNatureza
	SE1->E1_EMISSAO		:= SF2->F2_EMISSAO
	SE1->E1_PESSOA		:= SF2->F2_PESSOA
	SE1->E1_NOME		:= SA1->A1_NOME
	SE1->E1_MOEDA		:= aDupl[nx][4]
	SE1->E1_PARCELA		:= aDupl[nx][1]
	SE1->E1_VENCTO		:= aDupl[nx][2]
	SE1->E1_VENCORI		:= SE1->E1_VENCTO
	SE1->E1_VENCREA		:= DataValida(aDupl[nx][2], POSICIONE("SA1",1,SF2->F2_PESSOA,"A1_VENCIM"))
	SE1->E1_VALOR		:= aDupl[nx][3]
	SE1->E1_SALDO		:= aDupl[nx][3]
	SE1->E1_FILORIG		:= cFilAnt
  	SE1->E1_VLCRUZ		:= xMoeda(SE1->E1_VALOR,Val(SE1->E1_MOEDA),1,SE1->E1_EMISSAO)
  	SE1->E1_DTDIGIT		:= dDataBase()
  	SE1->E1_FLUXO		:= "1" //"Sim"
	MsUnlock()
Next nX

Return Nil

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M4M080AvalNF³ Autor ³ Julio Cesar         ³ Data ³19.03.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Executa a gravacao dos arquivos atualizados pela gravacao   ³±±
±±³          ³da Nota Fiscal de Saida                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M4M080AvalNF(nOpcx,cAlias)                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³cAlias: Alias do Arquivo de Notas Fiscais                   ³±±
±±³          ³cEspecie: Especie do documento                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function M4M080AvalNF(cAlias,cEspecie)
Local lRet     := .F.
Local aArea	   := GetArea()
Local aAreaSD2 := {}
Local nQtde    := 0

SF4->(dbSetOrder(1))
SF4->(dbSeek(xFilial("SF4")+(cAlias)->D2_TES))

//Na geracao de nota fiscal a partir de remito nao atualizar SB2, pois
//ja foi realizado pelo proprio remito(Localizacoes)
If (MV_PAR06 <> 3) .or. (MV_PAR06 == 3 .and. cEspecie == "REM")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza os saldos em estoque                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If SF4->F4_ESTOQUE == "1" .And. SMSeekSB2((cAlias)->D2_CODPROD,(cAlias)->D2_LOCAL,(cAlias)->D2_FILIAL,(cAlias)->D2_LOTE,(cAlias)->D2_DTVALID,(cAlias)->D2_DTFABRI)
		RecLock("SB2",.F.)
		SB2->B2_QATU -= (cAlias)->D2_QUANT
		If !Empty((cAlias)->D2_NUMPED)
			SB2->B2_SALPV -= (cAlias)->D2_QUANT
		EndIf
		MsUnlock()
		lRet := .T.
	EndIf
Else
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Atualiza a Qtde. classificada do Remito              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		                                                     
	nQtde    := (cAlias)->D2_QUANT
	aAreaSD2 := SD2->(GetArea())
	dbSelectArea("SD2")
	dbSetOrder(1)
	If dbSeek(xFilial("SD2")+(cAlias)->D2_REMITO+(cAlias)->D2_SERIREM+;
	          (cAlias)->D2_PESSOA+"4"+(cAlias)->D2_ITEMREM)
			          
		RecLock("SD2",.F.)
		(cAlias)->D2_QTDCLAS += nQtde
		MsUnLock()
	EndIf
	SD2->(RestArea(aAreaSD2))
EndIf   
	
RestArea(aArea)

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M4M080TudOk³ Autor ³ Julio Cesar          ³ Data ³19-03-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se a condicao de pagamento foi informada           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M4M080TudOk(nFolder,cSerie,cNum)

Local lRet := .T.
Local lOk  := .F.
                                
If nFolder > 0
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica a condicao de pagamento.           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nTotDupl > 0 .And. Empty(cCondicao)
		HELP(2,"CONDPAG",STR0021,STR0022)  //"Condicao de pagamento invalida."###"Verifique a condicao de pagamento informada na pasta de Titulos a Receber." //"Condicao de pagamento invalida."###"Verifique a condicao de pagamento informada na pasta de Titulos a Receber."
		oFolder:nOption := nFolder
		lRet := .F.
	EndIf
	
	If lRet .And. (MV_PAR06 == 2 .Or. MV_PAR06 == 3)    
	   If !SmallNumNF(@cSerie,@cNum)
	      lRet  := .F.
	   Else
	      lOk  := .T.   
	   EndIf   
	EndIf
EndIf

Return lRet
