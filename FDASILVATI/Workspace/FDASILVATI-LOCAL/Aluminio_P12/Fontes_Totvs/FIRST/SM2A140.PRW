#INCLUDE "SM2A140.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"       
#INCLUDE "ISAMQry.CH"

#DEFINE VALMERC	 		1	// Valor total do mercadoria                                                       
#DEFINE VALDESC			2	// Valor total do desconto
#DEFINE FRETE  			3	// Valor total do Frete
#DEFINE VALDESP			4	// Valor total da despesa                        
#DEFINE TOTF1		    5	// Total de Despesas Folder 1
#DEFINE TOTPE			6	// Total do Pedido
#DEFINE TOTF3		   	7	// Total utilizado no Folder 3
#DEFINE VALIRRF			8	// Valor IRRF
#DEFINE TOTIRRF			9	// Total abatendo IRRF
         
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM2A140  ³ Autor ³ Daniel A.M.Moreira    ³ Data ³ 06-10-2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de atualização de Cotações                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                     ³±±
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
Function SM2A140(nCallOpc)
Local lRet 

PRIVATE aRelImp := MaFisRelImp("MT150",{"SC4"})

PRIVATE aRotina := menudef()				
					
DEFAULT nCallOpc := 0

//Abre o Video Treinamento da rotina
M2A140Video(.F.)

If nCallOpc	!= 0
	lRet := M2A140Dlg("SC4",0,nCallOpc)
Else
	mBrowse("SC4",STR0023,aRotina,,,,,M2A140Legen()) //"Cotação de Compras"
EndIf

Return lRet

Static Function menudef()
Local aRotina    := {}

Aadd(aRotina,{ STR0001,		"AxPesqui"	,1}) //"Pesquisar"
Aadd(aRotina,{ STR0002,		"M2A140Dlg"	,2}) //"Visualizar"
Aadd(aRotina,{ STR0133,	    "M2A140Dlg"	,4}) //"Atualizar"
Aadd(aRotina,{ STR0005,		"M2A140Dlg"	,5}) //"Excluir"
Aadd(aRotina,{ STR0006,		"M2A140Legen",6}) //"Legenda"
Aadd(aRotina,{ STR0145,     "M2A140Video(.T.)" ,3})	//"Vídeo de Treinamento" 
Aadd(aRotina,{ STR0146,     "ReSendWF" ,7})	//"Reenviar WorkFlow"
				    
return aRotina

//-------------------------------------------------------------------
/*/{Protheus.doc} M2A140Video(lForce)
Faz chamada ao youtube abrindo o video de treinamento da rotina

@Param lForce, lógico, Se .T. força a abertura do vídeo sem a verificar a tabela USRWIZ

@author Rafael Machado
@since 25/02/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function M2A140Video(lForce)
Local aPage := {}

Default lForce     := .F.

aPage:= {STR0144, "SMWIZARDCOMPONENT", "001",{ ;
			{"URL", "www.youtube.com/embed/nCVjcP_rhKo"},;
			{"SHARE","http://www.youtube.com/watch?v=nCVjcP_rhKo"},;
			{"FORCE",lForce}}}

WizVideo(aPage)
Return


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M2A140Dlg³ Autor ³ Daniel A.M. Moreira    ³ Data ³06.10.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Programa de Inclusao/Alteracao/Visualizacao/Exclusao        ³±±
±±³          ³das Notas Fiscais de Entrada                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M2A140Dlg(ExpC1,ExpN1,ExpN2)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³			 ³ ExpN1 = Numero do registro                                 ³±±
±±³			 ³ ExpN2 = Numero da opcao selecionada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP                                                    ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Marcelo   ³31/10/05³       ³Inclusao da importacao por pedido de compra³±±
±±³Custodio  ³        ³       ³                     					  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2A140Dlg(cAlias,nReg,nOpc)

Local oDlg
Local nRecSC4
Local aObj := {}
Local oDados     := If(Type("__xDados") <> "U", __xDados, SmRestContent())
Local lRestCall := !Empty(oDados)

Local aSize		:= {}
Local aObjects	:= {}
Local aInfo		:= {}
Local aRecSC4	:= {}
Local oWnd		:= If(!lRestCall,GetMainWnd(),)
Local lOk		:= .F.
Local l040Visual:= .F.
Local l040Inclui:= .F.
Local l040Altera:= .F.
Local l040Deleta:= .F.
Local l040Cancel:= .F.
Local lContinua	:= .T.
Local a040Var	:= {}
Local aRecSE2	:= {}
Local aButtons	:= {}
Local aCposEnc  := {"C4_ITEM","C4_NUMPRO","C4_DESCRI","C4_QUANT","C4_UM","C4_PRECO","C4_QTDCTR","C4_TOTAL","C4_CODTAB","C4_TAXAFIN","C4_PRAZO","C4_OBS","C4_FILENT","C4_ALIIPI","C4_TES","C4_PICM","C4_VALFRE","C4_VALEMB","C4_DESC1","C4_DESC2","C4_DESC3","C4_TPFRETE","C4_TOTFRE","C4_AVISTA","C4_REAJUST","C4_DTVISTA","C4_ITEMPED","C4_ITEMSC","C4_DATPRF","C4_IDENT","C4_VLDESC","C4_SEGUM","C4_QTSEGUM","C4_MOTIVO","C4_GRUPCOM","C4_STATME","C4_OK","C4_DESPESA","C4_SEGURO","C4_VALIPI","C4_VALICM","C4_BASEICM","C4_BASEIPI","C4_DESC","C4_MSG","C4_MOEDA","C4_TXMOEDA","C4_ORCFOR","C4_SEQFOR","C4_ITEFOR","C4_CODGRP","C4_CODITE","C4_CODORCA","C4_ORIGEM","C4_CSWF","C4_CSWFID","C4_CSWFDT","C4_CSWFHR","C4_BASESOL","C4_VALSOL","C4_ITEMGRD","C4_ITSCGRD","C4_GRADE","C4_CODCAT","C4_NUMSC","C4_ITEMSC","C4_NUMPED","C4_PRODUTO"}
Local cNatureza	:= ''
Local nx,ny
Local cNomeDoc  := FieldDIC("D1_REMITO",SD_FTITLE,"SD1")
Local cChave    := ""
Local aChaveSc4
Local cChaveSc4
Local cValid
Local aItens

//Local nPosTipo  := RetPosCpo("SF1","F1_TIPO")

PRIVATE cCodCat   := CriaVar("SED","ED_CODCAT")
PRIVATE oGetDados
PRIVATE aDupl		:= {}
PRIVATE cMoedaCor	:= "1"
PRIVATE cCondicao	
PRIVATE bDoRefresh		
PRIVATE bFolderRefresh	
PRIVATE bGDRefresh		
PRIVATE bRefresh		
PRIVATE bListRefresh	
PRIVATE nItemNF
PRIVATE aHeadSDE := CriaAhead("SDE","DE_CUSTO1/DE_CUSTO2/DE_CUSTO3/DE_CUSTO4/DE_CUSTO5")
PRIVATE aColsSDE := {}
PRIVATE aCabPed  := {}
PRIVATE aHeader:={}
PRIVATE aCols:={}

If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
	aObj := Array(10)
Else
	aObj := Array(9)
EndIf	
a040Var	:= 	{0,0,0,0,0,0,0,0,0} 
bFolderRefresh	:= {|| (M2A140RObj(aObj))}												// Efetua o Refresh do Folder
bGDRefresh		:= {|| (oGetDados:oBrowse:Refresh()) }									// Efetua o Refresh da GetDados
bRefresh		:= {|| (M2A140Rfsh(@a040Var)),(Eval(bFolderRefresh))/*,Eval(bDoRefresh)*/}	// Efetua o Refresh da NF
bListRefresh	:= {|| (MaFisToCols(oGetDados:aHeader,oGetDados:aCols,,"MT150")),Eval(bRefresh),Eval(bGdRefresh)}	// Carrega os valores da Funcao fiscal e executa o Refresh
nItemNF         := 0	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a funcao utilizada ( Incl.,Alt.,Visual.,Exclusao)  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case
	Case nOpc == 2                                                    //
		l040Visual := .T.
		Aadd( aButtons ,{ "POSCLI" ,{|| If(oMsmGet:ChkRequired(),ConPessoa(oGetDados,"E","SC4"),) } ,STR0142,STR0143}) //"Consulta dados do Cliente" ## "Pessoa"
	Case nOpc == 3
		l040Inclui := .T.
	Case nOpc == 4                                                    //
		l040Altera := .T.
		Aadd( aButtons ,{ "POSCLI" ,{|| If(oMsmGet:ChkRequired(),ConPessoa(oGetDados,"E","SC4"),) } ,STR0142,STR0143}) //"Consulta dados do Cliente" ## "Pessoa"
	Case nOpc == 5
		l040Deleta := .T.
		l040Visual := .T.
	Case nOpc == 8	//Cancela NF emitida com Formulario proprio.
		l040Cancel := .T.
		l040Visual := .T.
