#INCLUDE "CACMIC01.ch"
#INCLUDE "Protheus.ch"
#INCLUDE "MSMGADD.CH"

#define _LIDLG		aSize[ 7 ]
#define _CIDLG		0
#define _LFDLG		aSize[ 6 ] 
#define _CFDLG		aSize[ 5 ]

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³CACMIC01  ³ Autor ³ Julio Cesar           ³ Data ³ 26/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Exibe/Imprime Entradas, Saidas e o saldo de um determinado  ³±±
±±³          ³produtor.                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³CACMIC01()                             				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³Template de Cooperativa de Graos							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Berti ³05/10/05³087139³1)Trazia + prods.alem de Graos/Sementes ³±±
±±³Ricardo Berti ³07/10/05³MELHOR³2)Inseridos Helps + STRings             ³±±
±±³Ricardo Berti ³06/10/05³MELHOR³3)Permite 1 ou todos os graos do fornec.³±±
±±³Ricardo Berti ³11/10/05³087449³MV_PAR09:Movimentos: (Entr/Saida/Ambos) ³±±
±±³Ricardo Berti ³14/10/05³087449³MV_PAR10:Imprime zerados:(Sim/Nao/Ambos)³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CACMIC01()

Local cPerg   := "CACC01"
Local cStrAux := ""
Private aDados  := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o tamanho dos DIALOG's padrões para todas as opções   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aSize := MsAdvSize( .T. )	// Define e utilização de janela padrão Microsiga
Private oFont1

DEFINE FONT oFont1 NAME "Arial" BOLD SIZE 08,0


AjustaSX1(cPerg)
Do While .T.
	If !Pergunte(cPerg,.T.)
		Return Nil
	EndIf
	If CacVldSaf() 	// consiste a safra (LBU_TIPOGR) com o tipo grao informado
		Exit
	EndIf
Enddo

///////////////// Parametros //////////////////////////////
// MV_PAR01 => Fornecedor                         		 //
// MV_PAR02 => Loja 		                             //
// MV_PAR03 => Safra         		                     //
// MV_PAR04 => Tipo de Grao (Grupo de produtos)		     //
// MV_PAR05 => Data Inicial                        	 	 //
// MV_PAR06 => Data Final 		                         //
// MV_PAR07 => Pesquisa por Grupo ou Produtor 	  		 //
// MV_PAR08 => Romaneios c/, s/ NF Ent/Sai ou ambos		 //
// MV_PAR09 => Movimentos: Entr / Saida / Ambos 		 //
// MV_PAR10 => Imprime zerados (s/saldo): Sim/Nao/Ambos  //
///////////////////////////////////////////////////////////

// Executa pesquisa dos romaneios
MsAguarde({|| PesqRom(@aDados, @cStrAux)} , STR0042) // "Aguarde, selecionando registros..."
// PesqRom(@aDados, @cStrAux) 

// Executa pesquisa das NFs de Complemento
If !Empty(cStrAux)
	MsAguarde({|| PesqNFComp(@aDados, cStrAux)} , STR0042) // "Aguarde, selecionando registros..."
	// PesqNFComp(@aDados, cStrAux)
EndIf

// Executa funcao que monta e exibe interface com o usuario
ExibeDados(aDados)

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³PesqRom   ³ Autor ³ Julio Cesar           ³ Data ³ 26/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Executa query para pesquisa dos romaneios.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³PesqRom(aDados)                          				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³CACMIC01                                          		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PesqRom(aDados, cStrAux)

Local nI       := 0           
Local aAreaAtu := GetArea()
Local cQuery   := ""
Local cSinal   := ""
Local nPos     := 0
Local nTamDoc  := TamSX3("D1_DOC")[1]
Local nTamSer  := TamSX3("D1_SERIE")[1]                
Local nValor   := 0 

// Tipo 1 - Pesquisa os Romaneios cujo o TIPO de grao eh o produto principal 
//          do Romaneio.
cQuery := "SELECT LBT_FILIAL, LBT_ROMANE, LBT_PRODUT, LBT_CODOP, LBT_DATA, LBT_QTDSAI, "
cQuery += "LBT_QTDDES, LBT_GRAOS, LBT_KGTRIG, '1' AS TPROM "
cQuery += "FROM "+RetSqlName("LBT")+" LBT "
cQuery += "WHERE LBT_FILIAL = '"+xFilial("LBT")+"' AND "

//If MV_PAR07 == 1
If !Empty(MV_PAR04) // Corrigido: Ricardo Berti,	03/10/05, BOPS 87139
	cQuery += "(LBT_TIPOGR = '"+MV_PAR04+"') AND "
EndIf            

cQuery += "(LBT_FORNEC = '"+MV_PAR01+"') AND "

If !Empty(MV_PAR02)
	cQuery += "(LBT_LOJA = '"+MV_PAR02+"') AND "
EndIf                                         

If MV_PAR09 == 1
	cQuery += "(LBT_STATUS IN ('EA','EN','RM','CF')) AND "
ElseIF MV_PAR09 == 2
	cQuery += "(LBT_STATUS IN ('DA','DF','RS')) AND "
EndIf            

If MV_PAR08 == 1
	cQuery += "(LBT_NUMNOT <> '"+Space( TamSX3("LBT_NUMNOT")[1] )+"' Or LBT_NFSAID <> '"+Space( TamSX3("LBT_NFSAID")[1] )+"') AND "
ElseIf MV_PAR08 == 2
	cQuery += "(LBT_NUMNOT = '"+Space( TamSX3("LBT_NUMNOT")[1] )+"' And LBT_NFSAID = '"+Space( TamSX3("LBT_NFSAID")[1] )+"') AND "
EndIf
cQuery += "(LBT_DATA BETWEEN '"+DToS(MV_PAR05)+"' AND '"+DToS(MV_PAR06)+"') AND "
cQuery += "LBT.D_E_L_E_T_ <> '*' "

cQuery += " UNION "

// Tipo 2 - Pesquisa os Romaneios cujo o TIPO de grao eh o produto de descarte 
//          do Romaneio.
cQuery += "SELECT LBT_FILIAL, LBT_ROMANE, LBT_PRODUT, LBT_CODOP, LBT_DATA, LBT_QTDSAI, "
cQuery += "LBT_QTDDES, LBT_GRAOS, LBT_KGTRIG, '2' AS TPROM "
cQuery += "FROM "+RetSqlName("LBT")+" LBT "
cQuery += "WHERE LBT_FILIAL = '"+xFilial("LBT")+"' AND "
cQuery += "      LBT_DESCAR IS NOT NULL AND "  // Se selecionou todos os graos, deve incluir tb todos POREM com cod.descarte EXISTENTE
cQuery += "      LBT_QTDDES > 0 AND "  

If !Empty(MV_PAR04) // Corrigido: Ricardo Berti,	03/10/05, BOPS 87139
	cQuery += "(LBT_DESCAR IN (SELECT B1_COD "
	cQuery += "FROM "+RetSqlName("SB1")+" SB1 "
	cQuery += "WHERE B1_FILIAL = '"+xFilial("SB1")+"' AND "
	cQuery += "B1_GRUPO = '"+MV_PAR04+"' AND "
	cQuery += "SB1.D_E_L_E_T_ <> '*')) AND " 
EndIf            

cQuery += "(LBT_FORNEC = '"+MV_PAR01+"') AND "

If !Empty(MV_PAR02)
	cQuery += "(LBT_LOJA = '"+MV_PAR02+"') AND "
EndIf                                         

If MV_PAR09 == 1
	cQuery += "(LBT_STATUS IN ('EA','EN','RM','CF')) AND "
ElseIF MV_PAR09 == 2
	cQuery += "(LBT_STATUS IN ('DA','DF','RS')) AND "
EndIf            

If MV_PAR08 == 1
	cQuery += "(LBT_NUMNOT <> '"+Space( TamSX3("LBT_NUMNOT")[1] )+"' Or LBT_NFSAID <> '"+Space( TamSX3("LBT_NFSAID")[1] )+"') AND "
ElseIf MV_PAR08 == 2
	cQuery += "(LBT_NUMNOT = '"+Space( TamSX3("LBT_NUMNOT")[1] )+"' And LBT_NFSAID = '"+Space( TamSX3("LBT_NFSAID")[1] )+"') AND "
