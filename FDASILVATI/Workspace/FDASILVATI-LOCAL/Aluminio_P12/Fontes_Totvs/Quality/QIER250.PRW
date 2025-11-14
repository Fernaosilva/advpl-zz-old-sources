#INCLUDE "QIER250.CH"
#INCLUDE "PROTHEUS.CH"
#INCLUDE "REPORT.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ QIER250	³ Autor ³ Cleber Souza          ³ Data ³ 27/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Follow Up Nao Conformidades            					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ QIER250(     )                                			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGAQIE  												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ BOPS ³  Motivo da Alteracao 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³       	   ³		³	   ³ 										  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function QIER250()
Local oReport	
Local cPerg     := "QER250" 
Private cGrupos := ""
Private cArqTrab := ""
Private cIndTrab := ""

If FindFunction("TRepInUse") .And. TRepInUse()
	Pergunte(cPerg,.F.)
	oReport := ReportDef()
 	oReport:PrintDialog()
Else
	QIER250R3()
EndIf   

Return    

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ReportDef  ºAutor  ³Cleber Souza        º Data ³  07/17/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Definicoes do relatorio de Formulas R4.		              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ QIER250                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ReportDef()

Local cPrograma  :="QIER250"
Local cDesc1     :=STR0001 // "Relatorio de Follow-up de Notificação Não Conformidades"
Local cTitulo    :=STR0002 // "Follow-up de Notificação Não Conformidades"   
Local cPerg      := "QER250"

DEFINE REPORT oReport NAME cPrograma TITLE cTitulo PARAMETER cPerg ACTION {|oReport| PrintReport(oReport)} DESCRIPTION (cDesc1)

DEFINE SECTION oSection1 OF oReport TITLE STR0012 TABLE LINE STYLE 
DEFINE CELL NAME "cGrupo"       OF oSection1  	    SIZE  40  					  	TITLE TitSX3("QEA_GRUPO")[1]

DEFINE SECTION oSection2 OF oReport  TITLE STR0013 TABLE "QE6","QEM","QEK"
DEFINE CELL NAME "TRB_NNC"      OF oSection2	    SIZE  TamSX3("QEM_NNC")[1]    	TITLE TitSX3("QEM_NNC")[1]
DEFINE CELL NAME "TRB_DTNNC"  	OF oSection2    	SIZE  TamSX3("QEM_DTNNC")[1]  	TITLE TitSX3("QEM_DTNNC")[1]
DEFINE CELL NAME "A2_NREDUZ"  	OF oSection2    								  	AUTO SIZE TITLE AllTrim(TitSx3("A2_NREDUZ")[1]) + "/" + AllTrim(TitSx3("A2_LOJA")[1]) LINE BREAK
DEFINE CELL NAME "QE6_DESCPO"  	OF oSection2    									AUTO SIZE								   																
DEFINE CELL NAME "QEK_DTENTR"  	OF oSection2    									AUTO SIZE
DEFINE CELL NAME "QEK_LOTE"  	OF oSection2    									AUTO SIZE
DEFINE CELL NAME "QED_DESCPO"  	OF oSection2    			 					  	AUTO SIZE TITLE AllTrim(TitSx3("QE6_DESCPO")[1]) LINE BREAK
DEFINE CELL NAME "QEM_DTRESP"  	OF oSection2    									AUTO SIZE
DEFINE CELL NAME "QEM_DTFECH"  	OF oSection2    									AUTO SIZE

Return oReport   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PrintReportºAutor  ³Cleber Souza		 º Data ³  07/17/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Impressao relatorio R4.                                    º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ QIER250                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PrintReport(oReport)
      