EndCase

cCondicao := IIf(l040Inclui,SC4->(CriaVar("SC4","C4_COND")),SC4->C4_COND)

//verificar data de digitacao na inclusao / exclusao
If (l040Inclui .Or. l040Deleta) .And. ! ValDataEst("SD1", dDataBase(), "")
   lContinua := .F.
EndIf

If ( l040Altera .Or. l040Deleta ) .And. !Empty(SC4->C4_NUMPED)
	Help(2,"VALIDA",STR0134,STR0135)//"Alteração/Exclusão não permitida"###"Existe um Pedido de Compra relacionado a esta Cotação!"
   lContinua := .F.
EndIf
   
If lContinua
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Faz o calculo automatico de dimensoes de objetos     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lRestCall
		aSize := MsAdvSize(,.F.,460)
		aObjects := {}
		AAdd( aObjects, {  120, 46 ,.T. ,.F. } )
		AAdd( aObjects, {  90 , 93 ,.T. ,.T. } )
		AAdd( aObjects, {   0 , 75 ,.T. ,.F. } )
		
		aInfo	:= { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 3 }
		aPosObj	:= MsObjSize( aInfo, aObjects )
		
		aPosGet := MsObjGetPos(aSize[3]-aSize[1],310,;
				{{5,70,160,205,310},;
				{6,34,200,215},;
				{6,34,80,113,160,175},;
				{6,34,245,268,260},;
				{11,50,150,190},;
				{310,130,190,293,205}})
	
		DEFINE MSDIALOG oDlg TITLE STR0136 From aSize[7],0 to aSize[6],aSize[5] of oWnd PIXEL  //"Atualiza Cotação de Compras"
			
		oDlg:lMaximized := .F.	
			
		oMsmget := Msmget():New(aPosObj[1,1],aPosObj[1,2],aPosObj[1,3],aPosObj[1,4],"SC4",nOpc,aCposEnc)
		
		oGetDados := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],"SC4",nOpc,,{"C4_FORNECE","C4_DESCFOR","C4_COND","C4_CONTATO","C4_NUMCOT","C4_EMISSAO","C4_VALIDA","C4_DESCFOR"},,,"+C4_ITEM",,,,FNumAcols(),,,'M2A140Del')
		oGetDados:oBrowse:bGotFocus	:= {||M2A140CabOk(oMsmGet,l040Visual) }
					
		oFolder := TFolder():New(aPosObj[3,1],aPosObj[3,2],{STR0012,STR0013,STR0014},{},oDlg,,,, .T., .F.,aPosObj[3,4]-aPosObj[3,2],aPosObj[3,3]-aPosObj[3,1],) //"Totais"###"Descontos/Frete/Despesas"###"Impostos"###"Duplicatas"
		For nX := 1 to Len(oFolder:aDialogs)
			DEFINE SBUTTON FROM 5000,5000 TYPE 5 ACTION Allwaystrue() ENABLE OF oFolder:aDialogs[nX]
		Next nX			
			
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Folder dos Totalizadores                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oFolder:aDialogs[1]:oFont := oDlg:oFont
		@ 06,aPosGet[1,1] SAY STR0016 Of oFolder:aDialogs[1] PIXEL SIZE 55 ,9  //"Mercadoria"
		@ 05,aPosGet[1,2] MSGET aObj[1] VAR a040Var[VALMERC] PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[1] PIXEL When .F. SIZE 80 ,9
		@ 06,aPosGet[1,3] SAY STR0017 Of oFolder:aDialogs[1] PIXEL SIZE 49 ,9  //"Descontos"
		@ 05,aPosGet[1,4] MSGET aObj[2] VAR a040Var[VALDESC]  PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[1] PIXEL When .F. SIZE 80 ,9			
		@ 20,aPosGet[1,1] SAY STR0018 Of oFolder:aDialogs[1] PIXEL SIZE 45 ,9  //"Frete"
		@ 19,aPosGet[1,2] MSGET aObj[3] VAR a040Var[FRETE]  PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[1] PIXEL When .F. SIZE 80 ,9
		@ 20,aPosGet[1,3] SAY STR0019 Of oFolder:aDialogs[1] PIXEL SIZE 50 ,9 //"Despesas"
		@ 19,aPosGet[1,4] MSGET aObj[4] VAR a040Var[VALDESP]  PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[1] PIXEL When .F.  SIZE 80 ,9
		If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
			@ 33,aPosGet[1,3] SAY STR0117 Of oFolder:aDialogs[1] PIXEL SIZE 50 ,9 //"Descontado IRRF"
			//@ 33,aPosGet[1,4] MSGET aObj[11] VAR a040Var[TOTIRRF]  PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[1] PIXEL When .F.  SIZE 80 ,9	
			@ 33,aPosGet[1,4] MSGET aObj[10] VAR a040Var[TOTIRRF]  PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[1] PIXEL When .F.  SIZE 80 ,9			
		EndIf
		@ 51,aPosGet[1,3] SAY STR0020 Of oFolder:aDialogs[1] PIXEL SIZE 58 ,9 //"Total da Nota"
		@ 49,aPosGet[1,4] MSGET aObj[5] VAR a040Var[TOTPE]  PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[1] PIXEL When .F. SIZE 80 ,9
		@ 45,3 TO 46,aPosGet[1,5] LABEL '' OF oFolder:aDialogs[1] PIXEL
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Folder das Despesas acessorias e descontos                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		oFolder:aDialogs[2]:oFont := oDlg:oFont
		@ 09,aPosGet[5,1] SAY STR0021 Of oFolder:aDialogs[2] PIXEL SIZE 48 ,9 //"Desconto"
		@ 08,aPosGet[5,2] MSGET aObj[6] VAR a040Var[VALDESC]  PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[2] PIXEL When !l040Visual  VALID Positivo(a040Var[VALDESC]).And.M2A140VFold("NF_DESCONTO",a040Var[VALDESC],) SIZE 80,9
		@ 09,aPosGet[5,3] SAY STR0018 Of oFolder:aDialogs[2] PIXEL SIZE 35 ,9 //"Frete"
		@ 08,aPosGet[5,4] MSGET aObj[7] VAR a040Var[FRETE]  PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[2] PIXEL WHEN !l040Visual VALID Positivo(a040Var[FRETE]).And.M2A140VFold("NF_FRETE",a040Var[FRETE],) SIZE 80,9
		@ 26,aPosGet[5,3] SAY STR0019 Of oFolder:aDialogs[2] PIXEL SIZE 42 ,9 //"Despesas"
		@ 25,aPosGet[5,4] MSGET aObj[8] VAR a040Var[VALDESP] PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[2] PIXEL WHEN !l040Visual VALID Positivo(a040Var[VALDESP]).And.M2A140VFold("NF_DESPESA",a040Var[VALDESP],) SIZE 80,9
		@ 40,3 TO 32,aPosGet[6,1] LABEL '' OF oFolder:aDialogs[2] PIXEL
		@ 48,aPosGet[6,2] SAY STR0022 Of oFolder:aDialogs[2] PIXEL SIZE 60 ,9  //"Total ( Frete+Despesas)"
		@ 47,aPosGet[6,3] MSGET a040Var[TOTF3] PICTURE "@E 99,999,999,999.99" OF oFolder:aDialogs[2] PIXEL WHEN .F. SIZE 80,9
		
		If !l040Inclui
			If (l040Altera.Or.l040Deleta.Or.l040Cancel) .And. SoftLock("SC4")
				nRecSC4 := SC4->(RecNo())
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Monta vetor aCols e trava os registros do SC8 na Alteracao/Exclusao³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cChave  := SC4->C4_NUMCOT+SC4->C4_FORNECE
			bCondic := { || !Eof() .And. SC4->C4_FILIAL == xFilial("SC4") .And. cChave == SC4->C4_NUMCOT+SC4->C4_FORNECE}
			aRecSC4	:= BuildAcols("SC4",1,SC4->C4_NUMCOT+SC4->C4_FORNECE,If(lRestCall,aHeader,oGetDados:aHeader),bCondic,(l040Altera.Or.l040Deleta.Or.l040Cancel))
			M2A140CabOk(oMsmGet,l040Visual)
			For nx := 1 to Len(aRecSC4)
				SC4->(dbGoto(aRecSC4[nx]))
				MaFisIniLoad(nx)
				For ny := 1 To Len(aRelImp)
					If aRelImp[ny][1]=="SC4"
						MaFisLoad(aRelImp[ny][3],SC4->(FieldGet(FieldPos(aRelImp[ny][2]))),nx)
					EndIf
				Next ny
				MaFisEndLoad(nx,2)
				MaFisAlt("IT_PRODUTO",SC4->C4_PRODUTO,nx)
				MaFisAlt("IT_QUANT",SC4->C4_QUANT,nx)
				MaFisAlt("IT_TES",SC4->C4_TES,nx)	
				//MaFisAlt("NF_VALIRR",SF1->F1_IRRF,)	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Executa o Refresh nos valores de impostos.  ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				M2A140Rfsh(@a040Var)
			Next	
		EndIf
	Else
		RegToMemory("SC4", .F., .T. )
		// Cria a aHeader a aCols
		oTable  := TableHash():New("SC4")
		
		aHeader := oTable:GetHeader({ "ITEM", "PRODUTO", "DESCRI", "UM", "SEGUM", "QUANT", "PRECO", "UNSVEN", "TOTAL", "CODCAT", "PRAZO", "OBS",;
									  "ALIIPI", "TES", "PICM", "VALFRE", "NUMPED", "ITEMPED", "NUMSC", "ITEMSC", "DATPRF", "IDENT", "VALIPI",;
									  "VALICM", "BASEICM", "BASEIPI", "DESC", "BASESOL", "VALSOL", "OP", "UPRC" })
		
		//oGetDados := MsGetDados():New(0,0,200,400,"SC4",nOpc,,{"C4_FORNECE","C4_DESCFOR","C4_COND","C4_CONTATO","C4_NUMCOT","C4_EMISSAO","C4_VALIDA","C4_DESCFOR"},,,"+C4_ITEM",,,,FNumAcols(),,,'M2A140Del')
		aCols := {}
		//aHeader := aClone(oGetDados:aHeader)
		FreeObj(oTable) 			
	Endif
	
	M->C4_DESCFOR:=IIf(Empty(M->C4_DESCFOR),Alltrim(Posicione("SA1",1,M->C4_FORNECE,"A1_NOME")),M->C4_DESCFOR)
	M->C4_CONTATO:=IIf(Empty(M->C4_CONTATO),SubStr(Posicione("SA1",1,M->C4_FORNECE,"A1_CONTATO"),1,45),M->C4_CONTATO)
	If !lRestCall
		aObj[9] := MaFisRodape(1,oFolder:aDialogs[3],,{5,4,( aPosObj[1,4]-aPosObj[1,2] )-10,53},bListRefresh,l040Visual)
		ACTIVATE MSDIALOG oDlg ON INIT (EnchoiceBar(oDlg,{|| If( l040Visual .And. !l040Deleta .Or. ( oMsmGet:ChkRequired().And.oGetDados:TudoOk().And.M2A140TudOk(l040Inclui,oGetDados)),(lOk:=.T.,oDlg:End()),lOk:=.F.) },{||oDlg:End()},,aButtons) ,oMsmGet:oBox:Align := CONTROL_ALIGN_TOP,oGetDados:oBrowse:Align := CONTROL_ALIGN_ALLCLIENT,oFOlder:Align := CONTROL_ALIGN_BOTTOM)
	Else
		nRecSC4 := SC4->(RecNo())
		If ! l040Deleta
		
			// Carregar os dados do body do REST
			lOk := .T.
			// Obtem os itens
			aItens := oDados[#"purchaseQuotationItems"]
			SC4->(DbSetOrder(1)) // C4_NUMCOT, C4_FORNECE, C4_ITEM, C4_NUMPRO, C4_ITEMGRD
			
			If !MaFisFound("NF")
				MaFisIni(M->C4_FORNECE,"F","N",Nil,aRelImp,,!l040Visual)
			EndIf
			If Valtype(aItens) == "A" .And. Len(aItens) > 0
				// Carregas os itens 
				For nX := 1 to Len(aItens)
					
					aChaveSc4 := SmParentKey(aItens[nX][#"id"],"purchaseQuotationItems") 
					cChaveSc4 := Pad(aChaveSc4[1],Len(SC4->C4_NUMCOT))+Pad(aChaveSc4[2],Len(SC4->C4_FORNECE))+Pad(aChaveSc4[3],Len(SC4->C4_ITEM))
					
					SC4->(MsSeek(xFilial("SC4")+cChaveSc4))
					
					If ! SC4->(Eof()) .And. SC4->(C4_NUMCOT+C4_FORNECE+C4_ITEM) == cChaveSc4
						
						// Recarrega variaveis que podem ser utilizada nos valids dos campos
						RegToMemory("SC4", .F., .T. )
						
						M->C4_COND 	  := cValtoChar(oDados[#"conditionId"])
						M->C4_CONTATO := cValtoChar(oDados[#"contact"])
						
						MaFisIniLoad(nx)
						For ny := 1 To Len(aRelImp)
							If aRelImp[ny][1]=="SC4"
								MaFisLoad(aRelImp[ny][3],SC4->(FieldGet(FieldPos(aRelImp[ny][2]))),nx)
							EndIf
						Next ny
						MaFisEndLoad(nx,2)
						MaFisAlt("IT_PRODUTO",SC4->C4_PRODUTO,nx)
						MaFisAlt("IT_QUANT",SC4->C4_QUANT,nx)
						MaFisAlt("IT_TES",SC4->C4_TES,nx)	
						//MaFisAlt("NF_VALIRR",SF1->F1_IRRF,)	
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Executa o Refresh nos valores de impostos.  ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
						M2A140Rfsh(@a040Var)
						
						Aadd(aCols, Array(Len(aHeader)+1))
						aCols[nX,Len(aHeader)+1] := .F.
						
						// Obtem os valores campo a campo
						For nY := 1 To Len(aHeader)
							cValid := ""
							// Obtem os dados da tabela, conforme o nome do campo
							aCols[nX,nY] := SC4->&(aHeader[nY,2])
							
							If aHeader[nY,2] == "C4_PRECO" .And. aItens[nX][#"unitPrice"] != Nil
								cValid := aHeader[nY,6]
								aCols[nX,nY]  := Val(cValToChar(aItens[nX][#"unitPrice"]))
							ElseIf aHeader[nY,2] == "C4_TOTAL" .And. aItens[nX][#"amount"] != Nil
								cValid := aHeader[nY,6]
								aCols[nX,nY]  := Val(cValToChar(aItens[nX][#"amount"]))
							ElseIf aHeader[nY,2] == "C4_CODCAT" .And. aItens[nX][#"categoryId"] != Nil
								cValid := aHeader[nY,6] 
								aCols[nX,nY]  := cValToChar(aItens[nX][#"categoryId"])
							ElseIf aHeader[nY,2] == "C4_PRAZO"  .And. aItens[nX][#"deliveryTime"] != Nil
								cValid := aHeader[nY,6]
								aCols[nX,nY]  := Val(cValToChar(aItens[nX][#"deliveryTime"]))
							ElseIf aHeader[nY,2] == "C4_OBS" .And. aItens[nX][#"observations"] != Nil
								cValid := aHeader[nY,6]
								aCols[nX,nY]  := aItens[nX][#"observations"]
							ElseIf aHeader[nY,2] == "C4_ALIIPI" .And. aItens[nX][#"ipiRate"] != Nil
								cValid := aHeader[nY,6] 
								aCols[nX,nY]  := Val(cValToChar(aItens[nX][#"ipiRate"]))	
							ElseIf aHeader[nY,2] == "C4_TES" .And. aItens[nX][#"inflowType"] != Nil
								cValid := aHeader[nY,6]
								aCols[nX,nY]  := aItens[nX][#"inflowType"]
							ElseIf aHeader[nY,2] == "C4_PICM" .And. aItens[nX][#"icmsRate"] != Nil
								cValid := aHeader[nY,6] 
								aCols[nX,nY]  := Val(cValToChar(aItens[nX][#"icmsRate"]))
							ElseIf aHeader[nY,2] == "C4_VALFRE" .And. aItens[nX][#"valueFreight"] != Nil
								cValid := aHeader[nY,6] 
								aCols[nX,nY]  := Val(cValToChar(aItens[nX][#"valueFreight"]))	
							ElseIf aHeader[nY,2] == "C4_VALIPI" .And. aItens[nX][#"ipiValue"] != Nil
								cValid := aHeader[nY,6]
								aCols[nX,nY]  := Val(cValToChar(aItens[nX][#"ipiValue"]))	
							ElseIf aHeader[nY,2] == "C4_VALICM" .And. aItens[nX][#"icmsValue"] != Nil
								cValid := aHeader[nY,6] 
								aCols[nX,nY]  := Val(cValToChar(aItens[nX][#"icmsValue"]))
							ElseIf aHeader[nY,2] == "C4_BASEICM" .And. aItens[nX][#"icmsBase"] != Nil
								cValid := aHeader[nY,6] 
								aCols[nX,nY]  := Val(cValToChar(aItens[nX][#"icmsBase"])) 			
							ElseIf aHeader[nY,2] == "C4_BASEIPI" .And. aItens[nX][#"ipiBase"] != Nil
								cValid := aHeader[nY,6]
								aCols[nX,nY]  := Val(cValToChar(aItens[nX][#"ipiBase"]))	
							ElseIf aHeader[nY,2] == "C4_DESC" .And. aItens[nX][#"discountRate"] != Nil
								cValid := aHeader[nY,6]
								aCols[nX,nY]  := Val(cValToChar(aItens[nX][#"discountRate"]))	
							ElseIf aHeader[nY,2] == "C4_BASESOL" .And. aItens[nX][#"icmsSolBase"] != Nil
								cValid := aHeader[nY,6]
								aCols[nX,nY]  := Val(cValToChar(aItens[nX][#"icmsSolBase"]))	
							ElseIf aHeader[nY,2] == "C4_VALSOL" .And. aItens[nX][#"icmsSolValue"] != Nil
								cValid := aHeader[nY,6]
								aCols[nX,nY]  := Val(cValToChar(aItens[nX][#"icmsSolValue"]))	
							ElseIf aHeader[nY,2] == "C4_OP" .And. aItens[nX][#"manufacturingOrderId"] != Nil
								cValid := aHeader[nY,6]
								aCols[nX,nY]  := cValToChar(aItens[nX][#"manufacturingOrderId"])	
							Endif
							
							M->&(aHeader[nY,2]) := aCols[nX,nY] 
							__ReadVar := "M->"+aHeader[nY,2]
							
							n := nX
							
							// Avalia os gatilhos
							If !Empty(aHeader[nY,16]) 
								// Executa os gatilhos
								Aeval(aHeader[nY,16], {|e| &("M->" + e[2]) := &(e[3]) } )
							Endif
							
							// Valida os campos, para atualizar as referências de impostos
							If !Empty(cValid)
								If !(&cValid)
									lContinua := .F.
									lOk := .F.
									Exit
								Endif	
							Endif
							
						Next
						
						Aadd(aRecSC4, SC4->(Recno()))
						a040Var[VALDESC] := Val(cValToChar(oDados[#"totalDiscount"]))
						M2A140VFold("NF_DESCONTO",a040Var[VALDESC],.F.,aHeader,aCols)
						
						a040Var[FRETE] 	 := Val(cValToChar(oDados[#"totalValueFreight"]))
						M2A140VFold("NF_FRETE",a040Var[FRETE],.F.,aHeader,aCols)
						
						a040Var[VALDESP] := Val(cValToChar(oDados[#"totalSpending"]))
						M2A140VFold("NF_DESPESA",a040Var[VALDESP],.F.,aHeader,aCols)
						
						a040Var[TOTF3]	 := a040Var[FRETE] + a040Var[VALDESP] 
						
						// Carrega os valores calculados para aCols
						MaFisToCols(aHeader,aCols,nX,"MT150")
						M2A140Rfsh(@a040Var)
		
					Else
						lOk := .F.
						lContinua := .F.
						Help(2,"VALIDA","Item " + aChaveSc4[3] + " não encontrado para a cotação " + aChaveSc4[1] + " do fornecedor " + aChaveSc4[2],"Verifique a chave informada")
						Exit	
					Endif
					If !lContinua .Or. !lOk
						Exit
					EndIf
				Next
			Else
				lOk := .F.
				lContinua := .F.
				Help(2,"ITEMS","Itens não enviados","Verifique os parâmetros enviados")
			Endif	
			If lOk .And. lContinua
				SC4->(nRecSC4)
				lOk := M2A140TudOk(l040Inclui,,lRestCall,aHeader,aCols)
				lContinua := lOk
			Endif
		Else
			lOk := .T.
			lContinua := .T.
		Endif		
	Endif	
EndIf
	
If lOk .And. (l040Inclui .or. l040Deleta .Or. l040Altera)
	dbSelectArea("SC4")
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Inicializa a gravacao atraves nas funcoes MATXFIS         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !lRestCall .Or. !l040Deleta
		MaFisWrite(1)
	Endif
	Begin Transaction
		lContinua := M2A140Grv(nRecSC4,aRecSC4,l040Deleta,l040Cancel,If(lRestCall,aCols,oGetDados:aCols),If(lRestCall,aHeader,oGetDados:aHeader),aRecSE2,cCodCat)
	End Transaction
EndIf

If !lRestCall .Or. !l040Deleta
	MaFisEnd()
Endif	

If lContinua .And. lRestCall .And. lOk
	cJson := '{"message":' + SmtrimJson("Cotação " + If(l040Deleta, " excluida ", "atualizada") + " com sucesso") + '}'
	SmRestResponse(cJson)
Endif  

Return lContinua

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M2A140Grv³ Autor ³ Edson Maricate         ³ Data ³22.01.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Executa a gravacao da Nota Fiscal de Entrada                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M2040Grv(nRecSC4,aRecSC4,lDeleta)                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP   												              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2A140Grv(nRecSC4,aRecSC4,lDeleta,lCancela,aCols,aHeader,aRecSE2,cCodCat)

Local nx      	:= 0
Local ny      	:= 0
Local bCampo  	:= {|n| FieldName(n) }
Local lAltera 	:= (nRecSC4!=Nil)
Local cChave  	:= ""
Local cCodProd   := ""
Local cNumSol    := ""
Local cItemSC    := ""
Local lRet		:= .T.

If !lDeleta

	RecLock("SC4",.F.)
	For nx := 1 TO FCount()
		FieldPut(nx,M->&(EVAL(bCampo,nx)))
	Next nx
	MsUnlock()

	For nx := 1 to Len(aCols)
		If !aCols[nx][Len(aCols[nx])]
			dbSelectArea("SC4")
			dbGoto(aRecSC4[nx])
			RecLock("SC4",.F.)
			SC4->C4_FILIAL  := xFilial("SC4")
			SC4->C4_COND    := M->C4_COND
			SC4->C4_CONTATO := M->C4_CONTATO 
						
			For nY := 1 To Len(aHeader)
				If ( aHeader[nY][10] != "V" )
					FieldPut(FieldPos(aHeader[nY][2]),aCols[nX][nY])
				EndIf
			Next nY

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Efetua a gravacao dos campos referentes aos impostos ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			MaFisWrite(2,"SC4",nx)
			MsUnlock()
		EndIf
	Next

Else

	If Empty(SC4->C4_NUMPED)
		cChave  := SC4->C4_NUMCOT+SC4->C4_FORNECE
		dbSelectArea("SC4")
		dbSetOrder(1)
		dbSeek(xFilial("SC4")+cChave)
		While !SC4->(Eof()) .And. SC4->C4_FILIAL == xFilial("SC4") .And.;
		 						  cChave == SC4->(C4_NUMCOT+C4_FORNECE)
		 						  
			dbSelectArea("SC1")
			dbSetOrder(2)
			If dbSeek(xFilial("SC1")+SC4->(C4_PRODUTO+C4_NUMSC+C4_ITEMSC))
				cCodProd := SC4->C4_PRODUTO
				cNumSol  := SC4->C4_NUMSC
				cItemSC  := SC4->C4_ITEMSC
				
				While !SC1->(EOF()) .And. cCodProd == SC1->C1_CODPROD .And.;
											cNumSol  == SC4->C4_NUMSC .And.;
											cItemSC  == SC4->C4_ITEMSC				
				
					SC0->(DbSetOrder(1))
					If SC0->(DbSeek(xFilial("SC0")+SC1->C1_NUMSOL))
						//Verifica se muda o status da Solicitação de compras
						If(MudaSC0St())
							RecLock("SC0",.F.,.T.)
							SC0->C0_STATUS := "1"
							MsUnlock()
						EndIf
					EndIf
					//Verifica se deve desvincular a cotação da SC
					If(DelSC1It())
						RecLock("SC1",.F.,.T.)
						SC1->C1_COTACAO := ""
						SC1->C1_IDENT	:= ""
						MsUnlock()
					EndIf
					
					
				SC1->(DbSkip())
				EndDo
			EndIf
			 						  
			RecLock("SC4",.F.,.T.)
			dbDelete()
			MsUnLock()
			SC4->(dbSkip())
		EndDo	
	Else
		Help(2,"VALIDA",STR0134,STR0135)	//"Alteração/Exclusão não permitida"###"Existe um Pedido de Compra relacionado a esta Cotação!"
		lRet := .F.
	EndIf    

EndIf

Return lRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2A140RObj³ Autor ³ Edson Maricate        ³ Data ³20.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Executa o refresh nos objetos do array.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpA1 = Array contendo os Objetos                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2A140RObj(aObj)
Local nx

For nx := 1 to Len(aObj)
	aObj[nx]:Refresh()
Next

Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2A140Rfsh³ Autor ³ Edson Maricate        ³ Data ³21.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Atualiza o conteudo dos Gets do Folder.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function M2A140Rfsh(a040Var)

Local aArea	:= GetArea()

If FindFunction("FWGetProduct") .And. FWGetProduct() $ "RM|UO"
	a040Var[VALMERC] := MaFisRet(,"NF_VALMERC")
	a040Var[VALDESC] := MaFisRet(,"NF_DESCONTO")
	a040Var[FRETE]	 := MaFisRet(,"NF_FRETE")
	a040Var[TOTPE]	 := MaFisRet(,"NF_TOTAL")
	a040Var[VALDESP] := MaFisRet(,"NF_DESPESA")
	a040Var[VALIRRF] := MaFisRet(,"NF_VALIRR")
	a040Var[TOTF1]	 := a040Var[VALDESP]
	a040Var[TOTF3]	 := a040Var[FRETE]+a040Var[VALDESP]
	a040Var[TOTIRRF] := a040Var[TOTPE]-a040Var[VALIRRF]
Else
	a040Var[VALMERC]:= MaFisRet(,"NF_VALMERC")
	a040Var[VALDESC]:= MaFisRet(,"NF_DESCONTO")
	a040Var[FRETE]	:= MaFisRet(,"NF_FRETE")
	a040Var[TOTPE]	:= MaFisRet(,"NF_TOTAL")
	a040Var[VALDESP]:= MaFisRet(,"NF_DESPESA")
	a040Var[TOTF1]	:= a040Var[VALDESP]
	a040Var[TOTF3]	:= a040Var[FRETE]+a040Var[VALDESP]
EndIf
	                                
RestArea(aArea)
	
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2A140CabOk³ Autor ³ Edson Maricate       ³ Data ³ 10.12.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Executa  as validacoes da Enchoice                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Objeto a ser verificado.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2A140CabOk(oMsmGet,lVisual)
Local cTipo
Local lRet 	:= .T.

If !oMsmGet:ChkRequired()
	lRet := .F.
	oMsmGet:oBox:SetFocus()
Else
	cTipo := "N"
	If !MaFisFound("NF")
		MaFisIni(M->C4_FORNECE,"F",cTipo,Nil,aRelImp,,!lVisual)
	EndIf
EndIf 

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2A140VFold ³ Autor ³ Edson Maricate      ³ Data ³20.02.2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Exucuta o calculo de valores para campos Totalizadores.     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Referencia ( vide MATXFIS)                         ³±±
±±³          ³ ExpC2 = Valor da Referencia                                ³±±
±±³          ³ ExpL3 = .T./.F.- Executa o Refresh do folder               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Campos Totalizadores do MATA103                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2A140VFold(cReferencia,xValor,lRefre,aHeader,aCols)
Local aArea	:= GetArea()

If lRefre==Nil
	lRefre := .T.
EndIf

Default aHeader := oGetDados:aHeader
Default aCols	:= oGetDados:aCols 

If MaFisFound("NF") .And. !(MaFisRet(,cReferencia)==xValor)
	MaFisAlt(cReferencia,xValor)
	MaFisToCols(aHeader,aCols,,"MT100")
	If lRefre
		Eval(bRefresh)
		Eval(bGDRefresh)
	EndIf
EndIf

RestArea(aArea)
Return .T.




/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2A140Legen³ Autor ³ Daniel A.M. Moreira  ³ Data ³08-10-2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Cria uma janela contendo a legenda da mBrowse ou retorna a  ³±±
±±³          ³para o BROWSE                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2A140Legen(cAlias, nReg, nOpc, nTipo)
Local uRetorno := .T.
Local aLegenda := {	{'BR_AMARELO'		,"Cotação em Aberto"},;	 		//"Cotação em Aberto"
					{'BR_VERMELHO'			,"Cotação Baixada"},;	 		//"Cotação Baixada"
					{'BR_VERDE'			,"Cotação não Atualizada"}}   	//"Cotação não Atualizada"
					

If nReg = Nil
	
	uRetorno := {}		
	Aadd(uRetorno, { {||Empty(C4_NUMPED).And.C4_PRECO<>0 }	, aLegenda[1][1]})
	Aadd(uRetorno, { {||!Empty(C4_NUMPED)}					, aLegenda[2][1]})
	Aadd(uRetorno, { {||C4_PRECO==0.And.Empty(C4_NUMPED)}	, aLegenda[3][1]})
	
Else
	BrwLegenda(STR0023,STR0006, aLegenda) //"Cotação de Compra"###"Legenda"
EndIf

uRetorno := SmSubTitle(uRetorno, aLegenda, nTipo)

Return uRetorno

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2A140TudOk³ Autor ³ Daniel A.M. Moreira  ³ Data ³07-10-2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se todos os dados da Cotação estao preenchidos     ³±±
±±³          ³corretamente.                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SmallERP                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista  ³ Data   | BOPS  ³Manutencao Efetuada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³                ³                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2A140TudOk(lInclui,oGetDados,lRestCall,aHeader,aCols)

Local lRet := .T.
Local nxI  := 0
Local nPosPrU 
Local nPosTot 
Local nPosTes 

Default lRestCall := .F.

If !lRestCall
	aHeader := aClone(oGetDados:aHeader) 
	aCols := aClone(oGetDados:aCols)
Endif

nPosPrU := aScan(aHeader,{|x| AllTrim(x[2])=="C4_PRECO"})
nPosTot := aScan(aHeader,{|x| AllTrim(x[2])=="C4_TOTAL"})
nPosTes := aScan(aHeader,{|x| AllTrim(x[2])=="C4_TES"})

// se NAO for exclusao, deve validar as TES, condicao de pagamento
// valores das duplicatas, itens e cheques
If lRestCall .Or. oGetDados:nMode != 5
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verificar se algum item TES gera Duplicata para ³
	//³Validar  Campos Condicao Pagto e Natureza       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If Empty(M->C4_COND)
		lRet:=.F.
		Help(2,"OBRIGAT",STR0137,STR0138) //"Campo de condição de pagamento Obrigatório"###"Informe um valor!"
	EndIf

	If lRet	
		For nxI := 1 to Len(aCols)
			If !aCols[nxI][Len(aCols[nxI])]
				If Empty(aCols[nxI][nPosPrU])
					lRet:=.F.
					Help(2,"OBRIGAT",STR0139,STR0138) //"Campo de preço unitário Obrigatório"###"Informe um valor!"
					Exit
				EndIf
				If Empty(aCols[nxI][nPosTot])
					lRet:=.F.
					Help(2,"OBRIGAT",STR0140,STR0138) //"Campo de valor total Obrigatório"###"Informe um valor!"
					Exit
				EndIf
		   EndIf
		Next     
	EndIf
 				
EndIf	

Return lRet

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2A140Tot³ Autor ³ Edson Maricate         ³ Data ³01-03-2002³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Valida o valor total digitado no Documento de Entrada       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM2A140                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2A140Tot()

Local lRet	:= .T.
Local aArea		:= GetArea()
Local nPQuant   := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_QUANT"})
Local nPPreco   := aScan(aHeader,{|x| AllTrim(x[2]) == "D1_PRCUNI"})
Local nQuant	:= 0
Local nPreco	:= 0
Local nDif		:= 0
Local nx

lRet := Positivo()

If nPQuant > 0
	nQuant := aCols[n][nPQuant]
EndIf
If nPPreco > 0
	nPreco := aCols[n][nPPreco]
EndIf

nDif		:= NoRound(nQuant*nPreco,2)-M->D1_TOTAL
If nDif < 0
	nDif := -(nDif)
EndIf

If M->F1_TIPO$'1|2|4' .And. nDif > 0.09
	HELP(2,"TOTAL",STR0059,STR0060) //"Valor total invalido."###"Verifique o valor informado."
	lRet := .F.
EndIf

RestArea(aArea)

Return lRet



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2A140Filt³ Autor ³ Julio Cesar	        ³ Data ³ 09-03-2002 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Retorna o filtro da mBrowse para exibir somente as notas de   ³±±
±±³          ³entrada                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³SM2A140                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2A140Filt()

Return "1"



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2A140Del ³ Autor ³ Daniel A.M. Moreira   ³ Data ³08.10.2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Critica a delecao da linha                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Objeto a ser verificado.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SmallERP                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function M2A140Del(o)
Return .T.



Function A150Total(nTotal)

Local aArea		:= GetArea()
Local nPosTES	:= aScan(aHeader,{|x|x[2] = "C4_TES"})
Local nQuant	:= aCols[n][aScan(aHeader,{|x|x[2] = "C4_QUANT"})]
Local nPreco	:= aCols[n][aScan(aHeader,{|x|x[2] = "C4_PRECO"})]
Local lRet 		:= .T.
Local nDif		:= NoRound(nQuant*nPreco,2)-nTotal

If nDif < 0
	nDif := -(nDif)
EndIf

If nDif > 0.09
	Help(2, "Valor total não confere", "Verifique o preço, quantidade e o valor total")
	lRet := .F.
EndIf

If lRet
	MaFisAlt('IT_TES',aCols[n][nPosTES],n)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica e Calcula o Desconto em cascata           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//Eval(bCalcDesc)
RestArea(aArea)

Return lRet




Static Function FNumAcols

Local aAreSC4 := {}
Local cNumCot := SC4->C4_NUMCOT
Local cCodFor := SC4->C4_FORNECE
Local nRetFun := 0

dbSelectArea("SC4")
aAreSC4:=GetArea()
dbSeek(xFilial("SC4")+cNumCot+cCodFor)
While ( !Eof() .And. SC4->C4_FILIAL == xFilial("SC4") .And. ;
					 SC4->C4_NUMCOT == cNumCot .And. ;
					 SC4->C4_FORNECE == cCodFor)
		
		//Soma itens 			 
		nRetFun++		
		
	SC4->(dbSkip())
EndDo

RestArea(aAreSC4)

Return (nRetFun)


//-------------------------------------------------------------------
/*/{Protheus.doc} MudaSC0St
Verifica se a exclusão da cotação corrente efetuará a troca de status
da Solicitação de compra (Verifica se existem outras cotações para esta mesma SC)
@author Felipe Leno
@since 15/06/2012
/*/
//-------------------------------------------------------------------
Static Function MudaSC0St()
Local lMuda      := .T.
Local cNumCot    := SC4->C4_NUMCOT
Local cNumSC     := SC0->C0_NUMSOL
Local cNumSC2    := SC4->C4_NUMSC     
Local cFornece   := SC4->C4_FORNECE
Local aArea      := GetArea()
Local aAreaC4    := SC4->(GetArea())
Local aAreaC1    := SC1->(GetArea())

SC4->(DBSetOrder(1))
SC1->(DBSetOrder(1))

SC1->(DBSeek(xFilial("SC1")+cNumSC))

//Verifica todos os itens da SC, pois podem existir itens de cotações diferentes
While SC1->( !EOF() .And. C1_FILIAL==xFilial("SC1") .And. C1_NUMSOL==cNumSC .And. lMuda)
	//Caso for encontrado um item com cotação diferente da excluida, não muda status
	If(!Empty(SC1->C1_COTACAO) .And. SC1->C1_COTACAO<>cNumCot)
		lMuda := .F.
	EndIf
	SC1->(DBSkip())
EndDo

//Verifica se existe mais de 1 cotação com a mesma numeração
SC4->(DBSetOrder(6))     

If( lMuda .And. SC4->(DBSeek(xFilial("SC4")+cNumCot+cNumSC2)))
	While !SC4->(EOF()) .And. cNumCot==SC4->C4_NUMCOT .And. cNumSC2==SC4->C4_NUMSC
		If(!SC4->(EOF()) .And. xFilial("SC4")==SC4->C4_FILIAL .And. cNumCot==SC4->C4_NUMCOT .And. cNumSC2==SC4->C4_NUMSC .And. cFornece != SC4->C4_FORNECE)
			lMuda:= .F.
		EndIf
		SC4->(DbSkip())
	EndDo
EndIf


RestArea(aAreaC4)
RestArea(aAreaC1)
RestArea(aArea)
Return lMuda

//-------------------------------------------------------------------
/*/{Protheus.doc} DelSC1It
Verifica se deve desvincular o item da cotação da SC.
(Verifica se existe outra cotação para o mesmo item)
@author Felipe Leno
@since 15/06/2012
/*/
//-------------------------------------------------------------------
Static Function DelSC1It()
Local lDel:= .T.
Local cNumCot := SC4->C4_NUMCOT
Local cNumIt	:= SC4->C4_ITEMSC
Local nQuantIt:= 0


Local aAreaC4	:= SC4->(GetArea())

SC4->(DBSetOrder(1))
If(SC4->(DBSeek(xFilial("SC4")+cNumCot)))
	//Verifica dentre todas as cotações da SC de origem, quais estão vinculadas ao item em questão
	//Se houver + de 1 cotação com o item, não o desvincula.
	While(!SC4->(EOF()) .And. cNumCot==SC4->C4_NUMCOT .And. xFilial("SC4")==SC4->C4_FILIAL .And. lDel)
		If(cNumIt==SC4->C4_ITEMSC)
			nQuantIt++
		EndIf
		
		If(nQuantIt>1)
			lDel:= .F.
		EndIf
		SC4->(DBSkip())
	EndDo
EndIf


RestArea(aAreaC4)

Return lDel

/*/{Protheus.doc} ReSendWF
Reenvia cotação de compras no próximo processo de Workflow
@author Paulo Barbosa
@since 09/06/2015
/*/
Function ReSendWF()
Local aArea     := SC4->(GetArea())
Local cChave    := ""

If C4_PRECO==0 .And. Empty(C4_NUMPED) .And. DtoS(C4_VALIDA) >= DtoS(dDataBase())
	If MsgYesNo(STR0147 + SC4->C4_NUMCOT + STR0148) // "Gostaria de reenviar a cotação "###" para este fornecedor?"
		cChave := SC4->C4_NUMCOT
		DbSelectArea("SC4")
		DbSeek(xFilial("SC4")+cChave)
		While !(eof()) .And. SC4->C4_NUMCOT == cChave
			RecLock("SC4", .F.)
				SC4->C4_WFSENT := .F.
			MsUnlock()
			DbSkip()
		EndDo
		MsgInfo(STR0149) //"A cotação está programada para ser enviada novamente no próximo envio de WorkFlow"
	EndIf
Else
	SmHelp(2,"COTACAO", STR0150, STR0151) //"Cotação já atualizada, finalizada ou vencida"###"Apenas cotações em aberto são enviadas via WorkFlow"
EndIf

RestArea(aArea)
Return

/*/{Protheus.doc} A140PDesc
Calcula e grava o percentual de desconto do item.

@author Paulo Barbosa
@since 24/03/2016
/*/
Function A140PDesc()
Local lRet := .T.
Local nPos := 0

//Verificar se o valor do desconto está maior que o valor total da mercadoria
If M->C4_VLDESC < M->C4_TOTAL
	nPos := aScan(aHeader,{|x| AllTrim(x[2])=="C4_DESC"})
	aCols[n][nPos] :=	Round(M->C4_VLDESC/M->C4_TOTAL*100,2)
	
	MaFisRef("IT_DESCONTO","MT150",M->C4_VLDESC)
Else
	SmHelp(2,"DESCONTO", STR0152, STR0153)
	lRet := .F.
EndIf

Return lRet

/*/{Protheus.doc} A140VDesc
Calcula e grava o valor de desconto do item.

@author Paulo Barbosa
@since 24/03/2016
/*/
Function A140VDesc()
Local nPos := 0

nPos := aScan(aHeader,{|x| AllTrim(x[2])=="C4_VLDESC"}) 
aCols[n][nPos] :=	Round(M->C4_TOTAL*M->C4_DESC/100,2)

MaFisRef("IT_DESCONTO","MT150",aCols[n][nPos])

Return .T.

Function a140teste()

Eval(bRefresh)

Return .T.

Function A140ItOk()
Eval(bRefresh)
Return