EndIf
cQuery += "(LBT_DATA BETWEEN '"+DToS(MV_PAR05)+"' AND '"+DToS(MV_PAR06)+"') AND "
cQuery += "LBT.D_E_L_E_T_ <> '*' "

cQuery += " UNION "

// Tipo 3 - Pesquisa os Romaneios cujo o TIPO de grao eh TRIGUILHO 
cQuery += "SELECT LBT_FILIAL, LBT_ROMANE, LBT_PRODUT, LBT_CODOP, LBT_DATA, LBT_QTDSAI, "
cQuery += "LBT_QTDDES, LBT_GRAOS, LBT_KGTRIG, '3' AS TPROM "
cQuery += "FROM "+RetSqlName("LBT")+" LBT "
cQuery += "WHERE LBT_FILIAL = '"+xFilial("LBT")+"' AND "
cQuery += "      LBT_DSCTRG IS NOT NULL AND "  // Se selecionou todos os graos, deve incluir tb todos POREM com cod.Triguilho EXISTENTE
cQuery += "      LBT_KGTRIG > 0 AND "  

// If MV_PAR07 == 1
If !Empty(MV_PAR04) // Corrigido: Ricardo Berti,	03/10/05, BOPS 87139
	cQuery += "(LBT_DSCTRG IN (SELECT B1_COD "
	cQuery += "FROM "+RetSqlName("SB1")+" SB1 "
	cQuery += "WHERE B1_FILIAL = '"+xFilial("SB1")+"' AND "
	cQuery += "B1_GRUPO = '"+MV_PAR04+"' AND "
	cQuery += "SB1.D_E_L_E_T_ <> '*')) AND " 
EndIf            

cQuery += "(LBT_FORNEC = '"+MV_PAR01+"') AND "

If !Empty(MV_PAR02)
	cQuery += "(LBT_LOJA = '"+MV_PAR02+"') AND "
EndIf                                         

If MV_PAR09 == 1
	cQuery += "(LBT_STATUS IN ('EA','EN','RM','CF')) AND "
ElseIF MV_PAR09 == 2
	cQuery += "(LBT_STATUS IN ('DA','DF','RS')) AND "
EndIf            

If MV_PAR08 == 1
	cQuery += "(LBT_NUMNOT <> '"+Space( TamSX3("LBT_NUMNOT")[1] )+"' Or LBT_NFSAID <> '"+Space( TamSX3("LBT_NFSAID")[1] )+"') AND "
ElseIf MV_PAR08 == 2
	cQuery += "(LBT_NUMNOT = '"+Space( TamSX3("LBT_NUMNOT")[1] )+"' And LBT_NFSAID = '"+Space( TamSX3("LBT_NFSAID")[1] )+"') AND "
EndIf
cQuery += "(LBT_DATA BETWEEN '"+DToS(MV_PAR05)+"' AND '"+DToS(MV_PAR06)+"') AND "
cQuery += "LBT.D_E_L_E_T_ <> '*' "

cQuery += "ORDER BY LBT_FILIAL, LBT_DATA, LBT_ROMANE"
cQuery := ChangeQuery(cQuery)

dbUseArea(.T.,'TOPCONN', TCGenQry(,,cQuery), "TMPLBT",.F.,.T.)


TCSetField("TMPLBT", "LBT_DATA"  , "D", 8, 0)	
TCSetField("TMPLBT", "LBT_QTDSAI", "N", TamSX3("LBT_QTDSAI")[1], TamSX3("LBT_QTDSAI")[2])	
TCSetField("TMPLBT", "LBT_QTDDES", "N", TamSX3("LBT_QTDDES")[1], TamSX3("LBT_QTDDES")[2])	
TCSetField("TMPLBT", "LBT_GRAOS" , "N", TamSX3("LBT_GRAOS")[1] , TamSX3("LBT_GRAOS")[2])	
TCSetField("TMPLBT", "LBT_KGTRIG", "N", TamSX3("LBT_KGTRIG")[1], TamSX3("LBT_KGTRIG")[2])	

dbGoTop()
While !Eof()      
 	cSinal := Iif(LBT_QTDSAI == 0, "+", "-")                                          
	If LBT_QTDSAI == 0
		Do Case
			Case TPROM == '1'
				nValor := LBT_GRAOS
			Case TPROM == '2'
				nValor := LBT_QTDDES
			OtherWise
				nValor := LBT_KGTRIG
		EndCase
	Else
		nValor := LBT_QTDSAI	
	EndIf
	
	AAdd(aDados,{LBT_ROMANE, Space(nTamDoc), Space(nTamSer), LBT_PRODUT, LBT_CODOP, LBT_DATA, nValor, cSinal})
	dbSkip()                                                                 
End
dbCloseArea()

For nI := 1 To Len(aDados)
	If !Empty(aDados[nI][01]) 
		cStrAux += aDados[nI][01]+"','"
	EndIf
Next nI

If !Empty(cStrAux)
	cStrAux := SubStr(cStrAux, 1, Len(cStrAux) - 3)

	cQuery := "SELECT LEW_FILIAL, LEW_ROMANE, LEW_DOC, LEW_SERIE "
	cQuery += "FROM "+RetSqlName("LEW")+" LEW "
	cQuery += "WHERE LEW_FILIAL = '"+xFilial("LEW")+"' AND "
	cQuery += "(LEW_ROMANE IN ('"+cStrAux+"')) AND "
	cQuery += "(LEW_DOC <> '"+Space( TamSX3("LEW_DOC")[1] )+"') AND "
	cQuery += "D_E_L_E_T_ <> '*' "
	cQuery += "ORDER BY LEW_FILIAL, LEW_SERIE, LEW_DOC"
	cQuery := ChangeQuery(cQuery)
	
	dbUseArea(.T.,'TOPCONN', TCGenQry(,,cQuery), "TMPLEW",.F.,.T.)
	
	cStrAux := ""    

	dbGoTop()       

	While !Eof()    
 
		cStrAux += LEW_SERIE+LEW_DOC+"','"
		
		nPos := aScan(aDados,{|x| Trim(x[1]) == Trim(LEW_ROMANE) })
		aDados[nPos][02] := LEW_DOC
		aDados[nPos][03] := LEW_SERIE
		
		dbSkip()
	End 
	dbCloseArea()
	
	If !Empty(cStrAux)
		cStrAux := SubStr(cStrAux, 1, Len(cStrAux) - 3)
	EndIf
EndIf

// Restaura a area original
RestArea(aAreaAtu)

Return(Nil)      

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³PesqNFComp³ Autor ³ Julio Cesar           ³ Data ³ 26/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Executa query para pesquisa dos NFs de Complemento          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³PesqNFComp(aDados)                      				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³CACMIC01                                          		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PesqNFComp(aDados, cStrAux)

Local aAreaAtu := GetArea()
Local cQuery   := ""
Local nTamRom  := TamSx3("LBT_ROMANE")[1]

cQuery := "SELECT D1_FILIAL, D1_COD, D1_DOC, D1_SERIE, D1_QTDCOMP, D1_DTDIGIT, D1_TES "
cQuery += "FROM "+RetSqlName("SD1")+" SD1 "                 
cQuery += "WHERE (SD1.D1_FILIAL = '"+xFilial("SD1")+"') AND "
cQuery += "      (SD1.D1_QTDCOMP > 0) AND "  //  // Ricardo Berti, 04/10/05 BOPS 87139: filtrar NFS COM complemento

cQuery += "(SD1.D1_COD IN (SELECT B1_COD "   // Ricardo Berti, 04/10/05 BOPS 87139: filtrar graos/sementes
cQuery += "FROM "+RetSqlName("SB1")+" SB1 "
cQuery += "WHERE B1_FILIAL = '"+xFilial("SB1")+"' AND "
cQuery += "B1_GRAO IN ('1','3') AND "  
If Empty(MV_PAR04)
	cQuery += "B1_GRUPO = '"+MV_PAR04+"' AND "
EndIf
cQuery += "SB1.D_E_L_E_T_ <> '*')) AND " 

cQuery += "(SD1.D1_SERIORI+SD1.D1_NFORI IN ('"+cStrAux+"')) AND "
cQuery += "(SD1.D1_DTDIGIT BETWEEN '"+DToS(MV_PAR05)+"' AND '"+DToS(MV_PAR06)+"') AND "
cQuery += "SD1.D_E_L_E_T_ <> '*'"

