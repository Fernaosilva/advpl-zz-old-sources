#INCLUDE "MATR913.CH"
#DEFINE CHRCOMP If(aReturn[4]==1,15,18)
  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ MATR913  ³ Autor ³ Eduardo Ju	        ³ Data ³ 02.06.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Mapas de Controle de Produtos Quimicos                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Matr913()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿               
//³Define Variaveis                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local Titulo  := STR0001 //"Mapas de Controle de Produtos Quimicos"             
Local cDesc1  := STR0002 //"Este programa ira imprimir o Controle e Fiscalizacao"  
Local cDesc2  := STR0003 //"sobre Produtos Quimicos que possam ser utilizados   "  
Local cDesc3  := STR0004 //"como materia-prima"                                   

Local cAlias  := "SD1"  // Alias utilizado na Filtragem
Local lDic    := .F. 	// Habilita/Desabilita Dicionario
Local lComp   := .F. 	// Habilita/Desabilita o Formato Comprimido/Expandido
Local lFiltro := .F. 	// Habilita/Desabilita o Filtro
Local wnrel   := "MATR913"  // Nome do Arquivo utilizado no Spool
Local nomeprog:= "MATR913"  // nome do programa

Private Tamanho := "G" // P/M/G
Private Limite  := 220 // 80/132/220
Private aOrdem  := {}  // Ordem do Relatorio
Private cPerg   := "MTR913"  // Pergunta do Relatorio
Private aReturn := { STR0005, 1,STR0006, 1, 2, 1, "",1 } //"Zebrado"###"Administracao"
						//[1] Reservado para Formulario
						//[2] Reservado para N§ de Vias
						//[3] Destinatario
						//[4] Formato => 1-Comprimido 2-Normal
						//[5] Midia   => 1-Disco 2-Impressora
						//[6] Porta ou Arquivo 1-LPT1... 4-COM1...
						//[7] Expressao do Filtro
						//[8] Ordem a ser selecionada
						//[9]..[10]..[n] Campos a Processar (se houver)

Private lEnd     := .F. // Controle de cancelamento do relatorio
Private nPagina  := 1   // Contador de Paginas
Private nLastKey := 0   // Controla o cancelamento da SetPrint e SetDefault
Private nModelo := 0

/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Variaveis utilizadas para parametros    		³
//³mv_par01		// Data Inicial?                ³
//³mv_par02		// Data Final?                  ³
//³mv_par03		// Do Grupo?                    ³
//³mv_par04		// Ate o Grupo?                 ³
//³mv_par05		// Nome do Responsavel?         ³
//³mv_par06		// CPF do Responsavel?          ³
//³mv_par07		// RG/Org. Exp. do Responsavel? ³
//³mv_par08		// UF do Responsavel?           ³
//³mv_par09   	// CLF?                     	³
//³mv_par10   	// Atividade?               	³
//³mv_par11   	// Observacao?              	³
//³mv_par12   	// Modelo do Mapa?          	³
//³				1- Anexo XI-A               	³
//³				2- Anexo XI-B               	³
//³				3- Anexo XI-C               	³
//³				4- Anexo XI-D               	³
//³				5- Anexo XI-E               	³
//³mv_par13   	// Imprime Anexo XI-G ?     	³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/
Pergunte(cPerg,.F.)      

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Envia para a SetPrinter                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel:=SetPrint(cAlias,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,lDic,aOrdem,lComp,Tamanho,lFiltro)
If ( nLastKey==27 )
	dbSelectArea(cAlias)
	dbSetOrder(1)
	dbClearFilter()
	Return
Endif
SetDefault(aReturn,cAlias)
If ( nLastKey==27 )
	dbSelectArea(cAlias)
	dbSetOrder(1)
	dbClearFilter()
	Return
Endif

RptStatus({|lEnd| ImpDet(@lEnd,wnRel,cAlias,nomeprog,Titulo)},Titulo)

Return(.T.)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Program   ³ ImpDet   ³ Autor ³ Eduardo Ju            ³ Data ³02.06.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Controle de Fluxo do Relatorio.                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function ImpDet(lEnd,wnrel,cAlias,nomeprog,Titulo)

Local aTRBs		:= {}

Local cPerg		:= "MAPAS"
Local cGrpDe    := ""
Local cGrpAte   := ""
Local cProdDe	:= ""
Local cProdAte	:= ""
Local cCPF      := ""
Local cRG       := ""
Local cCLF      := ""
Local cAtividade:= ""                                  
Local cObs      := ""

Local dDtIni	:= cTod("//")
Local dDtFim	:= cTod("//")

Local li  		:= 100 // Contador de Linhas
Local lImp		:= .F. // Indica se algo foi impresso

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Recebe os valores dos Parametros                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dDtIni		:= mv_par01
dDtFim		:= mv_par02
cGrpDe 		:= mv_par03
cGrpAte		:= mv_par04
cProdDe		:= ""
cProdAte	:= Replicate("Z",TamSX3("B1_COD")[01])
cCPF      	:= mv_par06
cRG       	:= Alltrim(mv_par07)+"-"+mv_par08
cCLF      	:= mv_par09
cAtividade	:= mv_par10
cObs      	:= mv_par11
cRespon		:= mv_par05
nImpAnXI     := mv_par13                                                          

// Modelo a ser impresso
If nImpAnXI == 1       
	nModelo := mv_par12
Else //Anexo XI-G
	nModelo := 6
Endif	

If !(Pergunte(cPerg,.T.))
	Return (.F.)
EndIf     

If nModelo == 1	
	cProdDe := mv_par16
	cProdAte := mv_par17	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera arquivos temporarios                                               ³ 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTRBs := MapasArqs(dDtIni,dDtFim)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Gera arquivos de estoque                                                ³ 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MapasEst(1,dDtIni,dDtFim,cGrpDe,cGrpAte,cProdDe,cProdAte)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Processa Entradas                                                       ³ 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MapasMov("E",.T.,dDtIni,dDtFim,cGrpDe,cGrpAte,cProdDe,cProdAte)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Processa Saidas                                                         ³ 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MapasMov("S",.T.,dDtIni,dDtFim,cGrpDe,cGrpAte,cProdDe,cProdAte)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Processa Outras Informacoes                                             ³ 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MapasMov("O",.T.,dDtIni,dDtFim,cGrpDe,cGrpAte,cProdDe,cProdAte)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Exclui arquivos de estoque gerados                                      ³ 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MapasEst(2,dDtIni,dDtFim,cGrpDe,cGrpAte,cProdDe,cProdAte)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Executa relatorio conforme modelo selecionado pelo Usuario   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//RptStatus({|lEnd| R913Impr(@lEnd,wnRel,cAlias,Tamanho,nModelo,cCPF,cRG,cCLF,cAtividade,cObs,cRespon)},titulo)  
R913Impr(@lEnd,wnRel,cAlias,Tamanho,nModelo,cCPF,cRG,cCLF,cAtividade,cObs,cRespon)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Exclui arquivos temporarios criados                                     ³ 
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MapasDel(aTRBs)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura Ambiente                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Set Device To Screen
Set Printer To
If ( aReturn[5] = 1 )
	dbCommitAll()
	OurSpool(wnrel)
