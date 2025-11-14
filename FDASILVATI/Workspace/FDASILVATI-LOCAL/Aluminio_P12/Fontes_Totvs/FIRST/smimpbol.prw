#INCLUDE "smimpbol.ch"
#Include "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SMIMPBOL ³ Autor ³ Paulo Carnelossi      ³ Rev. ³07/10/04  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao de Boleto Bancario Generico                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PROTHEUS FIRST                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³              ³        ³      ³                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SMIMPBOL(cAlias, nReg ,cLayOut)
Local lAuto    := (nReg != Nil)  // nao retirar esta linha pois server para 
                                 // imprimir BOLETO a partir do mBrowse Contas a Receber
                                  
Local aArea		:= GetArea()
Local aAreaSA1	:= SA1->(GetArea())
Local aAreaSE1	:= SE1->(GetArea())

SX1ImpBol()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Nao retirar este bloco pois serve para Imprimir NF Saida a partir do Mbrowse ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If lAuto
	mv_par01 := SE1->E1_NUM
	mv_par02 := SE1->E1_NUM
	mv_par03 := SE1->E1_PARCELA
	mv_par04 := SE1->E1_PARCELA
	mv_par05 := SE1->E1_TIPO
	mv_par06 := SE1->E1_TIPO
	mv_par07 := SE1->E1_PESSOA
	mv_par08 := SE1->E1_PESSOA
	mv_par09 := SE1->E1_SERIE
	mv_par10 := SE1->E1_SERIE
EndIf

// nao retirar instrucao  If(lAuto, Nil, "IMPBOL")- objetiva imprimir boleto no mBrowse CR
SetPrint("IMPRBOL", STR0001,If(lAuto, Nil, "IMPBOL"),132,.F.,.T.,,.T.) //"Impressao de Boleto Bancario"

SetDefault()

RptStatus({|lEnd| BOLIMPRESS(@lEnd)}, STR0001)  //"Impressao de Boleto Bancario"

If mv_par13 <> 1
	EndPrint()
EndIf
RestArea(aAreaSA1)
RestArea(aAreaSE1)
RestArea(aArea)

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ BOLIMPRESS³ Autor ³ Paulo Carnelossi     ³ Rev. ³07/10/04  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao dos Boletos Bancarios                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ PROTHEUS FIRST                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function  BOLIMPRESS(lEnd)

LOCAL lContinua := .T.
LOCAL lFirst    := .T.
LOCAL lFirst1   := .T.
LOCAL lEqual    := .F.

LOCAL nNumVias  := 1
LOCAL nNumpas   := 60
LOCAL nCampo    := 0
LOCAL nBolGrp   := 0
LOCAL nX        := 0
LOCAL J         := 0

LOCAL cSimb     := ""
LOCAL cInd      := ""
LOCAL cBoleto   := ""
Local cAlias := ""
Local cChave := ""

Local aLayout
Local aLayout2
Local aPrint    := {{},{},{}}
Local aNewPrint := {}
Local aTmpCampo := {}
Local aTmpGrp := {}

Local bProcCab   := {|| .T. }
Local bPosiciona := {|| .T. }
Local nBoleto 	 := 0                                 

Local oSetPrint	:= GetObjPrinter()
	
Private nSal
Private cSex
Private lEndAlt
Private aValTotProd := {} //Valor Total de produtos
Private aValTotServ := {} //Valor Total de serviços


If mv_par13 == 1 //relatorio grafico
	SmPrtBol(,MV_PAR14)