cQuery += "ORDER BY SD1.D1_FILIAL, SD1.D1_DTDIGIT, SD1.D1_SERIE, SD1.D1_DOC"
cQuery := ChangeQuery(cQuery)                                      

dbUseArea(.T.,'TOPCONN', TCGenQry(,,cQuery), "TMPSD1",.F.,.T.)


TCSetField("TMPSD1", "D1_DTDIGIT", "D", 8, 0)	
TCSetField("TMPSD1", "D1_QTDCOMP", "N", TamSX3("D1_QTDCOMP")[1], TamSX3("D1_QTDCOMP")[2])	

dbGoTop()
While !Eof() 
	MsProcTxt(Ltrim(Str(RecNo())))
	AAdd(aDados,{Space(nTamRom), D1_DOC, D1_SERIE, D1_COD, D1_TES, D1_DTDIGIT, D1_QTDCOMP,"-"})
	dbSkip()
End                                                                     
dbCloseArea()
             
// Restaura a area original
RestArea(aAreaAtu)

Return(Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³ExibeDados³ Autor ³ Julio Cesar           ³ Data ³ 26/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Cria interface para exibicao dos dados ao usuario           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³ExibeDados(aDados)                      				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³CACMIC01                                          		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ExibeDados(aDados)

Local oDlg        
Local oLbDados          
Local oPanel_T
Local oPanel_M
Local oPanel_B
Local oFolder   
Local oBar
Local oBtnImp
Local oBtnOK
Local aCposAux   := {}
Local aCpos      := {}
Local aCabec     := {}
Local aTam       := {}       
Local aPages     := {}
Local aTitles    := {STR0001} //"Totais"
Local aRet       := {}
Local cDescri    := ""
Local cTitulo    := Iif(MV_PAR07 == 1,STR0002,STR0003) //"Grupo"###"Fornecedor"
Local lCacmic01  := ExistBlock("CACMC01")
Local lFixar     := .F.
Local lDeposit   := .F.
Local nFiltro	 := 0
Local nLinha     := 0
Local nTotLinha  := 0
LocaL nPos    	 := 0          
Local nPosTot    := 0
Local nPosGer    := 0                    
Local nI         := 0
Local nX         := 0

Private nRegua	   := 0
Private aLbDados   := {}
Private cProd      := ""
Private nSaldo     := 0
Private nTotEnt    := 0
Private nTotSai    := 0
Private nTotEntDep := 0
Private nTotEntFix := 0
Private nTotSaiDep := 0
Private nTotSaiFix := 0
                   


If MV_PAR07 == 1
	aCposAux := {"LBT_DATA", "X5_DESCRI", "LBT_ROMANE", "LEW_DOC", "LEW_SERIE", "LBT_QTDREA", "LBT_QTDSAI"}
Else
	aCposAux := {"LBT_PRODUT", "B1_DESC", STR0036, STR0037, STR0038, STR0039, STR0040} //"A FIXAR"###"DEPOSITO"###"SAIDA A FIXAR"###"SAIDA DEPOSITO"###"TOTAL GERAL"
EndIf

SX3->( dbSetOrder(2) )
For nI := 1 To Len(aCposAux)
	Do Case 
		Case aCposAux[nI] == STR0036 .Or. aCposAux[nI] == STR0037 .Or. aCposAux[nI] == STR0040 //"A FIXAR"###"DEPOSITO"###"TOTAL GERAL"
			SX3->( MsSeek("LBT_QTDREA") )		                       
		Case aCposAux[nI] == STR0038 .Or. aCposAux[nI] == STR0039 //"SAIDA A FIXAR"###"SAIDA DEPOSITO"
			SX3->( MsSeek("LBT_QTDSAI") )		                                   
		OtherWise 
			SX3->( MsSeek(aCposAux[nI]) )
	EndCase
	
	AAdd( aCpos, {	AllTrim( 	X3Titulo() ), 	;
					SX3->X3_CAMPO,  			;
					SX3->X3_PICTURE,	 		;
					SX3->X3_TAMANHO,			;
					SX3->X3_DECIMAL,			;
					SX3->X3_TIPO })

	Do Case 
		Case aCposAux[nI] == STR0036 		  //"A FIXAR"
			aCpos[Len(aCpos)][1] := STR0036  //"A FIXAR"
		Case aCposAux[nI] == STR0037		  //"DEPOSITO"
			aCpos[Len(aCpos)][1] := STR0037  //"DEPOSITO"
		Case aCposAux[nI] == STR0040		  //"TOTAL GERAL"
			aCpos[Len(aCpos)][1] := STR0040  //"TOTAL GERAL"
		Case aCposAux[nI] == STR0038     	  //"SAIDA A FIXAR"
			aCpos[Len(aCpos)][1] := STR0038  //"SAIDA A FIXAR"
		Case aCposAux[nI] == STR0039         //"SAIDA DEPOSITO"
			aCpos[Len(aCpos)][1] := STR0039  //"SAIDA DEPOSITO"
	EndCase
Next nI  
nPosGer := aScan(aCpos,{|x| Trim(x[1]) == Trim(STR0040) }) //"TOTAL GERAL"

aCpoAux := {}
If lCacmic01  
	// Copia posicao referente ao campo de Total
	If nPosGer <> 0
		aCpoAux := aClone(aCpos[nPosGer])
	                                            
		// Exclui o campo de total do cabecalho
		aDel(aCpos, nPosGer)
		aSize(aCpos, Len(aCpos) - 1)
	EndIf
		
	aRet := ExecBlock("CACMC01",.F.,.F.)
	                                       
	// Adiciona novos campos ao cabecalho
	For nI := 1 To Len(aRet[1])
		AAdd(aCpos, aClone(aRet[1][nI]) )
	Next nI	
	                                     
	// Adiciona novos dados ao array de dados
	For nI := 1 To Len(aRet[2])           
//		If (MV_PAR07 == 2)
		If Empty(MV_PAR04)  // Corrigida a selecao do grupo: Ricardo Berti,	03/10/05, BOPS 87139
			AAdd(aDados, aClone(aRet[2][nI]) )
		Else 
			If Posicione("SB1",1,xFilial("SB1")+aRet[2][nI][4],"B1_GRUPO") == MV_PAR04             
				AAdd(aDados, aClone(aRet[2][nI]) )
			EndIf
		EndIf
	Next nI           
	
	// Ordena os dados pela Data
	aDados := aSort(aDados,,,{|x,y| x[6] < y[6] })
	                                         
	// Adiciona o campo de total ao cabecalho
	If nPosGer <> 0
		AAdd(aCpos, aClone(aCpoAux))              
	
		// Determina nova posicao do campo de Total                     
		nPosGer := aScan(aCpos,{|x| Trim(x[1]) == Trim(STR0040) }) //"TOTAL GERAL"
	EndIf
EndIF

For nI := 1 To Len(aCpos)                                                            
	AAdd(aCabec, aCpos[nI][01])
	AAdd(aTam, CalcFieldSize(aCpos[nI][06],Max(Len(aCpos[nI][01]),aCpos[nI][04]),aCpos[nI][05],aCpos[nI][03],aCpos[nI][01]) )
Next nI

nRegua := ( Len(aDados) *If((MV_PAR07 == 2 .And. MV_PAR10 <> 3),2,1) ) 
ProcRegua( nRegua )

For nFiltro :=1 To If(MV_PAR07 == 2 .And. MV_PAR10 <> 3,2,1) // Processa 2x ou nao aDados{}

	nLinha     := 0
	nX         := 0
	lFixar     := .F.
	lDeposit   := .F.
	aLbDados   := {}
	cProd      := ""
	nSaldo     := 0
	nTotEnt    := 0
	nTotSai    := 0
	nTotEntDep := 0
	nTotEntFix := 0
	nTotSaiDep := 0
	nTotSaiFix := 0
	nTotLinha  := 0
    nPosTot	   := 0

	If !Empty(aDados)
 
		For nI := 1 To Len(aDados)
			If MV_PAR07 == 1
				// Pesquisa por Grupo
				SX5->( MsSeek(xFilial("SX5")+"IO"+aDados[nI][05]) )	
				cDescri := X5Descri()    
		
				AAdd(aLbDados, Array( Len(aCpos) ) )
		
				For nX := 1 To Len(aCpos)
					Do Case 
						Case aCpos[nX][06] == "N"
							aLbDados[Len(aLbDados)][nX] := 0
						Case aCpos[nX][06] == "C"
							aLbDados[Len(aLbDados)][nX] := Space(aCpos[nX][04])
						Case aCpos[nX][06] == "D"
							aLbDados[Len(aLbDados)][nX] := CToD( Space(08) )
					End Case
				Next nI
		
				aLbDados[Len(aLbDados)][1] := aDados[nI][06]
				aLbDados[Len(aLbDados)][2] := Iif(!Empty(cDescri), cDescri, aLbDados[Len(aLbDados)][2])
				aLbDados[Len(aLbDados)][3] := aDados[nI][01]
				aLbDados[Len(aLbDados)][4] := aDados[nI][02]
				aLbDados[Len(aLbDados)][5] := aDados[nI][03]
				
				// Caso o tamanho da linha seja superior a 8 significa que eh um campo do usuario
				If Len(aDados[nI]) > 8
					nPos := aScan(aCpos,{|x| Trim(x[2]) == Trim(aDados[nI][09]) })
					If nPos <> 0
						aLbDados[Len(aLbDados)][nPos] := aDados[nI][07]
					Else
						aLbDados[Len(aLbDados)][nPos] := 0
					EndIf
				Else	
					aLbDados[Len(aLbDados)][6] := Iif(aDados[nI][08] == "+", aDados[nI][07], 0)
					aLbDados[Len(aLbDados)][7] := Iif(aDados[nI][08] == "-", aDados[nI][07], 0)
				EndIf
								
				If aDados[nI][08] == "+"
					nTotEnt += aDados[nI][07]
				Else
					nTotSai += aDados[nI][07]
				EndIf
			Else                     
				// Pesquisa por Produtor     
				cProd := Posicione("SB1",1,xFilial("SB1")+aDados[nI][04],"B1_DESC")                   
	
				SF4->( dbSetOrder(1) )
				SF4->( MsSeek(xFilial("SF4")+aDados[nI][05]) )
				If SF4->F4_FIXAR $ "1S"
					lFixar := .T.
				Else
					If SF4->F4_PODER3 $ "R|D"
						lDeposit := .T.
					EndIf
				EndIf
		        
				If !Empty(aLbDados)
					nLinha := aScan(aLbDados,{|x| Trim(x[1]) == Trim(aDados[nI][04]) })
				EndIf
				
				If nLinha == 0                                                    
					AAdd(aLbDados, Array( Len(aCpos) ) )
					
					For nX := 1 To Len(aCpos)
						Do Case 
							Case aCpos[nX][06] == "N"
								aLbDados[Len(aLbDados)][nX] := 0
							Case aCpos[nX][06] == "C"
								aLbDados[Len(aLbDados)][nX] := Space(aCpos[nX][04])
							Case aCpos[nX][06] == "D"
								aLbDados[Len(aLbDados)][nX] := CToD( Space(08) )
						End Case
					Next nX
		
					aLbDados[Len(aLbDados)][1] := aDados[nI][04]
					aLbDados[Len(aLbDados)][2] := RTrim(cProd)
		
					// Caso o tamanho da linha seja superior a 8 significa que eh um campo do usuario
					If Len(aDados[nI]) > 8
						nPos := aScan(aCpos,{|x| Trim(x[2]) == Trim(aDados[nI][09]) })
						If nPos <> 0
							aLbDados[Len(aLbDados)][nPos] := aDados[nI][07]
						Else
							aLbDados[Len(aLbDados)][nPos] := 0
						Endif
					Else 
						If !lFixar .And. lDeposit                          
							aLbDados[Len(aLbDados)][3] := 0
							aLbDados[Len(aLbDados)][4] := Iif(aDados[nI][8] == "+", aDados[nI][07], 0)
							aLbDados[Len(aLbDados)][5] := 0					
							aLbDados[Len(aLbDados)][6] := Iif(aDados[nI][8] == "-", aDados[nI][07], 0)
						ElseIf lFixar
							aLbDados[Len(aLbDados)][3] := Iif(aDados[nI][08] == "+", aDados[nI][07], 0)
							aLbDados[Len(aLbDados)][4] := 0
							aLbDados[Len(aLbDados)][5] := Iif(aDados[nI][08] == "-", aDados[nI][07], 0)
							aLbDados[Len(aLbDados)][6] := 0
						EndIf
					EndIf
					aLbDados[Len(aLbDados)][nPosGer] := aDados[nI][07]
	
				Else    
					// Caso o tamanho da linha seja superior a 8 significa que eh um campo do usuario
					If Len(aDados[nI]) > 8
						nPos := aScan(aCpos,{|x| Trim(x[2]) == Trim(aDados[nI][09]) })
						If nPos <> 0
							If aLbDados[nLinha][nPos] == Nil
								aLbDados[nLinha][nPos] := aDados[nI][07]
							Else
								aLbDados[nLinha][nPos] += aDados[nI][07]
							EndIf
						Else
							aLbDados[nLinha][nPos] := 0
						EndIf
					Else
						If !lFixar
							aLbDados[nLinha][04] += Iif(aDados[nI][08] == "+", aDados[nI][07], 0)
							aLbDados[nLinha][06] += Iif(aDados[nI][08] == "-", aDados[nI][07], 0)
						Else
							aLbDados[nLinha][03] += Iif(aDados[nI][08] == "+", aDados[nI][07], 0)
							aLbDados[nLinha][05] += Iif(aDados[nI][08] == "-", aDados[nI][07], 0)
						EndIf		
					EndIf
					aLbDados[nLinha][nPosGer] += Iif(aDados[nI][08] == "-", -1 * aDados[nI][07], aDados[nI][07])			
	
				EndIf
	
				If aDados[nI][08] == "+"
					If lFixar
						nTotEntFix += aDados[nI][07]
					Else
						nTotEntDep += aDados[nI][07]
					EndIf
				Else     
					If lFixar
						nTotSaiFix += aDados[nI][07]
					Else
						nTotSaiDep += aDados[nI][07]
					EndIf
				EndIf
	
			EndIf                   
			         
			// Reinicializa variaveis de controle
			lFixar   := .F.
			lDeposit := .F.

			IncProc(STR0043)

		Next nI   
	
		If MV_PAR07 == 2 .And. nFiltro == 1 .And. MV_PAR10 <> 3  // BOPS 87449
	        // localiza a coluna do Total Geral
			nPosTot := aScan(aCpos,{|x| Trim(x[1]) == Trim(STR0040) }) //"TOTAL GERAL"
			For nI := 1 TO Len(aLbDados)
				nTotLinha := Round(aLbDados[nI][nPosTot],2)
				If  (MV_PAR10 == 1 .And. nTotLinha <> 0 ) .Or. ; 
					(MV_PAR10 == 2 .And. nTotLinha = 0 ) 
					// deve desprezar o produto, pois nao atende ao param.10
					For nX := Len(aDados) To 1 Step -1
						If aDados[nX][04] == aLbDados[nI][01]
							aDel(aDados,nX)
							aSize(aDados, Len(aDados) - 1)
					 	EndIf
					Next nX
				EndIf						
			Next nI
		EndIf			
	EndIf	
Next nFiltro
		
If Empty(aLbDados)
	MsgInfo(OemToAnsi(STR0004)) //"Nenhum dado foi encontrado para exibição, com base nos parâmetros informados pelo usuário."
	Return Nil
EndIf        


If MV_PAR07 == 1
	nSaldo := nTotEnt - nTotSai
Else
	nSaldo := (nTotEntFix + nTotEntDep) - (nTotSaiFix + nTotSaiDep)
EndIf

DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0005)+cTitulo FROM _LIDLG, _CIDLG TO _LFDLG, _CFDLG of oMainWnd PIXEL //"Movimentação Grãos/Sementes - Por: "

