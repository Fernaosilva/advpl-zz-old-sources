#include "KEXR050.CH"    
#include "RWMAKE.CH"    

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³KEXR050   ºAutor  ³Sergio M. Rodrigues º Data ³  05/01/01   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Emite relatorio de inventario de produtos.                  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ KRMS                                                       º±±
±±º          ³                                                            º±±
±±ºAlteracao ³ Kelly Christine - 19/01/01                                 º±±
±±º          ³ Inclusao do Tratamento para Imprimir por Filial De/Ate.    º±±
±±º          ³                                                            º±±
±±ºAlteracao ³ Kelly Christine - 26/01/01                                 º±±
±±º          ³ Reformulacao das Totalizacoes e Quebras, atendendo a novas º±±
±±º          ³ solicitacoes Kodak.                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function KEXR050()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis ³          
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
Local cDesc1      := STR0001   // "Este programa emite um Relatorio de Inventario"
Local cDesc2      := STR0002   // "conforme parametros"          
Local cDesc3      := "" 
Local aRegs       := {}  

Private M_PAG     := 1
Private cTamanho  := "M"
Private cString   := "SB1"
Private cTitulo   := STR0003  //"Relatorio de Inventario"
Private cPerg     := "KEXR05"
Private cWnrel    := "KEXR050"
Private nLastKey  := 0      
Private aOrdem    := {STR0035, STR0036, STR0037, STR0038, STR0039, STR0066}   
Private aReturn   := {STR0004, 1,STR0005, 2, 2, 1, "",1 }  // ("Zebrado", ,"Administracao", , , , "", )
Private nTipo     := 0


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AAdd(aRegs,{cPerg,"01",STR0006,STR0006,STR0006,"MV_CH1","C",02,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AAdd(aRegs,{cPerg,"02",STR0007,STR0007,STR0007,"MV_CH2","C",02,0,0,"G","(mv_par02>=mv_par01)","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AAdd(aRegs,{cPerg,"03",STR0008,STR0008,STR0008,"MV_CH3","C",04,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AAdd(aRegs,{cPerg,"04",STR0009,STR0009,STR0009,"MV_CH4","C",04,0,0,"G","(mv_par04>=mv_par03)","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AAdd(aRegs,{cPerg,"05",STR0010,STR0010,STR0010,"MV_CH5","C",15,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""})
AAdd(aRegs,{cPerg,"06",STR0011,STR0011,STR0011,"MV_CH6","C",15,0,0,"G","(mv_par06>=mv_par05)","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SB1",""})
AAdd(aRegs,{cPerg,"07",STR0012,STR0012,STR0012,"MV_CH7","C",06,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","SA2",""})
AAdd(aRegs,{cPerg,"08",STR0013,STR0013,STR0013,"MV_CH8","C",06,0,0,"G","(mv_par08>=mv_par07)","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","SA2",""})
AAdd(aRegs,{cPerg,"09",STR0064,STR0064,STR0064,"MV_CH9","N",01,0,0,"C","","mv_par09",STR0050,STR0050,STR0050,"","",STR0051,STR0051,STR0051,"","","","","","","","","","","","","","","","","",""})
AAdd(aRegs,{cPerg,"10",STR0065,STR0065,STR0065,"MV_CHA","N",01,0,0,"C","","mv_par10",STR0052,STR0052,STR0052,"","",STR0053,STR0053,STR0053,"","","","","","","","","","","","","","","","","",""})
AAdd(aRegs,{cPerg,"11",STR0075,STR0075,STR0075,"MV_CHB","C",02,0,0,"G","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","",""})
AAdd(aRegs,{cPerg,"12",STR0076,STR0076,STR0076,"MV_CHC","C",02,0,0,"G","","mv_par12","","","","","","","","","","","","","","","","","","","","","","","","","",""})

ValidPerg(aRegs,"KEXR05")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte("KEXR05",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros ³
//³ mv_par01	  //	Loja de             ³
//³ mv_par02	  //	Loja Ate            ³
//³ mv_par03	  //	Grupo de            ³
//³ mv_par04	  //	Grupo Ate           ³
//³ mv_par05	  //	Produto de          ³
//³ mv_par06	  //	Produto Ate         ³
//³ mv_par07	  //	Fornecedor de       ³
//³ mv_par08	  //	Fornecedor Ate      ³
//³ mv_par09	  //	Tipo (Anal / Sint)  ³
//³ mv_par10	  //	Tipo de Valor       ³
//³ mv_par11	  //	Armazem de          ³
//³ mv_par12	  //	Armazem ate         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cWnrel := SetPrint(cString,cWnrel,cPerg,cTitulo,cDesc1,cDesc2,cDesc3,.F.,aOrdem,.T.,cTamanho,,)

If nLastKey = 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey = 27
	Return
Endif

nTipo := IF(aReturn[4]==1,15,18)

RptStatus({|lEnd| LJK070Imp(cTamanho)},cTitulo)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ LjK070IMP³ Autor ³ Sergio M. Rodrigues   ³ Data ³ 05-01-01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Impressao do relatorio de inventario de produtos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ KRMS                 												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function LJK070Imp(cTamanho) 

Local cCabec1, cCabec2
Local cNomeProg    := "KEXR050"
Local aCampos      := {}
Local nRecB2       := 0
Local cNomeArq     := ""
Local cConB2       := ""
Local cIndex       := ""
Local cChavB2      := ""
Local nIndB2       := 0
Local cIndB2       := ""
Local I

Private nTQuebraQt := 0
Private nTQuebraVl := 0
Private nTGeralQt  := 0
Private nTGeralVl  := 0
Private cLoja      := ""
Private cFor       := ""
Private cGrupo     := ""
Private nLi        := 80
Private nOpc 	    := 0
Private cCod       := ""
Private cChavPesq, cFilAtu, cGruAtu, cForAtu, I
Private aTotais	 := {}

// Matriz aTotais
// Colunas: 1-Qtde Estoque / 2-Vlr Total
// Linhas:	1-Filial / 2-Grupo / 3-Fornecedor / 4-Total Geral

// Inicializa Matriz
AADD(aTotais,{0,0})
AADD(aTotais,{0,0})
AADD(aTotais,{0,0})
AADD(aTotais,{0,0})
              
If	aReturn[8] == 1   // ordem por filial
	If	MV_PAR09 == 1 .And. MV_PAR10 == 1   // com quantidade e preco de custo
	   cCabec1 := Iif(cPaisLoc == "BRA",STR0054,STR0071) 
      cCabec2 := ""
      cTitulo := cTitulo + " - " + STR0035 + " - " + STR0052
   ElseIf MV_PAR09 == 1 .And. MV_PAR10 == 2   // com quantidade e preco de venda
      cCabec1 := Iif(cPaisLoc == "BRA",STR0055,STR0072) 
      cCabec2 := ""
      cTitulo := cTitulo + " - " + STR0035 + " - " + STR0053
   ElseIf MV_PAR09 == 2 .And. MV_PAR10 == 1   // sem quantidade e preco de custo
      cCabec1 := Iif(cPaisLoc == "BRA",STR0056,STR0073)  
      cCabec2 := ""
      cTitulo := cTitulo + " - " + STR0035 + " - " + STR0052
   ElseIf MV_PAR09 == 2 .And. MV_PAR10 == 2   // sem quantidade e preco de venda
       cCabec1 := Iif(cPaisLoc == "BRA",STR0057,STR0074)  
       cCabec2 := ""
       cTitulo := cTitulo + " - " + STR0035 + " - " + STR0053
   Endif
ElseIf aReturn[8] == 2   // ordem por produto
   If  MV_PAR09 == 1 .And. MV_PAR10 == 1   // com quantidade e preco de custo
       cCabec1 := Iif(cPaisLoc == "BRA",STR0054,STR0071)  
       cCabec2 := ""
       cTitulo := cTitulo + " - " + STR0036 + " - " + STR0052
	ElseIf MV_PAR09 == 1 .And. MV_PAR10 == 2   // com quantidade e preco de venda
	    cCabec1 := Iif(cPaisLoc == "BRA",STR0055,STR0072) 
       cCabec2 := ""
       cTitulo := cTitulo + " - " + STR0036 + " - " + STR0053
   ElseIf MV_PAR09 == 2 .And. MV_PAR10 == 1   // sem quantidade e preco de custo
       cCabec1 := Iif(cPaisLoc == "BRA",STR0056,STR0073)  
       cCabec2 := ""
       cTitulo := cTitulo + " - " + STR0036 + " - " + STR0052
	ElseIf MV_PAR09 == 2 .And. MV_PAR10 == 2   // sem quantidade e preco de venda
       cCabec1 := Iif(cPaisLoc == "BRA",STR0057,STR0074)  
       cCabec2 := ""
       cTitulo := cTitulo + " - " + STR0036 + " - " + STR0053
   Endif
ElseIf aReturn[8] == 3   // ordem por filial / grupo de produto
	If	 MV_PAR09 == 1 .And. MV_PAR10 == 1   // com quantidade e preco de custo
       cCabec1 := Iif(cPaisLoc == "BRA",STR0054,STR0071)  
       cCabec2 := ""
       cTitulo := cTitulo + " - " + STR0037 + " - " + STR0052
   ElseIf MV_PAR09 == 1 .And. MV_PAR10 == 2   // com quantidade e preco de venda
       cCabec1 := Iif(cPaisLoc == "BRA",STR0055,STR0072) 
       cCabec2 := ""
       cTitulo := cTitulo + " - " + STR0037 + " - " + STR0053
   ElseIf MV_PAR09 == 2 .And. MV_PAR10 == 1   // sem quantidade e preco de custo
       cCabec1 := Iif(cPaisLoc == "BRA",STR0056,STR0073)  
       cCabec2 := ""
       cTitulo := cTitulo + " - " + STR0037 + " - " + STR0052
   ElseIf MV_PAR09 == 2 .And. MV_PAR10 == 2   // sem quantidade e preco de venda
       cCabec1 := Iif(cPaisLoc == "BRA",STR0057,STR0074)  
       cCabec2 := ""
       cTitulo := cTitulo + " - " + STR0037 + " - " + STR0053
   Endif
ElseIf aReturn[8] == 4   // ordem por grupo de produtos / produtos
   If  MV_PAR09 == 1 .And. MV_PAR10 == 1   // com quantidade e preco de custo
       cCabec1 := Iif(cPaisLoc == "BRA",STR0054,STR0071)  
       cCabec2 := ""
       cTitulo := cTitulo + " - " + STR0038 + " - " + STR0052
	ElseIf MV_PAR09 == 1 .And. MV_PAR10 == 2   // com quantidade e preco de venda
       cCabec1 := Iif(cPaisLoc == "BRA",STR0055,STR0072) 
       cCabec2 := ""
       cTitulo := cTitulo + " - " + STR0038 + " - " + STR0053
	ElseIf MV_PAR09 == 2 .And. MV_PAR10 == 1   // sem quantidade e preco de custo
       cCabec1 := Iif(cPaisLoc == "BRA",STR0056,STR0073)  
       cCabec2 := ""
       cTitulo := cTitulo + " - " + STR0038 + " - " + STR0052
	ElseIf MV_PAR09 == 2 .And. MV_PAR10 == 2   // sem quantidade e preco de venda
       cCabec1 := Iif(cPaisLoc == "BRA",STR0057,STR0074)  
       cCabec2 := ""
       cTitulo := cTitulo + " - " + STR0038 + " - " + STR0053
	Endif
ElseIf aReturn[8] == 5   // ordem por fornecedor
	If	 MV_PAR09 == 1 .And. MV_PAR10 == 1   // com quantidade e preco de custo
       cCabec1 := Iif(cPaisLoc == "BRA",STR0054,STR0071)  
       cCabec2 := ""
       cTitulo := cTitulo + " - " + STR0039 + " - " + STR0052
	ElseIf MV_PAR09 == 1 .And. MV_PAR10 == 2   // com quantidade e preco de venda
       cCabec1 := Iif(cPaisLoc == "BRA",STR0055,STR0072) 
       cCabec2 := ""
       cTitulo := cTitulo + " - " + STR0039 + " - " + STR0053
	ElseIf MV_PAR09 == 2 .And. MV_PAR10 == 1   // sem quantidade e preco de custo
       cCabec1 := Iif(cPaisLoc == "BRA",STR0056,STR0073)  
       cCabec2 := ""
       cTitulo := cTitulo + " - " + STR0039 + " - " + STR0052
	ElseIf MV_PAR09 == 2 .And. MV_PAR10 == 2   // sem quantidade e preco de venda
       cCabec1 := Iif(cPaisLoc == "BRA",STR0057,STR0074)  
       cCabec2 := ""
       cTitulo := cTitulo + " - " + STR0039 + " - " + STR0053
	Endif
ElseIf aReturn[8] == 6   // ordem por descricao
	If	 MV_PAR09 == 1 .And. MV_PAR10 == 1   // com quantidade e preco de custo
       cCabec1 := Iif(cPaisLoc == "BRA",STR0054,STR0071)  
       cCabec2 := ""
       cTitulo := cTitulo + " - " + STR0066 + " - " + STR0052
	ElseIf MV_PAR09 == 1 .And. MV_PAR10 == 2   // com quantidade e preco de venda
       cCabec1 := Iif(cPaisLoc == "BRA",STR0055,STR0072) 
       cCabec2 := ""
       cTitulo := cTitulo + " - " + STR0066 + " - " + STR0053
 	ElseIf MV_PAR09 == 2 .And. MV_PAR10 == 1   // sem quantidade e preco de custo
       cCabec1 := Iif(cPaisLoc == "BRA",STR0056,STR0073)  
       cCabec2 := ""
       cTitulo := cTitulo + " - " + STR0066 + " - " + STR0052
	ElseIf MV_PAR09 == 2 .And. MV_PAR10 == 2   // sem quantidade e preco de venda
       cCabec1 := Iif(cPaisLoc == "BRA",STR0057,STR0074)  
       cCabec2 := ""
       cTitulo := cTitulo + " - " + STR0066 + " - " + STR0053
	Endif
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria Estrutura do Arquivo Temporario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aTam:=TamSX3("B1_FILIAL");	AAdd(aCampos,{"FILIAL", "C", aTam[1], aTam[2]})   // filial
aTam:=TamSX3("B1_COD");		AAdd(aCampos,{"COD",    "C", aTam[1], aTam[2]})   // codigo de produto
aTam:=TamSX3("B1_GRUPO");		AAdd(aCampos,{"GRUPO",  "C", aTam[1], aTam[2]})   // grupo
aTam:=TamSX3("B1_DESC");		AAdd(aCampos,{"DESCR",  "C", aTam[1], aTam[2]})   // descricao
aTam:=TamSX3("B1_UM");			AAdd(aCampos,{"UM",     "C", aTam[1], aTam[2]})   // unidade de medida
aTam:=TamSX3("B2_QATU");		AAdd(aCampos,{"ESTOQUE","N", aTam[1], aTam[2]})   // quantidade em estoque
aTam:=TamSX3("B1_PROC");		AAdd(aCampos,{"FPAD",   "C", aTam[1], aTam[2]})   // fornecedor padrão
aTam:=TamSX3("B0_PRV1");		AAdd(aCampos,{"VLRUNIT","N", aTam[1], aTam[2]})   // mesmo campo para custo/venda
										AAdd(aCampos,{"VLRTOT", "N",      13,       2})    // valor total

cNomeArq := CriaTrab(aCampos)
dbUseArea(.T.,,cNomeArq,"TRB",,,.F.) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Insere Dados no Arquivo Temporario³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("SB2")
dbSetOrder(1)	// FILIAL+COD+LOCAL
SetRegua(RecCount())
dbGoTop()
dbSeek(mv_par01,.T.)

While !Eof()  .AND. SB2->B2_FILIAL <= mv_par02		//	Filtra Filial

	IncRegua()
	
	nPrUnit	:=	0

	If	SB2->B2_COD		<	MV_PAR05	.OR.	SB2->B2_COD		>	MV_PAR06 	// Filtra Produto
		dbSkip()
		Loop
	Endif

	If SB2->B2_LOCAL < MV_PAR11 .Or. SB2->B2_LOCAL > MV_PAR12      // filtra armazem
	   dbSkip()
	   Loop
	EndIf  
	  
   dbSelectArea("SB1")
   dbSetOrder(1) // FILIAL+COD
   cChavPesq	:=	KxRetFil("SB1","SB2->B2_FILIAL")
	dbSeek(&(cChavPesq)+SB2->B2_COD)

	// Filtra Fornecedor Padrao e Grupo de Produtos
   If SB1->B1_PROC   < 	MV_PAR07 	.OR. 	SB1->B1_PROC	>	MV_PAR08 .OR.;	
      SB1->B1_GRUPO  < 	MV_PAR03 	.OR. 	SB1->B1_GRUPO	>	MV_PAR04
      
      dbSelectArea("SB2")
      dbSkip()
      Loop
   Endif
   
   If MV_PAR10 == 1                  // preco de custo
      nPrUnit := SB2->B2_CM1           	        
   Else	// Preco de Tabela
		DbSelectArea("SB0")                
    	DbSetOrder(1)
	    cChavPesq	:=	KxRetFil("SB0","SB2->B2_FILIAL")
		If	dbSeek(&(cChavPesq)+SB2->B2_COD)
	   	   nPrUnit := VERTAB(0)               // Retorna o Preco da Tabela Padrao de Acordo        	   	
        Endif
  	Endif

   dbSelectArea("TRB")
   Reclock("TRB",.T.)
   TRB->FILIAL  := SB2->B2_FILIAL
   TRB->COD     := SB1->B1_COD   
   TRB->UM      := SB1->B1_UM
   TRB->DESCR   := SB1->B1_DESC
   TRB->GRUPO   := SB1->B1_GRUPO 
   TRB->FPAD    := SB1->B1_PROC
   TRB->ESTOQUE := SB2->B2_QATU
   TRB->VLRUNIT := nPrUnit
   TRB->VLRTOT  := Round(nPrUnit * SB2->B2_QATU,2)
   MSUnlock()
 
   dbSelectArea("SB2")
   dbSkip()
End   	

// cria a chave de indice
If	aReturn[8] == 1
   cConB2 := "FILIAL+COD"
ElseIf aReturn[8] == 2
   cConB2   := "COD+FILIAL"
ElseIf aReturn[8] == 3
   cConB2   := "FILIAL+GRUPO+COD"
ElseIf aReturn[8] == 4
   cConB2   := "GRUPO+COD+FILIAL"
ElseIf aReturn[8] == 5
   cConB2   := "FPAD+GRUPO+COD+FILIAL"
ElseIf aReturn[8] == 6
   cConB2   := "FILIAL+DESCR"
Else
   cConB2 := "FILIAL+COD"
Endif

cIndex := CriaTrab(NIL,.F.)
IndRegua("TRB",cIndex,cConB2,,,STR0016)

DbSelectArea("TRB")
If Bof() .And. EOF()  // nao existem produtos a serem listados
   Set Device To Screen
   Help(" ",1,"RECNO")
	dbSelectArea("TRB")
	dbClosearea()
	If File(cNomeArq)
	   Ferase(cIndex+OrdBagExt())	
		Ferase(cNomeArq)
	EndIf
   Return
EndIf

SetRegua(RecCount())
dbGoTop()	  

cFilAtu	:=	TRB->FILIAL
cGruAtu	:=	TRB->GRUPO
cForAtu	:=	TRB->FPAD
 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Inicializa Impressao  do Relatorio³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !Eof()

   IncRegua()

   nLastKey := Inkey()
      
   If lEnd
      @PROW()+1,001 PSAY STR0017 // "Operacao Cancelada pelo Operador"
      Exit
   EndIf 
	  
   If nLi >= 50                  // faz o cabecalho
      Cabec(cTitulo,cCabec1,cCabec2,cNomeprog,cTamanho,nTipo)
      nLi := PROW() + 1	//7
   EndIf
      
   //
   // imprime os registros
   //
   //Fl Codigo          Descricao                      Grup   Qtde.Est.  Observ.          UM    Pr.Custo     Vlr.Total
   //99 123456789012345 123456789012345678901234567890 1234  999,999.99  123456789012345  12  999,999.99  9,999,999.99
   
   @ nLi,000 PSAY TRB->FILIAL
   @ nLi,003 PSAY TRB->COD
   @ nLi,019 PSAY TRB->DESCR
   @ nLi,050 PSAY TRB->GRUPO 
   
   If MV_PAR09 == 1    // com quantidade
      @ nLi,056 PSAY TRB->ESTOQUE Picture PesqPict("SB2","B2_QATU",10)
   EndIf
   
   @ nLi,068 PSAY Replicate("_", 15)
   @ nLi,085 PSAY TRB->UM
   @ nli,089 PSay TRB->VLRUNIT Picture PesqPict("SB0","B0_PRV1")

   
   If MV_PAR09 == 1    // com quantidade
      @ nLi,110 PSAY (TRB->VLRUNIT * TRB->ESTOQUE) Picture PesqPict("SB0","B0_PRV1")
   EndIf
   nli++

   // Totaliza Quebras
   For I:= 1 To 4
    aTotais[I,1]	:=	aTotais[I,1] + IIF(TRB->ESTOQUE > 0, TRB->ESTOQUE, 0)
   	aTotais[I,2]	:=	aTotais[I,2] + IIF(TRB->ESTOQUE > 0, Round(TRB->ESTOQUE * TRB->VLRUNIT,2), 0)
   Next

   dbSkip()
   
   If	aReturn[8] == 1
		If	cFilAtu	<>	TRB->FILIAL
	   	SubTotal("FILIAL")
	   	nli ++
	 	Endif
   ElseIf	aReturn[8] == 2
		If	cFilAtu	<>	TRB->FILIAL
	   	SubTotal("FILIAL")
	   	nli ++
	 	Endif
   ElseIf	aReturn[8] == 3
		If	cFilAtu	<>	TRB->FILIAL
			SubTotal("GRUPO")
	   	SubTotal("FILIAL")
	   	nli ++
	 	ElseIf cGruAtu	<>	TRB->GRUPO
			SubTotal("GRUPO")	 	
	   	nli ++
		Endif
   ElseIf	aReturn[8] == 4      
  	 	If cGruAtu	<>	TRB->GRUPO
	   	SubTotal("FILIAL")
			SubTotal("GRUPO")      
	   	nli ++
		ElseIf	cFilAtu	<>	TRB->FILIAL
	   	SubTotal("FILIAL")			
	   	nli ++
	 	Endif
   ElseIf	aReturn[8] == 5
      If	cForAtu	<>	TRB->FPAD     
      	SubTotal("FORNECEDOR")			
	   	nli ++
      Endif
   ElseIf	aReturn[8] == 6
		If	cFilAtu	<>	TRB->FILIAL
	   	SubTotal("FILIAL")
	   	nli ++
	 	Endif   
   Endif
End

SubTotal("GERAL")

Roda(0,"",cTamanho)

dbSelectArea("TRB")
dbClosearea()
If File(cNomeArq)
   Ferase(cIndex+OrdBagExt())	
	Ferase(cNomeArq)
EndIf

If aReturn[5] == 1
   Set Printer TO
   dbCommitAll()
   OurSpool(cWnrel)
Endif

MS_Flush()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao	 ³ SubTotal ³ Autor ³ Kelly Christine Lopes ³ Data ³ 26/01/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Impressao de Totais          						              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ SubToTal()  											         	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ KRMS     											            	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
STATIC Function SubTotal(cParam)

Local	cTipoQuebra :=	cParam
Local	nPosQuebra	:=	0

nli ++

If	cTipoQuebra $ "FILIAL"
   @ nLi,019 	PSAY 	OemToAnsi(STR0020)		// "Total Filial :"
   @ nLi,035  	PSAY	cFilAtu
   If MV_PAR09 == 1    // com quantidade
      @ nLi,056 	PSAY 	aTotais[1,1]	Picture	PesqPict("SB2","B2_QATU",10)
   Endif
    @ nLi,110 PSAY aTotais[1,2] Picture PesqPict("SB0","B0_PRV1")

	cFilAtu		:=	TRB->FILIAL
	nPosQuebra	:=	1
ElseIf	cTipoQuebra $ "GRUPO"
   @ nLi,019 	PSAY 	OemToAnsi(STR0067)		// "Total Grupo :"
 	@ nLi,035  	PSAY	cGruAtu
   If MV_PAR09 == 1    // com quantidade
	  @ nLi,056 	PSAY 	aTotais[2,1]	Picture	PesqPict("SB2","B2_QATU",10)
   Endif
   @ nLi,110 PSAY aTotais[2,2] Picture PesqPict("SB0","B0_PRV1")

	cGruAtu		:=	TRB->GRUPO 
	nPosQuebra	:=	2
ElseIf	cTipoQuebra $ "FORNECEDOR"
   @ nLi,019 	PSAY 	OemToAnsi(STR0030)		//	"Total Fornecedor :"
 	@ nLi,035  	PSAY	cForAtu
   If MV_PAR09 == 1    // com quantidade
	  @ nLi,056 	PSAY 	aTotais[3,1]	Picture	PesqPict("SB2","B2_QATU",10)
   Endif
   @ nLi,110 PSAY aTotais[3,2] Picture PesqPict("SB0","B0_PRV1")

	cForAtu		:=	TRB->FPAD 
	nPosQuebra	:=	3
ElseIf	cTipoQuebra $ "GERAL"
   @ nLi,019 	PSAY 	OemToAnsi(STR0022)		//	"Total Geral :"
   If MV_PAR09 == 1    // com quantidade
      @ nLi,056 	PSAY 	aTotais[4,1]	Picture	PesqPict("SB2","B2_QATU",10)
   Endif
   @ nLi,110 PSAY aTotais[4,2] Picture PesqPict("SB0","B0_PRV1")

	nPosQuebra	:=	4
Endif

// Zera Totalizadores
aTotais[nPosQuebra,1] := 0
aTotais[nPosQuebra,2] := 0

nli ++

Return(.T.)
   
