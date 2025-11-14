#INCLUDE "sm2a010.ch"  
#INCLUDE "PROTHEUS.CH"
#INCLUDE "SDIC.CH"
#INCLUDE "ISAMQry.CH"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ SM2A010  ³ Rev.  ³ Edson Maricate        ³ Data ³ 23-01-2003 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de manutecao de Cadastro de Produtos                ³±±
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
Function SM2A010( nOpcAuto )
Local aRotina    := menudef()
Local bBlock	 := Nil
Local lRet		 := .T.

Private aButtons   := {}
Private cNomArq    :="",cNomArq1:="",cNomArq2:=""
Private lVisual    := .F.

If  nOpcAuto <> Nil
	bBlock := &( "{ ||" + aRotina[ nOpcAuto,2 ] + "() }" )
	lRet := Eval( bBlock )
Else
	//Abre o Video de Treinamento da rotina
	M2A010Video(.F.)
	
	// Inclui botao da Imagem do Produto
	Aadd(aButtons,{"MAQFOTO" ,{||M2A010BMP()},"Imagem"}) //"Imagem"  
	Aadd(aButtons,{"MDILERDA",{||SM2M090(cNomArq,cNomArq1,cNomArq2,"P")},"Fornecedor"})
	Aadd(aButtons,{"TABPRE"  ,{||M2A010TP(lVisual)},"Tabelas de Preço"})
	
	MBrowse("SB1",STR0007,aRotina) //"Cadastro de Produtos"	
EndIf

Return ( lRet ) 

Static Function menudef()
Local lAllMenu := FWIsAllMenu()
Local aRotina    := {}
Local oLicense

Aadd(aRotina,{STR0001, "AxPesqui",1})  //"Pesquisar"
Aadd(aRotina,{STR0002, "M2A010AxP",2})  //"Visualizar"
Aadd(aRotina,{STR0003, "M2A010AxP",3})  //"Incluir"
Aadd(aRotina,{STR0004, "M2A010AxP",4})  //"Alterar"
Aadd(aRotina,{STR0005, "M2A010Exc",5})  //"Excluir"
Aadd(aRotina,{STR0006, "AxPrint",7})  //"Imprimir"
Aadd(aRotina,{STR0059, "M2A010AxP",8})  //"Copiar"
Aadd(aRotina,{STR0044, "M2A010Prc",2}) //"Alt.Prc.Venda"
Aadd(aRotina,{STR0008, "M2A010Txt",2}) //"Importar"
Aadd(aRotina,{STR0083, "M2A010Csv",2}) //"Atualizar CSV" 
Aadd(aRotina,{"Alt.Impostos", "M2A010Imp",2}) //"Alterar impostos" 
Aadd(aRotina,{STR0062, "alttabprc",2}) //"Alt. Tab.Preços"
Aadd(aRotina,{STR0112, "M2A010Video (.T.)", 3}) //"Vídeo de Treinamento"
Aadd(aRotina,{STR0116, "M2A010UMOV()",2}) //Executa Integração
// Verifica se a tabela de codigos de barra ( loja ) esta presente 
If lAllMenu .Or. AliasInDic( "SLK" )
	Aadd(aRotina,{ STR0025, "M2A010Bar",4}) // "Cod.Barras"
EndIf 


Return aRotina

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³M2A010Exc³ Autor ³ Edson Maricate         ³ Data ³23.01.2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Programa de Exclusao dos produtos                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³M2A010Exc(ExpC1,ExpC1,ExpN2)								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo									  ³±±
±±³			 ³ ExpC1 = Titulo da rotina   								  ³±±
±±³			 ³ ExpN2 = Numero da opcao selecionada 						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³SmallERP   												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2A010Exc(cAlias,cTitle,nOpcx)
                                       
If SmCanDel(.T.,{{"SC1",2,.T.},;
						{"SC8",3,.T.},;
						{"SD1",2,.T.},;
						{"SB9",1,.T.},;
						{"SD3",1,.T.},;
						{"SD3",1,.T.},;						
						{"SG1",1,.T.},;
						{"SC2",2,.T.},;
						{"SD4",3,.T.},;						
						{"SD4",3,.T.},;						
						{"SC6",2,.T.},;
						{"SD2",2,.T.},;
						{"SBX",1,.T.},;
						{"SBZ",1,.T.},;
						{"AB7",3,.T.},;
						{"AB8",7,.T.},;
						{"SB7",5,.T.} },SB1->B1_CODPROD,"SB1", LEFT(cFilAnt,2))
	
	If !Empty(SB1->B1_IPDVCHV) 
		SmHelp(2, "Exclusão", "Este produto não pode ser excluido, pois possui integração com o PDV.", "Altere o cadastro do produto para inativo.")
		Return .F.
	EndIf
	
	If !Empty(SB1->B1_UMOVID) 
		SmHelp(2, "Exclusão", "Este produto não pode ser excluido, pois possui integração com Mobilidade.", "Altere o cadastro do produto para inativo.")
		Return .F.
	EndIf
	
	If VerfTabPre() //Verifica se o produto esta relacionado a alguma tabeça de preços
		AxPrepare(cAlias,cTitle,5)                             
		If AliasInDic( "SLK" )
			M2A010GBa( SB1->B1_CODPROD, NIL, NIL, NIL, .T. ) // Exclui as amarracoes dos codigos de barras 
		EndIf 
	EndIf
		
EndIf

Return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M2A010Txt ºAutor  ³Thiago Cachello     º Data ³  24/05/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Importacao de Arquivo. (Produtos)							  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SMALL8                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2A010Txt()
Local oDlg		 := Nil
Local oCombo	 := Nil           
Local cLine		 := ""
Local cArq		 := SPACE(100)
Local cCombo	 := ''
Local lContinua  := .T.
Local lErrorFile := .F.
Local nZ		 := 0
Local nI		 := 0
Local nFileHandle:= 0
Local aCombo	 := {'Arquivos CSV'}
Local aTable	 := {} 
Local oReader	 := Nil
Local oWriter	 := Nil

Private oMainWnd := GetMainWnd()

DEFINE MSDIALOG oDlg FROM 107,99  TO 400,520 TITLE STR0016 Of oMainWnd PIXEL //"Importação de Dados"
   DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD

   @ 0,0 BITMAP oBmp RESNAME "LOGIN" Of oDlg SIZE 100,200 NOBORDER When .F. PIXEL

   @ 8 ,53 SAY "" of oDlg SIZE 80,9 PIXEL FONT oBold //""
   @ 15, 50 TO 17,230 Label '' Of oDlg PIXEL
   @ 20, 53 SAY STR0018 SIZE 160,200 Of oDlg PIXEL //"Esta rotina tem o objetivo de importar um arquivo de cadastro de Produtos."
   @ 56, 53 SAY STR0014 Of oDlg PIXEL  //"Arquivo"
   @ 56, 80 MSGET cArq Picture '@' Of oDlg PIXEL SIZE 80,9
   @ 56,160 BUTTON STR0015 SIZE 30 ,11   FONT oDlg:oFont ACTION (cArq:=cGetFile(STR0011, STR0019,,,.T.))  OF oDlg PIXEL  //"Pesquisar"
   @ 75, 53 SAY STR0017 Of oDlg PIXEL  //"Formato"
   @ 75, 80 MSCOMBOBOX oCombo VAR cCombo ITEMS aCombo SIZE 76 ,50 OF oDlg PIXEL 

   @130,155 BUTTON STR0009 SIZE 35 ,10   FONT oDlg:oFont ACTION (lContinua := .T.,oDlg:End())  OF oDlg PIXEL  //"Confirma"
   @130,117 BUTTON STR0010 SIZE 35 ,10   FONT oDlg:oFont ACTION (lContinua := .F.,oDlg:End())  OF oDlg PIXEL  //"Cancela"
	
ACTIVATE MSDIALOG oDlg CENTERED

If lContinua .And. Empty(cArq)                                                          
	HELP(2,"ARQINV",STR0012,STR0013) //"Arquivo Invalido.","Escolha o Arquivo Correto."
	lRet	:= .F.	