oPanel_T := TPanel():New(0, 0, "", oDlg, NIL, .T., .F., NIL, NIL, 0, 050, .T., .F. )
oPanel_T:Align := CONTROL_ALIGN_TOP    

If MV_PAR07 == 1                     
	// Pesquisa por GRUPO             
	@ 05,010 SAY oLbl01 VAR STR0006 COLOR CLR_BLUE FONT oFont1 SIZE 100,10 Of oPanel_T PIXEL            //"Produtor: "
	
	If !Empty(MV_PAR02)
		@ 05,080 SAY oLbl02 VAR MV_PAR01+" - "+MV_PAR02+"   "+Posicione("SA2",1,xFilial("SA2")+MV_PAR01+MV_PAR02,"A2_NOME") COLOR CLR_BLACK FONT oFont1 SIZE 400,10 Of oPanel_T PIXEL
	Else
		@ 05,080 SAY oLbl02 VAR MV_PAR01+" - "+MV_PAR02+"   "+Posicione("SA2",1,xFilial("SA2")+MV_PAR01,"A2_NOME") COLOR CLR_BLACK FONT oFont1 SIZE 400,10 Of oPanel_T PIXEL
	EndIf
	
	@ 15,010 SAY oLbl03 VAR STR0007 COLOR CLR_BLUE FONT oFont1 SIZE 100,10 Of oPanel_T PIXEL //"Grupo: "
	@ 15,080 SAY oLbl04 VAR MV_PAR04+" - "+Posicione("SBM",1,xFilial("SBM")+MV_PAR04,"BM_DESC") COLOR CLR_BLACK FONT oFont1 SIZE 400,10 Of oPanel_T PIXEL
	@ 25,010 SAY oLbl05 VAR STR0008 COLOR CLR_BLUE FONT oFont1 SIZE 100,10 Of oPanel_T PIXEL //"Safra: "
	@ 25,080 SAY oLbl06 VAR MV_PAR03+" - "+Posicione("LBU",3,xFilial("LBU")+MV_PAR03,"LBU_DESCRI") COLOR CLR_BLACK FONT oFont1 SIZE 400,10 Of oPanel_T PIXEL
	@ 35,010 SAY oLbl07 VAR OemToAnsi(STR0009) COLOR CLR_BLUE FONT oFont1 SIZE 100,10 Of oPanel_T PIXEL //"Período: "
	@ 35,080 SAY oLbl08 VAR DToC(MV_PAR05)+" - "+DToC(MV_PAR06) COLOR CLR_BLACK FONT oFont1 SIZE 400,10 Of oPanel_T PIXEL