Else

	oSetPrint:SendPrtInfo()
	
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Vari veis utilizadas para Impress„o do Cabe‡alho e Rodap‚    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	li := 00
	
	dbSelectArea("SAF")
	dbSetOrder(1)
	
	dbSelectArea("SAD")
	dbSetOrder(1)
	IF !dbSeek(xFilial("SAD")+mv_par12)
		Alert(STR0002 ) //"Boleto nao configurado."
		Return
	Else
		nSal := SAD->AD_NROLIN
		nLinPag := SAD->AD_NROLIN
	EndIf
	
	dbSelectArea("SAE")
	dbSetOrder(1)
	IF !dbSeek(xFilial("SAE")+mv_par12)
		Alert(STR0002 ) //"Boleto nao configurado."
		Return
	Else
		aLayout	:= Car_Layout(mv_par12)
	EndIf
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Efetua teste do formul rio.                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	// Esta funcao foi desabilitada em 05.01.05 e nao sera utilizada em nenhum ponto do programa.
	// FA600TEST()
	
	dbSelectArea( "SE1" )
	dbSetOrder( 1 )
	dbSeek(xFilial("SE1")+ mv_par01,.T. )
	
	SetRegua(RecCount())
	
	While SE1->(!Eof( ) .And. E1_NUM <= mv_par02 .And. SE1->E1_FILIAL == xFilial("SAD"))
	   
		aPrint    := {{},{},{}}
		aNewPrint := {}
		
		If !( SE1->( (E1_PARCELA >= mv_par03 .AND. E1_PARCELA <= mv_par04) ;
				.And. (E1_TIPO   >= mv_par05 .AND. E1_TIPO    <= mv_par06) ;
				.And. (E1_PESSOA >= mv_par07 .AND. E1_PESSOA  <= mv_par08) ;
				.And. (E1_SERIE  >= mv_par09 .AND. E1_SERIE   <= mv_par10) ))
			SE1->(dbSkip())
			Loop
		EndIf	
	    
		IF lEnd
			@PROW()+1,001 PSAY OemToAnsi(STR0003) //"CANCELADO PELO OPERADOR"
			Exit
		EndIf
	
		IncRegua()
	
		If lFirst
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ O campo SAD->AD_BOLETO está como VLD_NOTUSED no SmallDic.    ³
			//³ Por isso as linhas abaixo estão comentadas. Estava causando  ³
			//³ problemas na impressão de boleto. Fluvio 12/11/09            ³		
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
			//cBoleto   := SAD->AD_BOLETO
			//nNumVias  := Val ( SubStr ( SAD->AD_BOLETO,2,1 ) )
			//nNumpas   := Val ( SubStr ( SAD->AD_BOLETO,3,3 ) )
			//cSex      := SubStr (SAD->AD_BOLETO,1,1 )
			//lEqual    := IIF( SubStr( SAD->AD_BOLETO,6,1 ) $ " N" , .F. , .T. )
			cInd      := Str( mv_par11,1,0 )
			cSimb     := Getmv( "MV_SIMB"+cInd )
			
			dbSelectArea( "SE1" )
			lFirst := .F.
		EndIf
	
		dbSelectArea( "SA1" )
		dbSetOrder(1)
		SA1->(dbSeek(xFilial("SA1")+SE1->E1_PESSOA ))
	
		dbSelectArea( "SA2" ) //endereco alternativos
		dbSetOrder(1)                                       
		lEndAlt := SA2->(dbSeek(xFilial("SA2")+SE1->E1_PESSOA+"1"))//End. Cobranca
	
		dbSelectArea( "SM2" ) // Moedas
		dbSetOrder(1)                                       
		SM2->(dbSeek(xFilial("SM2")+DTOS(SE1->E1_EMISSAO)))
	
		dbSelectArea("SE1")
	
		cAlias := "SE1"
		cChave := SE1->(E1_NUM+E1_PARCELA+E1_TIPO+E1_PESSOA+E1_SERIE)
		
		dbSelectArea("SF2")
		dbSetOrder(1)
		dbSeek(xFilial("SF2")+SE1->E1_NUM+SE1->E1_SERIE+SE1->E1_PESSOA)
		
		bProcCab   := {|| .T. }
		bPosiciona := {|| .T. }                    
		
		ImprCabItem(aPrint, cChave, cAlias, NIL/*cAliasDet*/, NIL/*bChave*/, NIL/*bCondic*/, NIL/*bAvancReg*/, aLayout, bPosiciona, bProcCab, NIL/*bProcDet*/, NIL/*bProcRoda*/,  NIL/*nLinDet*/)
	                                         
		J++
	
		If (nNumVias == 2) .AND. lEqual    /* impress„o duas colunas (iguais) */
			For nBolGrp := 1 to len(aPrint)
				aTmpGrp := {}
				For nCampo := 1 to len(aPrint[nBolGrp])
					
					aTmpCampo := aclone(aPrint[nBolGrp][nCampo])
					aTmpCampo[2] += nNumpas  // coluna para impressao
					
					aadd( aTmpGrp ,aPrint[nBolGrp][nCampo] )
					aadd( aTmpGrp ,aTmpCampo )
					
				Next nCampo
				
				aSort( aTmpGrp ,,,{|x,y| IIF(x[1]==y[1],x[2]<y[2],IIF(x[1]>y[1], x[1]<y[1],.T.))} )
				
				aAdd( aNewPrint, aTmpGrp )
				
			Next nCount                  
	
	  		aPrint := aclone( aNewPrint )
			
			J++
	
		EndIf
	            
		aNewPrint := {}
		
		For nBolGrp := 1 to len(aPrint)
			aTmpGrp := {}
			For nCampo := 1 to len(aPrint[nBolGrp])
	
				aTmpCampo := aclone(aPrint[nBolGrp][nCampo])
				aTmpCampo[1] += nBoleto * nLinPag   // linha para impressao
				
				aadd( aTmpGrp ,aTmpCampo )
				
			Next nCampo
			
			aSort( aTmpGrp ,,,{|x,y| IIF(x[1]==y[1],x[2]<y[2],IIF(x[1]>y[1], x[1]<y[1],.T.))} )
				
			aAdd( aNewPrint, aTmpGrp )
	  
		Next nCount                
	 
	    // conta qtd boleto                       
	   aPrint := aclone( aNewPrint )
		
		nBoleto++    	    
	             
		If J = nNumVias
		 	Imprime_Rel(aPrint, nBoleto * nLinPag)
			lFirst 	:= .F.
			lFirst1	:= .F.		
			J       := 0
		EndIf
	
		SE1->(dbSkip())
	
	End
	
	If !Empty( aPrint )
		If lFirst1
	  		Imprime_Rel(aPrint, nBoleto * nLinPag)
			lFirst1:= .F.		
		EndIf
	EndIf