Local oSection1    := oReport:Section(1)
Local oSection2    := oReport:Section(2)
Local cPerg        := "QER250"                                                 
Local cGrupo       := ""
Local cTitulo      := STR0002 // "Follow-up de Notificação Não Conformidades"
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Prepara a selecao dos Grupos (sera feita com o operador   ³
//³  $ na funcao GeraTrab). Considero a faixa da Equipe       ³
//³  passsada e dai vou verificar os grupos. Se o usuario     ³
//³  nao passar nada considera todos os grupos. (Default...)  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QE3")
dbSetOrder(1)
dbSeek(xFilial("QE3")+mv_par11,.T.)
While !Eof() .And. QE3->QE3_GRUPO <= mv_par12
	If QE3->QE3_EQUIPE >= mv_par13 .And. QE3->QE3_EQUIPE <= mv_par14
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se este grupo ja foi incluido passa para o proximo   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !QE3->QE3_GRUPO$cGrupos
		   cGrupos := cGrupos + QE3->QE3_GRUPO
		EndIf
	EndIf
	dbSkip()
EndDo
     
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Gera arquivo de trabalho						          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !GeraTrab(cTitulo) 
	dbSelectArea("TRB")
	Set Filter To
	dbCloseArea()  
	If File(cArqTrab+GetDBExtension())
		Set Filter To
		FErase(cArqTrab+GetDBExtension())
	EndIf
	If File(cIndTrab+OrdBagExt())
		Set Filter To
		FErase(cIndTrab+OrdBagExt())
	EndIf
	Return .F.
EndIF	

dbSelectArea("TRB")
dbGoTop()

oReport:SetMeter(RecCount())

While TRB->(!Eof())

	If oReport:Cancel()
		Exit
	EndIf
	oReport:IncMeter()

	If cGrupo <> TRB->TRB_GRUPO
		cGrupo := TRB->TRB_GRUPO
		oSection1:Init()
		If !Empty(TRB->TRB_GRUPO)
			oSection1:Cell("cGrupo"):SetValue(TRB->TRB_GRUPO+" - "+TRB->TRB_DESCRI)    
		Else
			oSection1:Cell("cGrupo"):SetValue(STR0014) //"Produto sem grupo"
		endif
		oSection1:PrintLine()
		oSection1:Finish()   
		
		oSection2:Finish()   
		oSection2:Init()
	EndIf
        
	oSection2:Cell("TRB_NNC"):SetValue(TRB->TRB_NNC)
	oSection2:Cell("TRB_DTNNC"):SetValue(DToC(TRB->TRB_DTNNC))
	oSection2:Cell("A2_NREDUZ"):SetValue(AllTrim(TRB->TRB_NREDUZ) + "/" + TRB->TRB_LOJFOR)
	oSection2:Cell("QE6_DESCPO"):SetValue(Alltrim(TRB->TRB_DESCPO))
	oSection2:Cell("QEK_DTENTR"):SetValue(DToC(TRB->TRB_DTENTR))
	oSection2:Cell("QEK_LOTE"):SetValue(TRB->TRB_LOTE)
	oSection2:Cell("QED_DESCPO"):SetValue(Alltrim(TRB->TRB_DESLAU))
	oSection2:Cell("QEM_DTRESP"):SetValue(DToC(TRB->TRB_DTRESP))
	oSection2:Cell("QEM_DTFECH"):SetValue(DToC(TRB->TRB_DTFECH))
    oSection2:PrintLine()

	TRB->(dbSkip())
                                                 
EndDo
oSection2:Finish()

dbSelectArea("TRB")
Set Filter To
dbCloseArea()
RetIndex("QEK")

If File(cArqTrab+GetDBExtension())
	Set Filter To
	FErase(cArqTrab+GetDBExtension())
EndIf

If File(cIndTrab+OrdBagExt())
	Set Filter To
	FErase(cIndTrab+OrdBagExt())
EndIf

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o	 ³ QIER250	³ Autor ³ Antonio Aurelio       ³ Data ³ 05.07.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Follow Up Nao Conformidades            					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ QIER250(     )                                			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ SIGAQIE  												  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³			ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ BOPS ³  Motivo da Alteracao 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Vera        ³05/08/99³ÄÄÄÄÄÄ³ Inclusao funcao AjustaSX1()              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Antonio     ³24/08/99³ÄÄÄÄÄÄ³ Inclusao funcao QA_AjusSX1() (QAXFUN.PRX)³±±
±±³            ³        ³      ³ Esta funcao corresponde a versao generica³±±
±±³            ³        ³      ³ da AjustaSX1                             ³±±
±±³Antonio     ³10/01/00³------³ Ajustar Lay-out para mudan‡as de tam.    ³±±
±±³            ³        ³------³  no c¢digo do fornecedor.                ³±±
±±³Paulo Emidio³18/05/00³------³Retirada da Funcao de ajuste do SX1       ³±±
±±³Paulo Emídio³16/08/00³Melhor³ Revisao e compatibilizacao da funcao     ³±±
±±³            ³        ³      ³ CTOD().                                  ³±±
±±³Paulo Emídio³28/09/00³------³Passagem da Variavel cTitulo como parame- ³±±
±±³            ³        ³      ³tro da GeraTrab().                        ³±±
±±³Paulo Emidio³28/05/01³META  ³ Alterado programa para que possa ser sele³±±
±±³       	   ³		³	   ³ cionado o Tipo da Nota Fiscal de Entrada ³±±
±±³       	   ³		³	   ³ sendo a mesma 1)Normal 2)Beneficiamento  ³±±
±±³       	   ³		³	   ³ 3)Devolucao.							  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function QIER250R3
Local cDesc1  := STR0001 // "Relatorio de Follow-up de Notificação Não Conformidades"
Local cDesc2  := ""
Local cDesc3  := ""
Local cString := "QEM"
Local wnrel	  :=  "QIER250"
Local cTitulo := STR0002 // "Follow-up de Notificação Não Conformidades"

// ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
// ³ Guarda aquivo e indices correntes    ³
// ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cAlias    := Alias()
Local nOldOrder := IndexOrd()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Vari veis utilizadas pela fun‡„o SetDefault    ³
//³  e SetPrint                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aReturn  := { STR0003, 1, STR0004,  1, 2, 1, "",1 }  //"Zebrado"###"Administra‡Æo"
Private nLastKey := 0
Private cPerg    := "QER250"
Private cTamanho := "M"
Private cGrupos   := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros						 ³
//³ mv_par01			  // N§ de NNC de      					 ³
//³ mv_par02			  // N§ de NNC ate      				 ³
//³ mv_par03			  // Data de Envio de  	 				 ³
//³ mv_par04			  // Data de Envio ate     				 ³
//³ mv_par05           	  // Data de Fechamento                  ³
//³ mv_par06           	  // Data de Fechamento ate              ³
//³ mv_par07			  // Fornecedor de            			 ³
//³ mv_par08   		  	  // Fornecedor ate         			 ³
//³ mv_par09           	  // Loja de                             ³
//³ mv_par10           	  // Loja ate                            ³
//³ mv_par11           	  // Grupo de Prod. de                   ³
//³ mv_par12           	  // Grupo de Prod. ate                  ³
//³ mv_par13           	  // Equipe de                           ³
//³ mv_par14           	  // Equipe ate                          ³
//³ mv_par15			  // Considera Entrada 1) Normal		 ³
//³						  //				   2) Beneficiamento ³
//³ 					  //				   3) Devolucao	     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT 						 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,wnrel,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,"",.T.,cTamanho)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se apertou o botao cancela ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nLastKey == 27
	Return .F.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Prepara a selecao dos Grupos (sera feita com o operador   ³
//³  $ na funcao GeraTrab). Considero a faixa da Equipe       ³
//³  passsada e dai vou verificar os grupos. Se o usuario     ³
//³  nao passar nada considera todos os grupos. (Default...)  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QE3")
dbSetOrder(1)
dbSeek(xFilial("QE3")+mv_par11,.T.)
While !Eof() .And. QE3->QE3_GRUPO <= mv_par12
	If QE3->QE3_EQUIPE >= mv_par13 .And. QE3->QE3_EQUIPE <= mv_par14
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se este grupo ja foi incluido passa para o proximo   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !QE3->QE3_GRUPO$cGrupos
		   cGrupos := cGrupos + QE3->QE3_GRUPO
		EndIf
	EndIf
	dbSkip()
EndDo

SetDefault(aReturn,cString)

If nLastKey == 27
	dbSelectArea(cAlias)
	dbSetOrder(nOldOrder)
	Return .F.
EndIf

RptStatus({|| A250Imp(wnrel,cTitulo)},cTitulo)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura o arq anterior             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea(cAlias)
dbSetOrder(nOldOrder)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ A250Imp  ³ Autor ³ Antonio Aurelio       ³ Data ³ 05.07.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ A250Imp Controle de Impressao do Relatorio                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ wnRel - Usada na fun‡Æo OurSpool                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno	 ³ 															  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso		 ³ QIER250                                    				  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function A250Imp(wnrel,cTitulo)

If GeraTrab(cTitulo)
   A250Proc()
	If aReturn[5] == 1
		Set Printer To
		Commit
		Ourspool(wnrel)
	EndIf
EndIF

Set Printer To
Commit

MS_FLUSH()

dbSelectArea("TRB")
Set Filter To
dbCloseArea()
RetIndex("QEK")

If File(cArqTrab+GetDBExtension())
	Set Filter To
	FErase(cArqTrab+GetDBExtension())
EndIf

If File(cIndTrab+OrdBagExt())
	Set Filter To
	FErase(cIndTrab+OrdBagExt())
EndIf

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³GeraTrab  ³ Autor ³ Antonio Aurelio F C   ³ Data ³11/06/1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gera arquivo de Trabalho 									  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ GeraTrab()												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GeraTrab(cTitulo)
Local nCntFor		:= 0
Local aCpo			:= {}
Local aCpo_do_Trb	:= {}
Local cCampo		:= ""
Local nPos			:= 0     
Local lNFQEL   		:= IIF(QEL->(FieldPos('QEL_NISERI')) > 0,.t.,.f.)    
Local cSeek    		:= ""
Local cNiSeri         := ""

cArqTrab := ""
aCpo     := {}

Aadd(aCpo,"QEM_NNC")
Aadd(aCpo,"QEM_DTNNC")
Aadd(aCpo,"A2_NREDUZ")
Aadd(aCpo,"QEK_LOJFOR")
Aadd(aCpo,"QE6_DESCPO")
Aadd(aCpo,"QEK_DTENTR")
Aadd(aCpo,"QEK_LOTE")
Aadd(aCpo,"QEL_DESLAU")
Aadd(aCpo,"QEM_DTRESP")
Aadd(aCpo,"QEM_DTFECH")
Aadd(aCpo,"QEK_GRUPO")
Aadd(aCpo,"QE3_DESCRI")

For nCntFor := 1  To Len(aCpo)
	dbSelectArea("SX3")
	dbSetOrder(2)
	If dbSeek(aCpo[nCntFor])
	    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ O nome do campo sera o mesmo, mas com o prefixo TRB    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		nPos := AT("_",X3_CAMPO)
		cCampo := "TRB"+Trim(Substr(X3_CAMPO,nPos,Len(X3_CAMPO)+1-nPos))
		AADD(aCpo_do_Trb,{cCampo,X3_TIPO,X3_TAMANHO,X3_DECIMAL})
	EndIf
Next

cArqTrab := CriaTrab(aCpo_do_Trb)
cIndTrab := CriaTrab(NIL,.F.)
dbUseArea(.T.,,cArqTrab,"TRB",.F.)
dbSelectArea("TRB")
IndRegua("TRB",cIndTrab,"TRB_GRUPO+TRB_NNC",,,OemToAnsi(STR0009)) // "Indexando Arquivos"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona os arquivos                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("QEM")
dbSetOrder(1) // Filial + NNC

dbSeek(xFilial("QEM")+mv_par01,.T.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Filtro o QEM neste Loop e posiciono o QEK com base no QEM            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

While !EOF() .And. QEM->QEM_NNC >= mv_par01 .And. QEM->QEM_NNC <= mv_par02

	If Subs(QEM->QEM_NNC,9,4)+Subs(QEM->QEM_NNC,1,7) < Subs(mv_par01,9,4)+Subs(mv_par01,1,7);
				 .Or. Subs(QEM->QEM_NNC,9,4)+Subs(QEM->QEM_NNC,1,7) > Subs(mv_par02,9,4)+Subs(mv_par02,1,7)
		dbSkip()
		Loop
   EndIf

	If mv_par03 <> CToD("  /  /  ") .And. mv_par04 <> CToD("  /  /  ")
		If QEM->QEM_DTNNC < mv_par03 .Or. QEM->QEM_DTNNC > mv_par04
			dbSkip()
			Loop
		EndIf
	EndIf

	If mv_par05 <> CToD("  /  /  ") .And. mv_par06 <> CToD("  /  /  ")
		If QEM->QEM_DTFECH < mv_par05 .Or. QEM->QEM_DTFECH > mv_par06
			dbSkip()
			Loop
		EndIf
	EndIf

	dbSelectArea("QEK")
	dbSetOrder(5)

	If dbSeek(xFilial("QEK")+Subs(QEM->QEM_NNC,9,4)+Subs(QEM->QEM_NNC,1,7))
		If  QEK->QEK_FORNEC >= mv_par07;
          	 .And. QEK->QEK_FORNEC <= mv_par08	 .And. QEK->QEK_LOJFOR >= mv_par09;
             .And. QEK->QEK_LOJFOR <= mv_par10
                                                                           
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Filtra o Tipo da Entrada								  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If mv_par15 == 1                                              
				If !(QEK->QEK_TIPONF == "N" .Or. QEK->QEK_TIPONF == " ")
					dbSelectArea("QEM")
					dbSkip()
					Loop					
                EndIf
			ElseIf mv_par15 == 2        
				If !(QEK->QEK_TIPONF == "B")
					dbSelectArea("QEM")
					dbSkip()
					Loop					
                EndIf
			ElseIf mv_par15 == 3        
				If !(QEK->QEK_TIPONF == "D")
					dbSelectArea("QEM")
					dbSkip()
					Loop					
				EndIF
			EndIf
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Posiciona os Arquivos                                     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

			dbSelectArea("SA2")
			dbSetOrder(1)
			dbSeek(xFilial("SA2")+QEK->QEK_FORNEC+QEK->QEK_LOJFOR)

			dbSelectArea("QE6")
			dbSetOrder(1)
			dbSeek(xFilial("QE6")+QEK->QEK_PRODUT+Inverte(QEK->QEK_REVI))

			dbSelectArea("QE3")
			dbSetOrder(1)
			dbSeek(xFilial("QE3")+QEK->QEK_GRUPO)

			dbSelectArea("QEL")
			If lNFQEL
			    cNiseri:= QEK->QEK_NTFISC+QEK->QEK_SERINF+QEK->QEK_ITEMNF
				QEL->(dbSetOrder(3))
				cSeek := QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUTO+ cNiseri+QEK->QEK_TIPONF+DTOS(QEK->QEK_DTENTR)+QEK->QEK_LOTE+;
				Space(TamSX3("QEL_LABOR")[1])
			Else
				QEL->(dbSetOrder(1))
				cSeek := QEK->QEK_FORNEC+QEK->QEK_LOJFOR+QEK->QEK_PRODUTO+DTOS(QEK->QEK_DTENTR)+QEK->QEK_LOTE+;
				Space(TamSX3("QEL_LABOR")[1])
			EndIf
			If dbSeek(xFilial("QEL")+cSeek)
				dbSelectArea("QED")
				dbSetOrder(1)
				dbSeek(xFilial("QED")+QEL->QEL_LAUDO)
			EndIf

			RecLock("TRB",.T.)
			TRB->TRB_NNC    := QEM->QEM_NNC
			TRB->TRB_DTNNC  := QEM->QEM_DTNNC
			TRB->TRB_NREDUZ := SA2->A2_NREDUZ
			TRB->TRB_LOJFOR := QEK->QEK_LOJFOR
			TRB->TRB_DESCPO := QE6->QE6_DESCPO
			TRB->TRB_DTENTR := QEK->QEK_DTENTR
			TRB->TRB_LOTE   := QEK->QEK_LOTE
			TRB->TRB_DESLAU := QED->QED_DESCPO
			TRB->TRB_DTRESP := QEM->QEM_DTRESP
			TRB->TRB_DTFECH := QEM->QEM_DTFECH
			TRB->TRB_GRUPO  := QEK->QEK_GRUPO
			TRB->TRB_DESCRI := QE3->QE3_DESCRI
			MsUnLock()

		EndIf
	EndIf
	dbSelectArea("QEM")
	dbSetOrder(1)
	dbSkip()
EndDo

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Arquivo vazio nao processa...       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
dbSelectArea("TRB")
If RecCount() < 1
	MsgInfo(OemToAnsi(STR0007),OemToAnsi(cTitulo)) //  "NÆo foram encontrados registros v lidos para esta sele‡Æo"
	Return .F.
EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ A250Proc ³ Autor ³ Antonio Aurelio F C   ³ Data ³06/07/1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime a arquivo de Trabalho          					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ A250Proc()												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function A250Proc()
Local cCabec1     := STR0010 // "Follow-up de Notificacao Nao Conformidades"
Local cCbTxt      := ""
Local nCbcont     := 0
Local nLin        := 0
Local cProg       := "QIER250"
Local cGrupo      := ""
Local nLimite     := 132
Local cGrupoCab   := ""
Local lFechaCaixa := .F.
Local cFornec     := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Estas variaveis tem que ser Private porque sao utilizadas pela  ³
//³  funcao Cabec                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private m_pag := 0 // Nao funciona sem

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para Impressao do Cabecalho e Rodape	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCbtxt 	:= SPACE(10)
nCbcont	:= 0
nLin    := 80
m_pag 	:= 1

dbSelectArea("TRB")
dbGoTop()

SetRegua(RecCount())
lAbortPrint := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Utilizo esta variavel para controlar as quebras de Grupo de Prod    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cFornec := AllTrim(TitSx3("A2_NREDUZ")[1]) + "/" + AllTrim(TitSx3("A2_LOJA")[1])

cGrupoCab := "|"+ Padr(Left(TitSX3("QEM_NNC")[1],12),12," ")
cGrupoCab := cGrupoCab + "|" + Padr(Left(TitSX3("QEM_DTNNC")[1],10),10," ")
cGrupoCab := cGrupoCab + "|" + Padr(Left(cFornec,20),20," ")
cGrupoCab := cGrupoCab + "|" + PADR(Left(TitSX3("QE6_DESCPO")[1],20),20," ")
cGrupoCab := cGrupoCab + "|" + PADR(Left(TitSX3("QEK_DTENTR")[1],10),10," ")
cGrupoCab := cGrupoCab + "|" + PADR(Left(TitSX3("QEK_LOTE")[1],16),16," ")
cGrupoCab := cGrupoCab + "|" + PADR(Left(TitSX3("QEL_DESLAU")[1],14),14," ")
cGrupoCab := cGrupoCab + "|" + PADR(Left(TitSX3("QEM_DTRESP")[1],10),10," ")
cGrupoCab := cGrupoCab + "|" + PADR(Left(TitSX3("QEM_DTFECH")[1],10),10," ") + "|"

While !Eof()

	IncRegua()

	If lAbortPrint
		// "CANCELADO PELO OPERADOR"
		@PRow()+1,001 PSAY STR0005
		Return .F.
	EndIf

	//0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
   //          1         2         3         4         5         6         7         8         9        10        11        12        13
   //          Data Envio : 99/99/99 a 99/99/99
   //|No. NNC     |DT ENVIO  |FORNECEDOR/LJ       |PRODUTO             |DT ENTR.  |No. DO LOTE    |LAUDO          |DT RESP.  |DT FECH.  |"
   //|012345678901|99/99/9999|01234567890123456789|01234567890123456789|99/99/9999|012345678901234|012345678901234|99/99/9999|99/99/9999|
   //                         01                   01234567890123456789                            012345678901234
   //          Grupo de Itens :
   //
	If cGrupo <> TRB->TRB_GRUPO
		cGrupo := TRB->TRB_GRUPO

		If nLin > 47
			nLin := R250Cab(cCabec1," ","",cProg,cTamanho,nLimite)
		EndIf

		If lFechaCaixa
			nLin++
			@nLin,00 PSAY Replicate("-",Len(cGrupoCab))
			nLin++
		Else
			lFechaCaixa := .T.  // Depois da primeira, sempre vai fechar
		EndIf

		nLin++
		If !Empty(TRB->TRB_GRUPO)
			@nLin,09 PSAY TitSX3("QEA_GRUPO")[1]+TRB->TRB_GRUPO+" - "+TRB->TRB_DESCRI
		Else
			@nLin,09 PSAY STR0014 //"Produto sem grupo"
		Endif
		nLin += 2
		@nLin,00 PSAY Replicate("-",Len(cGrupoCab))
		nLin++
		@nLin,00 PSAY cGrupoCab //"|No. NNC     |DT ENVIO|FORNECEDOR/LJ          |PRODUTO             |DT ENTR.|No. DO LOTE    |LAUDO         |DT RESP.|DT FECH.|"
		nLin++
		@nLin,00 PSAY Replicate("-",Len(cGrupoCab))
	EndIf

	nLin++
	If nLin >  53
		nLin := R250Cab(cCabec1," ","",cProg,cTamanho,nLimite)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se for o mesmo grupo fecha a parte de cima da caixa     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If cGrupo == TRB->TRB_GRUPO
			nLin++
			@nLin,00 PSAY Replicate("-",Len(cGrupoCab))
			nLin++
		EndIf
	EndIf

	cFornec := AllTrim(TRB->TRB_NREDUZ) + "/" + TRB->TRB_LOJFOR
	@nLin,00  PSAY "|"+TRB->TRB_NNC
	@nLin,13  PSAY "|"+DToC(TRB->TRB_DTNNC)
	@nLin,24  PSAY "|"+Substr(cFornec,1,20)
	@nLin,45  PSAY "|"+Substr(TRB->TRB_DESCPO,1,19)
	@nLin,66  PSAY "|"+DToC(TRB->TRB_DTENTR)
	@nLin,77  PSAY "|"+TRB->TRB_LOTE
	@nLin,94  PSAY "|"+Substr(TRB->TRB_DESLAU,1,14)
	@nLin,109 PSAY "|"+DToC(TRB->TRB_DTRESP)
	@nLin,120 PSAY "|"+DToC(TRB->TRB_DTFECH)
	@nLin,131 PSAY "|"

	nLin++                       
	@nLin,00  PSAY "|"
	@nLin,13  PSAY "|"
	@nLin,24  PSAY "|"+Substr(cFornec,20,40) // Se a loja contiver 6 caracteres, funciona da mesma maneira
	@nLin,45  PSAY "|"+Substr(TRB->TRB_DESCPO,21,40)
	@nLin,66  PSAY "|"
	@nLin,77  PSAY "|"
	@nLin,94  PSAY "|"+Substr(TRB->TRB_DESLAU,15,14)
	@nLin,109 PSAY "|"      
	@nLin,120 PSAY "|"      
	@nLin,131 PSAY "|"      

	dbSkip()
                                                 
EndDo

If nLin != 80
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Fecha a ultima caixa de Grupo de Itens     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	nLin++
	@nLin,00 PSAY Replicate("-",Len(cGrupoCab))
	nLin++
	roda(nCbCont,cCbTxt)
EnDIf

Return .T.


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ R250Cab  ³ Autor ³ Antonio Aurelio F C   ³ Data ³06/07/1999³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Imprime o Cabecalho da Pagina          					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ A250Proc()												  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function R250Cab(cCabec1,cCabec2,cCabec3,cProg,cTamanho,nLimite)

nLin := Cabec(cCabec1,cCabec2,cCabec3,cProg,cTamanho)
nLin++
@nLin,00 PSAY Replic("*",nLimite)

If mv_par03 <> CToD("  /  /  ") .And. mv_par04 <> CToD("  /  / ")
	nLin += 2
	@nLin,09 PSAY STR0008+DToC(mv_par03)+" - "+DToC(mv_par04) // Data de envio :
EndIf
nLin += 1 // O outro nLin esta antes na proxima linha, sempre soma 1 antes do PSAY

Return nLin