Else
	// Pesquisa por FORNEC.
	@ 05,010 SAY oLbl01 VAR STR0006 COLOR CLR_BLUE FONT oFont1 SIZE 100,10 Of oPanel_T PIXEL //"Produtor: "
	
	If !Empty(MV_PAR02)
		@ 05,080 SAY oLbl02 VAR MV_PAR01+" - "+MV_PAR02+"   "+Posicione("SA2",1,xFilial("SA2")+MV_PAR01+MV_PAR02,"A2_NOME") COLOR CLR_BLACK FONT oFont1 SIZE 400,10 Of oPanel_T PIXEL
	Else
		@ 05,080 SAY oLbl02 VAR MV_PAR01+" - "+MV_PAR02+"   "+Posicione("SA2",1,xFilial("SA2")+MV_PAR01,"A2_NOME") COLOR CLR_BLACK FONT oFont1 SIZE 400,10 Of oPanel_T PIXEL
	EndIf
	
	@ 15,010 SAY oLbl05 VAR STR0008 COLOR CLR_BLUE FONT oFont1 SIZE 100,10 Of oPanel_T PIXEL //"Safra: "
	@ 15,080 SAY oLbl06 VAR MV_PAR03+" - "+Posicione("LBU",3,xFilial("LBU")+MV_PAR03,"LBU_DESCRI") COLOR CLR_BLACK FONT oFont1 SIZE 400,10 Of oPanel_T PIXEL
	@ 25,010 SAY oLbl07 VAR OemToAnsi(STR0009) COLOR CLR_BLUE FONT oFont1 SIZE 100,10 Of oPanel_T PIXEL //"Período: "
	@ 25,080 SAY oLbl08 VAR DToC(MV_PAR05)+" - "+DToC(MV_PAR06) COLOR CLR_BLACK FONT oFont1 SIZE 400,10 Of oPanel_T PIXEL
EndIf

oPanel_M := TPanel():New(0, 0, "", oDlg, NIL, .T., .F., NIL, NIL, 0, 100, .T., .F. )
oPanel_M:Align := CONTROL_ALIGN_ALLCLIENT
	
oLbDados := TwBrowse():New(000,000,170,000,,aCabec,aTam,oPanel_M,,,,,,,,,,,,.F.,,.T.,,.F.,,,)
// Alinha o objeto no CENTRO do Dialog
oLbDados:Align := CONTROL_ALIGN_ALLCLIENT
// Determina o array a ser exibido no TwBrowse
oLbDados:SetArray( aLbDados )                                                
// Formata os dados para exibicao
oLbDados:bLine := {|| FormatLine(aLbDados, aCpos, oLbDados:nAt) } 

If MV_PAR07 == 2 
	oLbDados:bChange := {|| cProd := aLbDados[oLbDados:nAt][02], oLbl21:Refresh() } 
EndIf

// Atualiza os dados exibidos
oLbDados:Refresh()

oPanel_B := TPanel():New(0, 0, "", oDlg, NIL, .T., .F., NIL, NIL, 0, 100, .T., .F. )
oPanel_B:Align := CONTROL_ALIGN_BOTTOM

If MV_PAR07 == 1                                                   
	// Totais por Grupo
	@ 20,010 SAY oLbl09 VAR STR0010 COLOR CLR_BLUE FONT oFont1 SIZE 150,10 Of oPanel_B PIXEL //"Total de Entradas: "
	@ 20,090 SAY oLbl10 VAR nTotEnt Picture PesqPict("LBT", "LBT_QTDREA") COLOR CLR_BLACK FONT oFont1 SIZE 100,10 Of oPanel_B PIXEL
	
	@ 35,010 SAY oLbl11 VAR OemToAnsi(STR0011) COLOR CLR_BLUE FONT oFont1 SIZE 150,10 Of oPanel_B PIXEL //"Total de Saidas: "
	@ 35,090 SAY oLbl12 VAR nTotSai Picture PesqPict("LBT", "LBT_QTDSAI") COLOR CLR_BLACK FONT oFont1 SIZE 100,10 Of oPanel_B PIXEL

	@ 45,010 SAY oLbl15 VAR Replicate("_",450) COLOR CLR_BLACK FONT oFont1 SIZE 450,10 Of oPanel_B PIXEL
		
	@ 60,010 SAY oLbl13 VAR STR0012 COLOR CLR_BLUE FONT oFont1 SIZE 150,10 Of oPanel_B PIXEL //"Saldo do Fornecedor: "
	@ 60,090 SAY oLbl14 VAR nSaldo Picture PesqPict("LBT", "LBT_QTDREA") COLOR CLR_BLACK FONT oFont1 SIZE 100,10 Of oPanel_B PIXEL
Else                   
	// Descricao do Produto
  	cProd := aLbDados[oLbDados:nAt][02]
	@ 35,010 SAY oLbl20 VAR STR0013 COLOR CLR_BLUE FONT oFont1 SIZE 150,10 Of oPanel_T PIXEL //"Produto: " // 05
 	@ 35,090 SAY oLbl21 VAR cProd Picture PesqPict("SB1", "B1_DESC") COLOR CLR_RED FONT oFont1 SIZE 400,10 Of oPanel_T PIXEL

	// Totais por Produtor
	@ 20,010 SAY oLbl09 VAR STR0014 COLOR CLR_BLUE FONT oFont1 SIZE 150,10 Of oPanel_B PIXEL //"Entradas a Fixar: "
	@ 20,090 SAY oLbl10 VAR nTotEntFix Picture PesqPict("LBT", "LBT_QTDREA") COLOR CLR_BLACK FONT oFont1 SIZE 100,10 Of oPanel_B PIXEL
	
	@ 20,270 SAY oLbl11 VAR OemToAnsi(STR0015) COLOR CLR_BLUE FONT oFont1 SIZE 150,10 Of oPanel_B PIXEL //"Entradas Depósito: "
	@ 20,360 SAY oLbl12 VAR nTotEntDep Picture PesqPict("LBT", "LBT_QTDREA") COLOR CLR_BLACK FONT oFont1 SIZE 100,10 Of oPanel_B PIXEL
	
	@ 35,010 SAY oLbl13 VAR OemToAnsi(STR0016) COLOR CLR_BLUE FONT oFont1 SIZE 150,10 Of oPanel_B PIXEL //"Saidas a Fixar: "
	@ 35,090 SAY oLbl14 VAR nTotSaiFix Picture PesqPict("LBT", "LBT_QTDSAI") COLOR CLR_BLACK FONT oFont1 SIZE 100,10 Of oPanel_B PIXEL
	
	@ 35,270 SAY oLbl15 VAR OemToAnsi(STR0017) COLOR CLR_BLUE FONT oFont1 SIZE 150,10 Of oPanel_B PIXEL //"Saidas Deposito: "
	@ 35,360 SAY oLbl16 VAR nTotSaiDep Picture PesqPict("LBT", "LBT_QTDSAI") COLOR CLR_BLACK FONT oFont1 SIZE 100,10 Of oPanel_B PIXEL

	@ 45,010 SAY oLbl19 VAR Replicate("_",450) COLOR CLR_BLACK FONT oFont1 SIZE 450,10 Of oPanel_B PIXEL
		
	@ 60,270 SAY oLbl17 VAR STR0012 COLOR CLR_BLUE FONT oFont1 SIZE 150,10 Of oPanel_B PIXEL //"Saldo do Fornecedor: "
	@ 60,360 SAY oLbl18 VAR nSaldo Picture PesqPict("LBT", "LBT_QTDREA") COLOR CLR_BLACK FONT oFont1 SIZE 100,10 Of oPanel_B PIXEL