ElseIf lContinua
	SAG->( DbSetOrder(1) )
	
	oReader := BufferedReader():New(cArq)
		
	oWriter := BufferedWriter():New(Substr(cArq,1,Len(cArq)-4)+"_x.csv")
	
	nX := 0
	
	While ! oReader:EndOfStream()
	                                  	
		lConf   := .T.	                                                                                             
		//compoe cada linha do arquivo
		cLine   := oReader:ReadLine()
		//compoe a string para gravar no arquivo _x.csv
		cResStr := cLine
		//adiciona ; no final de cada linha
		cLine   := cLine+";"
		                                                 
		//indica o cabecalho do arquivo portanto esse linha sera pulada	
		If AT("X_CODPRO", cLine ) > 0
			oWriter:Write(cResStr)
			oWriter:Write(Chr(13) + Chr(10))
			Loop	
		EndIf        			
	    
		AADD(aTable,{})		
		nPosAtu := 0 
		nY      := 0 //numero da coluna				
		//compoe cada string da linha separando pelo delimitador ;
		//While (nPosAtu := At(";", cLine)) > 0
		While nY <=54
			nPosAtu := At(";", cLine)
			cString := Substr(cLine, 1,nPosAtu-1)
			
			if nPosAtu > 0
				While Subs(cString,1,1) == '"' .And. Subs(cString,Len(cString),1) != '"'
					cString += Subs(cLine, nPosAtu,1)
					nPosAtu++                 
					If nPosAtu > (len(cLine)+1)
						lErrorFile := .T.
						Exit
					EndIf
				End
				If lErrorFile
					Exit
				Endif
				cString := STRTRAN(cString,'"','')                                   	           
			Else
				cString := ""
			Endif
			
			nY++
			Do Case // validacao das colunas obrigatorias

				Case nY == 2 // validacao do campo Codigo do Produto - Verifica se ja existe!
					If !Empty(cString)
						//Busca estado valido
						DbSelectArea("SB1")
						DbSetOrder(1)
						If DbSeek(xFilial("SB1") + cString) .and. RTrim(B1_CODPROD) == RTrim(cString)
							cString := "Valor nao definido ou inconsistente"
						EndIf
					Else
						cString := "Valor nao definido ou inconsistente"
					EndIf
				Case nY == 3// Descricao
					If Empty(cString)
						cString := "Valor nao definido ou inconsistente"
					EndIf
				Case nY == 7 // Armazem padrao
					If Empty(cString)
						cString := "Valor nao definido ou inconsistente"
					Else
						If SAG->( !MsSeek(xFilial("SAG") + cString ) )
							cString := "Valor nao definido ou inconsistente"
						EndIf
					EndIf
				// nY == 4 Descricao Auxiliar
				Case nY == 5 // Tipo do Produto
					If !(Val(cString) >= 1 .And. Val(cString) <= 7)
						cString := "Valor nao definido ou inconsistente"
					EndIf
		   		Case nY == 6 // Unidade de Medida
					If !Empty(cString)
						//Busca estado valido
						DbSelectArea("SAH")
						DbSetOrder(1)
						If !(DbSeek(xFilial("SAH") + cString)) 	 
							cString := "Valor nao definido ou inconsistente"
						EndIf
					Else
						cString := "Valor nao definido ou inconsistente"
					EndIf 
				Case nY == 8 // Grupo de Produto
					If !Empty(cString)
						//Busca regiao valida
						DbSelectArea("SBM")
						DbSetOrder(1)
						If !(DbSeek(xFilial("SBM") + cString))
							Reclock("SBM",.T.)
							SBM->BM_CODGRP := cString
							SBM->BM_DESCRI := "Grupo de produtos importado sem descricao"
							SBM->( MsUnLock() )
						EndIf
					EndIf
				Case nY == 9 .Or. ; // Preco de Venda
				      nY == 10 .Or. ; // Ultimo preco de Compra
				      nY == 12 .Or. ; // Ponto Pedido
				      nY == 13 .Or. ; // Estoque de Seguranca
				      nY == 16 .Or. ; // Lote Economico
				      nY == 17 // Lote Minimo
					cString := Transform(Val(cString),"@E 999999999.9999")
				// nY == 11 Data da Ultima Compra
				Case nY == 14 // Prazo de Entrega
					cString := Transform(Val(cString),"@E 99999")
				// nY == 15 Tipo do Prazo Entrega
				Case nY == 18 .Or. ; // Tipo de Decimais p/OP
						nY == 39 .Or. ; // Calcula PIS
				      nY == 40 .Or. ; // Calcula COFINS
				      nY == 41 //Calcula CSLL
					If !(Val(cString) >= 1 .And. Val(cString) <= 2) .And. !Empty(cString)
						cString := "Valor nao definido ou inconsistente"
					EndIf
				Case nY == 19 .Or. ; // Aliquota de ICMS do Produto.
						nY == 20 .Or. ; // Aliquota de IPI do Produto.
						nY == 21 .Or. ; // Aliquota de ISS do Produto.
						nY == 42 .Or. ; // Percentual do PIS
						nY == 43 .Or. ; // Percentual do COFINS
						nY == 44 .Or. ; // Percentual do CSLL
						nY == 45 .Or. ; // Percentual Reducao PIS
						nY == 46 // Percentual Reducao COFINS
					cString := Transform(Val(cString),"@E 99.99")
				Case nY == 22 .Or. ;// Percentual que define o lucro para calculo do ICMS Solidario na Entrada.
						nY == 23  // Percentual que define o lucro para calculo do ICMS Solidario na Saida.
					cString := Transform(Val(cString),"@E 999.99")
				Case nY == 24 // Quantidade Base da Estrutura
					cString := Transform(Val(cString),"@E 9999999")
				Case nY == 25 // Nomenclatura Ext.Mercosul
					If !Empty(cString) .And. (Len(cString) < 8 .Or. Len(cString) > 10 )
						cString := "Valor nao definido ou inconsistente"
					Else
						cString := Transform(DelChar(cString,{".",","}),"@E 99999999")
					EndIf
				Case nY == 26 .Or. ;// Preco de Venda Tabela 2
						nY == 27 .Or. ;// Preco de Venda Tabela 3
						nY == 28  // Custo Standard/Reposicao
					cString := Transform(Val(cString),"@E 999999999.9999")
				// nY == 29 Data de Referencia Calc Custo 
				// nY == 30 Moeda do Calculo Custo 
				// nY == 31 Data do Ultimo Calculo Custo
				Case nY == 32 .Or. ; // Codigo do TES Padrao (Entrada)
						nY == 33 // Codigo do TES Padrao (Saida)
					If !Empty(cString)
						//Busca regiao valida
						DbSelectArea("SF4")
						DbSetOrder(1)
						If !(DbSeek(xFilial("SF4") + cString))
							cString := "Valor nao definido ou inconsistente"
						EndIf
					EndIf
				// nY == 34 Indica se Compra Normal Fora do Estado
				Case nY == 35 //Codigo de Origem da Mercadoria
					If Empty(cString) .Or. ( Val(cString) <> 0 .And. Val(cString) <> 1 .And. Val(cString) <> 2 )
						cString := "0"
					EndIf
				// nY == 36 Codigo de Barras do Produto
				Case nY == 37 .Or. ; // Peso Bruto do Produto 
				      nY == 38 //Peso Liquido do Produto 
					cString := Transform(Val(cString),"@E 999999.9999")
				// nY == 47 Codigo da Situacao Tributaria
				// nY == 48 Classificacao Fiscal
				Case nY == 49//rastro
					If Empty(cString) .Or. ( cString <>  "N" .And. cString <>  "L" )
						cString := "N"
					EndIf
				Case nY == 50 //controle de qualidade
					If Empty(cString) .Or. ( Val(cString) <> 1 .And. Val(cString) <> 2 )
						cString := "2"
					EndIf
				Case nY == 51//ativos sim ou nao
					If Empty(cString) .Or. ( Val(cString) <> 1 .And. Val(cString) <> 2 )
						cString := "1"
					EndIf
               	Case nY == 52// Fator de conversao
				 	cString := Transform(Val(cString),"@E 99999.99999")    
				Case nY == 53 // Tipo de conversao
					If Empty(cString) .And. (cString $ "M|D")
						cString := "Valor nao definido ou inconsistente"
					EndIf
				Case nY == 54 // Segunda Unidade de Medida
					If !Empty(cString)
						//Busca estado valido
						DbSelectArea("SAH")
						DbSetOrder(1)
						If !(DbSeek(xFilial("SAH") + cString)) 	 
							cString := "Valor nao definido ou inconsistente"
						EndIf
					EndIf 

			End Case

			aAdd(aTable[Len(aTable)],cString) //adiciona ao array		
			cLine := Subs(cLine, nPosAtu + 1) //Corta o elemento adicionado ao array
		End
		
		If lErrorFile
			Exit
		Endif		
		
		nX++ // posicao do array
		         
		// verifica se existe inconsistencia no array
		For nI := 1 To Len(aTable[nx])
	 		If aTable[nX][nI] == "Valor nao definido ou inconsistente"
	 		    lConf := .F.
	 			Exit
	 		EndIf 
		Next
		        
		// caso nao existir inconsistencia executa a gravacao   
		If lConf 		
			//abre a tabela SB1 para gravacao
			RecLock("SB1",.T.)		  
	
			// informacoes cadastrais		
			SB1->B1_FILIAL		:= xFilial("SB1")
			SB1->B1_CODPROD	    := aTable[nX][2] // Codigo do Produto
			SB1->B1_DESCRI		:= aTable[nX][3] // Descricao
			SB1->B1_DESCAUX	    := aTable[nX][4] // Descricao Auxiliar
			SB1->B1_TIPO		:= aTable[nX][5] // Tipo do Produto
			SB1->B1_CODUM		:= aTable[nX][6] // Unidade de Medida
			SB1->B1_LOCAL		:= aTable[nX][7] // Armazem padrao
			SB1->B1_CODGRP		:= aTable[nX][8] // Grupo de Produto
			SB1->B1_PRV1		:= Val(Transform(aTable[nX][9],"@E 999999999.9999")) // Preco de Venda
			SB1->B1_UPRC 		:= Val(Transform(aTable[nX][10],"@E 999999999.9999")) // Ultimo preco de Compra
			SB1->B1_UCOM		:= Ctod(Substr(aTable[nX][11],1,2)+"/"+Substr(aTable[nX][11],3,2)+"/"+Substr(aTable[nX][11],5,2),"ddmmyy") // Data da Ultima Compra
			SB1->B1_EMIN		:= Val(Transform(aTable[nX][12],"@E 999999999.99")) // Ponto Pedido
			SB1->B1_ESTSEG		:= Val(Transform(aTable[nX][13],"@E 999999999.99")) // Estoque de Seguranca
			SB1->B1_PE			:= Val(Transform(aTable[nX][14],"@E 99999")) // Prazo de Entrega
			SB1->B1_TIPE		:= aTable[nX][15] //Tipo do Prazo Entrega
			SB1->B1_LE			:= Val(Transform(aTable[nX][16],"@E 999999999.99")) // Lote Economico
			SB1->B1_LM			:= Val(Transform(aTable[nX][17],"@E 999999999.99")) // Lote Minimo
			SB1->B1_TIPODEC	 	:= aTable[nX][18] // Tipo de Decimais p/OP
			SB1->B1_PICM		:= Val(Transform(aTable[nX][19],"@E 99.99")) // Aliquota de ICMS do Produto.
			SB1->B1_IPI			:= Val(Transform(aTable[nX][20],"@E 99.99")) // Aliquota de IPI do Produto.
			SB1->B1_ALIQISS		:= Val(Transform(aTable[nX][21],"@E 99.99")) // Aliquota de ISS do Produto.
			SB1->B1_PICMENT		:= Val(Transform(aTable[nX][22],"@E 999.99")) // Percentual que define o lucro para calculo do ICMS Solidario na Entrada.
			SB1->B1_PICMRET		:= Val(Transform(aTable[nX][23],"@E 999.99")) //
			SB1->B1_QB       	:= Val(Transform(aTable[nX][24],"@E 9999999")) // Quantidade Base da Estrutura
			SB1->B1_NCM			:= aTable[nX][25]	 // Nomenclatura Ext.Mercosul
			SB1->B1_PRV2		:= Val(Transform(aTable[nX][26],"@E 999999999.9999")) // Preco de Venda Tabela 2
			SB1->B1_PRV3		:= Val(Transform(aTable[nX][27],"@E 999999999.9999")) // Preco de Venda Tabela 3
			SB1->B1_CUSTD		:= Val(Transform(aTable[nX][28],"@E 999999999.9999")) //
			SB1->B1_DATREF		:= Ctod(Substr(aTable[nX][29],1,2)+"/"+Substr(aTable[nX][29],3,2)+"/"+Substr(aTable[nX][29],5,2),"ddmmyy")
			SB1->B1_MCUSTD		:= aTable[nX][30] // Moeda do Calculo Custo
			SB1->B1_UCALSTD		:= Ctod(Substr(aTable[nX][31],1,2)+"/"+Substr(aTable[nX][31],3,2)+"/"+Substr(aTable[nX][31],5,2),"ddmmyy") //Data do Ultimo Calculo Custo
			SB1->B1_TE			:= aTable[nX][32] // Codigo do TES Padrao (Entrada)
			SB1->B1_TS			:= aTable[nX][33] // Codigo do TES Padrao (Saida)
			SB1->B1_FORAEST		:= aTable[nX][34] // Indica se Compra Normal Fora do Estado
			SB1->B1_ORIGEM		:= aTable[nX][35] // Codigo de Origem da Mercadoria
			SB1->B1_CODBAR		:= aTable[nX][36]
			SB1->B1_PESO		:= Val(Transform(aTable[nX][37],"@E 999999.9999"))
			SB1->B1_PESLIQ		:= Val(Transform(aTable[nX][38],"@E 999999.9999"))
			SB1->B1_PIS			:= aTable[nX][39] // Calcula PIS
			SB1->B1_COFINS		:= aTable[nX][40]
			SB1->B1_CSLL		:= aTable[nX][41] // Calcula CSLL
			SB1->B1_PPIS		:= Val(Transform(aTable[nX][42],"@E 99.99")) // Percentual do PIS
			SB1->B1_PCOFINS		:= Val(Transform(aTable[nX][43],"@E 99.99"))
			SB1->B1_PCSLL		:= Val(Transform(aTable[nX][44],"@E 99.99")) // Percentual do CSLL
			SB1->B1_REDPIS		:= Val(Transform(aTable[nX][45],"@E 99.99")) // Percentual Reducao PIS
			SB1->B1_REDCOF		:= Val(Transform(aTable[nX][46],"@E 99.99")) // Percentual Reducao COFINS
			SB1->B1_CODCST		:= aTable[nX][47] //Codigo da Situacao Tributaria
			SB1->B1_CLFISC		:= aTable[nX][48] //Classificacao Fiscal
			SB1->B1_RASTRO      := aTable[nX][49] //Rastro
			SB1->B1_CQ          := aTable[nX][50] //Controle qualidade
			SB1->B1_ATIVO       := aTable[nX][51] //Ativo
			SB1->B1_CONV        := Val(Transform(aTable[nX][52],"@E 99999.99999"))//Fator de Conversao
			SB1->B1_TIPCONV     := aTable[nX][53] //Ativo               
			SB1->B1_SEGUM		:= aTable[nX][54] // Segunda Unidade de Medida
			SB1->B1_CODPRF      := aTable[nX][55] // Código de referência do produto
			dbCommit()				
			MsUnLock()
		Else // caso existir inconsistencia executa a gravacao no _x.csv
			For nI := 1 To Len(aTable[nx])
				cResStr := aTable[nX][nI] + If(nI==Len(aTable[nx]),"",";")
				oWriter:Write(cResStr)
			Next
			oWriter:Write(Chr(13) + Chr(10))
		EndIf        
		
	End
	
	oWriter:Close()
	oReader:Close()
	
	cCaminho := HtmlFName(Substr(cArq,1,Len(cArq)-4)+"_x.csv")
	
	DEFINE MSDIALOG oDlg FROM 150,220 TO 388,640 TITLE STR0016 PIXEL
	DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD
	                                                         
	@ 1,2 SAY STR0020 of oDlg  //"Esta rotina gerou o seguinte arquivo:"
	@ 2,2 SAY Substr(cCaminho,1,51) of oDlg FONT oBold // Arquivo
	@ 3,2 SAY Substr(cCaminho,52,Len(cCaminho)) of oDlg FONT oBold // Arquivo	
	@ 4,2 SAY STR0021 of oDlg  //"Utilize este arquivo para simples conferência ou no caso de correção da(s)"
	@ 5,2 SAY STR0022 of oDlg  //"linha(s)  inválida(s).  Use como referência o(s) campo(s)  com o conteú do"
	@ 6,2 SAY STR0023 of oDlg  //"'Valor nao definido ou inconsistente' para identificação dos erros."                         
	
	@100,157 BUTTON STR0024 SIZE 35 ,10   FONT oDlg:oFont ACTION (oDlg:End())  OF oDlg PIXEL //'<< Ok >>'
	
	ACTIVATE MSDIALOG oDlg //CENTERED	
EndIf
   
Return( .T. )   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2A010Bar ³ Rev.  ³ Sergio Silveira       ³ Data ³ 02/06/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de associacao dos codigos de barras                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ FIRST - LOJA                                                 ³±±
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

Function M2A010Bar( cAlias, cCadastro, nOpc, nOpcx, nOper )      

Local aArea        := GetArea()
Local aPosObj      := {}
Local aObjects     := {}
Local aSize        := MsAdvSize( .F. )
Local aGet         := {}
Local aTravas      := {}
Local aRecSLK      := {}
Local aChave       := {}                 

Local cCodProd     := ""
Local cCodDesc     := ""

Local lGravou      := .F.
Local lTravas      := .T.
Local lAltera      := .F.

Local nCntFor      := 0
Local nUsado       := 0
Local nPosItem     := 0
Local nOpcA        := 0

Local oDlg
Local oGetDados
Local oGet
Local oGet2 
Local oMainWnd     := GetMainWnd() 

DEFAULT nOper      := 1

If nOper <> 3
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Montagem do aCols                                                       ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	If ( lTravas )          
	                
		SLK->( dbSetOrder( 2 ) ) 
		lAltera := SLK->( dbSeek(xFilial("SLK") +  SB1->B1_CODPROD ) )  

		AAdd( aObjects, { 100,  44, .T., .F. } )
		AAdd( aObjects, { 100, 100, .T., .T. } )

		aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 3, 2 }
		aPosObj := MsObjSize( aInfo, aObjects )

		DEFINE MSDIALOG oDlg TITLE cCadastro FROM aSize[7],00 TO aSize[6],aSize[5] OF oMainWnd PIXEL

		@ 019,005 SAY STR0026 SIZE 040,009 OF oDlg PIXEL // "Produto"
		@ 018,050 GET SB1->B1_CODPROD SIZE 120,009 OF oDlg PIXEL READONLY 

		@ 032,005 SAY STR0027 SIZE 040,009 OF oDlg PIXEL // "Descricao"
		@ 031,050 GET SB1->B1_DESCRI  SIZE 120,009 OF oDlg PIXEL READONLY 
		
		oGetDados := MsGetDados():New(aPosObj[2,1],aPosObj[2,2],aPosObj[2,3],aPosObj[2,4],"SLK", If( lAltera, 4, 3),,,"M2A010LOK","M2A010TOK",,,,,,,,"M2A010Del")
		
		// Constroi o acols, caso seja alteracao 
		
		If lAltera                
			oGetDados:aCols := {}
			aRecSLK := BuildAcols("SLK",2,SB1->B1_CODPROD,oGetDados:aHeader,{ || SLK->LK_FILIAL == xFilial("SLK") .And. SB1->B1_CODPROD == SLK->LK_CODPROD }, .T.,oGetDados )
		EndIf 	
			
		ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg,{||nOpcA:=1,If(oGetDados:TudoOk(),oDlg:End(),nOpcA:=0)},{||oDlg:End()})

		If ( nOpcA == 1 )
			Begin Transaction
				lGravou := M2A010GBa( SB1->B1_CODPROD, aRecSLK, oGetDados:aCols, oGetDados:aHeader )
				If ( lGravou )
					If ( __lSx8 )
						ConfirmSx8()
					EndIf
				EndIf
			End Transaction
		EndIf
	EndIf
	If ( __lSx8 )
		RollBackSx8()
	EndIf
	For nCntFor := 1 To Len(aTravas)
		dbSelectArea(aTravas[nCntFor][1])
		dbGoto(aTravas[nCntFor][2])
		MsUnLock()
	Next nCntFor

Else
	M2A010GBa( SB1->B1_CODPROD, aRecSLK,,.T. )
EndIf


RestArea( aArea )

Return(lGravou)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2A010GBa ³ Rev.  ³ Sergio Silveira       ³ Data ³ 02/06/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua a gravacao dos codigos de barras vinculados           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := FtContGrv( ExpC1, ExpC2, ExpA1, [ExpL2] )           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 -> Indica se gravou                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 -> Entidade                                            ³±±
±±³          ³ ExpC2 -> Codigo entidade                                     ³±±
±±³          ³ ExpA1 -> Array de registros                                  ³±±
±±³          ³ ExpL2 -> Indica se e exclusao                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function M2A010GBa( cCodProd, aRecSLK, aCols, aHeader, lExclui )

Local cSeekSLK  := "" 

Local lGravou   := .F.

Local nLoop     := 0
Local nLoop2    := 0

DEFAULT lExclui := .F.

If lExclui

	cSeekSLK := cCodProd 
	SLK->( dbSetOrder( 2 ) )
	If SLK->( MsSeek(xFilial("SLK") +  cSeekSLK ) )
		lGravou := .T.
		While !SLK->( Eof() ) .And. xFilial("SLK")+cSeekSLK == SLK->LK_FILIAL+SLK->LK_CODPROD
			RecLock( "SLK", .F. )
			SLK->( dbDelete() )
			SLK->( MsUnLock() )
			SLK->( dbSkip() )
		EndDo
	EndIf
Else

	For nLoop := 1 To Len( aCols )
		lGravou := .T.
		If aCols[ nLoop, Len( aHeader ) + 1 ]
			If nLoop <= Len( aRecSLK )
				SLK->( MsGoto( aRecSLK[ nLoop ] ) )
				RecLock( "SLK", .F. )
				SLK->( dbDelete() )
				SLK->( MsUnlock() )
			EndIf
		Else
			If nLoop <= Len( aRecSLK )
				SLK->( MsGoto( aRecSLK[ nLoop ] ) )
				RecLock( "SLK", .F. )
			Else
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Inclui e grava os campos chave                                         ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				RecLock( "SLK", .T. )      
				SLK->LK_FILIAL	:= xFilial("SLK")
				SLK->LK_CODPROD := cCodProd 
			EndIf

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava os demais campos                                                 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			For nLoop2 := 1 To Len( aHeader )
				If ( aHeader[nLoop2,10] <> "V" ) .And. !( AllTrim( aHeader[nLoop2,2] ) $ "LK_CODPROD" )
					SLK->(FieldPut(FieldPos(aHeader[nLoop2,2]),aCols[nLoop,nLoop2]))
				EndIf
			Next nLoop2

			SLK->( MsUnlock() )

		EndIf

	Next nLoop