Endif
MS_FLUSH()
Return(.T.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³R913Impr  ³ Autor ³ Mary C. Hergert       ³ Data ³09/01/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Imprime os anexos do relatorio de Produtos Quimicos Contro- ³±±
±±³          ³lados atraves dos temporarios carregados no fonte Mapas.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ExpL1 = Controle de interrupcao pelo usuario                ³±±
±±³          ³ExpC2 = Nome do arquivo em spool                            ³±±
±±³          ³ExpC3 = Alias principal                                     ³±±
±±³          ³ExpC4 = Tamenho do relatorio (PMG)                          ³±±
±±³          ³ExpN5 = Modelo escolhido nas perguntas da rotina            ³±±
±±³          ³ExpC6 = CPF do responsavel pela empresa                     ³±±
±±³          ³ExpC7 = RG do responsavel pela empresa                      ³±±
±±³          ³ExpC8 = Numero do cetificado de licenca de funcionamento    ³±±
±±³          ³ExpC9 = Atividade principal da empresa                      ³±±
±±³          ³ExpCa = Observacoes gerais a serem impressas                ³±±   
±±³          ³ExpCb = Responsavel pelas informacoes                       ³±±   
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Matr913                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R913Impr(lEnd,wnRel,cAlias,Tamanho,nModelo,cCPF,cRG,cCLF,cAtividade,cObs,cRespon) 

Local aL		:= Array(121)
Local aDados	:= Array(28)

Local cGrupo	:= ""
Local cMesAno	:= ""
Local cCPFCGC 	:= ""
Local cCliefor	:= ""
Local cCGCTransp:= ""
Local cDia		:= ""
Local cPais		:= ""
Local cES		:= ""

Local nLin		:= 0
Local aImprime  :={}   
Local nPos		:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime Anexo XI-A³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nModelo == 1
   dbSelectArea("TPF")
   TPF->(DBSetOrder(2)) 
   dbSelectArea("TSP")
   TSP->(DBSetOrder(1))  
	
	aL := Array(121)
	R913LayOut(aL)
	dbSelectArea("TPR")
	TPR->(dbGotop())
	SetRegua(TPR->(LastRec()))
	
	While !TPR->(Eof()) .And. !lEnd

		IncRegua()
		If Interrupcao(@lEnd)
			Loop
		Endif
                                                                                                             
		cGrupo := TPR->GRUPO
		cMesAno:= Strzero(Month(TPR->EMISS),2)+"/"+Strzero(Year(TPR->EMISS),4)
		
		If nLin==0
			R913Cabec(aL,@nLin,@nPagina,cMesAno,cCLF,cGrupo,cAtividade)	
		Endif                  
	  
		aDados[01] := Transform(TPR->NCM,"@R 9999.99.99")
		aDados[02] := SubStr(TPR->DESCR_PROD,1,30)
		aDados[03] := Transform(TPR->CONCENT,"@R 999.99")
	   	aDados[04] := Transform(TPR->DENSID,"@R 999.99")
		aDados[05] := TPR->QT_EST_ANT
		aDados[06] := TPR->QT_PRODUZ
		aDados[07] := TPR->QT_TRANSF  
		aDados[08] := TPR->QT_UTILIZ    
		aDados[09] := TPR->QT_COMPRAS 
		aDados[10] := TPR->QT_VENDAS  
		aDados[11] := TPR->QT_RECICLA 
		aDados[12] := TPR->QT_REAPROV
		aDados[13] := TPR->QT_IMPORT
		aDados[14] := TPR->QT_EXPORT 
		aDados[15] := TPR->QT_PERDAS   
		aDados[16] := TPR->QT_EVAPORA  
		aDados[17] := TPR->QT_ENT_DIV   
		aDados[18] := TPR->QT_SAI_DIV 
		aDados[19] := TPR->QT_EST_ATU   
		aDados[20] := TPR->UN	
		
		FmtLin({},aL[17],,,@nLin) 
		FmtLin({aDados[1],aDados[2],aDados[3],aDados[4]},aL[18],,,@nLin)
		FmtLin({},aL[19],,,@nLin) 
		FmtLin({aDados[5],aDados[6],aDados[7],aDados[8]},aL[20],,,@nLin)
		FmtLin({},aL[21],,,@nLin) 
		FmtLin({aDados[9],aDados[10],aDados[11],aDados[12]},aL[22],,,@nLin)
		FmtLin({},aL[23],,,@nLin) 	
		FmtLin({aDados[13],aDados[14],aDados[15],aDados[16]},aL[24],,,@nLin)
		FmtLin({},aL[25],,,@nLin) 
		FmtLin({aDados[17],aDados[18],aDados[19],aDados[20]},aL[26],,,@nLin)
		FmtLin({},aL[27],,,@nLin)
  
		If TPF->(MsSeek(TPR->COD_PROD))  
			Do While !TPF->(Eof()).And. Alltrim(TPF->CODIGO) == Alltrim(TPR->CODPESQ)
			      aDados[21]:= Transform(TPF->NCM,"@R 9999.99.99") // NCM Prod Final
			      aDados[22]:= TPF->CODPESQ   						// Prod Final
			      aDados[23]:= TPF->QTDE   							// Quantidade
			      aDados[24]:= Transform(TPF->DENSID,"@R 999.99") 	// Densidade
			      aDados[25]:= TPF->UN        					    // Unidade   			      
			      If nLin >= 69 
					R913Cabec(aL,@nLin,@nPagina,cMesAno,cCLF,cGrupo,cAtividade)	 
				  EndIf		
				//Imprime
				 FmtLin({aDados[21],aDados[22],aDados[23],aDados[24],aDados[25]},aL[28],,,@nLin)
			     If TSP->(MsSeek(TPF->CODPESQ))
				     Do While !TSP->(Eof()) .And. TSP->CODPESQ == TPF->CODPESQ .And. TPF->CODIGO == TPR->CODPESQ     				     
				          nPos:= Ascan(aImprime,{|x| x==TSP->CODIGO})
				          IF  nPos == 0   
						      aDados[26]:= Transform(TSP->NCM,"@R 9999.99.99")      //NCM Substancia
						      aDados[27]:= SubStr(TSP->DESCR_PROD,1,30)             //Descricao Substancia
						      aDados[28]:= Transform(TSP->CONCENT,"@R 999.99")      //Concentracao
						      //Imprime
						      FmtLin({},al[30],,,@nLin)	  
						      FmtLin({aDados[26], aDados[27], aDados[28]},al[31],,,@nLin)
						      FmtLin({},al[32],,,@nLin)        					              
						      AADD(aImprime,TSP->CODIGO)
						   Endif   
					  	TSP->(dbSkip())          
				      EndDo
				      aImprime:= {}     
			      EndIf  
			   TPF->(DbSkip())
			EndDo
		EndIf    
		TPR->(dbSkip())
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime Rodape do Relatorio                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If TPR->(Eof())
			If nLin >= 69 
				R913Cabec(aL,@nLin,@nPagina,cMesAno,cCLF,cGrupo,cAtividade)
				FmtLin({},aL[34],,,@nLin)
				FmtLin({},aL[35],,,@nLin)
				FmtLin({cObs,cRespon,cCPF},aL[36],,,@nLin)
				FmtLin({},aL[37],,,@nLin)
				FmtLin({},aL[38],,,@nLin)
				FmtLin({cRg},aL[39],,,@nLin)
				FmtLin({},aL[40],,,@nLin)
				nPagina++
			Else
				FmtLin({},aL[34],,,@nLin)
				FmtLin({},aL[35],,,@nLin)
				FmtLin({cObs,cRespon,cCPF},aL[36],,,@nLin)
				FmtLin({},aL[37],,,@nLin)
				FmtLin({},aL[38],,,@nLin)
				FmtLin({cRg},aL[39],,,@nLin)
				FmtLin({},aL[40],,,@nLin)
				nPagina++ 	 
			EndIf		
		Endif
		If nLin > 58
			FmtLin({},al[33],,,@nLin)
			nLin:= 0
		EndIf		
	EndDo 

Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime Anexo XI-B³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nModelo == 2

	aL := Array(121)
	R913LayOut(aL)
	dbSelectArea("TMV")
	TMV->(dbGotop())
	SetRegua(TMV->(LastRec()))
	While !TMV->(Eof()) .And. !lEnd
	
		IncRegua()
		If Interrupcao(@lEnd)
			Loop
		Endif
		
		cGrupo 		:= TMV->GRUPO
		cMesAno		:= Strzero(Month(TMV->EMISS),2)+"/"+Strzero(Year(TMV->EMISS),4)
		cCPFCGC 	:= Transform(TMV->CNPJ_CF,PicPesFJ(Iif(Len(Alltrim(TMV->CNPJ_CF)) < 14,"F","J")))
		cCliefor	:= TMV->CLIEFOR
		cCGCTransp 	:= Transform(TMV->CNPJ_T,PicPesFJ(Iif(Len(alltrim(TMV->CNPJ_T)) < 14,"F","J")))
		cDia		:= Strzero(Day(TMV->EMISS),2)

		If nLin==0
			R913Cabec(aL,@nLin,@nPagina,cMesAno,cDia,cCPFCGC,cCliefor)	
		Endif                  
	  
		aDados[01] 	:= cDia
		aDados[02] 	:= TMV->CFOP
		aDados[03] 	:= Transform(TMV->NCM,"@R 9999.99.99")
		aDados[04] 	:= SubStr(TMV->DESCR_PROD,1,30)
	   	aDados[05] 	:= Transform(TMV->CONCENT,"@R 999.99")
		aDados[06] 	:= Transform(TMV->QTDE,"@R 99999999.99")
	   	aDados[07] 	:= SubStr(TMV->UN,1,2)
		aDados[08] 	:= SubStr(TMV->NFISCAL,1,TamSX3("F2_DOC")[1]) 
	   	aDados[09]	:= cCPFCGC
		aDados[10]	:= cCGCTransp
		
		FmtLin(@aDados,aL[45],,,@nLin)
		
		TMV->(dbSkip())
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime Rodape do Relatorio                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		If TMV->(Eof())
			If nLin >= 51 
				FmtLin({},aL[46],,,@nLin)
				R913Cabec(aL,@nLin,@nPagina,cMesAno,cDia,cCPFCGC,cCliefor)
				FmtLin({},aL[47],,,@nLin)
				FmtLin({},aL[48],,,@nLin)
				FmtLin({},aL[49],,,@nLin) 
				FmtLin({cObs,cRespon,cCPF},aL[50],,,@nLin)
				FmtLin({},aL[51],,,@nLin)
				FmtLin({},aL[52],,,@nLin)
				FmtLin({cRg},aL[53],,,@nLin)
				FmtLin({},aL[54],,,@nLin)
				nPagina++
			Else
				FmtLin({},aL[46],,,@nLin)
				FmtLin({},aL[47],,,@nLin)
				FmtLin({},aL[48],,,@nLin)
				FmtLin({},aL[49],,,@nLin) 
				FmtLin({cObs,cRespon,cCPF},aL[50],,,@nLin)
				FmtLin({},aL[51],,,@nLin)
				FmtLin({},aL[52],,,@nLin)
				FmtLin({cRg},aL[53],,,@nLin)
				FmtLin({},aL[54],,,@nLin)
				nPagina++
			EndIf				
		Endif
		If nLin > 58
			FmtLin({},aL[46],,,@nLin)
			nLin:= 0
		EndIf		
	EndDo

Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime Anexo XI-C³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nModelo == 3

	aL := Array(121)
	R913LayOut(aL)
	dbSelectArea("TIE")
	TIE->(dbGotop())
	SetRegua(TIE->(LastRec()))

	While !TIE->(Eof()) .And. !lEnd

		IncRegua()
		If Interrupcao(@lEnd)
			Loop
		Endif
	
		cMesAno		:= Strzero(Month(TIE->EMISS),2)+"/"+Strzero(Year(TIE->EMISS),4)
		cCGCTransp 	:= Transform(TIE->CNPJ_T,PicPesFJ(Iif(Len(alltrim(TIE->CNPJ_T)) < 14,"F","J")))
		cIE 		:= TIE->IMP_EXP
		cLiRe		:= TIE->LI_RE
			
		// Verifica o nome do pais
		SYA->(dbSetOrder(1))
		SYA->(MsSeek(xFilial("SYA")+TIE->PAIS))
		cPais := SYA->YA_DESCR
			
		If nLin==0
			R913Cabec(aL,@nLin,@nPagina,cMesAno,cIE,cLiRe,cCGCTransp)	
		Endif                  
	  
		aDados[01] := TIE->IMP_EXP
		aDados[02] := Transform(TIE->NCM,"@R 9999.99.99")
		aDados[03] := SubStr(TIE->DESCR_PROD,1,30)
	   	aDados[04] := Transform(TIE->CONCENT,"@R 999.99")
		aDados[05] := Transform(TIE->QTDE,"@R 99999999.99")
	   	aDados[06] := SubStr(TIE->UN,1,2)
	   	aDados[07] := TIE->LI_RE
		aDados[08] := SubStr(TIE->NFISCAL,1,TamSX3("F2_DOC")[1])
		aDados[09] := SubStr(TIE->NOME_IE,1,40)
	   	aDados[10] := SubStr(cPais,1,25)
		aDados[11] := cCGCTransp
		
		FmtLin(@aDados,aL[64],,,@nLin)
		
		TIE->(dbSkip())
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime Rodape do Relatorio                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If TIE->(Eof())
			If nLin >= 51
				FmtLin({},aL[65],,,@nLin)
				R913Cabec(aL,@nLin,@nPagina,cMesAno,cIE,cLiRe,cCGCTransp)
				FmtLin({},aL[66],,,@nLin)
				FmtLin({},aL[67],,,@nLin)
				FmtLin({},aL[68],,,@nLin) 
				FmtLin({cObs,cRespon,cCPF},aL[69],,,@nLin)
				FmtLin({},aL[70],,,@nLin)
				FmtLin({},aL[71],,,@nLin)
				FmtLin({cRg},aL[72],,,@nLin)
				FmtLin({},aL[73],,,@nLin)
				nPagina++
			Else
				FmtLin({},aL[65],,,@nLin)
				FmtLin({},aL[66],,,@nLin)
				FmtLin({},aL[67],,,@nLin)
				FmtLin({},aL[68],,,@nLin) 
				FmtLin({cObs,cRespon,cCPF},aL[69],,,@nLin)
				FmtLin({},aL[70],,,@nLin)
				FmtLin({},aL[71],,,@nLin)
				FmtLin({cRg},aL[72],,,@nLin)
				FmtLin({},aL[73],,,@nLin)
				nPagina++	
			EndIf		
		Endif
		If nLin > 58
			FmtLin({},aL[65],,,@nLin)
			nLin:= 0
		EndIf		
	EndDo

Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime Anexo XI-D³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nModelo == 4

	aL := Array(121)
	R913LayOut(aL)
	dbSelectArea("TAM")
	TAM->(dbGotop())
	SetRegua(TAM->(LastRec()))
	
	While !TAM->(Eof()) .And. !lEnd

		IncRegua()
		If Interrupcao(@lEnd)
			Loop
		Endif

		cMesAno	:= Strzero(Month(TAM->EMISS),2)+"/"+Strzero(Year(TAM->EMISS),4)
		cCPFCGC	:= Transform(TAM->CNPJ,PicPesFJ(Iif(Len(Alltrim(TAM->CNPJ)) < 14,"F","J")))		
		
		If nLin==0
			R913Cabec(aL,@nLin,@nPagina,cMesAno)	
		Endif                  
			
		aDados[1] := Transform(TAM->NCM,"@R 9999.99.99")
		aDados[2] := SubStr(TAM->DESCR_PROD,1,30)
	   	aDados[3] := Transform(TAM->CONCENT,"@R 999.99") 
	   	aDados[4] := SubStr(TAM->UN,1,2)
	   	aDados[5] := TAM->QT_EST_ANT
	   	aDados[6] := TAM->QT_EST_ATU
		aDados[7] := cCPFCGC
		
		FmtLin(@aDados,aL[83],,,@nLin)
		
		TAM->(dbSkip())
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime Rodape do Relatorio                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Eof()
			If nLin >= 51
				FmtLin({},aL[84],,,@nLin)
				R913Cabec(aL,@nLin,@nPagina,cMesAno)
				FmtLin({},aL[85],,,@nLin)
				FmtLin({},aL[86],,,@nLin)
				FmtLin({},aL[87],,,@nLin) 
				FmtLin({cObs,cRespon,cCPF},aL[88],,,@nLin)
				FmtLin({},aL[89],,,@nLin)
				FmtLin({},aL[90],,,@nLin)
				FmtLin({cRg},aL[91],,,@nLin)
				FmtLin({},aL[92],,,@nLin)
				nPagina++
			Else
				FmtLin({},aL[84],,,@nLin)
				FmtLin({},aL[85],,,@nLin)
				FmtLin({},aL[86],,,@nLin)
				FmtLin({},aL[87],,,@nLin) 
				FmtLin({cObs,cRespon,cCPF},aL[88],,,@nLin)
				FmtLin({},aL[89],,,@nLin)
				FmtLin({},aL[90],,,@nLin)
				FmtLin({cRg},aL[91],,,@nLin)
				FmtLin({},aL[92],,,@nLin)
				nPagina++
			EndIf				
		Endif
		If nLin > 58
			FmtLin({},aL[84],,,@nLin)
			nLin:= 0
		EndIf		
	EndDo
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime Anexo XI-E³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nModelo == 5

	aL := Array(121)
	R913LayOut(aL)
	dbSelectArea("TMA")
	TMA->(dbGotop())
	SetRegua(TMA->(LastRec()))
	
	While !TMA->(Eof()) .And. !lEnd
	
		IncRegua()
		If Interrupcao(@lEnd)
			Loop
		Endif
	
		cMesAno		:= Strzero(Month(TMA->EMISS),2)+"/"+Strzero(Year(TMA->EMISS),4)
		cCPFCGC		:= Transform(TMA->CNPJ,PicPesFJ(Iif(Len(Alltrim(TMA->CNPJ)) < 14,"F","J")))		
		cCGCTransp 	:= Transform(TMA->CNPJ_T,PicPesFJ(Iif(Len(alltrim(TMA->CNPJ_T)) < 14,"F","J")))
		cES 		:= TMA->E_S 
		cClieFor	:= SubStr(TMA->CLIEFOR,1,18)
	
		If nLin==0
			R913Cabec(aL,@nLin,@nPagina,cMesAno,cES,cCPFCGC,cCliefor)	
		Endif                  
	  
		aDados[01] := TMA->DIA
		aDados[02] := cES
		aDados[03] := Transform(TMA->NCM,"@R 9999.99.99")
		aDados[04] := SubStr(TMA->RAZSOC,1,30)
	   	aDados[05] := Transform(TMA->CONCENT,"@R 999.99")
		aDados[06] := Transform(TMA->QTDE,"@R 99999999.99")
	   	aDados[07] := SubStr(TMA->UN,1,2)
		aDados[08] := SubStr(TMA->NFISCAL,1,TamSX3("F2_DOC")[1])
	   	aDados[09] := cCPFCGC
		aDados[10] := cCGCTransp
		
		FmtLin(@aDados,aL[102],,,@nLin)
		
		TMA->(dbSkip())
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime Rodape do Relatorio                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If TMA->(Eof())
			If nLin >= 51
				FmtLin({},aL[103],,,@nLin)
				R913Cabec(aL,@nLin,@nPagina,cMesAno,cES,cCPFCGC,cCliefor)
				FmtLin({},aL[104],,,@nLin)
				FmtLin({},aL[105],,,@nLin)
				FmtLin({},aL[106],,,@nLin) 
				FmtLin({cObs,cRespon,cCPF},aL[107],,,@nLin)
				FmtLin({},aL[108],,,@nLin)
				FmtLin({},aL[109],,,@nLin)
				FmtLin({cRg},aL[110],,,@nLin)
				FmtLin({},aL[111],,,@nLin)
				nPagina++
			Else
				FmtLin({},aL[103],,,@nLin)
				FmtLin({},aL[104],,,@nLin)
				FmtLin({},aL[105],,,@nLin)
				FmtLin({},aL[106],,,@nLin) 
				FmtLin({cObs,cRespon,cCPF},aL[107],,,@nLin)
				FmtLin({},aL[108],,,@nLin)
				FmtLin({},aL[109],,,@nLin)
				FmtLin({cRg},aL[110],,,@nLin)
				FmtLin({},aL[111],,,@nLin)
				nPagina++
			Endif		
		Endif
		If nLin > 58
			FmtLin({},aL[103],,,@nLin)
			nLin:= 0
		EndIf		
	EndDo
	
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime Anexo XI-G³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nModelo == 6

	aL := Array(130)
	R913LayOut(aL)

	dbSelectArea("TRE")
	TRE->(dbGotop())
	SetRegua(TRE->(LastRec()))
	
	While !TRE->(Eof()) .And. !lEnd
	
		IncRegua()
	
		If Interrupcao(@lEnd)
			Loop
		Endif
	
		cMesAno		:= Strzero(Month(TRE->EMISS),2)+"/"+Strzero(Year(TRE->EMISS),4)
		cCPFCGC		:= Transform(TRE->CNPJ_CF,PicPesFJ(Iif(Len(Alltrim(TRE->CNPJ_CF)) < 14,"F","J")))		
		cES 		:= TRE->E_S 
		cClieFor	:= SubStr(TRE->CLIEFOR,1,18)
	
		If nLin==0
			R913Cabec(aL,@nLin,@nPagina,cMesAno,cES,cCPFCGC,cCliefor)	
		Endif                  
	  
		aDados[1] := Transform(TRE->NCM,"@R 9999.99.99")
		aDados[2] := Left(TRE->DESCR_PROD,30)
		aDados[3] := Transform(TRE->CONCENT,"@R 999.99")
	    aDados[4] := Left(TRE->UN,2)
		aDados[5] := Transform(TRE->QTDE,"@R 99999999.99")
	    aDados[6] := TRE->DESTINA
		
		FmtLin(@aDados,aL[121],,,@nLin)
		FmtLin({},aL[122],,,@nLin)
			
		TRE->(dbSkip())
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Imprime Rodape do Relatorio                                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If TRE->(Eof())
			If nLin >= 51
				R913Cabec(aL,@nLin,@nPagina,cMesAno,cES,cCPFCGC,cCliefor)
				FmtLin({},aL[123],,,@nLin)
				FmtLin({},aL[124],,,@nLin)
				FmtLin({},aL[125],,,@nLin) 
				FmtLin({cObs},aL[126],,,@nLin)
				FmtLin({},aL[127],,,@nLin)
				FmtLin({},aL[128],,,@nLin)
				FmtLin({},aL[129],,,@nLin)
				FmtLin({},aL[130],,,@nLin)
				nPagina++
			Else
				FmtLin({},aL[123],,,@nLin)
				FmtLin({},aL[124],,,@nLin)
				FmtLin({},aL[125],,,@nLin) 
				FmtLin({cObs},aL[126],,,@nLin)
				FmtLin({},aL[127],,,@nLin)
				FmtLin({},aL[128],,,@nLin)
				FmtLin({},aL[129],,,@nLin)
				FmtLin({},aL[130],,,@nLin)
				nPagina++
			Endif		
		Endif
		If nLin > 58
			nLin:= 0
		EndIf		
	EndDo
Endif

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ R913LayOut   ³Autor ³ Eduardo Ju           ³Data³ 02.06.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Armazena LayOut Mapa de Movimentacao de Produtos Quimicos  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR913                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function R913LayOut(aL)

//           1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
// 01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
         
If nImpAnXI = 1
	If nModelo = 1 //Anexo XI-A
		al[01]:= STR0008 //"                                                                                   Mapa de Controle Geral de Produtos Quimicos                                                                               Pag.: #### "
		al[02]:= STR0009 //"                                                                                                                                                                                                                        "              
		al[03]:= STR0010 //"+----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+"
		al[04]:= STR0011 //"|                                                                                                 1 - Dados da Empresa                                                                                                 |" 
		al[05]:= STR0012 //"+--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+-------------------+"
		al[06]:= STR0013 //"|Razao Social: ########################################################                                                                                                                            |Mes/Ano: #######   |"
		al[07]:= STR0014 //"+----------------------------------------------------------------------------------------------------+---------------------------------------------------------------------------------------------+-------------------+"
		al[08]:= STR0015 //"|CNPJ: #################                                                                             |CLF: #######                                                                                 |Grupo: #######     |"
		al[09]:= STR0016 //"+----------------------------------------------------------------------------------------------------+---------------------------------------------------------------------------------------------+-------------------+"
		al[10]:= STR0017 //"|Atividade: ########################################                                                                                                                                               |CNAE: #######      |"	
		al[11]:= STR0018 //"+--------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+-------------------+"
		al[12]:= STR0019 //"                                                                                                                                                                                                                        "              
		al[13]:= STR0020 //"+----------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------------+"
		al[14]:= STR0021 //"|                                                                                             2 - Demonstrativo Geral                                                                                                  |" 
		al[15]:= STR0022 //"+------------------------------------------------------+------------------------------------------------------+------------------------------------------------------+-------------------------------------------------+"
		al[16]:= STR0023 //"                                                                                                                                                                                                                        "              
		al[17]:= STR0024 //"+------------------------------------------------------+------------------------------------------------------+------------------------------------------------------+-------------------------------------------------+"
		al[18]:= STR0025 //"|Codigo: ##########                                    |Nome: ##############################                  |Concentracao em %: #####                              |Densidade: #####                                 |"
		al[19]:= STR0026 //"+------------------------------------------------------+------------------------------------------------------+------------------------------------------------------+-------------------------------------------------+"
		al[20]:= STR0027 //"|Estoque Anterior:                   ################# |Producao:                           ################# |Transformacao:                      ################# |Utilizacao:                    ################# |"
		al[21]:= STR0028 //"+------------------------------------------------------+------------------------------------------------------+------------------------------------------------------+-------------------------------------------------+"
		al[22]:= STR0029 //"|Compras:                            ################# |Vendas:                             ################# |Reciclagem:                         ################# |Reaproveitamento:              ################# |"
		al[23]:= STR0030 //"+------------------------------------------------------+------------------------------------------------------+------------------------------------------------------+-------------------------------------------------+"
		al[24]:= STR0031 //"|Importacao:                         ################# |Exportacao:                         ################# |Perdas:                             ################# |Evaporacao:                    ################# |"
		al[25]:= STR0032 //"+------------------------------------------------------+------------------------------------------------------+------------------------------------------------------+-------------------------------------------------+"				
		al[26]:= STR0033 //"|Entradas Diversas:                  ################# |Saidas Diveras:                     ################# |Estoque Atual:                      ################# |Unidade: ##                                      |"
		al[27]:= STR0034 //"+------------------------------------------------------+------------------------------------------------------+------------------------------------------------------+-------------------------------------------------+"		         
		al[28]:= STR0035 //"|Cod.NCM.: ##########                                  | Prod.Final: ##############################           | Qtde:  #################                             | Densidade:  #####             Unidade: #####    |"
		al[29]:= STR0036 //"+------------------------------------------------------+------------------------------------------------------+------------------------------------------------------+-------------------------------------------------+"		         
		al[30]:= STR0139 //"|    Cod.NCM.Substancia:           Nome Do Produto:                                                             Concentracao em %:                                                                                     |"
		al[31]:= STR0140 //"|      ##########                     ##############################                                                     #####                                                                                         |"
		al[32]:= STR0141 //"+------------------------------------------------------+------------------------------------------------------+------------------------------------------------------+-------------------------------------------------+"		         
		al[33]:= STR0142 //"                                                                                                                                                                                                                        "              		
		al[34]:= STR0143 //"+--------------------------------------------------------------------------------------------------+------------------------------------------------------------------------+------------------------------------------+"
		al[35]:= STR0037 //"|Observacao                                                                                        |Nome do Responsavel                                                     |CPF                                       |"
		al[36]:= STR0038 //"|#####################################################################                             |########################################                                |##############                            |"
		al[37]:= STR0039 //"|                                                                                                  +------------------------------------------------------------------------+------------------------------------------+
		al[38]:= STR0040 //"|                                                                                                  |Assinatura                                                              |Identidade                                |"
		al[39]:= STR0041 //"|                                                                                                  |                                                                        |#################                         |"
		al[40]:= STR0042 //"+--------------------------------------------------------------------------------------------------+------------------------------------------------------------------------+------------------------------------------+"
	ElseIf nModelo = 2 //Anexo XI-B							
	  	al[36] := STR0043 //"                                                                                     Mapa de Movimentacao de Produtos Quimicos                                                                               Pag.: #### "
		al[37] := STR0044 //"                                                                                                                                                                                                                        "
		al[38] := STR0045 //"+---------------------------------------------------------------------------------------------------------------------------------------------------------------------------+------------------------+-----------------+"
		al[39] := STR0046 //"|Razao Social: ########################################################                                                                                                     |CNPJ: ################# |Mes/Ano: ####### |"
		al[40] := STR0047 //"+---------------------------------------------------------------------------------------------------------------------------------------------------------------------------+------------------------+-----------------+"
		al[41] := STR0048 //"                                                                                                                                                                                                                        "
		al[42] := STR0049 //"+----+-------+-----------+-------------------------------+---------------+-----------------+-------+----------+-------------------+-----------------------------------------+------------------------------------------+"
		al[43] := STR0050 //"|Dia | CFOP  |Codigo NCM |Produto Quimico Controlado     |Concentracao(%)|    Quantidade   | Unid. |N. Fiscal |   CNPJ/CGC        |       Fornecedor ou Adquirente          |             Transportadora               |"   
		al[44] := STR0051 //"+----+-------+-----------+-------------------------------+---------------+-----------------+-------+----------+-------------------+-----------------------------------------+------------------------------------------+"
		al[45] := STR0052 //"| ## |###### |########## |############################## |         ##### | ############### |  ##   | ######   |###################|######################################## |########################################  |"
		al[46] := STR0053 //"+----+-------+-----------+-------------------------------+---------------+-----------------+-------+----------+-------------------+-----------------------------------------+------------------------------------------+"
		al[47] := STR0054 //"                                                                                                                                                                                                                        "
		al[48] := STR0055 //"+--------------------------------------------------------------------------------------------------+------------------------------------------------------------------------+------------------------------------------+"
		al[49] := STR0056 //"|Observacao                                                                                        |Nome do Responsavel                                                     |CPF                                       |"
		al[50] := STR0057 //"|#####################################################################                             |########################################                                |##############                            |"
		al[51] := STR0058 //"|                                                                                                  +------------------------------------------------------------------------+------------------------------------------+
		al[52] := STR0059 //"|                                                                                                  |Assinatura                                                              |Identidade                                |"
		al[53] := STR0060 //"|                                                                                                  |                                                                        |#################                         |"
		al[54] := STR0061 //"+--------------------------------------------------------------------------------------------------+------------------------------------------------------------------------+------------------------------------------+"
	ElseIf nModelo = 3 //Anexo XI-C   
		al[55] := STR0062 //"                                                                          Mapa de Controle de Importacao e Exportacao de Produtos Quimicos                                                                   Pag.: #### "
		al[56] := STR0063 //"                                                                                                                                                                                                                        "
		al[57] := STR0064 //"+------------------------------------------------------------------------------------------------------------------------------------------------------------------------+-------------------------+-------------------+"
		al[58] := STR0065 //"|Razao Social: ########################################################                                                                                                  |CNPJ: #################  |Mes/Ano: #######   |"
		al[59] := STR0066 //"+------------------------------------------------------------------------------------------------------------------------------------------------------------------------+-------------------------+-------------------+"
		al[60] := STR0067 //"                                                                                                                                                                                                                        "
		al[61] := STR0068 //"+----+-----------+-------------------------------+---------------+-----------------+-------+----------+----------+-------------------------------------------------------+-------------------------+-------------------+"
		al[62] := STR0069 //"|I/E |Codigo NCM |Produto Quimico Controlado     |Concentracao(%)|    Quantidade   | Unid. |L.I /R.E  |N. Fiscal |   Nome do Importador ou Exportador                    | Pais                    |CNPJ Transportadora|"   
		al[63] := STR0070 //"+----+-----------+-------------------------------+---------------+-----------------+-------+----------+----------+-------------------------------------------------------+-------------------------+-------------------+"
		al[64] := STR0071 //"| ## |########## |############################## |         ##### | ############### |  ##   | ######   | #####    |########################################               |#########################|###################|"
		al[65] := STR0072 //"+----+-----------+-------------------------------+---------------+-----------------+-------+----------+----------+-------------------------------------------------------+-------------------------+-------------------+"
		al[66] := STR0073 //"                                                                                                                                                                                                                        "
		al[67] := STR0074 //"+--------------------------------------------------------------------------------------------------+---------------------------------------------------------------------+---------------------------------------------+"
		al[68] := STR0075 //"|Observacao                                                                                        |Nome do Responsavel                                                  |CPF                                          |"
		al[69] := STR0076 //"|#####################################################################                             |########################################                             |##############                               |"
		al[70] := STR0077 //"|                                                                                                  +---------------------------------------------------------------------+---------------------------------------------+
		al[71] := STR0078 //"|                                                                                                  |Assinatura                                                           |Identidade                                   |"
		al[72] := STR0079 //"|                                                                                                  |                                                                     |#################                            |"
		al[73] := STR0080 //"+--------------------------------------------------------------------------------------------------+---------------------------------------------------------------------+---------------------------------------------+"                                       
	ElseIf nModelo = 4 //Anexo XI-D
		al[74] := STR0081 //"                                                              Mapa de Controle de Armazenagem de Produtos Quimicos                                                  Pag.: #### "
		al[75] := STR0082 //"                                                                                                                                                                               "
		al[76] := STR0083 //"+-------------------------------------------------------------------------------------------------------------------------------+-------------------------+-------------------+"
		al[77] := STR0084 //"|Razao Social: ########################################################                                                         |CNPJ: #################  |Mes/Ano: #######   |"
		al[78] := STR0085 //"+-------------------------------------------------------------------------------------------------------------------------------+-------------------------+-------------------+"
		al[79] := STR0086 //"                                                                                                                                                                               "
		al[80] := STR0087 //"+-----------+--------------------------------------+---------------+-----------------+-------+-------------------+---------------------+--------------------------------------+"
		al[81] := STR0088 //"|Codigo NCM |Produto Quimico Controlado            |Concentracao(%)|    Quantidade   | Unid. |Estoque Anterior   |Estoque Atual        | Proprietario do Produto (CNPJ ou CPF)|"   
		al[82] := STR0089 //"+-----------+--------------------------------------+---------------+-----------------+-------+-------------------+---------------------+--------------------------------------+"
		al[83] := STR0090 //"|########## |##############################        |         ##### | ############### |  ##   | ################# |  ################## |         ###################          |"
		al[84] := STR0091 //"+-----------+--------------------------------------+---------------+-----------------+-------+-------------------+---------------------+--------------------------------------+"
		al[85] := STR0092 //"                                                                                                                                                                               "
		al[86] := STR0093 //"+-----------------------------------------------------------------------------+--------------------------------------------------------+--------------------------------------+"
		al[87] := STR0094 //"|Observacao                                                                   |Nome do Responsavel                                     |CPF                                   |"
		al[88] := STR0095 //"|#####################################################################        |########################################                |##############                        |"
		al[89] := STR0096 //"|                                                                             +--------------------------------------------------------+--------------------------------------+
		al[90] := STR0097 //"|                                                                             |Assinatura                                              |Identidade                            |"
		al[91] := STR0098 //"|                                                                             |                                                        |#################                     |"
		al[92] := STR0099 //"+-----------------------------------------------------------------------------+--------------------------------------------------------+--------------------------------------+"
	ElseIf nModelo = 5 // Anexo XI-E
		al[93]:= STR0100 //"                                                                                     Mapa de Movimentacao de Armazenagem de Produtos Quimicos                                                                Pag.: #### "
		al[94]:= STR0101 //"                                                                                                                                                                                                                        "
		al[95]:= STR0102 //"+---------------------------------------------------------------------------------------------------------------------------------------------------------------------------+------------------------+-----------------+"
		al[96]:= STR0103 //"|Razao Social: ########################################################                                                                                                     |CNPJ: ################# |Mes/Ano: ####### |"
		al[97]:= STR0104 //"+---------------------------------------------------------------------------------------------------------------------------------------------------------------------------+------------------------+-----------------+"
		al[98]:= STR0105 //"                                                                                                                                                                                                                        "
		al[99]:= STR0106 //"+----+-------+-----------+-------------------------------+---------------+-----------------+-------+----------+-------------------+-----------------------------------------+------------------------------------------+"
		al[100]:= STR0107 //"|Dia | E/S   |Codigo NCM |Produto Quimico Controlado     |Concentracao(%)|    Quantidade   | Unid. |N. Fiscal |   CNPJ/CGC        |       Proprietario do Produto           |             Transportadora               |"   
		al[101]:= STR0108 //"+----+-------+-----------+-------------------------------+---------------+-----------------+-------+----------+-------------------+-----------------------------------------+------------------------------------------+"
		al[102]:= STR0109 //"| ## |###### |########## |############################## |         ##### | ############### |  ##   | ######   |###################|######################################## |########################################  |"
		al[103]:= STR0110 //"+----+-------+-----------+-------------------------------+---------------+-----------------+-------+----------+-------------------+-----------------------------------------+------------------------------------------+"
		al[104]:= STR0111 //"                                                                                                                                                                                                                        "
		al[105]:= STR0112 //"+--------------------------------------------------------------------------------------------------+------------------------------------------------------------------------+------------------------------------------+"
		al[106]:= STR0113 //"|Observacao                                                                                        |Nome do Responsavel                                                     |CPF                                       |"
		al[107]:= STR0114 //"|#####################################################################                             |########################################                                |##############                            |"
		al[108]:= STR0115 //"|                                                                                                  +------------------------------------------------------------------------+------------------------------------------+
		al[109]:= STR0116 //"|                                                                                                  |Assinatura                                                              |Identidade                                |"
		al[110]:= STR0117 //"|                                                                                                  |                                                                        |#################                         |"
		al[111]:= STR0118 //"+--------------------------------------------------------------------------------------------------+------------------------------------------------------------------------+------------------------------------------+"
	EndIf
Else //Anexo XI-G
	al[112] := STR0120 //"                                                          Mapa de Controle de Residuos contendo Produtos Quimicos Controlados                                       Pag.: #### "
	al[113] := STR0121 //"                                                                                                                                                                               "
	al[114] := STR0122 //"+-------------------------------------------------------------------------------------------------------------------------------+-------------------------+-------------------+"
	al[115] := STR0123 //"|Razao Social: ########################################################                                                         |CNPJ: #################  |Mes/Ano: #######   |"
	al[116] := STR0124 //"+-------------------------------------------------------------------------------------------------------------------------------+-------------------------+-------------------+"
	al[117] := STR0125 //"                                                                                                                                                                               "
	al[118] := STR0126 //"+-----------+--------------------------------------+---------------+-------+-----------------+--------------------------------------------------------------------------------+"
	al[119] := STR0127 //"|Codigo NCM |Substancia Controlada Presente        |Concentracao(%)| Unid. |   Quantidade    |  Destinacao                                                                    |"   
	al[120] := STR0128 //"+-----------+--------------------------------------+---------------+-------+-----------------+--------------------------------------------------------------------------------+"
	al[121] := STR0129 //"|########## |##############################        |        ###### |  ##   | ############### |  #########################                                                     |"
	al[122] := STR0130 //"+-----------+--------------------------------------+---------------+-------+-----------------+--------------------------------------------------------------------------------+"
	al[123] := STR0131 //"                                                                                                                                                                               "
	al[124] := STR0132 //"+-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------+"
	al[125] := STR0133 //"|Observacao                                                                                                                                                                   |"
	al[126] := STR0134 //"|#####################################################################                                                                                                        |"
	al[127] := STR0135 //"|                                                                                                                                                                             |"
	al[128] := STR0136 //"|                                                                                                                                                                             |"
	al[129] := STR0137 //"|                                                                                                                                                                             |"
	al[130] := STR0138 //"+-----------------------------------------------------------------------------------------------------------------------------------------------------------------------------+"
Endif

Return (Nil) 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ R913Cabec    ³Autor ³ Eduardo Ju           ³Data³ 02.06.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime cabecalho do relatorio                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR913                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function R913Cabec(aL,nLin,nPagina,cMesAno,cCLF,cGrupo,cAtividade,cdia,cCPFCGC,cCliefor,cIE,cLiRe,cCGCTransp,cES)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime caracter de controle de largura de impressao         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nLin:=0
@ nLin++,0 Psay AvalImp(220)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Imprime cabecalho do relatorio                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nImpAnXI == 1 //Anexo XI-G
	If nModelo == 1 //Anexo XI-A
		FmtLin({Transform(nPagina++,"@R 9999")},aL[01],,,@nLin)  
		FmtLin({},aL[02],,,@nLin)
		FmtLin({},aL[03],,,@nLin)
		FmtLin({},aL[04],,,@nLin)
		FmtLIn({},al[05],,,@nLin)
		FmtLin({SM0->M0_NOMECOM,cMesAno},aL[06],,,@nLin)
		FmtLIn({},al[07],,,@nLin)                                                                                      
		FmtLin({Transform(SM0->M0_CGC,"@R 99.999.999/9999-99"),cCLF,cGrupo},aL[08],,,@nlin) 
		FmtLIn({},al[09],,,@nLin)   
		FmtLin({cAtividade,SM0->M0_CNAE},aL[10],,,@nLin)
		FmtLin({},aL[11],,,@nLin)
		FmtLin({},aL[12],,,@nLin)
		FmtLin({},aL[13],,,@nLin)
		FmtLin({},aL[14],,,@nLin)
		FmtLin({},aL[15],,,@nLin) 
		FmtLin({},aL[16],,,@nLin)  
	ElseIf nModelo == 2 //Anexo XI-B
		FmtLin({Transform(nPagina++,"@R 9999")},aL[36],,,@nLin)  
		FmtLin({},aL[37],,,@nLin)
		FmtLin({},aL[38],,,@nLin)
		FmtLin({SM0->M0_NOMECOM,Transform(SM0->M0_CGC,"@R 99.999.999/9999-99"),cMesAno},aL[39],,,@nLin)                                                                                      
		FmtLin({},aL[40],,,@nLin)
		FmtLin({},aL[41],,,@nLin)
		FmtLin({},aL[42],,,@nLin)
		FmtLin({},aL[43],,,@nLin)
		FmtLin({},aL[44],,,@nLin)  
	ElseIf nModelo == 3 //Anexo XI-C
		FmtLin({Transform(nPagina++,"@R 9999")},aL[55],,,@nLin)  
		FmtLin({},aL[56],,,@nLin)
		FmtLin({},aL[57],,,@nLin)
		FmtLin({SM0->M0_NOMECOM,Transform(SM0->M0_CGC,"@R 99.999.999/9999-99"),cMesAno},aL[58],,,@nLin)                                                                                      
		FmtLin({},aL[59],,,@nLin)
		FmtLin({},aL[60],,,@nLin)
		FmtLin({},aL[61],,,@nLin)
		FmtLin({},aL[62],,,@nLin)
		FmtLin({},aL[63],,,@nLin) 
	ElseIf nModelo == 4 //Anexo XI-D
		FmtLin({Transform(nPagina++,"@R 9999")},aL[74],,,@nLin)  
		FmtLin({},aL[75],,,@nLin)
		FmtLin({},aL[76],,,@nLin)
		FmtLin({SM0->M0_NOMECOM,Transform(SM0->M0_CGC,"@R 99.999.999/9999-99"),cMesAno},aL[77],,,@nLin)                                                                                      
		FmtLin({},aL[78],,,@nLin)
		FmtLin({},aL[79],,,@nLin)
		FmtLin({},aL[80],,,@nLin)
		FmtLin({},aL[81],,,@nLin)
		FmtLin({},aL[82],,,@nLin)
	ElseIf nModelo == 5 //Anexo XI-E
		FmtLin({Transform(nPagina++,"@R 9999")},aL[93],,,@nLin)  
		FmtLin({},aL[94],,,@nLin)
		FmtLin({},aL[95],,,@nLin)
		FmtLin({SM0->M0_NOMECOM,Transform(SM0->M0_CGC,"@R 99.999.999/9999-99"),cMesAno},aL[96],,,@nLin)                                                                                      
		FmtLin({},aL[97],,,@nLin)
		FmtLin({},aL[98],,,@nLin)
		FmtLin({},aL[99],,,@nLin)
		FmtLin({},aL[100],,,@nLin)
		FmtLin({},aL[101],,,@nLin) 	 	 	
	EndIf
Else
	FmtLin({Transform(nPagina++,"@R 9999")},aL[112],,,@nLin)  
	FmtLin({},aL[113],,,@nLin)
	FmtLin({},aL[114],,,@nLin)
	FmtLin({SM0->M0_NOMECOM,Transform(SM0->M0_CGC,"@R 99.999.999/9999-99"),cMesAno},aL[115],,,@nLin)                                                                                      
	FmtLin({},aL[116],,,@nLin)
	FmtLin({},aL[117],,,@nLin)
	FmtLin({},aL[118],,,@nLin)
	FmtLin({},aL[119],,,@nLin)
	FmtLin({},aL[120],,,@nLin) 	 	 	
Endif

Return (nil)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ R913TMSB ³ Autor ³Eduardo de Souza       ³ Data ³ 04/04/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Armazenamento e Tratamento dos dados para o Layout B       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ R913TMSB()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ MATR913                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
/*Static Function R913TMSB(cMesAno)

Local cQuery    := ""
Local cAliasQry := GetNextAlias()
Local aAreaSM0  := SM0->(GetArea())

cQuery := " SELECT TIPO, POSIPI, EMISSAO, PRODUTO, QTDVOL, CODEMB, DOCTO, CGC, FILORI, CODPRO, CFOP, MAX(CONCENT) CONCENT "
cQuery += "   FROM (
cQuery += " SELECT 'E' TIPO         , B1_POSIPI POSIPI , DTC_DATENT EMISSAO, B1_DESC    PRODUTO, "
cQuery += "       DTC_QTDVOL QTDVOL, DTC_CODEMB CODEMB , DTC_NUMNFC DOCTO  , "
cQuery += "       A1_CGC CGC        , DTC_FILORI FILORI, DTC_CODPRO CODPRO "
If DTC->(FieldPos("DTC_CF")) > 0
	cQuery += "     ,DTC_CF CFOP "
Else
	cQuery += "     ,' ' CFOP "
EndIf
If SB5->(FieldPos("B5_CONCENT")) > 0
	cQuery += "     ,B5_CONCENT CONCENT "
Else
	cQuery += "     ,' ' CONCENT "
EndIf
cQuery += "   FROM " + RetSqlName("DTC") + " DTC "
cQuery += "   JOIN " + RetSqlName("SB1") + " SB1 "
cQuery += "     ON  B1_FILIAL = '" + xFilial("SB1") + "' "
cQuery += "     AND B1_COD    = DTC_CODPRO "
cQuery += "     AND SB1.D_E_L_E_T_ = ' ' "
cQuery += "   LEFT JOIN " + RetSqlName("SB5") + " SB5 "
cQuery += "     ON  B5_FILIAL = '" + xFilial("SB5") + "' "
cQuery += "     AND B5_COD    = B1_COD "
cQuery += "     AND SB5.D_E_L_E_T_ = ' ' "
cQuery += "   JOIN " + RetSqlName("SA1") + " SA1 "
cQuery += "     ON  A1_FILIAL = '" + xFilial("SA1") + "' "
cQuery += "     AND A1_COD    = DTC_CLIREM  "
cQuery += "     AND A1_LOJA   = DTC_LOJREM "
cQuery += "     AND SA1.D_E_L_E_T_ = ' ' "
cQuery += "   WHERE DTC_FILIAL = '" + xFilial("DTC") + "' "
cQuery += "     AND DTC_DATENT BETWEEN '" + DToS(mv_par01) + "' AND '" + DToS(mv_par02) + "' "
cQuery += "     AND DTC.D_E_L_E_T_ = ' ' "
cQuery += " UNION ALL "
cQuery += " SELECT 'S' TIPO         , B1_POSIPI POSIPI , DT6_DATEMI EMISSAO, B1_DESC    PRODUTO, "
cQuery += "       DT6_QTDVOL QTDVOL, DTC_CODEMB CODEMB , DT6_DOC    DOCTO  , "
cQuery += "       A1_CGC CGC        , DTC_FILORI FILORI, DTC_CODPRO CODPRO , D2_CF CFOP "
If SB5->(FieldPos("B5_CONCENT")) > 0
	cQuery += "     ,B5_CONCENT CONCENT "
Else
	cQuery += "     ,0 CONCENT "
EndIf
cQuery += "   FROM " + RetSqlName("DTC") + " DTC "
cQuery += "   JOIN " + RetSqlName("SB1") + " SB1 "
cQuery += "     ON  B1_FILIAL = '" + xFilial("SB1") + "' "
cQuery += "     AND B1_COD    = DTC_CODPRO "
cQuery += "     AND SB1.D_E_L_E_T_ = ' ' "
cQuery += "   LEFT JOIN " + RetSqlName("SB5") + " SB5 "
cQuery += "     ON  B5_FILIAL = '" + xFilial("SB5") + "' "
cQuery += "     AND B5_COD    = B1_COD "
cQuery += "     AND SB5.D_E_L_E_T_ = ' ' "
cQuery += "   JOIN " + RetSqlName("DT6") + " DT6 "
cQuery += "     ON  DT6_FILIAL = '" + xFilial("DT6") + "' "
cQuery += "     AND DT6_FILDOC = DTC_FILDOC "
cQuery += "     AND DT6_DOC    = DTC_DOC "
cQuery += "     AND DT6_SERIE  = DTC_SERIE "
cQuery += "     AND DT6_DATEMI BETWEEN '" + DToS(mv_par01) + "' AND '" + DToS(mv_par02) + "' "
cQuery += "     AND DT6.D_E_L_E_T_ = ' ' "
cQuery += "   JOIN " + RetSqlName("DUI") + " DUI "
cQuery += "     ON  DUI_FILIAL = '" + xFilial("DUI") + "' "
cQuery += "     AND DUI_DOCTMS = DT6_DOCTMS "
cQuery += "     AND DUI.D_E_L_E_T_ = ' ' "
cQuery += "   JOIN " + RetSqlName("SD2") + " SD2 "
cQuery += "     ON  D2_FILIAL = DT6_FILDOC "
cQuery += "     AND D2_DOC     = DT6_DOC "
cQuery += "     AND D2_SERIE   = DT6_SERIE "
cQuery += "     AND D2_CLIENTE = DT6_CLIDEV "
cQuery += "     AND D2_LOJA    = DT6_LOJDEV " 
cQuery += "     AND D2_COD     = DUI_CODPRO "
cQuery += "     AND SD2.D_E_L_E_T_ = ' ' "
cQuery += "   JOIN " + RetSqlName("SA1") + " SA1 "
cQuery += "     ON  A1_FILIAL = '" + xFilial("SA1") + "' "
cQuery += "     AND A1_COD    = DTC_CLIDES  "
cQuery += "     AND A1_LOJA   = DTC_LOJDES "
cQuery += "     AND SA1.D_E_L_E_T_ = ' ' "
cQuery += "   WHERE DTC_FILIAL = '" + xFilial("DTC") + "' "
cQuery += "     AND DTC_DOC <> ' ' "
cQuery += "     AND DTC_SERIE <> 'PED' "
cQuery += "     AND DTC.D_E_L_E_T_ = ' ' ) QUERY "
cQuery += " GROUP BY TIPO, POSIPI, EMISSAO, PRODUTO, QTDVOL, CODEMB, DOCTO, CGC, FILORI, CODPRO, CFOP "
cQuery := ChangeQuery(cQuery)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),cAliasQry, .F., .T.)

TcSetField(cAliasQry,"EMISSAO" ,"D",8,0)
TcSetField(cAliasQry,"CONCENT" ,"N",TamSx3("B5_CONCENT")[1],TamSx3("B5_CONCENT")[2])
TcSetField(cAliasQry,"QTDVOL"  ,"N",TamSx3("DTC_QTDVOL")[1],TamSx3("DTC_QTDVOL")[2])

While (cAliasQry)->(!Eof())
	If Empty(cMesAno)
		cMesAno:= Strzero(month((cAliasQry)->EMISSAO),2)+"/"+Strzero(year((cAliasQry)->EMISSAO),4)
	EndIf
	dbSelectArea("TRB")
	RecLock("TRB",.T.)   
	Replace EMISSAO   with Strzero(day((cAliasQry)->EMISSAO),2)
	Replace CFOP      with If(DTC->(FieldPos("DTC_CF")) > 0,(cAliasQry)->CFOP,"")
	Replace CODPROD	with (cAliasQry)->CODPRO
	Replace NCM		   with (cAliasQry)->POSIPI
	Replace PRODUTO 	with (cAliasQry)->PRODUTO
	Replace CONCEN    with If(SB5->(FieldPos("B5_CONCENT")) > 0,(cAliasQry)->CONCENT,0)
	Replace QTDE      with (cAliasQry)->QTDVOL
	Replace UNID      with (cAliasQry)->CODEMB
	Replace CPFCGC    with Transform((cAliasQry)->CGC,PicPesFJ(IIF(Len(alltrim((cAliasQry)->CGC))<14,"F","J")))
	Replace NFISCAL   with (cAliasQry)->DOCTO
	Replace CLIEFOR   with Transform((cAliasQry)->CGC,PicPesFJ(IIF(Len(alltrim((cAliasQry)->CGC))<14,"F","J")))
	Replace TRANSP    with Transform(Posicione("SM0",1,cEmpAnt+(cAliasQry)->FILORI,"M0_CGC"),PesqPict("SA1","A1_CGC"))
	MsUnlock()
	(cAliasQry)->(DbSkip())
EndDo

(cAliasQry)->(DbCloseArea())

RestArea( aAreaSM0 )

Return