EndIf

If oMainWnd:nClientWidth == 800
	DEFINE SBUTTON oBtnImp FROM 75,300 TYPE 6 ACTION ImpSaldo(aCpos, aLbDados) OF oPanel_B ENABLE
	DEFINE SBUTTON oBtnEnd FROM 75,340 TYPE 2 ACTION oDlg:End() OF oPanel_B ENABLE
Else
	DEFINE SBUTTON oBtnImp FROM 75,430 TYPE 6 ACTION ImpSaldo(aCpos, aLbDados) OF oPanel_B ENABLE
	DEFINE SBUTTON oBtnEnd FROM 75,470 TYPE 2 ACTION oDlg:End() OF oPanel_B ENABLE
EndIf
                  
ACTIVATE MSDIALOG oDlg 

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³FormatLine³ Autor ³ Julio Cesar           ³ Data ³ 26/01/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Formata os dados para exibicao em tela                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³FormatLine(aLbDados, aCpos, nLinha)      				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³CACMIC01                                          		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FormatLine(aLbDados, aCpos, nLinha)

Local nI   := 0
Local aRet := {}                                                
Local cPict:= ""

For nI := 1 To Len(aCpos)
	cPict := RTrim(aCpos[nI][3])
	If aCpos[nI][06] <> "C"                      
		AAdd(aRet, TransForm(aLbDados[nLinha][nI], cPict ) )		
	Else 
		AAdd(aRet, aLbDados[nLinha][nI])
	EndIf		
Next nI     