EndIf

Return( lGravou )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2A010LOK ³ Rev.  ³ Sergio Silveira       ³ Data ³ 02/06/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de validacao da linha da getdados                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := M2A010LOK()                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 -> Linha valida                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M2A010LOK( oGetD ) 

Local cCodBar    := ""

Local lRet       := .T. 

Local nPosCodBar := Ascan( oGetD:aHeader, { |x| x[2] == "LK_CODBAR" } ) 
Local nLoop      := 0 

If !oGetD:aCols[ oGetD:nAt, Len( oGetD:aHeader ) + 1 ] 
                           
	cCodBar    := oGetD:aCols[ oGetD:nAt, nPosCodBar ] 
	
	For nLoop := 1 To Len( oGetD:aCols ) 
	
		If nLoop <> oGetD:nAt .And. !oGetD:aCols[ nLoop, Len( oGetD:aHeader ) + 1 ] 
		
			If oGetD:aCols[ nLoop, nPosCodBar ] == cCodBar
				Aviso( STR0028, STR0029 ,{ STR0024 },2 )  // "Atencao", "O codigo de barras informado ja existe em outra linha.", "ok"
				lRet := .F. 	
			EndIf 			
				
		EndIf 
	
	Next nLoop

EndIf
	
Return( lRet ) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2A010DEL ³       ³ Sergio Silveira       ³ Data ³ 02/06/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de validacao da exclusao da linha da getdados         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := M2A010DEL()                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 -> Exclusao ok                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M2A010DEL() 

Return( .T. )                



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³M2A010TOK ³ Rev.  ³ Sergio Silveira       ³ Data ³ 03/06/2005 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de validacao da linha da getdados                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ExpL1 := M2A010LOK()                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ ExpL1 -> Linha valida                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M2A010TOK( oGetD ) 
                         
Local aAreaSB1   := SB1->( GetArea() ) 

Local cCodBar    := ""
Local cCodProd   := SB1->B1_CODPROD 

Local lRet       := .T. 

Local nPosCodBar := Ascan( oGetD:aHeader, { |x| x[2] == "LK_CODBAR" } ) 
Local nLoop      := 0                                              
                           
cCodBar := oGetD:aCols[ oGetD:nAt, nPosCodBar ] 

For nLoop := 1 To Len( oGetD:aCols ) 

	If !oGetD:aCols[ nLoop, Len( oGetD:aHeader ) + 1 ] 
	
		cCodBar := oGetD:aCols[ nLoop, nPosCodBar ] 
		
		// Verifica se existe o mesmo codigo de barras em outros produtos 
	
		SLK->( dbSetOrder( 1 ) ) 
		If SLK->( dbSeek(xFilial("SLK") +  cCodBar ) ) 
					
			If !( cCodProd == SLK->LK_CODPROD ) 
				lRet := .F. 	
				
				// "Atencao", "O codigo de barras ", " ja esta amarrado ao produto ","Ok"  
				Aviso( STR0028, STR0030 + AllTrim( cCodBar ) + STR0031 + AllTrim( SLK->LK_CODPROD ) + "." , { STR0024 }, 2 ) 
				Exit
			EndIf 		
	
		EndIf 	                                                         
		
		// Verifica se existe o mesmo codigo de barras em outros produtos ( cadastro )
		
		SB1->( dbSetOrder( 5 ) ) 
		If SB1->( dbSeek(xFilial("SB1") +  cCodBar ) ) 
					
			lRet := .F. 	                           
			// "Atencao", "O codigo de barras "," ja esta informado no cadastro do produto ", "Ok" 
			Aviso( STR0028, STR0030  + AllTrim( cCodBar ) + STR0031 + AllTrim( SB1->B1_CODPROD ) + "." , { STR0024 }, 2  ) 
			Exit

		EndIf 	            
			
	EndIf 

Next nLoop

SB1->( RestArea( aAreaSB1 ) )  

Return( lRet ) 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M2A010Prc ºAutor  ³Jorge Cury          º Data ³  19/02/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Altera Preco de Venda dos Produtos	      					  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SMALL                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2A010Prc()

Local oDlg
Local oCombo                  
Local cLine
Local lContinua  
Local aPerg
Local oDados		:= SmRestContent()
Local lRet			:= .T.

Private oMainWnd 	:= GetMainWnd()
Static cProdInic 
Static cProdFina 
Static cGrupInic 
Static cGrupFina 
Static nAltePrec 
Static nTipoAlte 
Static nFormAlte 
Static nValoAlte 

aPerg := {;
{"M2A010","01","Produto Inicial    ?","Produto Inicial    ?","Produto Inicial    ?","mv_ch1","C",15,0,0,"G","","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","","SB1"},;
{"M2A010","02","Produto Final      ?","Produto Final      ?","Produto Final      ?","mv_ch2","C",15,0,0,"G","","MV_PAR02","","","","","","","","","","","","","","","","","","","","","","","","","SB1"},;
{"M2A010","03","Grupo Inicial      ?","Grupo Inicial      ?","Grupo Inicial      ?","mv_ch3","C",04,0,0,"G","","MV_PAR03","","","","","","","","","","","","","","","","","","","","","","","","","SBM"},;
{"M2A010","04","Grupo Final        ?","Grupo Final        ?","Grupo Final        ?","mv_ch4","C",04,0,0,"G","","MV_PAR04","","","","","","","","","","","","","","","","","","","","","","","","","SBM"},;
{"M2A010","05","Alt. Tipos Preços  ?","Alt. Tipos Preços  ?","Alt. Tipos Preços  ?","mv_ch5","N",01,0,1,"C","","mv_par05","Todos","Todos","Todos"," "," ","Padrão","Padrão","Padrão"," "," ","Promocional","Promocional","Promocional"," "," ","Preferencial","Preferencial","Preferencial"," "," "," "," "," "," "," "," "," "," "," "," "},;
{"M2A010","06","Tipo de Alteração  ?","Tipo de Alteração  ?","Tipo de Alteração  ?","mv_ch6","N",01,0,1,"C","","mv_par06","Acréscimo","Acréscimo","Acréscimo","","","Decréscimo","Decréscimo","Decréscimo","","","","","","","","","","","","","","","","",""},;
{"M2A010","07","Forma de Alteração ?","Forma de Alteração ?","Forma de Alteração ?","mv_ch7","N",01,0,1,"C","","MV_PAR07","Percentual","Percentual","Percentual","","","Valor","Valor","Valor","","","","","","","","","","","","","","","","",""},;
{"M2A010","08","Numerário          ?","Numerário          ?","Numerário          ?","mv_ch8","N",15,2,0,"G","","MV_PAR08","","","","","","","","","","","","","","","","","","","","","","","","",""}}

CreateSX1(aPerg)

Pergunte(aPerg[1,1],.F.) 

If Empty( oDados )
	DEFINE MSDIALOG oDlg FROM 107,99  TO 300,520 TITLE STR0032 Of oMainWnd PIXEL //"Alteração dos Preços de Venda"
	   DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD
	
	   @ 0,0 BITMAP oBmp RESNAME "LOGIN" Of oDlg SIZE 040,200 NOBORDER When .F. PIXEL
	
	   @ 8 ,53 SAY "" of oDlg SIZE 80,9 PIXEL FONT oBold //""
	   @ 15, 50 TO 17,230 Label '' Of oDlg PIXEL
	   @ 20, 53 SAY STR0033 SIZE 160,200 Of oDlg PIXEL //"Esta rotina tem o objetivo alterar os preços de venda dos produtos selecionados"
	
	   @ 56,155 BUTTON STR0034 SIZE 35 ,10   FONT oDlg:oFont ACTION (lContinua := M2A010Val(),Iif(lContinua,oDlg:End(),Nil))  OF oDlg PIXEL  //"Confirma"
	   @ 56,117 BUTTON STR0035 SIZE 35 ,10   FONT oDlg:oFont ACTION (lContinua := .F.,oDlg:End())  OF oDlg PIXEL  //"Cancela"
	   @ 56,079 BUTTON STR0036 SIZE 35 ,10   FONT oDlg:oFont ACTION (Pergunte(aPerg[1,1],.T.))  OF oDlg PIXEL     //"Parâmetros"
		
	ACTIVATE MSDIALOG oDlg CENTERED
Else
	lContinua := M2A010Val( oDados )
EndIf

If lContinua 
	If Empty( oDados )
		Processa({|lEnd| M2A010Proc()})
	Else
		M2A010Proc( .T. )
		SmRestResponse('{"message" : "Alteração de preço finalizada com sucesso!"}', .T.)  
	EndIf
EndIf