EndIf
Return .T.


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ FA600Test³ Autor ³ Wagner Xavier         ³ Data ³ 05/04/93 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Teste da emiss„o do Boleto                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ FA600test                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FA600TEST()  //NAO MUDAR PARA STATIC POIS E CHAMADA DO RDMAKE IMPRBOL.PRW

Local nOpca:=0
Local aSays:={}, aButtons:={},cCadastro := ""

AADD(aSays,OemToAnsi( STR0004 ) )  //"Antes de iniciar a impress„o, verifique se o formul rio continuo est  ajustado."
AADD(aSays,OemToAnsi( STR0005 ) )  //"O teste ser  impresso na coluna de local de pagamento."
AADD(aSays,OemToAnsi( STR0006 ) )  //"Clique no botÆo impressora para teste de posicionamento."
AADD(aSays,OemToAnsi( STR0007 ) )  //"Formul rio posicionado corretamente ?"
AADD(aButtons, { 1,.T.,{|o| nOpca:= 1,o:oWnd:End()}} )
AADD(aButtons, { 6,.T.,{|o| nOpca:= 0,CHECKIMP() }} )

FormBatch( cCadastro, aSays, aButtons )

Return .T.

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ CHECKIMP ³ Autor ³ Marcos Patrico        ³ Data ³ 20/12/95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime um caracter no Boleto                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ CHECKIMP                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
STATIC Function CHECKIMP()

Set Device to Printer
@ PROW(),PCOL() PSAY "*"
Set Device To Screen

Return .T.


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³RetSitua  ³ Autor ³ Pilar Sanchez         ³ Data ³ 02/08/94 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Retorna a Situa‡„o do Titulo                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³FINR600                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function RetSitua( cSitua ) //NAO MUDAR PARA STATIC POIS E CHAMADA DO RDMAKE IMPRBOL.PRW
Local cRetorna

Do Case
	Case cSitua $ " 0"
		cRetorna := "CART"
	Case cSitua == "1"
		cRetorna := "SIMPL"
	Case cSitua == "2"
		cRetorna := "DESC"
	Case cSitua == "3"
		cRetorna := "CAUC"
	Case cSitua == "4"
		cRetorna := "VINC"
	Case cSitua == "5"
		cRetorna := "ADVO"
	Case cSitua == "6"
		cRetorna := "JUDI"
	OtherWise
		cRetorna := ""
EndCase		

Return cRetorna


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ PrintField³ Autor ³ Vin¡cius Barreira    ³ Data ³ 11.08.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Imprime os campos dos boletos sob crit‚rios.               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PrintField( nLi,nlinha,nColuna,uTexto,cPicture )  //NAO MUDAR PARA STATIC FUNC
                                                            //CHAMADA RDMAKE IMPRBOL.PRW
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso a linha ou a coluna n„o tenha sido definido, n„o se imprime   ³
//³ o campo em quest„o.                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nLinha < 0 .Or. nColuna < 0
	Return Nil