Return(aRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NOVO4     º Autor ³ AP6 IDE            º Data ³  28/01/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Codigo gerado pelo AP6 IDE.                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function ImpSaldo(aCpos, aLbDados)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cDesc1  := OemToAnsi(STR0018) //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2  := OemToAnsi(STR0019) //"de acordo com os parametros informados pelo usuario."
Local cDesc3  := ""
Local cPict   := ""
Local titulo  := STR0020 //"Consulta de Saldo Produtor"
Local nLin    := 80
Local nI      := 0
Local nPosicao:= 0    
Local nPosImp := 0
Local aPosImp := Array( Len(aCpos) )
Local Cabec1  := ""
Local Cabec2  := ""
Local imprime := .T.
Local aOrd    := {}

Private lEnd        := .F.
Private lAbortPrint := .F.
Private limite      := 80
Private tamanho     := "P"
Private nomeprog    := "CACMIC01" // Coloque aqui o nome do programa para impressao no cabecalho
Private nTipo       := 15
Private aReturn     := { STR0021, 1, OemToAnsi(STR0022), 2, 2, 1, "", 1} //"Zebrado"###"Administracao"
Private nLastKey    := 0
Private CbTxt       := Space(10)
Private cbcont      := 00
Private CONTFL      := 01
Private m_pag       := 01
Private wnrel       := "CACMIC01" // Coloque aqui o nome do arquivo usado para impressao em disco
Private cString     := "LBT"

// Monta o cabecalho e determina a posicao de impressao de cada item do array a dados                   
If !Empty(MV_PAR02)
	Cabec1 := STR0006+MV_PAR01+"-"+MV_PAR02+STR0023+RTrim( Posicione("SA2",1,xFilial("SA2")+MV_PAR01+MV_PAR02,"A2_NOME") )+OemToAnsi(STR0024)+MV_PAR04+" - "+RTrim( Posicione("SBM",1,xFilial("SBM")+MV_PAR04,"BM_DESC") )+OemToAnsi(STR0025)+DToC(MV_PAR05)+STR0041+DToC(MV_PAR06) //"Produtor: "###" Nome: "###" Tipo de Grão: "###" Período: " //" a "
Else
	Cabec1 := STR0006+MV_PAR01+"-"+MV_PAR02+STR0023+RTrim( Posicione("SA2",1,xFilial("SA2")+MV_PAR01,"A2_NOME") )+OemToAnsi(STR0024)+MV_PAR04+" - "+RTrim( Posicione("SBM",1,xFilial("SBM")+MV_PAR04,"BM_DESC") )+OemToAnsi(STR0025)+DToC(MV_PAR05)+STR0041+DToC(MV_PAR06) //"Produtor: "###" Nome: "###" Tipo de Grão: "###" Período: " À //" a "
EndIf

For nI := 1 To Len(aCpos)
	If nI > 1     
		aPosImp[nI] := nPosImp + nEspaco
		nPosImp := aPosImp[nI]
	Else 
		aPosImp[nI] := nPosImp
	EndIf

	If aCpos[nI][6] == "N"
		nPos    := At("9", aCpos[nI][3])
		nEspaco := Max( Len(aCpos[nI][1]), Len( RTrim( SubStr(aCpos[nI][3],nPos) ) ) ) + 3
	Else
		nEspaco := Max( Len(aCpos[nI][1]), aCpos[nI][4] ) + 3
	EndIf
	          
	Cabec2 += aCpos[nI][1]+Space( nEspaco -  Len(aCpos[nI][1]) )
Next 

Do Case 
	Case nPosImp <= 60
		tamanho := "P"		
	Case nPosImp <= 112    
		tamanho := "M"
	OtherWise
		tamanho := "G"				
End Case
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
wnrel := SetPrint(cString,NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.F.,Tamanho,,.F.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
   Return
Endif

nTipo := If(aReturn[4]==1,15,18)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RptStatus( {|| RunReport(Cabec1,Cabec2,Titulo,nLin,aLbDados,aCpos,aPosImp) },Titulo)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  28/01/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin,aLbDados,aCpos,aPosImp)

Local nI := 0
Local nX := 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua( Len(aLbDados) )
For nI := 1 To Len(aLbDados)
   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³ Verifica o cancelamento pelo usuario...                             ³
   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	If lAbortPrint
      	@nLin,00 PSAY STR0026 //"*** CANCELADO PELO OPERADOR ***"
      	Exit
   	Endif

   	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³ Impressao do cabecalho do relatorio. . .                            ³
   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
    	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      	nLin := 09
   	Endif
             
	For nX := 1 To Len(aPosImp)      
		If aCpos[nX][06] <> "C"                                           
			@ nLin, aPosImp[nX] PSAY TRANSFORM(aLbDados[nI][nX], aCpos[nX][03])
		Else
			@ nLin, aPosImp[nX] PSAY aLbDados[nI][nX]
		EndIf
    Next nX
   	nLin := nLin + 1 // Avanca a linha de impressao
Next nI

If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
   	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
   	nLin := 09
Endif

If MV_PAR07 == 1

	@ nLin,000 PSAY Replicate("-", Iif(Tamanho=="P",80,Iif(Tamanho=="M",132,220)) )
	nLin++
	nLin++
	
	@ nLin,00 PSAY STR0027+Transform(nTotEnt, PesqPict("LBT", "LBT_QTDREA")) //"Total de Entradas..: "
	nLin++	
	
	@ nLin,00 PSAY OemToAnsi(STR0028)+Transform(nTotSai, PesqPict("LBT", "LBT_QTDSAI")) //"Total de Saidas....: "
	nLin++
	nLin++
	
	@ nLin,00 PSAY STR0012+Transform(nSaldo, PesqPict("LBT", "LBT_QTDREA")) //"Saldo do Fornecedor: "
Else      
	
//   	@ nLin,000 PSAY STR0013+cProd //"Produto: "
//  	nLin++
//  	nLin++
	@ nLin,000 PSAY Replicate("-", Iif(Tamanho=="P",80,Iif(Tamanho=="M",132,220)) )
	nLin++
	nLin++

	// Totais por Produtor
	@ nLin,000 PSAY STR0029+Transform(nTotEntFix, PesqPict("LBT", "LBT_QTDREA")) //"Entradas a Fixar...: "
	@ nLin,040 PSAY OemToAnsi(STR0030)+Transform(nTotEntDep, PesqPict("LBT", "LBT_QTDREA")) //"Entradas Depósito..: "
    nLin++
		
	@ nLin,000 PSAY OemToAnsi(STR0031)+Transform(nTotSaiFix, PesqPict("LBT", "LBT_QTDSAI")) //"Saidas a Fixar.....: "
	@ nLin,040 PSAY OemToAnsi(STR0032)+Transform(nTotSaiDep, PesqPict("LBT", "LBT_QTDSAI")) //"Saidas Deposito....: "
    nLin++  
	nLin++	
		
	@ nLin,000 PSAY STR0012+Transform(nSaldo, PesqPict("LBT", "LBT_QTDREA")) //"Saldo do Fornecedor: "
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³AjustaSX1  ³Autor  ³Ricardo Berti         ³ Data ³04/10/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Cria o grupo de perguntas utilizado pela rotina CACMIC01 e  ³±±
±±³          ³ajusta os parametros no SX1 (HELP).                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CACMIC01                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX1(cPerg)

Local aArea     := { Alias(), IndexOrd() } 
Local aHelpP01	:= {}
Local aHelpE01	:= {}
Local aHelpS01	:= {}
Local aHelpP02	:= {}
Local aHelpE02	:= {}
Local aHelpS02	:= {}
Local aHelpP03	:= {}
Local aHelpE03	:= {}
Local aHelpS03	:= {}
Local aHelpP04	:= {}
Local aHelpE04	:= {}
Local aHelpS04	:= {}
Local aHelpP05	:= {}
Local aHelpE05	:= {}
Local aHelpS05	:= {}
Local aHelpP06	:= {}
Local aHelpE06	:= {}
Local aHelpS06	:= {}
Local aHelpP07	:= {}
Local aHelpE07	:= {}
Local aHelpS07	:= {}
Local aHelpP08	:= {}
Local aHelpE08	:= {}
Local aHelpS08	:= {}
Local aHelpP09	:= {}
Local aHelpE09	:= {}
Local aHelpS09	:= {}
Local aHelpP10	:= {}
Local aHelpE10	:= {}
Local aHelpS10	:= {}
Local nTamSX1   := Len(SX1->X1_GRUPO)

// Inverte 2 perguntas, para sugerir o Tipo de Grao conf. a Safra
dbSelectArea("SX1")
dbSetOrder(1)

If dbSeek(PADR(cPerg,nTamSX1)+"03") .And. Trim(SX1->X1_PERGUNT) == "Tipo de Grao ?"
	RecLock("SX1",.F.)
    dbDelete()
    MsUnlock()
EndIf
If dbSeek(PADR(cPerg,nTamSX1)+"04") .And. Trim(SX1->X1_PERGUNT) == "Safra ?"
	RecLock("SX1",.F.)
    dbDelete()
    MsUnlock()
EndIf

dbSelectArea( aArea[1] )
dbSetOrder( aArea[2] )

Aadd( aHelpP01, "Informe o Fornecedor a ser considerado  " )
Aadd( aHelpP01, "na selecao dos dados.                   " )
Aadd( aHelpP01, "                                        " )

Aadd( aHelpE01, "Enter supplier to be considered in the  " )
Aadd( aHelpE01, "selection of data.                      " )
Aadd( aHelpE01, "                                        " )

Aadd( aHelpS01, "Informe el proveedor que se considerará " )
Aadd( aHelpS01, "en la selección de datos.               " )
Aadd( aHelpS01, "                                        " )

Aadd( aHelpP02, "Informe a Loja a ser considerada na     " )
Aadd( aHelpP02, "selecao dos dados.                      " )
Aadd( aHelpP02, "                                        " )

Aadd( aHelpE02, "Enter unit to be considered in the      " )
Aadd( aHelpE02, "selection of data.                      " )
Aadd( aHelpE02, "                                        " )

Aadd( aHelpS02, "Informe la tienda que se considerará en " )
Aadd( aHelpS02, "la selección de datos.                  " )
Aadd( aHelpS02, "                                        " )

Aadd( aHelpP03, "Informe a Safra para a filtragem dos    " )
Aadd( aHelpP03, "dados. Se nao informada, considera todas" )
Aadd( aHelpP03, "as Safras do periodo selecionado.       " )

Aadd( aHelpE03, "Enter harvest to filter data.    If not " )
Aadd( aHelpE03, " entered, it considers all the harvests " )
Aadd( aHelpE03, "of the entered period.                  " )

Aadd( aHelpS03, "Informe la Zafra para filtrar los datos." )
Aadd( aHelpS03, "Si no se informa, considera todas las   " )
Aadd( aHelpS03, "Zafras del período informado.           " )


Aadd( aHelpP04, "Informe o Tipo de Grao para a filtragem " )
Aadd( aHelpP04, "dos dados. Se nao informado, considera  " )
Aadd( aHelpP04, "todos os produtos (Graos e Sementes).   " )
Aadd( aHelpP04, "Deve ser o mesmo da Safra, se informada." )
Aadd( aHelpP04, "                                        " )

Aadd( aHelpE04, "Enter grain type to filter data. If not " )
Aadd( aHelpE04, "entered, it considers all the products  " )
Aadd( aHelpE04, "(grains and seeds). The grain type must " )
Aadd( aHelpE04, "be the same as for the harvest, if      " )
Aadd( aHelpE04, "informed.                    			 " )

Aadd( aHelpS04, "Informe el Tipo de Grano para filtrado  " )
Aadd( aHelpS04, "de datos. Si no se informa, se considera" )
Aadd( aHelpS04, "rán todos los productos    ( Granos  y  " )
Aadd( aHelpS04, "Semillas).Debe ser el mismo de la Zafra," )
Aadd( aHelpS04, " si se hubiera informado.               " )
                                        
Aadd( aHelpP05, "Informe a data inicial a ser considerada" )
Aadd( aHelpP05, " para a filtragem dos Romaneios (LBT) e " )
Aadd( aHelpP05, "Notas Fiscais(SD1).                     " )

Aadd( aHelpE05, "Enter initial date to be considered to  " )
Aadd( aHelpE05, "filter packing lists (LBT) and invoices " )
Aadd( aHelpE05, "(SD1).                                  " )

Aadd( aHelpS05, "Informe la fecha inicial que se         " )
Aadd( aHelpS05, "considerará al filtrar las listas de    " )
Aadd( aHelpS05, "embarque(LBT) y facturas(SD1).          " )

Aadd( aHelpP06, "Informe a data final a ser considerada  " )
Aadd( aHelpP06, "para a filtragem dos Romaneios e Notas  " )
Aadd( aHelpP06, "Fiscais.                                " )

Aadd( aHelpE06, "Enter final date to be considered to    " )
Aadd( aHelpE06, "filter packing lists and invoices.      " )
Aadd( aHelpE06, "                                        " )

Aadd( aHelpS06, "Informe la fecha final que se           " )
Aadd( aHelpS06, "considerará al filtrar las listas de    " )
Aadd( aHelpS06, "embarque y facturas.                    " )

Aadd( aHelpP07, "A forma da pesquisa define o layout:    " )
Aadd( aHelpP07, "-Por GRUPO: exibe dados totalizados     " )
Aadd( aHelpP07, "     pelos Tipos de Entradas/Saidas.    " )
Aadd( aHelpP07, "-Por FORNECEDOR: exibe dados por produto" )

Aadd( aHelpE07, "The search mode defines the layout:     " )
Aadd( aHelpE07, "1. By GROUP: displays data by product;  " )
Aadd( aHelpE07, "2. By SUPPLIER: displays data totalled  " )
Aadd( aHelpE07, "             by type of inflow/outflow. " )

Aadd( aHelpS07, "La forma de búsqueda define el layout:  " )
Aadd( aHelpS07, "1. Por GRUPO: muestra datos por producto" )
Aadd( aHelpS07, "2. Por PROVEEDOR:   muestra datos totali" )
Aadd( aHelpS07, "   zados por tipo de entrada/salida.    " )

Aadd( aHelpP08, "Informe se os Romaneios devem possuir ou" )
Aadd( aHelpP08, " nao NF Entrada/Saida ou ambos os casos." )
Aadd( aHelpP08, "                                        " )

Aadd( aHelpE08, "Enter whether the packing lists must    " )
Aadd( aHelpE08, "have an inflow/outflow invoice of both  " )
Aadd( aHelpE08, "the cases.                              " )

Aadd( aHelpS08, "Informe si las listas de embarque deben " )
Aadd( aHelpS08, "tener la factura de entrada/salida o    " )
Aadd( aHelpS08, "ambos los casos.                        " )

Aadd( aHelpP09, "Informe  quais  movimentos  devem  ser  " )
Aadd( aHelpP09, "considerados.                           " )
Aadd( aHelpP09, "                                        " )

Aadd( aHelpE09, "Enter which movements must be considered" )
Aadd( aHelpE09, ".                                       " )
Aadd( aHelpE09, "                                        " )

Aadd( aHelpS09, "Informe qué movimientos deben considerar" )
Aadd( aHelpS09, "se.                                     " )
Aadd( aHelpS09, "                                        " )

Aadd( aHelpP10, "( Somente para Pesquisa por Fornecedor ) " )
Aadd( aHelpP10, "Informe se produtos sem saldo devem ou   " )
Aadd( aHelpP10, "não ser considerados.                    " )

Aadd( aHelpE10, "(Only searches by supplier)             " )
Aadd( aHelpE10, "Enter if products with no balance should" )
Aadd( aHelpE10, " or not be considered.                  " )

Aadd( aHelpS10, "(Solamente para búsqueda por proveedor) " )
Aadd( aHelpS10, "Informe si productos sin saldo deben o  " )
Aadd( aHelpS10, "no considerarse.                        " )

PutSx1(	cPerg,"01","Fornecedor ?","¿Proveedor ?","Supplier ?","mv_ch1",;  // ¨
		"C",TamSx3("A2_COD")[1],0,0,"G","","FOR","","","mv_par01","","",""," ","","","","","","","","","",;
		"","","",{},{},{})

PutSx1(	cPerg,"02","Loja ?","¿Tienda ?","Unit ?","mv_ch2",;
		"C",TamSx3("A2_LOJA")[1],0,0,"G","","","","","mv_par02","","",""," ","","","","","","","","","",;
		"","","",{},{},{})

PutSx1(	cPerg,"03","Safra ?","¿Zafra ?","Harvest ?","mv_ch3",;
		"C",TamSx3("LBU_CODIGO")[1],0,0,"G","CacMicGrao()","LBU","","","mv_par03","","",""," ","","","","","","","","","",;
		"","","",{},{},{})

PutSx1(	cPerg,"04","Tipo de Grao ?","¿Tipo de Grano ?","Grain type ?","mv_ch4",;
		"C",TamSx3("B1_GRUPO")[1],0,0,"G","","SBM","","","mv_par04","","",""," ","","","","","","","","","",;
		"","","",{},{},{})
		
PutSx1(	cPerg,"05","Data Inicial ?","¿Fecha Inicial ?","Initial date ?","mv_ch5",;
		"D",8,0,0,"G","","","","","mv_par05","","",""," ","","","","","","","","","",;
		"","","",{},{},{})

PutSx1(	cPerg,"06","Data Final ?","¿Fecha Final ?","Final date ?","mv_ch6",;
		"D",8,0,0,"G","NaoVazio()","","","","mv_par06","","",""," ","","","","","","","","","",;
		"","","",{},{},{})

PutSx1(	cPerg,"07","Pesquisa Por ?","¿Búsqueda por?","Search by ?","mv_ch7",;
		"N",1,0,1,"C","NaoVazio()","","","","mv_par07","Grupo","Grupo","Group","","Fornecedor","Proveedor","Supplier","","","","","","",;
		"","","",{},{},{})

PutSx1(	cPerg,"08","Romaneios com:","Listas de embarque:","Packing lists with:","mv_ch8",;
		"N",1,0,1,"C","NaoVazio()","","","","mv_par08","Possui NF Ent/Sai","Tiene factura entrada/salida","Has inflow/outflow invoice","","Sem NF Ent/Sai","Sin factura entrada/salida","No inflow/outflow invoice","Ambos","Ambos","Both","","","",;
		"","","",{},{},{})
//
PutSx1(	cPerg,"09","Movimentos de:","¿Movimientos de?","Type of movement:","mv_ch9",;
		"N",1,0,3,"C","NaoVazio()","","","","mv_par09","Entrada","Entrada","Inflow Movement","","Saida","Salida","Outflow Movement","Ambos","Ambos","Both","","","",;
		"","","",{},{},{})

PutSx1(	cPerg,"10","Somente Produtos c/saldo zero?","¿Productos c/saldo en cero?","Products with zeroed balance?","mv_chA",;
		"N",1,0,3,"C","NaoVazio()","","","","mv_par10","Sim","Sí","Yes","","Nao","No","No","Ambos","Ambos","Both","","","",;
		"","","",{},{},{})

PutSX1Help("P."+cPerg+"01.",aHelpP01,aHelpE01,aHelpS01)
PutSX1Help("P."+cPerg+"02.",aHelpP02,aHelpE02,aHelpS02)
PutSX1Help("P."+cPerg+"03.",aHelpP03,aHelpE03,aHelpS03)
PutSX1Help("P."+cPerg+"04.",aHelpP04,aHelpE04,aHelpS04)
PutSX1Help("P."+cPerg+"05.",aHelpP05,aHelpE05,aHelpS05)
PutSX1Help("P."+cPerg+"06.",aHelpP06,aHelpE06,aHelpS06)
PutSX1Help("P."+cPerg+"07.",aHelpP07,aHelpE07,aHelpS07)
PutSX1Help("P."+cPerg+"08.",aHelpP08,aHelpE08,aHelpS08)
PutSX1Help("P."+cPerg+"09.",aHelpP09,aHelpE09,aHelpS09)
PutSX1Help("P."+cPerg+"10.",aHelpP10,aHelpE10,aHelpS10)

Return



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³CacMicGrao³ Autor ³ Ricardo Berti         ³ Data ³ 04/10/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Sugere o Tipo Grao conf. a Safra selecionada                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³CacMicGrao()		                     				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³CACMIC01                                          		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CacMicGrao()

Local aArea := GetArea()
Local lRet:= .T.
If !Empty(MV_PAR03) 
    
	LBU->(dbSetOrder(3))
    
	lRet := LBU->(dbSeek(xFilial("LBU")+MV_PAR03))
	If lRet
		MV_PAR04 := LBU->LBU_TIPOGR
		MV_PAR05 := LBU->LBU_INICIO
		MV_PAR06 := LBU->LBU_FIM
	EndIf  
EndIf
RestArea(aArea)
Return(lRet)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³CacVldSaf ³ Autor ³ Ricardo Berti         ³ Data ³ 04/10/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Valida o Tipo Grao da Safra com Tipo de Grao informado      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³CacVldSaf()		                     				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³CACMIC01                                          		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CacVldSaf()

Local aArea := GetArea()
Local lRet:= .T.
If !Empty(MV_PAR03)  // Cod.Safra 
	LBU->(dbSetOrder(3))
	lRet := LBU->(dbSeek(xFilial("LBU")+MV_PAR03)) .And. !Empty(LBU->LBU_TIPOGR)
	If lRet
		If Empty(MV_PAR04)
			MV_PAR04 := LBU->LBU_TIPOGR
		Else
			lRet := (LBU->LBU_TIPOGR == MV_PAR04)
		EndIf   
	EndIf  
EndIf
If !lRet
  	Aviso(OemToAnsi(STR0033),OemToAnsi(STR0034),{STR0035}) // Atencao. O Tipo de Grao deve pertencer a safra selecionada. OK //"Atencao - "###"Atencao. O Tipo de Grao deve pertencer a Safra selecionada."###"Ok"
	lRet:=.F. 	
EndIf
RestArea(aArea)
Return(lRet)