Return ( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M2A010Val ºAutor  ³Jorge Cury          º Data ³  19/02/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Valida parametros informados para alteracao do preço        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SMALL                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M2A010Val( oDados )

Local lRetorno := .T.

Default oDados := Nil

If Empty( oDados )
	cProdInic := Mv_Par01
	cProdFina := Mv_Par02
	cGrupInic := Mv_Par03
	cGrupFina := Mv_Par04
	nAltePrec := Mv_Par05
	nTipoAlte := Mv_Par06
	nFormAlte := Mv_Par07
	nValoAlte := Mv_Par08
Else
	cProdInic := oDados[#"initProduct"]								// Produto Inicial ?
	cProdFina := VldEndData( oDados[#"endProduct"] , "B1_CODPROD" )	// Produto Final ?
	cGrupInic := oDados[#"initGroupProd"]							// Grupo Inicial ?
	cGrupFina := VldEndData( oDados[#"endGroupProd"] , "B1_CODGRP" )// Grupo Final ?
	nAltePrec := oDados[#"priceType"]								// Alt. Tipos de Preços ? Todos/Padrão/Promocional/Preferêncial
	nTipoAlte := oDados[#"arithmeticOperation"]						// Tipo de Alteração ? Acréscimo/Descréscimo
	nFormAlte := oDados[#"optionValueType"]							// Forma de Alteração ? Percentual/Valor
	nValoAlte := oDados[#"value"]									// Numerário (Valor)
EndIf

If cProdInic > cProdFina
 	HELP(2,"PRCALT1",STR0037,STR0038) //"Produtos Invalidos","Produto Final deve ser igual ou maior que o Inicial."
 	lRetorno := .F.
EndIf

If cGrupInic > cGrupFina
  	HELP(2,"PRCALT2",STR0039,STR0040) //"Grupos Invalidos","Grupo Final deve ser igual ou maior que o Inicial."
 	lRetorno := .F.
EndIf

If nFormAlte == 1 .And. nTipoAlte == 2 .And. nValoAlte > 100
  	HELP(2,"PRCALT3",STR0041,STR0042) //"Relações Inválidas","Não se pode reduzir o valor de um produto mais que 100%"
 	lRetorno := .F.
EndIf

Return(lRetorno)

//==============================================================================
/*/{Protheus.doc} VldEndData
Função que preenche os parâmtros de range quando estiverem vazios

@param		cVal	, caracter	, Valor do parâmetro
@return		cCampos	, caracter	, Nome do campo

@author		Jonatas Martins
@since		28/12/2015
@version	11.8
/*/
//==============================================================================
Static Function VldEndData( cVal, cCampo ) 

Default cVal	:= ""
Default cCampo	:= ""

If ! Empty( cCampo ) .And. Empty( cVal ) 
	cVal := Replicate( "Z" , TamSX3(cCampo)[1] ) 	
EndIf

Return ( cVal )

//==============================================================================
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M2A010ProcºAutor  ³Jorge Cury          º Data ³  19/02/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Processa a alteracao de precos                              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SMALL                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M2A010Proc( lRestCall )

Local aAreaAuxi := GetArea()
Local nSinal    := IIf(nTipoAlte == 1,1,-1)

Default lRestCall := .F.

dbSelectArea("SB1")
dbSetOrder(1)

If !lRestCall
	ProcRegua(RecCount())
EndIf

Set SoftSeek On
dbSeek(xFilial("SB1")+cProdInic)
Set SoftSeek Off

While !Eof() .And. SB1->B1_CodProd <= cProdFina .And. xFilial("SB1") == SB1->B1_Filial

	If !lRestCall
		IncProc(STR0043)
	EndIf

	If SB1->B1_CodGrp < cGrupInic .Or.;
   		SB1->B1_CodGrp > cGrupFina
   		dbSkip()
   		Loop
	EndIf	

	RecLock("SB1",.F.)
	Do Case
		Case nAltePrec == 1
			If nFormAlte == 1
				SB1->B1_Prv1 := SB1->B1_Prv1 + (SB1->B1_Prv1 * ((nValoAlte/100) * nSinal))
				SB1->B1_Prv2 := SB1->B1_Prv2 + (SB1->B1_Prv2 * ((nValoAlte/100) * nSinal))
				SB1->B1_Prv3 := SB1->B1_Prv3 + (SB1->B1_Prv3 * ((nValoAlte/100) * nSinal))
			Else
				SB1->B1_Prv1 := M2A010RetP(SB1->B1_Prv1,SB1->B1_Prv1 + (nValoAlte * nSinal))
				SB1->B1_Prv2 := M2A010RetP(SB1->B1_Prv2,SB1->B1_Prv2 + (nValoAlte * nSinal))
				SB1->B1_Prv3 := M2A010RetP(SB1->B1_Prv3,SB1->B1_Prv3 + (nValoAlte * nSinal))
			EndIf	
		Case nAltePrec == 2
			If nFormAlte == 1
				SB1->B1_Prv1 := SB1->B1_Prv1 + (SB1->B1_Prv1 * ((nValoAlte/100) * nSinal))
			Else
				SB1->B1_Prv1 := M2A010RetP(SB1->B1_Prv1,SB1->B1_Prv1 + (nValoAlte * nSinal))
			EndIf	
		Case nAltePrec == 3
			If nFormAlte == 1
				SB1->B1_Prv2 := SB1->B1_Prv2 + (SB1->B1_Prv2 * ((nValoAlte/100) * nSinal))
			Else
				SB1->B1_Prv2 := M2A010RetP(SB1->B1_Prv1,SB1->B1_Prv2 + (nValoAlte * nSinal))
			EndIf	
		Case nAltePrec == 4
			If nFormAlte == 1
				SB1->B1_Prv3 := SB1->B1_Prv3 + (SB1->B1_Prv3 * ((nValoAlte/100) * nSinal))
			Else
				SB1->B1_Prv3 := M2A010RetP(SB1->B1_Prv1,SB1->B1_Prv3 + (nValoAlte * nSinal))
			EndIf	
	EndCase
	MsUnLock()
	
   dbSkip()
EndDo
RestArea(aAreaAuxi)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M2A010ProcºAutor  ³Jorge Cury          º Data ³  19/02/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Retorna o preco alterado, se possivel                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SMALL                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M2A010RetP(nValOrig,nValAlte)

Local nValRet := nValAlte

If nTipoAlte == 2 .And. (nValAlte < 0)
	HELP(2,"PRCALT4",STR0045,STR0046+SB1->B1_CodProd+STR0047) //"Produto não alterado","O produto "+SB1->B1_Prod+" não foi alterado pois seu preço de venda não pode ser menor que zero"
	nValRet := nValOrig
EndIf	

Return(nValRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M2A010BMP ºAutor  ³Fluvio              º Data ³  07/22/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Funcao utilizada para exibir/alterar a imagem do Produto.   º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM2A010                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function M2A010BMP

Local	cCombo		:= ''
Local	lContinua	:= .T.
Local 	cPathBMP	:= GetMv("MV_DIRBMP")
Local 	cRootPath 	:= GetPvProfString(GetEnvServer(),"RootPath","","totvsappserver.ini")
Local 	cNomeArq 	:= ""
Local   nNomArq     := ""
Local   cBinBMP
Local 	oSayBMP
Static	oFotoProd 	// Objeto para mostar a foto do produto
Static	oLogoFirst 	// Objeto para mostar a foto do produto
Private oDlgFoto		// Objeto do form

MakeDir(cPathBMP) // Cria o diretorio de backup se não existir

If MakeDir(cPathBMP) == 0
	Help(2,"NODIR",STR0048,STR0049+cPathBMP) //### //"Erro"###"Falha na criação da pasta "
	Return
EndIf

DEFINE MSDIALOG oDlgFoto FROM 0,0 TO 375,315 TITLE (STR0050) PIXEL // "Imagem"
   
	cNomeArq := cArq
	If Empty(cArq)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Carrega o logo do First.     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		@ 02,05 SAY oSayBMP VAR (STR0051) SIZE 50,8 PIXEL COLOR CLR_BLACK OF oDlgFoto //"Foto n„o disponivel"
  		@ 10,05 BITMAP oFotoProd FILENAME cArq SIZE 150,150 OF oDlgFoto PIXEL
		@ 65,45 BITMAP oLogoFirst RESNAME "FIRST" SIZE 70,70 OF oDlgFoto PIXEL NOBORDER	   
	Else
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Carrega a imagem do produto. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		@ 02,05 SAY oSayBMP VAR ArqSemDir(cNomeArq) SIZE 50,8 PIXEL COLOR CLR_BLACK OF oDlgFoto //"Foto n„o disponivel"	
		@ 10,05 BITMAP oFotoProd FILENAME cArq SIZE 150,150 OF oDlgFoto PIXEL	   		
	EndIf   
             
	If nOpcY == 3 .Or. nOpcY == 4	//-- Inclui ou Altera
	   @ 163, 05 SAY STR0052 Of oDlgFoto PIXEL  //"Arquivo"
	   @ 163, 32 MSGET cArq Picture '@' Of oDlgFoto PIXEL SIZE 80,9
	   @ 163,113 BUTTON STR0053 SIZE 30 ,11 FONT oDlgFoto:oFont ACTION (cArq:=cGetFile(STR0054, STR0019,,,.T.),IIF(ArqBMPOK(cArq,oFotoProd,oSayBMP,oLogoFirst), .T., cArq := cNomeArq)) OF oDlgFoto PIXEL  //"Procurar" ### "Arquivo de imagem JPG| *.JPG | Arquivo de imagem BMP| *.BMP | Todos os Arquivos | *.* |"
	
	   @177,082 BUTTON STR0055 SIZE 35 ,10   FONT oDlgFoto:oFont ACTION (lContinua := .F.,oDlgFoto:End())  OF oDlgFoto PIXEL  //"Cancela"
	   @177,119 BUTTON STR0056 SIZE 35 ,10   FONT oDlgFoto:oFont ACTION (lContinua := .T.,oDlgFoto:End(),lAltFoto := .T.)  OF oDlgFoto PIXEL  //"Confirma"
   EndIf
   
ACTIVATE MSDIALOG oDlgFoto	

If lContinua .And. !Empty(cArq) 
	cNomArq := RetNomArq(cArq)
	If File(cArq)
		cBinBMP := SmMemoRead(cArq)
		__CopyFile(cArq,cPathBMP+cNomArq)
		cArq := cPathBMP+cNomArq
		SmSysSet(cArq, cBinBMP)
	Else
		cArq := SB1->B1_BITMAP
	EndIf
ElseIf !(lContinua)
	If nOpcY == 3
		cArq := ""   
   Else 
		cArq := SB1->B1_BITMAP
	EndIf
EndIf

Return()           

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M2A010AxP ºAutor  ³Fluvio              º Data ³  07/23/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Rotina que chama o AxPrepare para Inclusao e Alteracao.     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM2A010                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2A010AxP(cAlias,cTitle,nOpcx)
Local nAxPrepare:=0
Local lRefresh
Local nI        := 0
Local cAtuProd  := GetMv("MV_CODPROD")
Local oLicense   := SmGetLicense()
Local lHasMobi   := oLicense:GetMaxMobi() > 0
Local lHasCShop  := HasCShop()
Local lHasPDV    := SmPDV()
Local cCest	   := SB1->B1_CEST
Local nQuant	   := 0

Private cArq    := SB1->B1_BITMAP
Private nOpcY   := nOpcx //Leva a nOpc para a M2A010BMP
Private lCopia  := .F.
Private lAtuTabPre := .F.
Private oGetDadTab 

If nOpcx == 2
	lVisual := .T.
ElseIf nOpcx == 3 .Or. nOpcx == 4 .Or. nOpcx == 8
	lVisual := .F.
EndIf

If nOpcx == 3 .Or. nOpcx == 4 .Or. nOpcx == 8	//-- Inclui ou Altera ou Cópia
	If nOpcY == 3 .or. nOpcY == 8
		cArq := ""   
	EndIf
	If nOpcx == 8
		nOpcx  := 3
		lCopia := .T.                 
		lRefresh := .F.
		bRefresh := {||SM2010RfhCpy()}
	EndIf
	aCpos      := GetFields(nOpcx)	
	nAxPrepare:=AxPrepare(cAlias,cTitle,nOpcx,nOpcx,aCpos,aButtons,,"PrdBMPok()","AtuTabPadr(oGetDadTab)",,lRefresh)
ElseIf nOpcx == 2
	nAxPrepare:=AxPrepare(cAlias,cTitle,2,nOpcx,,aButtons,,,,)
EndIf

//Efetua a gravação do caminho da imagem do produto
If nAxPrepare > 0 .And. (nOpcx == 3 .Or. nOpcx == 4)	//-- Inclui ou Altera
	RecLock("SB1",.F.)
	SB1->B1_BITMAP:=cArq
	SB1->(MsUnlock())  
	
	If nOpcx == 3 .And. !Empty(cAtuProd) //apenas na inclusão
	
		//atualiza o parâmetro caso use numeração automatica de produto
		//Mesmo que o usuário tenha digitado outro código, o parâmetro vai considerar apenas
		//a lógica de sua própria sequência
		GrvSX6Emp(cEmpAnt,"MV_CODPROD", SmNextSeq({|| cAtuProd }, "SB1"))
	EndIf
	
	dbSelectArea("SB1")
	
	If lAtuTabPre		
		AtuTabPre(oGetDadTab:aCols,nOpcx)
		lAtuTabPre := .F.
		oGetDadTab := Nil
	EndIf
	
	// Excuta a integração de Produtos com o Mobilidade, PDV e E-Commerce 
	If nAxPrepare > 0 .And. (;
		(FieldPos("B1_UMOVME") > 0 .And. B1_UMOVME == "1" .And. Empty(B1_MSEXP)) .Or.;
	   (FieldPos("B1_IPDV") > 0 .And. B1_IPDV == "1" .And. B1_IPDVATV == "1") .Or.;
	   (FieldPos("B1_ICSHOP") > 0 .And. B1_ICSHOP == "1"))
	   
		If lHasMobi .Or. lHasPDV .Or. lHasCShop //Verifica se há integração Ativa
			Sm010Integra("SB1", {Recno()}, GetMV("MV_UMOVMAN"))
		EndIf
	EndIf	
EndIf

	If FieldPos("B1_CEST") > 0 .and. !EMPTY(B1_CEST)
		If nOpcx == 3 //inclusão
			If MsgYesNo(STR0117)
				nQuant := M2A270Prod(B1_NCM,B1_CEST)
				MsgInfo(Alltrim(STR(nQuant)) + " registro(s) alterado(s)")
			EndIf
		ElseIf nOpcx == 4 //alteração
			If Alltrim(cCest) != Alltrim(B1_CEST)
				If MsgYesNo(STR0117)
					nQuant := M2A270Prod(B1_NCM,B1_CEST)
					MsgInfo(Alltrim(STR(nQuant)) + " registro(s) alterado(s)")
				EndIf
			EndIf
		EndIf
	EndIf

//Se houver arquivo de trabalho, atualiza tabela SA5, apaga arquivo e índices referentes
If Select("TRB") > 0 

	If nAxPrepare > 0 .And. (nOpcx == 3 .Or. nOpcx == 4)	//-- Inclui ou Altera
		M2A090Inc(SB1->B1_CODPROD,"P")
	EndIf

	dbSelectArea("TRB")
	dbCloseArea()

	Ferase(cNomArq+GetDBExtension())
	Ferase(cNomArq1+OrdBagExt())
	Ferase(cNomArq2+OrdBagExt())
EndIf

Return()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PrdBMPok  ºAutor  ³Fluvio              º Data ³  07/24/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Atualiza imagem para gravacao na SB1.                       º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM2A010                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PrdBMPok()
Local aArea      := GetArea()
Local lRet       := .T.
M->B1_BITMAP := cArq

lRet := Existchav("SB1",M->B1_CODPROD,1)

If lCopia
	// Esta validação foi criada porquê a validação do dicionário não funcionou na opção de cópia.
	DbSetOrder(1)
	If DbSeek(xFilial("SB1")+M->B1_CODPROD)
		lRet := .F.
		HELP(2,"JAGRAVADO",STR0057,STR0058) //"Já existe o registro com esta informação.","Troque a chave principal deste registro."
	Else
		SB1->(DbSetOrder(5))
		If !Empty(M->B1_CODBAR) .And. SB1->(DbSeek(xFilial("SB1")+M->B1_CODBAR))
			lRet := .F.
			SmHelp(2, "CODBAR", STR0030 + AllTrim(M->B1_CODBAR) + STR0031 + AllTrim(SB1->B1_CODPROD), STR0128)
		EndIf
	EndIf
EndIf

If lRet
	lRet := PrdBMPok2()
EndIf

RestArea( aArea )
Return lRet

/*/{Protheus.doc} PrdBMPok2
Validações adicionais para o salvamento do produto

@param oModel, object, model do produto caso a chamada venha de uma rotina MVC
/*/
Function PrdBMPok2(oModel)
Local lRet := .T.

IF lRet .And.  M->B1_TIPO == "3" .And. Empty(M->B1_NCM)
	lRet := SmMVCYesNo(oModel, "O NCM é obrigatório para envio de NFe, mas está em branco. Esta informação pode ser preenchida depois. Deseja continuar?")
	If !lRet
		Help(2,"",STR0098,STR0099)
	EndIf
EndIf

IF lRet .And.  M->B1_TIPO == "7" .And. (Empty(M->B1_CODISS) .Or. Empty(M->B1_TRIBMUN)) ;
	.And. !SmMVCYesNo(FWModelActive(), STR0118)
	//
	Help(2,"",STR0100,STR0101)
	lRet := .F.
EndIf

If lRet
	lRet := VldOrigPrd()
EndIf

#IFDEF TOP
	If lRet .And. ALTERA .And. M->B1_ATIVO != "2"
		lRet := SmUniqCBar(M->B1_CODBAR, M->B1_CODBAR2)
	EndIf
#ENDIF

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ArqBMPOK  ºAutor  ³Fluvio              º Data ³  07/25/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Passagem de parametros para botao "confirma". Isso para     º±±
±±º          ³atualizar a imagem.                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM2A010                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ArqBMPOK(cArq,oFotoProd,oSayBMP,oLogoFirst)
Local lRet := .T.

If SmFileSize(cArq) <= 512 * 1024
	oFotoProd:CBMPFILE:=cArq
	oSayBMP:CCAPTION:=ArqSemDir(cArq)
	If oLogoFirst != NIL
		oLogoFirst:LVISIBLE:=.F.
	EndIf
Else
	MsgInfo("Tamanho do arquivo não permitido. Selecione um arquivo com tamanho máximo de 512kb")
	lRet := .F.
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³M2A010Imp ºAutor  ³Daniel A.M. Moreira º Data ³  13/07/09   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Altera Preco de Impostos dos Produtos	      				  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SMALL                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function M2A010Imp()

Local oDlg, oDlg2
Local oCombo, oBIcm, oBIpi, oBPis, oBIss, oBIns, oBSSai, oBSEnt, oBCof, oBIrf, oBCsl, oBRPis, oBRCof, oIcm, oIpi, oPis, oIss, oIns, oSSai, oSEnt, oCof, oIrf, oCsl, oRPis, oRCof
Local cLine
Local lContinua  	//:= .T.
Local aPerg
Local nIcm  := 0
Local nIpi  := 0
Local nPis  := 0
Local nIss  := 0
Local nSEnt := 0
Local nSSai := 0
Local nCof  := 0
Local nIns  := 0
Local nIrf  := 0
Local nCsl  := 0
Local nRPis := 0
Local nRCof := 0
Local lIcm  := .F.
Local lIpi  := .F.
Local lPis  := .F.
Local lIss  := .F.
Local lIns  := .F.
Local lSSai := .F.
Local lSEnt := .F.
Local lCof  := .F.
Local lIrf  := .F.
Local lCsl  := .F.
Local lRPis := .F.
Local lRCof := .F.
Local oMainWnd 	:= GetMainWnd()
Local oDados	:= SmRestContent()
Local lRet		:= .F.

aPerg := {;
{"M2A011","01","Produto Inicial    ?","Produto Inicial    ?","Produto Inicial    ?","mv_ch1","C",15,0,0,"G","FM2M010P01()","MV_PAR01","","","","","","","","","","","","","","","","","","","","","","","","","SB1"},;
{"M2A011","02","Produto Final      ?","Produto Final      ?","Produto Final      ?","mv_ch2","C",15,0,0,"G","FM2M010P02()","MV_PAR02","","","","","","","","","","","","","","","","","","","","","","","","","SB1"},;
{"M2A011","03","Grupo Inicial      ?","Grupo Inicial      ?","Grupo Inicial      ?","mv_ch3","C",04,0,0,"G","FM2M010P03()","MV_PAR03","","","","","","","","","","","","","","","","","","","","","","","","","SBM"},;
{"M2A011","04","Grupo Final        ?","Grupo Final        ?","Grupo Final        ?","mv_ch4","C",04,0,0,"G","FM2M010P04()","MV_PAR04","","","","","","","","","","","","","","","","","","","","","","","","","SBM"},;
{"M2A011","05","NCM Inicial        ?","NCM Inicial        ?","NCM Inicial        ?","mv_ch5","C",10,0,0,"G","FM2M010P05()","MV_PAR05","","","","","","","","","","","","","","","","","","","","","","","","",""},;
{"M2A011","06","NCM Final          ?","NCM Final          ?","NCM Final          ?","mv_ch6","C",10,0,0,"G","FM2M010P06()","MV_PAR06","","","","","","","","","","","","","","","","","","","","","","","","",""}}

CreateSX1(aPerg)

Pergunte(aPerg[1,1],.F.) 

If Empty( oDados )
	DEFINE MSDIALOG oDlg FROM 107,99  TO 300,520 TITLE "Alteração de Impostos" Of oMainWnd PIXEL //"Alteração de Impostos"
	   DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD
	
	   @ 0,0 BITMAP oBmp RESNAME "LOGIN" Of oDlg SIZE 040,200 NOBORDER When .F. PIXEL
	
	   @ 8 ,53 SAY "" of oDlg SIZE 80,9 PIXEL FONT oBold //""
	   @ 15, 50 TO 17,230 Label '' Of oDlg PIXEL
	   @ 20, 53 SAY "Esta rotina tem o objetivo de ser um facilitador na alteração de alíquotas de impostos referentes ao cadastro do produto. Informe os parâmetros da rotina e em seguida clique em <Confirmar>." SIZE 160,200 Of oDlg PIXEL //"Esta rotina tem o objetivo alterar alíquotas de impostos de produtos selecionados"
	
	   @ 56,155 BUTTON STR0034 SIZE 35 ,10   FONT oDlg:oFont ACTION (lContinua := .T.,oDlg:End()) OF oDlg PIXEL   //"Confirma"
	   @ 56,117 BUTTON STR0035 SIZE 35 ,10   FONT oDlg:oFont ACTION (lContinua := .F.,oDlg:End()) OF oDlg PIXEL   //"Cancela"
	   @ 56,079 BUTTON STR0036 SIZE 35 ,10   FONT oDlg:oFont ACTION (Pergunte(aPerg[1,1],.T.))  OF oDlg PIXEL     //"Parâmetros"
		
	ACTIVATE MSDIALOG oDlg //CENTERED
	
	If lContinua
		DEFINE MSDIALOG oDlg2 FROM 107,99  TO 360,525 TITLE "Alteração de Impostos" Of oMainWnd PIXEL //"Alteração de Impostos"
		
		   //@ 08, 53 SAY "" of oDlg2 SIZE 80,9 PIXEL
		   @ 05, 05 TO 110,210 Label 'Marque os impostos que serão alterados e informe seus respectivos valores' Of oDlg2 PIXEL
		   @ 15,018 SAY "Aliq.ICMS" SIZE 40, 10 Of oDlg2 PIXEL
		   @ 22,008 CHECKBOX oBIcm Var lIcm SIZE 20,16 PIXEL Of oDlg2 PIXEL ON CLICK (Iif(lIcm,oIcm:Enable(),oIcm:Disable()),oIcm:SetFocus())
		   @ 22,018 GET oIcm VAR nIcm SIZE 40, 10 Picture "@E 99.99" OF oDlg2 PIXEL Valid Positivo(nIcm)	   
		   @ 15,088 SAY "Aliq.IPI" SIZE 40, 10 Of oDlg2 PIXEL
		   @ 22,080 CHECKBOX oBIpi Var lIpi SIZE 20,16 PIXEL Of oDlg2 PIXEL ON CLICK (Iif(lIpi,oIpi:Enable(),oIpi:Disable()),oIpi:SetFocus())
		   @ 22,088 GET oIpi VAR nIpi SIZE 40, 10 Picture "@E 99.99" OF oDlg2 PIXEL Valid Positivo(nIpi)	   	   
		   @ 15,163 SAY "Aliq.PIS" SIZE 40, 10 Of oDlg2 PIXEL
		   @ 22,155 CHECKBOX oBPis Var lPis SIZE 20,16 PIXEL Of oDlg2 PIXEL ON CLICK (Iif(lPis,oPis:Enable(),oPis:Disable()),oPis:SetFocus())
		   @ 22,163 GET oPis VAR nPis SIZE 40, 10 Picture "@E 99.99" OF oDlg2 PIXEL Valid Positivo(nPis)	   
		   @ 36,018 SAY "Aliq.ISS" SIZE 40, 10 Of oDlg2 PIXEL
		   @ 43,008 CHECKBOX oBIss Var lIss SIZE 20,16 PIXEL Of oDlg2 PIXEL ON CLICK (Iif(lIss,oIss:Enable(),oIss:Disable()),oIss:SetFocus())
		   @ 43,018 GET oIss VAR nIss SIZE 40, 10 Picture "@E 99.99" OF oDlg2 PIXEL Valid Positivo(nIss)
		   @ 36,088 SAY "Soli.Entr." SIZE 40, 10 Of oDlg2 PIXEL
		   @ 43,080 CHECKBOX oBSEnt Var lSEnt SIZE 20,16 PIXEL Of oDlg2 PIXEL ON CLICK (Iif(lSEnt,oSEnt:Enable(),oSEnt:Disable()),oSEnt:SetFocus())
		   @ 43,088 GET oSEnt VAR nSEnt SIZE 40, 10 Picture "@E 999.99" OF oDlg2 PIXEL Valid Positivo(nSEnt)
		   @ 36,163 SAY "Soli.Said." SIZE 40, 10 Of oDlg2 PIXEL
		   @ 43,155 CHECKBOX oBSSai Var lSSai SIZE 20,16 PIXEL Of oDlg2 PIXEL ON CLICK (Iif(lSSai,oSSai:Enable(),oSSai:Disable()),oSSai:SetFocus())
		   @ 43,163 GET oSSai VAR nSSai SIZE 40, 10 Picture "@E 999.99" OF oDlg2 PIXEL Valid Positivo(nSSai)
		   @ 57,018 SAY "Aliq.COF" SIZE 40, 10 Of oDlg2 PIXEL
		   @ 64,008 CHECKBOX oBCof Var lCof SIZE 20,16 PIXEL Of oDlg2 PIXEL ON CLICK (Iif(lCof,oCof:Enable(),oCof:Disable()),oCof:SetFocus())
		   @ 64,018 GET oCof VAR nCof SIZE 40, 10 Picture "@E 99.99" OF oDlg2 PIXEL Valid Positivo(nCof)
		   @ 57,088 SAY "Aliq.INS" SIZE 40, 10 Of oDlg2 PIXEL
		   @ 64,080 CHECKBOX oBIns Var lIns SIZE 20,16 PIXEL Of oDlg2 PIXEL ON CLICK (Iif(lIns,oIns:Enable(),oIns:Disable()),oIns:SetFocus())
		   @ 64,088 GET oIns VAR nIns SIZE 40, 10 Picture "@E 99.99" OF oDlg2 PIXEL Valid Positivo(nIns)
		   @ 57,163 SAY "Aliq.IRF" SIZE 40, 10 Of oDlg2 PIXEL
		   @ 64,155 CHECKBOX oBIrf Var lIrf SIZE 20,16 PIXEL Of oDlg2 PIXEL	ON CLICK (Iif(lIrf,oIrf:Enable(),oIrf:Disable()),oIrf:SetFocus())
		   @ 64,163 GET oIrf VAR nIrf SIZE 40, 10 Picture "@E 99.99" OF oDlg2 PIXEL Valid Positivo(nIrf)
		   @ 78,018 SAY "Aliq.CSL" SIZE 40, 10 Of oDlg2 PIXEL
		   @ 85,008 CHECKBOX oBCsl Var lCsl SIZE 20,16 PIXEL Of oDlg2 PIXEL ON CLICK (Iif(lCsl,oCsl:Enable(),oCsl:Disable()),oCsl:SetFocus())
		   @ 85,018 GET oCsl VAR nCsl SIZE 40, 10 Picture "@E 99.99" OF oDlg2 PIXEL Valid Positivo(nCsl)
		   @ 78,088 SAY "%Red.PIS" SIZE 40, 10 Of oDlg2 PIXEL
		   @ 85,080 CHECKBOX oBRPis Var lRPis SIZE 20,16 PIXEL Of oDlg2 PIXEL ON CLICK (Iif(lRPis,oRPis:Enable(),oRPis:Disable()),oRPis:SetFocus())
		   @ 85,088 GET oRPis VAR nRPis SIZE 40, 10 Picture "@E 99.99" OF oDlg2 PIXEL Valid Positivo(nRPis)
		   @ 78,163 SAY "%Red.COF" SIZE 40, 10 Of oDlg2 PIXEL
		   @ 85,155 CHECKBOX oBRCof Var lRCof SIZE 20,16 PIXEL Of oDlg2 PIXEL ON CLICK (Iif(lRCof,oRCof:Enable(),oRCof:Disable()),oRCof:SetFocus())
		   @ 85,163 GET oRCof VAR nRCof SIZE 40, 10 Picture "@E 99.99" OF oDlg2 PIXEL Valid Positivo(nRCof)
		   	   	   	   	   	   	
		   @115,136 BUTTON STR0035 SIZE 35 ,10 ACTION (lContinua := .F.,oDlg2:End()) OF oDlg2 PIXEL  //"Cancela"
		   @115,173 BUTTON STR0034 SIZE 35 ,10 ACTION (lContinua := .T.,Iif(lContinua,oDlg2:End(),Nil))  OF oDlg2 PIXEL  //"Confirma"
	
			//Defaults
			oIcm:Disable()
			oIpi:Disable()
			oPis:Disable()
			oIss:Disable()
			oIns:Disable()
			oSSai:Disable()
			oSEnt:Disable()
			oCof:Disable()
			oIns:Disable()
			oIrf:Disable()
			oCsl:Disable()
			oRPis:Disable()
			oRCof:Disable()
			   		
		ACTIVATE MSDIALOG oDlg2 CENTERED			
			
		If lContinua
		    Processa({|lEnd| M2A011Proc(nIcm,;
										nIpi,;
										nPis,;
										nIss,;
										nSEnt,;
										nSSai,;
										nCof,;
										nIns,;
										nIrf,;
										nCsl,;
										nRPis,;
										nRCof,;
										lIcm,;
										lIpi,;
										lPis,;
										lIss,;
										lIns,;
										lSSai,;
										lSEnt,;
										lCof,;
										lIns,;
										lIrf,;
										lCsl,;
										lRPis,;
										lRCof )})
		Endif
	EndIf
Else
	lRet := M2A010RImp( oDados )
	
	If lRet 
		SmRestResponse('{"message" : "Atualização de impostos finalizada com sucesso!"}', .T.)
	EndIf
EndIf

Return ( lRet )

//==============================================================================
Function M2A011Proc( 	nIcm,;
						nIpi,;
						nPis,;
						nIss,;
						nSEnt,;
						nSSai,;
						nCof,;
						nIns,;
						nIrf,;
						nCsl,;
						nRPis,;
						nRCof,;
						lIcm,;
						lIpi,;
						lPis,;
						lIss,;
						lIns,;
						lSSai,;
						lSEnt,;
						lCof,;
						lIns,;
						lIrf,;
						lCsl,;
						lRPis,;
						lRCof,;
						lRestCall )
Local cChave
Local cIndex  := ""
Local cNcmDe := STRTRAN(mv_par05,".","")
Local cNcmAte:= STRTRAN(mv_par06,".","")

Default lRestCall	:= .F.

//Adicionado para não apresentar erro no momentro da filtragem por NCM
cNcmDe:= cNcmDe+ space(Len(Criavar("SB1","B1_NCM"))-Len(cNcmDe))
cNcmAte:= cNcmAte+ space(Len(Criavar("SB1","B1_NCM"))-Len(cNcmAte))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Filtra o arquivo                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SB1")
cIndex 	:= CriaTrab(Nil,.F.)
cChave  := "B1_FILIAL+B1_CODPROD"
cCond	:= 'B1_CODPROD >="'+(mv_par01)+'" .And. B1_CODPROD <="'+(mv_par02)+'" .And. '
cCond	+= 'B1_CODGRP >="'+(mv_par03)+'" .And. B1_CODGRP <="'+(mv_par04)+'" .And. '
cCond	+= 'B1_NCM >="'+cNcmDe+'" .And. B1_NCM <="'+cNcmAte+'"'

IndRegua("SB1",cIndex,cChave,,cCond,STR0010, IF(!lRestCall,.T.,.F.) )   //"Selecionando Registros..."
nIndexSB1 := RetIndex("SB1")
#IFNDEF TOP
	dbSetIndex(cIndex+OrdBagExt())
#ENDIF

If !lRestCall
	ProcRegua(RecCount())
EndIf

dbSetOrder(nIndexSB1+1)
dbGoTop()

While SB1->(!Eof())

	If !lRestCall
		IncProc()
	EndIf
	
	Reclock("SB1",.F.)
	SB1->B1_PICM 	:= Iif(lIcm,nIcm,SB1->B1_PICM)
	SB1->B1_IPI		:= Iif(lIpi,nIpi,SB1->B1_IPI)
	SB1->B1_ALIQISS := Iif(lIss,nIss,SB1->B1_ALIQISS)
	SB1->B1_PICMENT := Iif(lSEnt,nSEnt,SB1->B1_PICMENT)
	SB1->B1_PICMRET := Iif(lSSai,nSSai,SB1->B1_PICMRET)
	SB1->B1_PPIS	:= Iif(lPis,nPis,SB1->B1_PPIS)
	SB1->B1_PCOFINS	:= Iif(lCof,nCof,SB1->B1_PCOFINS)
	SB1->B1_PINSS	:= Iif(lIns,nIns,SB1->B1_PINSS)
	SB1->B1_PIRRF	:= Iif(lIrf,nIrf,SB1->B1_PIRRF)
	SB1->B1_PCSLL	:= Iif(lCsl,nCsl,SB1->B1_PCSLL)
	SB1->B1_REDPIS	:= Iif(lRPis,nRPis,SB1->B1_REDPIS)
	SB1->B1_REDCOF	:= Iif(lRCof,nRCof,SB1->B1_REDCOF)
	MsUnlock()
	
	SB1->(dbSkip())
	
EndDo

dbSelectArea("SB1") 
RetIndex("SB1")
Set Filter To
If !Empty(cIndex)
	FErase( cIndex+OrdBagExt())
EndIf	

Return Nil

Function FM2M010P01
Return ( Vazio() .Or. (ExistCpo('SB1') .And. FValProAti(Mv_Par01)) .Or. Iif(!Empty(Mv_Par02),Mv_Par02 >= Mv_Par01,.T.)  )

Function FM2M010P02
Return ( Vazio() .Or. UPPER(Mv_Par02) == Replicate('Z',15) .Or. (ExistCpo('SB1') .And. Mv_Par02 >= Mv_Par01 .And. FValProAti(Mv_Par02)) )

Function FM2M010P03
Return ( Vazio() .Or. ExistCpo('SBM') .Or. Iif(!Empty(Mv_Par04),Mv_Par04 >= Mv_Par03,.T.) )

Function FM2M010P04
Return ( Vazio() .Or. UPPER(Mv_Par04) == Replicate('Z',4) .Or. (ExistCpo('SBM') .And. Mv_Par04 >= Mv_Par03) )

Function FM2M010P05
Return ( Vazio() .Or. Iif(!Empty(Mv_Par06),Mv_Par06 >= Mv_Par05,.T.) )

Function FM2M010P06
Return ( Vazio() .Or. UPPER(Mv_Par06) == Replicate('Z',10) .Or. Mv_Par06 >= Mv_Par05 )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SM2010RfhCpy  ºAutor  ³Felipe          º Data ³  02/12/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Instruções para preencher as variaveis de memória da opção  º±±
±±º          ³ copiar.                                                    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³SM2A010                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SM2010RfhCpy()
Local nI

For nI := 1 to SB1->( FCount() )
	If AllTrim(SB1->(FieldName(nI))) <> "B1_CODPROD"
		&("M->" +  SB1->(FieldName(nI))) :=  SB1->(FieldGet(nI))
	EndIf
Next nI	

M->B1_FCICOD := ""
M->B1_VALIMP := 0
M->B1_REVIMP := 0
M->B1_VENAPU := 0
M->B1_MSEXP  := ""
M->B1_IPDVINT:= ""
M->B1_IPDVID := ""
M->B1_IPDVCHV:= ""
M->B1_UMOVINT:= ""
M->B1_UMOVID := ""

Return .T.	

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  VerfTabPre ºAutor  ³Guilherme Spadaccia º Data ³  21/12/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica se existe tabela de preco vinculada ao produto     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SMALL                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function VerfTabPre()         
Local lRet       := .T.

DbSelectArea("DA1")
DbSetOrder(2)
If DbSeek(xFilial("DA1")+SB1->B1_CODPROD)
	Help(2,"EXCLUIR",STR0060,STR0061)
	lRet := .F.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} alttabprc
Altera os valores da tabela de preço do cadastro de produto
@return  lRet  Retorna verdadeiro se o texto for menor que 180 caracteres
@author Raphael Augustos Ferreira
@since 13/11/2012
@version 1.0
/*/
//-------------------------------------------------------------------
FUNCTION alttabprc()  
Local cArq       := ""
If BrowseIni(@cArq)
	GrvPrice(cArq)
EndIf
Return( .T. )

//-------------------------------------------------------------------
/*/{Protheus.doc} BrowseIni
Tela utilizada para achar um arquivo.

@param cArq Informe o arquivo
@return  lContinua  Retorna se o usuário aperto Ok ou Cancela
@author Raphael Augustos Ferreira
@since 13/11/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function BrowseIni(cArq)
Local aCombo     := {"Arquivo CSV"}
Local cArq       := space(100)
Local cCombo     := ""
Local lContinua  := .F.
Local oDlg      
Local oBold     
Local oBmp      
Local oCombo     

DEFINE MSDIALOG oDlg FROM 107,99  TO 400,520 TITLE STR0063 Of oMainWnd PIXEL //"Alteração da Tabela de Preço" 
DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD

@ 0,0 BITMAP oBmp RESNAME "LOGIN" Of oDlg SIZE 100,200 NOBORDER When .F. PIXEL

@ 8 ,53 SAY "" of oDlg SIZE 80,9 PIXEL FONT oBold //""
@ 15, 50 TO 17,230 Label '' Of oDlg PIXEL
@ 20, 53 SAY STR0064 SIZE 160,200 Of oDlg PIXEL //"Está rotina tem por objetivo alterar a tabela de preço de venda."
@ 56, 53 SAY STR0065 Of oDlg PIXEL  //"Arquivo"
@ 56, 80 MSGET cArq Picture '@' Of oDlg PIXEL SIZE 80,9
@ 56,160 BUTTON STR0066 SIZE 30 ,11   FONT oDlg:oFont ACTION (cArq:=cGetFile(STR0067, STR0068,,,.T.))  OF oDlg PIXEL  //"Procurar"
@ 75, 53 SAY STR0079 Of oDlg PIXEL  //"Formato"
@ 75, 80 MSCOMBOBOX oCombo VAR cCombo ITEMS aCombo SIZE 76 ,50 OF oDlg PIXEL 

@130,155 BUTTON STR0069 SIZE 35 ,10   FONT oDlg:oFont ACTION (lContinua := .T.,oDlg:End())  OF oDlg PIXEL  //"Confirma"
@130,117 BUTTON STR0070 SIZE 35 ,10   FONT oDlg:oFont ACTION (lContinua := .F.,oDlg:End())  OF oDlg PIXEL  //"Cancela"
	
ACTIVATE MSDIALOG oDlg CENTERED

Return lContinua

//-------------------------------------------------------------------
/*/{Protheus.doc} BrowseEnd
Tela que exibe log de gravação

@param cCaminho Informe o arquivo
@return  lContinua  Retorna se o usuário aperto Ok ou Cancela
@author Raphael Augustos Ferreira
@since 13/11/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function BrowseEnd(cCaminho)
Local oDlg
Local oBold
DEFAULT cCaminho   := ""
	DEFINE MSDIALOG oDlg FROM 150,220 TO 388,640 TITLE STR0078 PIXEL
	DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD
	       
	cCaminho := HtmlFName(cCaminho)
	                                                         
	@ 1,2 SAY STR0071 of oDlg  //"Esta rotina gerou o seguinte arquivo:"
	@ 2,2 SAY Substr(cCaminho,1,51) of oDlg FONT oBold // Arquivo
	@ 3,2 SAY Substr(cCaminho,52,Len(cCaminho)) of oDlg FONT oBold // Arquivo	
	@ 4,2 SAY STR0072 of oDlg  //"Utilize este arquivo para simples conferência ou no caso de correção da(s)"
	@ 5,2 SAY STR0073 of oDlg  //"linha(s)  inválida(s).  Use como referência o(s) campo(s)  com o conteú do"
	@ 6,2 SAY STR0074 of oDlg  //"'Valor nao definido ou inconsistente' para identificação dos erros."                         
	
	@100,157 BUTTON STR0075 SIZE 35 ,10   FONT oDlg:oFont ACTION (oDlg:End())  OF oDlg PIXEL //'<< Ok >>'
	
	ACTIVATE MSDIALOG oDlg //CENTERED	

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} FormNum
Formata uma string com contéudo numerico.
@param cVal   String com o número separado por virgula
@param nDec   Numero de dezenas
@param nCent  Numero de casas decimais
@return  cRet  Retorna string formatada
@author Raphael Augustos Ferreira
@since 13/11/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function FormNum(cVal,nDec,nCent)
Local cSep       := ","
Local cDec       := ""
Local cCent      := ""
Local cRet       := ""
Default cVal       := ""
Default nDec       := 6
Default nCent      := 2

cDec  := substr(cVal,0,at(cSep,cVal)-1)
cCent := substr(cVal,at(cSep,cVal)+1,len(cVal))

cRet := substr(cDec,0,nDec) + "." + substr(cCent,0,nCent)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} GrvPrice
Lê, gera log e grava as informações no banco de dados.
@param cArq   Informe o caminho do arquivo.
@author Raphael Augustos Ferreira
@since 13/11/2012
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function GrvPrice(cArq)
Local cLine															
Local lErrorFile := .F.												//Erro de leitura do arquivo
Local nI		 := 0												// Utilizado no array de inconsistência
Local aTable	 := {}  											//Array que recebe o CSV     
Local cCabec     := "B1_COD;B1_DESCRI;B1_PRV1;B1_PRV2;B1_PRV3"		//Formato do cabeçalho do arquivo
Local lGrava	 := .T.												//Define se a linha será gravada na tabela
Local aAreaSB1	 := SB1->( GetArea() )
Local oReader
Local oWriter
Private oMainWnd := GetMainWnd()
DEFAULT cArq       := "" 

If Empty(cArq)                                                          
   HELP(2,"ARQINV",STR0076,STR0077) //"Arquivo Invalido.","Escolha o Arquivo Correto."
else
	SB1->( DbSetOrder(1) )
	oReader := BufferedReader():New(cArq)                                                                                                 	
	oWriter := BufferedWriter():New(Substr(cArq,1,Len(cArq)-4)+"_x.csv") // abre o novo arquivo _x.csv para gravacao	      

	nX := 0 
	
	While ! oReader:EndOfStream() 
		                                  	
		lGrava   := .T.	                                                                                             
		cLine   := oReader:ReadLine()
		cResStr := cLine
		cLine   := cLine+";"
	
		If Substr(cLine,1,40) == cCabec
			oWriter:Write(cResStr) // grava no arquivo _x.csv o cabecalho												                         													  
			oWriter:Write(Chr(13) + Chr(10)) // nova linha  

			Loop	
		EndIf        			

		AADD(aTable,{})		
		nPosAtu := 0 
		nY      := 0 //numero da coluna				

		While nY <=4
			nPosAtu := At(";", cLine)
			cString := Substr(cLine, 1,nPosAtu-1)

			if nPosAtu > 0
				While Subs(cString,1,1) == '"' .And. Subs(cString,Len(cString),1) != '"'
					cString += Subs(cLine, nPosAtu,1)
					nPosAtu++                 
					If nPosAtu > (len(cLine)+1)
						lErrorFile := .T.
						Exit
					EndIf
				EndDo
				If lErrorFile
					Exit
				Endif
				cString := STRTRAN(cString,'"','')                                   	           
			Else
				cString := ""
			Endif
			
			nY++
			Do Case // validacao das colunas obrigatorias
				Case nY == 1
					If empty(cString)
						cString := "Valor nao definido ou inconsistente - " + " Código do produto: " + cString					
					ElseIf !empty(cString) .And. !SB1->(DbSeek (xFilial("SB1")+PADR(cString,15," ")))
						cString := "Valor nao definido ou inconsistente - " + " Código do produto: " + cString + " não existe."
					EndIf
				Case nY == 3 .Or. ; // Preco de Venda
					 nY == 4 .Or. ; // Ultimo preco de Compra
					 nY == 5  // Ponto Pedido
					 If Len(cString) > 14
						cString := "Valor nao definido ou inconsistente - Não é permitido mais de 14 caracteres"
					 EndIf               
					 If  At(".",cString) > 0
						cString := "Valor nao definido ou inconsistente - Não é permitido usar o caracter . nesse campo"
					 EndIf
			End Case

			aAdd(aTable[Len(aTable)],cString) //adiciona ao array		
			cLine := Subs(cLine, nPosAtu + 1) //Corta o elemento adicionado ao array
		End
		
		If lErrorFile
			Exit
		Endif		
		
		nX++ // posicao do array

		// verifica se existe inconsistencia no array
		For nI := 1 To Len(aTable[nx])
	 		If SubStr(aTable[nX][nI],0,35) == "Valor nao definido ou inconsistente"
	 		    lGrava := .F.
	 			Exit
	 		EndIf 
		Next
		
	   	If lGrava  .And. !Empty(aTable[nX][1]) .And. SB1->(DbSeek (xFilial("SB1")+Padr(aTable[nX][1],15," ")))		
			//abre a tabela SB1 para gravacao
		   	RecLock("SB1",.F.)
			SB1->B1_PRV1		:= GetDToVal(FormNum(aTable[nX][3],8,5)) // Preco de Venda Tabela 1
			SB1->B1_PRV2		:= GetDToVal(FormNum(aTable[nX][4],8,5)) // Preco de Venda Tabela 2
			SB1->B1_PRV3		:= GetDToVal(FormNum(aTable[nX][5],8,5)) // Preco de Venda Tabela 3
			MsUnLock()
		ElseIf !lGrava // caso existir inconsistencia executa a gravacao no _x.csv
			For nI := 1 To Len(aTable[nx])
				cResStr := aTable[nX][nI] + If(nI==Len(aTable[nx]),"",";")			
				oWriter:Write(cResStr)												                         									
			Next														                         													  
			oWriter:Write(Chr(13) + Chr(10))               
		EndIf        
		
	End
	
	oWriter:Close() // finaliza o arquivo _x.csv de gravacao
	oReader:Close()
	
	cCaminho := Substr(cArq,1,Len(cArq)-4)+"_x.csv"

	BrowseEnd(cCaminho)
EndIf
RestArea(aAreaSB1) 
	
Return

Function M2A010Csv()

Local oDlg
Local oCombo                  
Local cLine
Local cArq		 := SPACE(100)
Local cCombo	 := ''
Local lContinua  := .T.
Local lErrorFile := .F.
Local nZ		 := 0
Local aI		 := {0,0}
Local nFileHandle:= 0
Local aCombo	 := {'Arquivos CSV'}
Local aTable	 := {} 

Private oMainWnd := GetMainWnd()

DEFINE MSDIALOG oDlg FROM 107,99  TO 400,520 TITLE STR0084 Of oMainWnd PIXEL //"Atualizações de campos FCI"
   DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD

   @ 0,0 BITMAP oBmp RESNAME "LOGIN" Of oDlg SIZE 100,200 NOBORDER When .F. PIXEL

   @ 8 ,53 SAY "" of oDlg SIZE 80,9 PIXEL FONT oBold //""
   @ 15, 50 TO 17,230 Label '' Of oDlg PIXEL
   @ 20, 53 SAY STR0080 SIZE 160,200 Of oDlg PIXEL //"Esta rotina tem o objetivo de atualizar os campos do FCI a partir de um arquivo CSV"
   @ 56, 53 SAY STR0014 Of oDlg PIXEL  //"Arquivo"
   @ 56, 80 MSGET cArq Picture '@' Of oDlg PIXEL SIZE 80,9
   @ 56,160 BUTTON STR0015 SIZE 30 ,11   FONT oDlg:oFont ACTION (cArq:=cGetFile(STR0011, STR0019,,,.T.))  OF oDlg PIXEL  //"Procurar"
   @ 75, 53 SAY STR0017 Of oDlg PIXEL  //"Formato"
   @ 75, 80 MSCOMBOBOX oCombo VAR cCombo ITEMS aCombo SIZE 76 ,50 OF oDlg PIXEL 

   @130,155 BUTTON STR0009 SIZE 35 ,10   FONT oDlg:oFont ACTION (lContinua := .T.,oDlg:End())  OF oDlg PIXEL  //"Confirma"
   @130,117 BUTTON STR0010 SIZE 35 ,10   FONT oDlg:oFont ACTION (lContinua := .F.,oDlg:End())  OF oDlg PIXEL  //"Cancela"
	
ACTIVATE MSDIALOG oDlg CENTERED

If lContinua .And.Empty(cArq)                                                          
   HELP(2,"ARQINV",STR0012,STR0013) //"Arquivo Invalido.","Escolha o Arquivo Correto."
ElseIf lContinua

	aI := ImpDelim(cArq, ";", "SB1", {|aLine, nLine| VldFCICSV(aLine, nLine) })
	If aI[1] < 0
		HELP(2,"ARQINV",STR0012,STR0013) //"Arquivo Invalido.","Escolha o Arquivo Correto."
	ElseIf aI[1] > 0
		HELP(2,"ARQINV",Alltrim(Str(aI[1],10,0))+"/"+Alltrim(Str(aI[2],10,0))+STR0081,"") //"Arquivo Invalido.",""
	Else
		Aviso(STR0082, "", {"Ok"})
	EndIf
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} VldFCICSV
Valida a atualização via CSV de FCI

@param aLine Array com os valores ou nome dos campos
@param nLine Número da linha atual

@return Verdadeiro se aceita a linha, falso se não
@author Thiago Oliveira Santos
@since 27/04/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function VldFCICSV(aLine, nLine)
Local lRet       := .T.
Local cAllow     := "B1_FCICOD|B1_VALIMP|B1_REVIMP|B1_VENAPU"
Local nI         := .F.

If nLine == 1
	If Len(aLine) > 5
		lRet := .F.
	Else
		For nI := 2 to Len(aLine)
			If !aLine[nI] $ cAllow
				lRet := .F.
				Exit
			EndIf
		End
	Endif
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M2A010TP
Abre todas as tabelas de preço que contem esse produto

@author Guilherme Spadaccia
@since 20/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function M2A010TP(lVisual)
Local oDlg
Local oMainWnd
Local oGetDad
Local nOpc       := 0
Local nI          := 0
Local aHeader    := {} 
Local aCols      := {}
Local aColsBkp   := {}
Local aButtons   := {}

If Empty(M->B1_CODPROD) .Or. Empty(M->B1_DESCRI)
	Help("Produto",2,STR0085,STR0086)
Else
	Aadd(aHeader,AHeadUnic("DA1_CODTAB"))
	Aadd(aHeader,AHeadUnic("DA1_DESTAB"))
	Aadd(aHeader,AHeadUnic("DA1_PRCVEN"))
	Aadd(aHeader,AHeadUnic("DA1_ESTADO"))
	Aadd(aHeader,AHeadUnic("DA1_QTDLOT"))
	
	//--------------------------------------------------------------------------
	//Faz algumas alterações nas informações adquiridas pela função AHeadUnic
	//--------------------------------------------------------------------------
	aHeader[2][12] := "" //Remove iniciador padrão do campo Desc. Tabela
	aHeader[1][16] := {{64,"DA1_DESTAB","Posicione('DA0',1,M->DA1_CODTAB,'DA0_DESCRI')"},;
		                {128,"DA1_DESTAB","Posicione('DA0',1,M->DA1_CODTAB,'DA0_DESCRI')"}} //Adiciona um gatilho ao código da tabela de preço
	aHeader[4][6] := "VldTabPadr()"
	
	DbSelectArea("DA1")
	DA1->(DbSetOrder(2))
	DA1->(DbSeek(xFilial("DA1")+M->B1_CODPROD))
	
	If !lAtuTabPre
		//Atualiza a aCols com as tabelas de preço presentes na SB1
		If !Empty(M->B1_PRV1)
			Aadd(aCols,{"001",Posicione("DA0",1,"001","DA0_DESCRI"),M->B1_PRV1,"  ",0,"001",.F.})
		EndIf
		If !Empty(M->B1_PRV2)
			Aadd(aCols,{"002",Posicione("DA0",1,"002","DA0_DESCRI"),M->B1_PRV2,"  ",0,"002",.F.})
		EndIf
		If !Empty(M->B1_PRV3)
			Aadd(aCols,{"003",Posicione("DA0",1,"003","DA0_DESCRI"),M->B1_PRV3,"  ",0,"003",.F.})
		EndIf
		
		//Atualiza a aCols com as tabelas de preço presentes na DA1
		While DA1->(!EOF()) .And. DA1->DA1_CODPRO == M->B1_CODPROD
			Aadd(aCols,{DA1_CODTAB,Posicione("DA0",1,DA1_CODTAB,"DA0_DESCRI"),DA1_PRCVEN,DA1_ESTADO,DA1_QTDLOT,DA1->(RecNo()),.F.})
			DA1->(DbSkip())
		End
		
		//Caso nao tenha nenhuma tabela inclui uma linha em branco
		If Empty(aCols)
			Aadd(aCols,{Space(3),Space(30),0,Space(2),999999.99,.F.})
		EndIf
		
	Else
		aCols := oGetDadTab:aCols
	EndIf
		DEFINE MSDIALOG oDlg FROM 5,5 TO 550,800 TITLE STR0087 Of oMainWnd PIXEL
		
		//         MsGetDados():New(nTop,nLeft,nBottom,nRight,uAlias ,nMode           ,aAlter,aNotUsed,cLinhaOk    ,cTudoOk     ,cIniCpos,lDeleta,nFreeze,lEmpty,nIncLinha)
		oGetDad := MsGetDados():New(015  ,005  ,260    ,390    ,aHeader,Iif(lVisual,2,3),       ,         ,"aColsTbPOk","aColsTbPOk",         ,.T.     ,        ,       ,        )
		oGetDad:aHeader := aHeader
		oGetDad:aCols := aCols
	
	ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar(oDlg,{||IIF( aColsTbPOk(oGetDad),(nOpc:=1,oDlg:End()),(nOpc:=0))},{||oDlg:End()},,aButtons)
	
	If nOpc == 1
		lAtuTabPre := .T.
		oGetDadTab := oGetDad
	EndIf
EndIf

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} aColsTbPOk(oGetDad)
Valida as informações da GetDados

@Param oGetDad, objeto, objeto criado pela classe MsGetDados

@author Guilherme Spadaccia
@since 20/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function aColsTbPOk(oGetDad)
Local lRet       := .T.
Local nI         := 0
Local aArea      := GetArea()
Local nLinha     := oGetDad:nAt

DA1->(DbSetOrder(1))


If !oGetDad:aCols[nLinha][Len(oGetDad:aCols[nLinha])]
	If Empty(oGetDad:aCols[nLinha][1])
		lRet := .F.
		Help("Tabela",2,STR0088,STR0089)
	EndIf
	If lRet .And. Empty(oGetDad:aCols[nLinha][3])
		lRet := .F.
		Help("Valor",2,STR0090,STR0091)
	EndIf
	If lRet
		For nI := 1 To Len(oGetDad:aCols)
			If nI != nLinha //Não compara a linha posicionada com ela mesma
				If oGetDad:aCols[nLinha][1] == oGetDad:aCols[nI][1] .And.;
					oGetDad:aCols[nLinha][4] == oGetDad:aCols[nI][4] .And.;
					oGetDad:aCols[nLinha][5] == oGetDad:aCols[nI][5]
					//
					lRet := .F.
					Help("Existe",2,STR0092,STR0093)
				EndIf
			EndIf
		Next nI
	EndIf
EndIf

RestArea(aArea)

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} AtuTabPre(aCols)
Atualiza a tabela de preços com o produto informado

@Param aCols, array, array com os dados da GetDados

@author Guilherme Spadaccia
@since 20/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function AtuTabPre(aCols,nOpc)
Local nI         := 0
Local nPos       := 0
Local aItemTab  := {}
Local cItem     := ""
Local cUltItem  := ""

DBSelectArea("DA1")
DA1->(DbGoTop())

For nI := 1 To Len(aCols)
	//se foi alterado de uma tabela incluida manualmente para as tabelas 001, 002 e 003
	If aCols[nI][1] $ "001|002|003" .And. ValType(aCols[nI][6]) == "N"
		DbGoTo(aCols[nI][6])
		
		RecLock("DA1",.F.)
		DbDelete()
		MsUnlock()
		
		AtuTabPadr(aCols)
		
	ElseIf !aCols[nI][1] $ "001|002|003"
		//Posição 7 da aCols só será numerica para os itens que ja existem na tabela DA1,
		//para os itens que foram incluidos essa posição será lógica
		If ValType(aCols[nI][6]) == "N"
			DbGoTo(aCols[nI][6])
			
			//atualiza os dados do produto
			If aCols[nI][1] != DA1->DA1_CODTAB .Or. aCols[nI][3] != DA1->DA1_PRCVEN .Or. aCols[nI][4] != DA1->DA1_ESTADO .Or. aCols[nI][5] != DA1->DA1_QTDLOT
				//se atualizou e a linha nao esta deletada inclui na tabela
				If !aCols[nI][Len(aCols[nI])]
					RecLock("DA1",.F.)
					DA1->DA1_CODTAB := aCols[nI][1]
					DA1->DA1_PRCVEN := aCols[nI][3]
					DA1->DA1_ESTADO := aCols[nI][4]
					DA1->DA1_QTDLOT := aCols[nI][5]
					MsUnlock()
				EndIf
				//se a linha esta deletada apaga da tabela
			ElseIf aCols[nI][Len(aCols[nI])]
				RecLock("DA1",.F.)
				DbDelete()
				MsUnlock()
			EndIf
			
		Else
			//se o produto não existe na tabela e nao esta deletado o inclui
			If !aCols[nI][Len(aCols[nI])]
				//Determina se o valor do próximo item esta no buffer
				nPos := aScan(aItemTab,{|x| x[1] == aCols[nI][1]})
				If nPos > 0
					cItem := aItemTab[nPos][2]
					aItemTab[nPos][2] := Soma1(aItemTab[nPos][2],Len(DA1->DA1_ITEM))
				Else
					cItem := UltItemTB(aCols[nI][1])
					aAdd(aItemTab,{aCols[nI][1],Soma1(cItem,Len(DA1->DA1_ITEM))})
				EndIf
		
				RecLock("DA1",.T.)
				DA1->DA1_FILIAL  := xFilial("DA1")
				DA1->DA1_ITEM    := cItem
				DA1->DA1_CODTAB  := aCols[nI][1]
				DA1->DA1_CODPRO  := SB1->B1_CODPROD
				DA1->DA1_DESCRI  := SB1->B1_DESCRI
				DA1->DA1_PRCVEN  := aCols[nI][3]
				DA1->DA1_ESTADO  := aCols[nI][4]
				DA1->DA1_QTDLOT  := aCols[nI][5]
				DA1->DA1_INDLOT  := "000000000999999.99  "
				MsUnlock()
			EndIf
		EndIf
	EndIf
Next nI

Return

//-------------------------------------------------------------------
/*/{Protheus.doc} UltItemTB(cTabPre)
Traz o código do próximo item da tabela de preços informada nos parâmetros 

@Param cTabPre, caracter, código da tabela de preço

@author Guilherme Spadaccia
@since 20/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function UltItemTB(cTabPre)
Local aArea      := GetArea()
Local cFilter    := "DA1_CODTAB == '" + cTabPre + "'"
Local cRet       := ""

DA1->(DbSetOrder(3))
DA1->(DbSetFilter({||&cFilter},cFilter))
DA1->(DbGoBottom())

cRet := Soma1(DA1->DA1_ITEM,Len(DA1->DA1_ITEM))

DA1->(DbClearFilter())

RestArea(aArea)

Return cRet

//-------------------------------------------------------------------
/*/{Protheus.doc} VldTabPadr
Valida se é possível informar o campo estado na tabela de preço.

@author Guilherme Spadaccia
@since 20/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function VldTabPadr()
Local lRet       := .T.

If M->DA1_CODTAB $ '001|002|003'
	lRet := .F.
	Help("Tabela Padrao",2,STR0094,STR0095)
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} AtuTabPadr
Atualiza os valores das tabelas 001, 002 e 003

@author Guilherme Spadaccia
@since 20/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function AtuTabPadr(oGetDadTab)
Local nI         := 0
Local aCols     := {}

If oGetDadTab != Nil
	aCols      := oGetDadTab:aCols
	//atualiza na memória os valores das tabelas 001, 002 e 003
	For nI := 1 To Len(aCols)
		//se alterou da tabela 001, 002 ou 003 para uma incluida
		If !aCols[nI][1] $ "001|002|003" .And. !ValType(aCols[nI][6]) == "N" .And. !ValType(aCols[nI][6]) == "L"
			If aCols[nI][1] != aCols[nI][6]
				RecLock("SB1",.F.)
				If aCols[nI][6] == "001"
					SB1->B1_PRV1 := 0
				ElseIf aCols[nI][6] == "002"
					SB1->B1_PRV2 := 0
				ElseIf aCols[nI][6] == "003"
					SB1->B1_PRV3 := 0
				EndIf
				MsUnlock()
			EndIf
		ElseIf aCols[nI][1] $ "001|002|003"
			RecLock("SB1",.F.)
			If !aCols[nI][Len(aCols[nI])]
				If aCols[nI][1] == "001"
					SB1->B1_PRV1 := aCols[nI][3]
				ElseIf aCols[nI][1] == "002"
					SB1->B1_PRV2 := aCols[nI][3]
				ElseIf aCols[nI][1] == "003"
					SB1->B1_PRV3 := aCols[nI][3]
				EndIf
			Else
				If aCols[nI][1] == "001"
					SB1->B1_PRV1 := 0
				ElseIf aCols[nI][1] == "002"
					SB1->B1_PRV2 := 0
				ElseIf aCols[nI][1] == "003"
					SB1->B1_PRV3 := 0
				EndIf
			EndIf
			MsUnlock()
		EndIf
	Next nI
EndIf
Return .T.

//-------------------------------------------------------------------
/*/{Protheus.doc} NumAutProd
Pega o valor do próximo numero para numeração automatica de produto

@author Guilherme Spadaccia
@since 20/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function NumAutProd()
Local cRet       := Alltrim(GetMv("MV_CODPROD"))
Local aArea      := GetArea()

If Len(cRet) > TamSX3("B1_CODPROD")[1]
	MsgInfo(STR0108 + CRLF + STR0109 + Left(cProx,15) + CRLF + STR0110,STR0111)
	cRet := ""
ElseIf !EMPTY(M->B1_CODPROD)
	cRet := M->B1_CODPROD
ElseIf !Empty(cRet) 
	cRet := SmNextSeq({|| cRet }, "SB1")
EndIf

cCalcCode := cRet
RestArea(aArea)

Return cRet



//-------------------------------------------------------------------
/*/{Protheus.doc} ValidCodBar
Função que valida o campo B1_CODBAR
@author Rafael Santos Machado
@since 28/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Function ValidCodBar()
Local lRet       := .T.
Local nTamCodBar := Len(Alltrim(M->B1_CODBAR))

IF lRet .And. nTamCodBar > 0 .And. nTamCodBar != 8 .And. nTamCodBar != 12 .And. nTamCodBar != 13 .And. nTamCodBar != 14 
	Help(2,"",STR0096,STR0097)
	lRet := .F.
EndIf

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} VldOrigPrd
Função que valida o campo de Origem do Produto.
@author Rafael Santos Machado
@since 28/01/2014
@version 1.0
/*/
//-------------------------------------------------------------------

Function VldOrigPrd()
Local lRet       := .T.

If !Empty(M->B1_VALIMP) .And. !Empty(M->B1_VENAPU)

	IF lRet .And. (M->B1_VALIMP <= (M->B1_VENAPU*0.40)) .And. M->B1_ORIGEM != "5" 
		Help(2,"",STR0102,STR0103)
		lRet := .F.
	EndIf	
	
	IF lRet .And. (M->B1_VALIMP > (M->B1_VENAPU*0.40)) .And. (M->B1_VALIMP < (M->B1_VENAPU*0.70)) .And. M->B1_ORIGEM != "3" 
		Help(2,"",STR0104,STR0105)
		lRet := .F.
	EndIf	
	
	IF lRet .And. (M->B1_VALIMP > (M->B1_VENAPU*0.70)) .And. M->B1_ORIGEM != "8" 
		Help(2,"",STR0106,STR0107)
		lRet := .F.
	EndIf	

EndIf	

Return lRet

//-------------------------------------------------------------------
/*/{Protheus.doc} M2A010Video(lForce)
Faz chamada ao youtube abrindo o vídeo de treinamento da rotina

@Param lForce, lógico, Se .T. força a abertura do vídeo sem a verificar a tabela USRWIZ

@author Janaina Jesus
@since 06/03/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function M2A010Video(lForce)
Local aPage := {}

Default lForce     := .F.

aPage:= {STR0007, "SMWIZARDCOMPONENT", "001",{ ;
			{"URL", "www.youtube.com/embed/2dRiDlX_ZZs"},;
			{"SHARE","http://www.youtube.com/watch?v=2dRiDlX_ZZs"},;
			{"FORCE",lForce}}}

WizVideo(aPage)
Return

//-------------------------------------------------------------------
/*/{Protheus.doc} M2A010UMOV()
Atualiza campo flag do UMov.me

@author Wilson Jorge Tedokon
@since 09/07/2014
@version 1.0
/*/
//-------------------------------------------------------------------
Function M2A010UMOV(cMob, nTipo)
Local oLicense   := SmGetLicense()
Local lHasMobi   := oLicense:GetMaxMobi() > 0
Local lHasCShop  := HasCShop()
Local lHasPDV    := SmPDV()

Local nI         := 0
Local aArea      := GetArea()
Local oTH        := TableHash():New("SB1")
Local aPergs     := 	{}
Local aProdutos  := {}
Local aRecno     := {}
Local bCond
Local bGrv
Local cModulo
Local cMensagem
Local lCall

Default cMob  := ""
Default nTipo := 1

If !lHasPDV .And. !lHasCShop .And. !lHasMobi
	MsgInfo("Este ambiente não possui nenhuma integração.")
Else
	aPergs     := 	{;
							"CODPROD" ;
						,	"CODGRP" ;
						,	"NCM" ;
						}
	aProdutos  := oTH:DoFilter(aPergs, GetCols(),, 1 ;
						, cFilAnt+FunName()+"Produtos" ;
						, "Selecione os Produtos")

	lCall := .F.
	If lHasMobi .Or. nTipo == 1
		
		nTipo:= 1
		cModulo := "Mobilidade"
		cMensagem := ", fazendo-os ficar disponíveis para lançamento de orçamentos no celular"
		bCond := {|| SB1->B1_UMOVME == "1"}
		bGrv := {|cMob| IIf(cMob != "2", SB1->B1_UMOVME  := "1", ), SB1->B1_UMOVATV := cMob }
		Processa( {|| lCall := fProcProd(aProdutos, cMob, cModulo, cMensagem, bCond, bGrv, @aRecno)}, "Processando...", "Aguarde...")

	EndIf
	If (lHasCShop .Or. nTipo == 2) .And. !IsInCallStack("SMUMOV030")
		
		nTipo := 2
		cModulo := "E-Commerce"
		cMensagem := ""
		bCond := {|| SB1->B1_ICSHOP == "1"}
		bGrv := {|cMob| IIf(cMob != "2", SB1->B1_ICSHOP  := "1", ), SB1->B1_ATVCSHP := cMob }
		Processa( {|| lCall := fProcProd(aProdutos, cMob, cModulo, cMensagem, bCond, bGrv, @aRecno)}, "Processando...", "Aguarde...")
		
	EndIf
	If (lHasPDV .Or. nTipo == 3) .And. !IsInCallStack("SMUMOV030")
		
		nTipo := 3
		cModulo:= "PDV"
		cMensagem := ""
		bCond := {|| SB1->B1_IPDV == "1"}
		bGrv := {|cMob| IIf(cMob != "2", SB1->B1_IPDV  := "1", ), SB1->B1_IPDVATV := cMob }
		Processa( {|| lCall := fProcProd(aProdutos, cMob, cModulo, cMensagem, bCond, bGrv, @aRecno)}, "Processando...", "Aguarde...")

	EndIf

	If lCall
		Sm010Integra("SB1", aRecno, GetMV("MV_UMOVMAN"), .T., .T.) //efetua o envio para os modulos integrados.
	EndIf

	RestArea( aArea )
EndIf

Return

/*/{Protheus.doc} FProcProd
Efetua a gravação dos registros para serem integrados.

@author Janaina de Jesus
@since 22/10/2015
@version 1.0

@param aProdutos, array, contem os produtos selecionados para integração.
@param cMob, caracter, indica 1 para ativo e 2 para inativar produto na integração
@param cMobilidade, caracter, informa o modulo que está integrando.
@param cMensagem, caracter, mensagem para ser apresentada na itnegração.
@param bCond, bloco de codigo, bloco que valida a integração.
@param bGrv, bloco de codigo, bloco que contem a validação para inativar ou inativar o produto.  
@param aRecno, array, contém os registros alterados para integração

@return boolean, Verdadeiro ou Falso.
/*/
Function FProcProd(aProdutos, cMob, cModulo, cMensagem, bCond, bGrv, aRecno)
Local oActions
Local nI
Local nX
Local nRecno     := 0
Local aArea      := GetArea()
Local lEncontrou := .F.
  
IF Len(aProdutos) > 0
	If Empty(cMob)
		oActions   := SmActions():New(cModulo)
		oActions:AddAction("Ativar para uso no(a) " + cModulo, {|| cMob := "1" })
		oActions:AddAction("Inativar o uso no(a) " + cModulo, {|| cMob := "2"})
		oActions:Execute("Agora escolha a ação que será tomada nos registros selecionados. Você pode ativar ou inativá-los no(a)" + cModulo + cMensagem )
	EndIf
	If !Empty(cMob)
		For nI := 1 to Len(aProdutos)
			nRecno := aTail(aProdutos[nI])	
			If Empty(aRecno)
				aAdd(aRecno, nRecno)
			Else
				For nX:= 1 To Len(aRecno)
					lEncontrou:= 	aRecno[nX]	== nRecno	
					If lEncontrou
						Exit
					EndIf
				Next nX
				If !lEncontrou
					aAdd(aRecno, nRecno)
				EndIf
			EndIf
			SB1->(DbGoto(nRecno))			
			//Se ambos forem iguais a um ou ambos diferentes de um, é necessário alterar o registros
			If cMob != "2" .Or. Eval(bCond)
				RecLock("SB1")
				Eval(bGrv, cMob)
				SB1->(MsUnLock())	 
			EndIf
		Next nI
	EndIf
EndIf
	
RestArea( aArea )

Return (Len(aRecno) > 0)

/*/{Protheus.doc} GetCols
Retorna as colunas exibidas nas pesquisas de título a receber deste prw
	
@author Wilson Jorge Tedokon
@since 09/07/2014
@version 1.0
		
@return array, Colunas a exibir para os títulos
/*/
Static Function GetCols()

Return 	{;
				"CODPROD"		;
				,"DESCRI"	;
				,{"Registro", "Recno()", "", {0,0}} ; //cField, cValue, cTitle, cPicture, aTamanho
			}

/*/{Protheus.doc} SmUniqCBar
Valida a unicidade do código de barras (se necessário)

@Param cBarras, character, o código de barras a validar a unicidade
@Param cBarras2, character, o outro código de barras (para garantir que não se introduza dois códigos de barras iguais no produto)
@param nIndex, numeric, índice de pesquisa para verificar a unicidade

@return boolean, se o código de barras foi ou não aceito

@author thiago.santos
@since 22/09/2014
@version 1.0
/*/
Function SmUniqCBar(cBarras, cBarras2, nIndex)
Local cUniCBar    := GetMV("MV_UKCBAR")
Local lRet        := .T.
#IFDEF TOP
Local cSQL
#ENDIF

If !Empty(cBarras)
	#IFDEF TOP
		If cUniCBar == "S" .And. M->B1_ATIVO != "2"
			cSQL := "B1_ATIVO != '2' and B1_CODBAR = " + Any2DbStr(cBarras)
			If ALTERA
				cSQL += " and B1_CODPROD != " + Any2DbStr(M->B1_CODPROD)
			EndIf
			lRet := Empty(SmSQLGet("SB1", "R_E_C_N_O_", cSQL))
			If !lRet
				SmHelp(2, "duplicatedBarCode", "Código de barras já utilizado em outro produto", "", "B1_CODBAR")
			EndIf
		EndIf
	#ELSE
		If cUniCBar == "S" .And. !ExistChav("SB1", cBarras, 5)
			lRet := .F.
		EndIf
	#ENDIF
	
	If lRet .And. cBarras == cBarras2
		lRet := .F.
		Help("BARRAS", 2, STR0114, STR0115)
	EndIf
EndIf

Return lRet

Static Function GetFields(nOpcx)
Local aArea      := GetArea()
Local nI         := 0
Local aRet       := {}

For nI:= 1 To SB1->(FCount())			
	Aadd(aRet,SB1->(FieldName(nI)))
Next

RestArea(aArea)

Return aRet

//==============================================================================
/*/{Protheus.doc} M2A010RImp
Função que obtem dados enviados via REST

@param		oDados	,	objeto	,	Dados do REST
@Return		lRet	,	logico	,	Verdadeiro/Falso

@author		Jonatas Martins
@since		28/12/2015
@version	11.8
/*/
//==============================================================================
Static Function M2A010RImp( oDados )

Local lRetRest	:= .T.
Local lIcm		:= ConvertVal( oDados[#"updIcm"] )
Local lIpi		:= ConvertVal( oDados[#"updIpi"] )
Local lPis		:= ConvertVal( oDados[#"updPis"] )
Local lIss		:= ConvertVal( oDados[#"updIss"] )
Local lIns		:= ConvertVal( oDados[#"updIns"] )
Local lSSai		:= ConvertVal( oDados[#"updSSai"] )
Local lSEnt		:= ConvertVal( oDados[#"updSEnt"] )
Local lCof		:= ConvertVal( oDados[#"updCof"] )
Local lIrf		:= ConvertVal( oDados[#"updIrf"] )
Local lCsl		:= ConvertVal( oDados[#"updCsl"] )
Local lRPis		:= ConvertVal( oDados[#"updRPis"] )
Local lRCof		:= ConvertVal( oDados[#"updRCof"] )
Local nIcm		:= oDados[#"IcmValue"]
Local nIpi		:= oDados[#"IpiValue"]
Local nPis		:= oDados[#"PisValue"]
Local nIss		:= oDados[#"IssValue"]
Local nSEnt		:= oDados[#"SEntValue"]
Local nSSai		:= oDados[#"SSaiValue"]
Local nCof		:= oDados[#"CofValue"]
Local nIns		:= oDados[#"InsValue"]
Local nIrf		:= oDados[#"IrfValue"]
Local nCsl		:= oDados[#"CslValue"]
Local nRPis		:= oDados[#"RPisValue"]
Local nRCof		:= oDados[#"RCofValue"]

//-------------------------------------------------
// Valida valores de impostos e atualiza pergunte
//-------------------------------------------------
If VldImpVal( {nIcm,nIpi,nPis,nIss,nSEnt,nSSai,nCof,nIns,nIrf,nCsl,nRPis,nRCof} ) ;
				.And. M2A010Put( oDados )
	//------------------------------
	// Grava valores dos impostos
	//------------------------------	
	M2A011Proc(nIcm,;	
				nIpi,;
				nPis,;
				nIss,;
				nSEnt,;
				nSSai,;
				nCof,;
				nIns,;
				nIrf,;
				nCsl,;
				nRPis,;
				nRCof,;
				lIcm,;
				lIpi,;
				lPis,;
				lIss,;
				lIns,;
				lSSai,;
				lSEnt,;
				lCof,;
				lIns,;
				lIrf,;
				lCsl,;
				lRPis,;
				lRCof,;
				.T. )
Else
	lRetRest := .F.
EndIf

Return ( lRetRest )

//==============================================================================
/*/{Protheus.doc} M2A010Put
Função de UPDATE das perguntas M2A011

@param		oDados	,	objeto	,	Dados eviados via REST
@Return		lRet	,	logico	,	Verdadeiro/Falso

@author		Jonatas Martins
@since		28/12/2015
@version	11.8
/*/
//==============================================================================
Function M2A010Put( oDados )

Local lRetPut  	:= .T.
Local cMensagem	:= ""
Local nA		:= 0 

Local cEndProd	:= VldEndData( oDados[#"endProduct"] , "B1_CODPROD" )
Local cEndGroup	:= VldEndData( oDados[#"endGroupProd"] , "B1_CODGRP" )
Local cEndNCM	:= VldEndData( oDados[#"endNCM"], "B1_NCM" ) 

lRetPut := WritePergunte("M2A011", { oDados[#"initProduct"]		,; 
									cEndProd					,; 
									oDados[#"initGroupProd"]	,;
									cEndGroup					,;
									oDados[#"initNCM"]			,;
									cEndNCM					   },;
									@cMensagem, @nA, .F.		 )
								
If !lRetPut
	Help(2,"M2A010Put", cMensagem + " " + FieldPar(nA), "Verifique os valores informados.") 
EndIf

Return ( lRetPut )

//==============================================================================
/*/{Protheus.doc} FieldPar
Função de para código da mensagem vs json

@param		nA	,	numerico	, Ordem do parâmetro
@return		Nenhum

@author		Jonatas Martins
@since		28/12/2015
@version	11.8
/*/
//==============================================================================
Static Function FieldPar(nA)

Local cRet := ""

If nA == 1
	cRet := "initProduct"
ElseIf nA == 2
	cRet := "endProduct"
ElseIf nA == 3
	cRet := "initGroupProd"
ElseIf nA == 4
	cRet := "endGroupProd"
ElseIf nA == 5
	cRet := "initNCM"
ElseIf nA == 6
	cRet := "endNCM"
EndIf

Return ( cRet )

//==============================================================================
Static Function ConvertVal( uValue )

Local lValRet := ""

Default uValue := Nil

Do Case
	Case ValType( uValue ) == "L"
		lValRet := uValue
		
	Case uValue == ".T." .Or. uValue == "T"
		lValRet := .T.

	OtherWise
		lValRet := .F.
EndCase

Return ( lValRet )

//==============================================================================
Static Function VldImpVal( aValores )

Local lValImpOk := .T.
Local cMessage	:= "Verifique os valores informados."
Local nPosVal	:= 0

Default aValores := {}

For nPosVal := 1 To Len( aValores )

	If ValType( aValores[nPosVal] ) == "N"
		If ! Positivo( aValores[nPosVal] )
			lValImpOk := .F.
			Help(2,"VldValImp","O valor do imposto não pode ser negativo!",cMessage)
		EndIf
	Else
		lValImpOk := .F.
		Help(2,"VldValImp","O valor do imposto informado não é numérico!",cMessage) 
	EndIf
	
	If !lValImpOk
		Exit
	EndIf
Next nVal

Return ( lValImpOk )

//==============================================================================
/*/{Protheus.doc} M2A010PSPrice()
Função utilizada para obter os valores do perguntes M2A010,
da rotina de "Atualiza Prc. Venda" localizada na "Ações Relacionadas"
do "Cadastro de Produto".

(Mv_Par01) Produto Inicial ?
(Mv_Par02) Produto Final ?
(Mv_Par03) Grupo Inicial ?
(Mv_Par04) Grupo Final ?
(Mv_Par05) Alt. Tipos de Preços ?	1=Todos/2=Padrão/3=Promocional/4=Preferêncial
(Mv_Par06) Tipo de Alteração ?		1=Acréscimo/2=Descréscimo
(Mv_Par07) Forma de Alteração ?		1=Percentual/2=Valor
(Mv_Par08) Numerário (Valor)

@author		Jonatas Martins
@since		28/12/2015
@version	11.8
/*/
//==============================================================================
Function M2A010PSPrice()

Local lRet   := .T.
Local cResp  := ""

Pergunte("M2A010",.F.)

cResp += '{'
	cResp += ' "initProduct":' + SmTrimJson(MV_PAR01)
	cResp += ',"endProduct":' + SmTrimJson(MV_PAR02)
	cResp += ',"initGroupProd":' + SmTrimJson(MV_PAR03)
	cResp += ',"endGroupProd":' + SmTrimJson(MV_PAR04)   
	cResp += ',"priceType":' + SmTrimJson(MV_PAR05)  				 
	cResp += ',"arithmeticOperation":' + SmTrimJson(MV_PAR06)  			 
	cResp += ',"optionValueType":' + SmTrimJson(MV_PAR07)  				 
	cResp += ',"value":' + SmTrimJson(MV_PAR08)  						 
cResp += '}'

SmRestResponse(cResp)

Return ( lRet )

//==============================================================================
/*/{Protheus.doc} M2A010PImp()
Função utilizada para obter os valores do perguntes M2A011,
da rotina de "Atualiza Impostos" localizada na "Ações Relacionadas"
do "Cadastro de Produto".

(Mv_Par01) Produto de?
(Mv_Par02) Produto Até?
(Mv_Par03) Grupo de?
(Mv_Par04) Grupo Até?
(Mv_Par05) NCM de?
(Mv_Par06) NCM Até?

@author		Jonatas Martins
@since		28/12/2015
@version	11.8
/*/
//==============================================================================
Function M2A010PTax()

Local lRet   := .T.
Local cResp  := ""

Pergunte("M2A011",.F.)

cResp += '{'
	cResp += ' "initProduct":' + SmTrimJson(MV_PAR01)
	cResp += ',"endProduct":' + SmTrimJson(MV_PAR02)
	cResp += ',"initGroupProd":' + SmTrimJson(MV_PAR03)
	cResp += ',"endGroupProd":' + SmTrimJson(MV_PAR04)
	cResp += ',"initNCM":' + SmTrimJson(MV_PAR05)
	cResp += ',"endNCM":' + SmTrimJson(MV_PAR06)	
cResp += '}'

SmRestResponse(cResp)

Return ( lRet )

//==============================================================================