Endif

If	ValType(cPicture) == "C"
	@ nLi+nLinha,nColuna PSAY uTexto Picture cPicture
Else
	@ nLi+nLinha,nColuna PSAY uTexto
Endif		

Return Nil

/*/{Protheus.doc} SX1ImpBol
	Função para criar os perguntes do boleto

@author Bruno Akyo Kubagawa
@since 21/02/2014
*/
Function SX1ImpBol()
Local aPerg := {;
	{"IMPBOL","01",STR0009,STR0009,STR0009,"mv_ch1","C",Len(SE1->E1_NUM),0,0,"G","","mv_par01","","","","      ","","","","","","","","","","","","","","","","","","","","",""},;
	{"IMPBOL","02",STR0010,STR0010,STR0010,"mv_ch2","C",Len(SE1->E1_NUM),0,0,"G","","mv_par02","","","",Replicate("Z",Len(SE1->E1_NUM)),"","","","","","","","","","","","","","","","","","","","",""},;
	{"IMPBOL","03",STR0011,STR0011,STR0011,"mv_ch3","C",Len(SE1->E1_PARCELA),0,0,"G","","mv_par03","","","","      ","","","","","","","","","","","","","","","","","","","","",""},;
	{"IMPBOL","04",STR0012,STR0012,STR0012,"mv_ch4","C",Len(SE1->E1_PARCELA),0,0,"G","","mv_par04","","","",Replicate("Z",Len(SE1->E1_PARCELA)),"","","","","","","","","","","","","","","","","","","","",""},;
	{"IMPBOL","05",STR0013,STR0013,STR0013,"mv_ch5","C",Len(SE1->E1_TIPO),0,0,"G","","mv_par05","","","","      ","","","","","","","","","","","","","","","","","","","","",""},;
	{"IMPBOL","06",STR0014,STR0014,STR0014,"mv_ch6","C",Len(SE1->E1_TIPO),0,0,"G","","mv_par06","","","",Replicate("Z",Len(SE1->E1_TIPO)),"","","","","","","","","","","","","","","","","","","","",""},;
	{"IMPBOL","07",STR0015,STR0015,STR0015,"mv_ch7","C",Len(SE1->E1_PESSOA),0,0,"G","","mv_par07","","","","      ","","","","","","","","","","","","","","","","","","","","",""},;
	{"IMPBOL","08",STR0016,STR0016,STR0016,"mv_ch8","C",Len(SE1->E1_PESSOA),0,0,"G","","mv_par08","","","",Replicate("Z",Len(SE1->E1_PESSOA)),"","","","","","","","","","","","","","","","","","","","",""},;
	{"IMPBOL","09",STR0017,STR0017,STR0017,"mv_ch9","C",Len(SE1->E1_SERIE),0,0,"G","","mv_par09","","","","      ","","","","","","","","","","","","","","","","","","","","",""},;
	{"IMPBOL","10",STR0018,STR0018,STR0018,"mv_cha","C",Len(SE1->E1_SERIE),0,0,"G","","mv_par10","","","",Replicate("Z",Len(SE1->E1_SERIE)),"","","","","","","","","","","","","","","","","","","","",""},;
	{"IMPBOL","11",STR0019,STR0019,STR0019,"mv_chb","N",1,0,1,"C","","mv_par11","","","",'&GetMv("MV_MOEDA1")',"","","","",'&GetMv("MV_MOEDA2")',"","","","",'&GetMv("MV_MOEDA3")',"","","","",'&GetMv("MV_MOEDA4")',"","","","",'&GetMv("MV_MOEDA5")',""},;
	{"IMPBOL","12",STR0008,STR0008,STR0008,"mv_chc","C",Len(SAD->AD_COD),0,0,"G","","mv_par12","","","","","","","","","","","","","","","","","","","","","","","","","SAD"},;
	{"IMPBOL","13",STR0020,STR0020,STR0020,"mv_chd","N",1,0,1, "C","" ,"mv_par13","Sim","Sim","Sim","","","Nao","Nao","Nao","","","","","","","","","","","","","","","","",""},;
	{"IMPBOL","14",STR0021,STR0021,STR0021,"mv_che","N",1,0,1, "C","" ,"mv_par14","1","1","1","","","2","2","2","","","3","3","3","","","","","","","","","","","",""};
	} //"Modelo Boleto   ?"
			
CreateSX1(aPerg)
Pergunte("IMPBOL",.F.)
Return