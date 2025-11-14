#INCLUDE "CACMIR04.ch"
#Include "Protheus.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o	 ³CACMIR04  ³ Autor ³ Julio Cesar           ³ Data ³ 08/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Imprime Entradas, saidas e o saldo de um determinado        ³±±
±±³          ³de um ou mais produtores.                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe	 ³CACMIR04()                             				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³Template de Cooperativa de Graos							  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ ATUALIZACOES SOFRIDAS DESDE A CONSTRUCAO INICIAL                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ PROGRAMADOR  ³ DATA   ³ BOPS ³  MOTIVO DA ALTERACAO                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Berti ³06/10/05³088679³1)Considera NFs Entradas sem romaneios  ³±±
±±³Ricardo Berti ³07/10/05³MELHOR³2)Inseridos Helps + Strings + Traducoes ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Template Function CACMIR04()

Local cDesc1  := OemToAnsi(STR0001) //"Este programa tem como objetivo imprimir relatorio "
Local cDesc2  := OemToAnsi(STR0002) //"de acordo com os parametros informados pelo usuario."
Local cDesc3  := OemToAnsi(STR0003) //"Movimentação de Fornecedor - Simplificado"
Local cPict   := ""
Local titulo  := OemToAnsi(STR0003) //"Movimentação de Fornecedor - Simplificado"
Local nLin    := 80
Local Cabec1  := ""
Local Cabec2  := ""
Local imprime := .T.
Local aOrd    := {}
Local cPerg   := "CACR04"
Local aDados  := {}
Local cStrAux := ""

Private lEnd         := .F.
Private lAbortPrint  := .F.
Private limite       := 220
Private tamanho      := "G"
Private nomeprog     := "CACMIR04" 
Private nTipo        := 15
Private aReturn      := { OemToAnsi(STR0004), 1, OemToAnsi(STR0005), 1, 2, 1, "", 1} //"Zebrado"###"Administracao"
Private nLastKey     := 0
Private CbTxt        := Space(10)
Private cbcont       := 00
Private CONTFL       := 01
Private m_pag        := 01
Private wnrel        := "CACMIR04" 
Private cString      := "LBT"

ChkTemplate("COL")

AjustaSX1(cPerg)
If !Pergunte(cPerg,.T.)
	Return Nil
EndIf

///////////////// Parametros ////////////////////////
// MV_PAR01 => Do Fornecedor                       //
// MV_PAR02 => Da Loja                             //
// MV_PAR03 => Ate Fornecedor                      //
// MV_PAR04 => Ate Loja                            //
// MV_PAR05 => Tipo de Grao (Grupo de produtos)    //
// MV_PAR06 => Safra                               //
// MV_PAR07 => Data Inicial                        //
// MV_PAR08 => Data Final                          //
// MV_PAR09 => Romaneios com:                      //
// MV_PAR10 => Saldo Zerado ?                      //
/////////////////////////////////////////////////////

If Empty(MV_PAR01)
	SA2->( dbSetOrder(1) )
	SA2->( dbGoTop() )
	MV_PAR01 := SA2->A2_COD
EndIf

// Executa pesquisa dos romaneios
MsgRun(OemToAnsi(STR0006),OemToAnsi(STR0007),{|| PesqRom(@aDados, @cStrAux) }) //"Pesquisando Romaneios..."###"Aguarde..."

// Executa pesquisa das NFs de Complemento e Outras (BOPS 88679) independente de romaneio
//If !Empty(cStrAux)
If MV_PAR09 <> 2  // Se = 2  SEM NFs Entrada e Saida
	MsgRun(OemToAnsi(STR0008),OemToAnsi(STR0007),{|| PesqNFComp(@aDados, cStrAux) }) //"Pesquisando NFs de Entrada e Complemento..."###"Aguarde..."
EndIf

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
RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin,aDados) },Titulo)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  04/03/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function RunReport(Cabec1,Cabec2,Titulo,nLin,aDados)

Local nOrdem
Local aDadosImp := {}
Local aTotais   := {}
Local nI        := 0
Local nX        := 0
Local lFixar    := .F.
Local lDeposito := .F.
Local lVista    := .F.
Local lCompl    := .F.
Local aCpos     := {}
Local nPosFor   := 0
Local nPosSaldo := 0
Local lCacr0401  := ExistBlock("CACR0401")
Local aRet      := {}
Local aCposAux  := {}
Local nSpace1   := 0
Local nSpace2   := 0
Local nSpace    := 0

// Cabecalho PADRAO
//
//          10        20        30        40        50        60        70        80        90        100       110       120       130       140       150       160       170       180       190       200       210       220
//01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//| Codigo | Nome                                     | Compra a    | Entradas a  | Entradas    | Devolucao   | Complemento | Devolucao   | Saldo           |
//|        |                                          | Vista       | Fixar       | Deposito    | Deposito    | Fixar       | Fixar       | Atual           |
//| XXXXXX | XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX | 999,999,999 | 999,999,999 | 999,999,999 | 999,999,999 | 999,999,999 | 999,999,999 | 999,999,999,999 | 
//|       TOTAIS------------------------------------>|

AAdd(aCpos,{"COD"   ,STR0009 ,""        ,TamSx3("A2_COD")[1] 	,"@!"            ,"C",0}) 					// 01 //"Codigo"
AAdd(aCpos,{"NOME"  ,STR0010 ,""        ,TamSx3("A2_NOME")[1]	,"@!"            ,"C",0})                  // 02 //"Nome"
AAdd(aCpos,{"CVISTA",STR0011 ,STR0012   ,11					,"@E 999,999,999"    ,"N",0})	// 03	 //"Compra a"###"Vista"
AAdd(aCpos,{"EFIX"  ,STR0013 ,STR0014   ,11					,"@E 999,999,999"    ,"N",0})	// 04	                                   //"Entradas a"###"Fixar"
AAdd(aCpos,{"EDEP"  ,STR0015 ,STR0016	 ,11					,"@E 999,999,999","N",0})	// 05                                   //"Entradas"###"Deposito"
AAdd(aCpos,{"DDEP"  ,STR0017 ,STR0016	 ,11					,"@E 999,999,999","N",0})	// 06                                   //"Devolucao"###"Deposito"
AAdd(aCpos,{"CPLFIX",STR0018 ,STR0014   ,11					,"@E 999,999,999"    ,"N",0})	// 07                                   //"Complemento"###"Fixar"
AAdd(aCpos,{"DFIX"  ,STR0017 ,STR0014   ,11					,"@E 999,999,999"    ,"N",0})	// 08                                   //"Devolucao"###"Fixar"
AAdd(aCpos,{"SALDO" ,STR0019 ,STR0020   ,14					,"@E 999,999,999,999","N",0})	// 09                                   //"Saldo"###"Atual"

// Caso exista o PE CACMR01 eh realizado o tratamento para inserir os campos customizados no relatorio
If lCacr0401
	aRet := ExecBlock("CACR0401",.F.,.F.)
	
	aCposAux := aClone(aCpos[9])       
	
	// Exclui o campo de total do cabecalho
	aDel(aCpos, 9)
	aSize(aCpos, Len(aCpos) - 1)
	
	For nI := 1 To Len(aRet[1])
		AAdd(aCpos, aClone(aRet[1][nI]) )
	Next nI      
	                                          
	// Adiciona o campo de total ao cabecalho
	AAdd(aCpos, aClone(aCposAux))            
	       
	// Adiciona array de Dados	
	For nI := 1 To Len(aRet[2])        
		AAdd(aDados, aClone(aRet[2][nI]) )
	Next nI
EndIf

// Monta o cabecalho e determina a posicao de impressao
For nI := 1 To Len(aCpos)            
	nSpace1 := Max(aCpos[nI][04], Len(aCpos[nI][02]) )	 
	nSpace2 := Max(aCpos[nI][04], Len(aCpos[nI][03]) )
	nSpace  := Max(nSpace1, nSpace2)
	
	Cabec1 += "| "+aCpos[nI][02] + Space(nSpace - Len(aCpos[nI][02])) + " "
	Cabec2 += "| "+aCpos[nI][03] + Space(nSpace - Len(aCpos[nI][03])) + " "	                     
	
	If nI == 1
		aCpos[nI][07] := 02
	EndIf

	If nI < Len(aCpos)	
		aCpos[nI + 1][07] := (aCpos[nI][07] + nSpace + 3)
	EndIf
Next nI
Cabec1 += "|"
Cabec2 += "|"

nPosSaldo := aScan(aCpos,{|x| Trim(x[1]) == "SALDO" })

aTotais   := Array( Len(aCpos) )
For nX := 1 To Len(aCpos)
	Do Case
		Case aCpos[nX][6] == "C"
			aTotais[nX] := ""
		Case aCpos[nX][6] == "N"	   
			aTotais[nX] := 0 
		Case aCpos[nX][6] == "D"	   
			aTotais[nX] := CToD(Space(8))
		Case aCpos[nX][6] == "L"	   
			aTotais[nX] := .F.
	EndCase
Next nX

// Ordena o array de dados pelo fornecedor
aDados := aSort(aDados,,,{|x,y| x[1] < y[1]})

SF4->( dbSetOrder(1) )
For nI := 1 To Len(aDados)
	If Len(aDados[nI]) == 6
		SF4->( MsSeek(xFilial("SF4")+aDados[nI][3]) )
		If AllTrim(SF4->F4_CODIGO) == GETMV("MV_COMTES")
			lCompl := .T.
		Else
			If SF4->F4_FIXAR $ "1|S"
				lFixar := .T.
			Else
				If SF4->F4_PODER3 $ "R|D"
					lDeposito := .T.
				Else 
					lVista := .T.
				EndIf			 
			EndIf
		EndIf
	EndIf

	If !Empty(aDadosImp)
		nPosFor := aScan(aDadosImp,{|x| Trim(x[1]) == Trim(aDados[nI][1])} )
	EndIf
		
	If Empty(aDadosImp) .Or. nPosFor == 0 
		AAdd(aDadosImp, {})
		aDadosImp[Len(aDadosImp)] := Array( Len(aCpos) )
		
		For nX := 1 To Len(aCpos)
			Do Case
				Case aCpos[nX][6] == "C"
					aDadosImp[Len(aDadosImp)][nX] := ""
				Case aCpos[nX][6] == "N"	   
					aDadosImp[Len(aDadosImp)][nX] := 0 
				Case aCpos[nX][6] == "D"	   
					aDadosImp[Len(aDadosImp)][nX] := CToD(Space(8))
				Case aCpos[nX][6] == "L"	   
					aDadosImp[Len(aDadosImp)][nX] := .F.
			EndCase
		Next nX
	EndIf

	If nPosFor == 0
		nPosFor := Len(aDadosImp)
	EndIF
	
 	aDadosImp[nPosFor][01] := aDados[nI][01]
	aDadosImp[nPosFor][02] := SubStr(Posicione("SA2",1,xFilial("SA2")+aDados[nI][01]+aDados[nI][02],"A2_NOME"), 1, TamSx3("A2_NOME")[1])
    
	// Tratamento para campos padroes do relatorio
	If Len(aDados[nI]) == 6
		Do Case
			Case lVista
				aDadosImp[nPosFor][03] += aDados[nI][05]
				aTotais[03] += aDados[nI][05]
				
			Case lFixar .And. aDados[nI][06] == "+"
				aDadosImp[nPosFor][04] += aDados[nI][05]
				aTotais[04] += aDados[nI][05]
	
			Case lDeposito .And. aDados[nI][06] == "+"
				aDadosImp[nPosFor][05] += aDados[nI][05]			
				aTotais[05] += aDados[nI][05]			
				
			Case lDeposito .And. aDados[nI][06] == "-"
				aDadosImp[nPosFor][06] += aDados[nI][05]			
				aTotais[06] += aDados[nI][05]			
	
			Case lCompl
				aDadosImp[nPosFor][07] += aDados[nI][05]							
				aTotais[07] += aDados[nI][05]						
	
			Case lFixar .And. aDados[nI][06] == "-"
				aDadosImp[nPosFor][08] += aDados[nI][05]
				aTotais[08] += aDados[nI][05]			
		EndCase		
    Else 
		// Pesquisa a posicao do campo no array de impressao
		nPosAux := aScan(aCpos,{|x| Trim(x[1]) == Trim(aDados[nI][07]) })
		
		aDadosImp[nPosFor][nPosAux] += aDados[nI][05] 
		aTotais[nPosAux] += aDados[nI][05]			
    EndIf                                                   
    
	// Acumula Saldo do Fornecedor		
	aDadosImp[nPosFor][nPosSaldo] += Iif(aDados[nI][06] == "-", -1 * aDados[nI][05], aDados[nI][05])
	aTotais[nPosSaldo] += Iif(aDados[nI][06] == "-", -1 * aDados[nI][05], aDados[nI][05])	
	
	// Reinicializa variaveis de controle
	lFixar    := .F.
	lDeposito := .F.
	lVista    := .F.
	lCompl    := .F.
Next nI
     
// Caso nao exista dados para impressao, aborta a rotina
If Empty(aDadosImp)
	MsgInfo(OemToAnsi(STR0021)) //"Não existem dados para impressão."
	Return Nil
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SetRegua( Len(aDadosImp) )
For nI := 1 To Len(aDadosImp)
	// Nao Imprime Saldo Zerado
	If MV_PAR10 == 2 .And. aDadosImp[nI][nPosSaldo] == 0
		Loop
	EndIf

	If lAbortPrint
    	@nLin,00 PSAY OemToAnsi(STR0022) //"*** CANCELADO PELO OPERADOR ***"
      	Exit
   	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   	//³ Impressao do cabecalho do relatorio. . .                            ³
   	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
   	If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
    	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
      	nLin := 9
   	Endif

	@ nLin, 00 PSAY "| "                   
	For nX := 1 To Len(aCpos)
		If nX > 1
			@ nLin, (aCpos[nX][07] - 3) PSAY "|"			
		EndIf

		@ nLin, aCpos[nX][07] PSAY aDadosImp[nI][nX] Picture aCpos[nX][05]
	Next nX               
	@ nLin, (Len(Cabec1) - 2) PSAY "|"

   	nLin := nLin + 1 // Avanca a linha de impressao
   	ProcRegua()
Next nI  

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Impressao do cabecalho do relatorio. . .                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nLin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
  	Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
   	nLin := 9
Endif
                
@ nLin, 00 PSAY "| "                   
@ nLin, 01 PSAY Replicate("-", Len(Cabec1) - 3) 
@ nLin, (Len(Cabec1) - 2) PSAY "|"

nLin := nLin + 1

@ nLin, 00 PSAY "|"+STR0023+"------------------------------------>" //"       TOTAIS"
For nX := 1 To Len(aCpos)
	If nX > 2
		@ nLin, (aCpos[nX][07] - 3) PSAY "|"			
		@ nLin, aCpos[nX][07] PSAY aTotais[nX] Picture aCpos[nX][05]
	EndIf
Next nX               
@ nLin, (Len(Cabec1) - 2) PSAY "|"

nLin := nLin + 1

@ nLin, 00 PSAY "| "                   
@ nLin, 01 PSAY Replicate("-", Len(Cabec1) - 3) 
@ nLin, (Len(Cabec1) - 2) PSAY "|"

	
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
±±³Fun‡„o    ³AjustaSX1  ³Autor  ³Ricardo Berti         ³ Data ³25/11/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Cria o grupo de perguntas utilizado pela rotina CACMIR04 e  ³±±
±±³          ³ajusta os parametros no SX1 (HELP).                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CACMIR04                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX1(cPerg)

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


Aadd( aHelpP01, "Informe o fornecedor inicial que será   " )
Aadd( aHelpP01, "utilizado para filtro na  emissão  do   " )
Aadd( aHelpP01, "relatório.                              " )

Aadd( aHelpE01, "Inform the initial supplier who will be " )
Aadd( aHelpE01, "used as a filter in the issue of report." )
Aadd( aHelpE01, "                                        " )

Aadd( aHelpS01, "Informe el proveedor inicial que se     " )
Aadd( aHelpS01, "usara como filtro en la emision del     " )  
Aadd( aHelpS01, "informe.                                " )

Aadd( aHelpP02, "Informe a loja inicial que será         " )
Aadd( aHelpP02, "utilizada para filtro na emissão do     " )
Aadd( aHelpP02, "relatório.                              " )

Aadd( aHelpE02, "Inform the initial unit who will be     " )
Aadd( aHelpE02, "used as a filter in the issue of report." )
Aadd( aHelpE02, "                                        " )

Aadd( aHelpS02, "Informe la tienda inicial que se        " )
Aadd( aHelpS02, "usara como filtro en la emision del     " )  
Aadd( aHelpS02, "informe.                                " )

Aadd( aHelpP03, "Informe o fornecedor final que será     " )
Aadd( aHelpP03, "utilizado para filtro na emissão do     " )
Aadd( aHelpP03, "relatório.                              " )

Aadd( aHelpE03, "Inform the final supplier who will be   " )
Aadd( aHelpE03, "used as a filter in the issue of report." )
Aadd( aHelpE03, "                                        " )

Aadd( aHelpS03, "Informe el proveedor final que se       " )
Aadd( aHelpS03, "usara como filtro en la emision del     " )  
Aadd( aHelpS03, "informe.                                " )

Aadd( aHelpP04, "Informe a loja final que será utilizada " )
Aadd( aHelpP04, "para filtro na emissão do relatório.    " )
Aadd( aHelpP04, "                                        " )

Aadd( aHelpE04, "Inform the final unit who will be used  " )
Aadd( aHelpE04, "as a filter in the issue of report.     " )
Aadd( aHelpE04, "                                        " )

Aadd( aHelpS04, "Informe la tienda final que se usara    " )
Aadd( aHelpS04, "como filtro en la emision del informe.  " )  
Aadd( aHelpS04, "                                        " )

Aadd( aHelpP05, "Informe o Tipo de Grao para a filtragem " )
Aadd( aHelpP05, "dos dados ou deixe em branco para todos." )
Aadd( aHelpP05, "                                        " )

Aadd( aHelpE05, "Enter grain type to filter data or      " )
Aadd( aHelpE05, "leave blank for all.                    " )
Aadd( aHelpE05, "                             			 " )

Aadd( aHelpS05, "Informe el Tipo de Grano para filtrado  " )
Aadd( aHelpS05, "de datos o deje en blanco para todos.   " )
Aadd( aHelpS05, "                                        " )

Aadd( aHelpP06, "Informe a Safra para a filtragem dos    " )
Aadd( aHelpP06, "dados.                                  " )
Aadd( aHelpP06, "                                        " )

Aadd( aHelpE06, "Enter harvest to filter data.           " )
Aadd( aHelpE06, "                                        " )
Aadd( aHelpE06, "                                        " )

Aadd( aHelpS06, "Informe la Zafra para filtrar los datos." )
Aadd( aHelpS06, "                                        " )
Aadd( aHelpS06, "                                        " )
                                        
Aadd( aHelpP07, "Informe a data inicial a ser considerada" )
Aadd( aHelpP07, " para a filtragem dos Romaneios (LBT) e " )
Aadd( aHelpP07, "Notas Fiscais(SD1).                     " )

Aadd( aHelpE07, "Enter initial date to be considered to  " )
Aadd( aHelpE07, "filter packing lists (LBT) and invoices " )
Aadd( aHelpE07, "(SD1).                                  " )

Aadd( aHelpS07, "Informe la fecha inicial que se         " )
Aadd( aHelpS07, "considerará al filtrar las listas de    " )
Aadd( aHelpS07, "embarque(LBT) y facturas(SD1).          " )

Aadd( aHelpP08, "Informe a data final a ser considerada  " )
Aadd( aHelpP08, "para a filtragem dos Romaneios e Notas  " )
Aadd( aHelpP08, "Fiscais.                                " )

Aadd( aHelpE08, "Enter final date to be considered to    " )
Aadd( aHelpE08, "filter packing lists and invoices.      " )
Aadd( aHelpE08, "                                        " )

Aadd( aHelpS08, "Informe la fecha final que se           " )
Aadd( aHelpS08, "considerará al filtrar las listas de    " )
Aadd( aHelpS08, "embarque y facturas.                    " )

Aadd( aHelpP09, "Informe se os romaneios devem possuir ou" )
Aadd( aHelpP09, " nao NF Entrada/Saida.                  " )
Aadd( aHelpP09, "                                        " )

Aadd( aHelpE09, "Enter whether the packing lists must    " )
Aadd( aHelpE09, "have an inflow/outflow invoice.         " )
Aadd( aHelpE09, "                                        " )

Aadd( aHelpS09, "Informe si las listas de embarque deben " )
Aadd( aHelpS09, "tener la factura de entrada/salida.     " )
Aadd( aHelpS09, "                                        " )

Aadd( aHelpP10, "Informe se fornecedores sem saldo devem " )
Aadd( aHelpP10, "ou não serem considerados.              " )
Aadd( aHelpP10, "                                        " )

Aadd( aHelpE10, "Enter if suppliers with no balance      " )
Aadd( aHelpE10, "should or not be considered.            " )
Aadd( aHelpE10, "                                        " )

Aadd( aHelpS10, "Informe si proveedores sin saldo deben  " )
Aadd( aHelpS10, "o no considerarse.                      " )
Aadd( aHelpS10, "                                        " )

PutSx1(	cPerg,"01","Do Fornecedor ?","¨Del Proveedor ?","From Suplier ?","mv_ch1",;
		"C",TamSx3("A2_COD")[1],0,0,"G","","FOR","","","mv_par01","","",""," ","","","","","","","","","",;
		"","","",{},{},{})

PutSx1(	cPerg,"02","Da Loja ?","¨De la Tienda ?","From Unit ?","mv_ch2",;
		"C",TamSx3("A2_LOJA")[1],0,0,"G","","","","","mv_par02","","",""," ","","","","","","","","","",;
		"","","",{},{},{})
		
PutSx1(	cPerg,"03","Ate Fornecedor ?","¨Hasta Proveedor ?","To Suplier ?","mv_ch3",;
		"C",TamSx3("A2_COD")[1],0,0,"G","","FOR","","","mv_par03","","",""," ","","","","","","","","","",;
		"","","",{},{},{})

PutSx1(	cPerg,"04","Ate' Loja ?","¨Hasta Tienda ?","To Unit ?","mv_ch4",;
		"C",TamSx3("A2_LOJA")[1],0,0,"G","","","","","mv_par04","","",""," ","","","","","","","","","",;
		"","","",{},{},{})		

PutSx1(	cPerg,"05","Tipo de Grao ?","¨Tipo de Grano ?","Grain Type ?","mv_ch5",;
		"C",TamSx3("B1_GRUPO")[1],0,0,"G","","SBM","","","mv_par05","","",""," ","","","","","","","","","",;
		"","","",{},{},{})

PutSx1(	cPerg,"06","Safra ?","¨Zafra ?","Harvest ?","mv_ch6",;
		"C",TamSx3("LBU_CODIGO")[1],0,0,"G","","LBU","","","mv_par06","","",""," ","","","","","","","","","",;
		"","","",{},{},{})
		
PutSx1(	cPerg,"07","Data Inicial ?","¨Fecha Inicial ?","Initial Date ?","mv_ch7",;
		"D",8,0,0,"G","NaoVazio()","","","","mv_par07","","",""," ","","","","","","","","","",;
		"","","",{},{},{})		

PutSx1(	cPerg,"08","Data Final ?","¨Fecha Final ?","Final Date ?","mv_ch8",;
		"D",8,0,0,"G","NaoVazio()","","","","mv_par08","","",""," ","","","","","","","","","",;
		"","","",{},{},{})		

PutSx1(	cPerg,"09","Romaneios com:","Listas de embarque con:","Packing lists with:","mv_ch9",;
		"N",1,0,1,"C","NaoVazio()","","","","mv_par09","Possui NF Ent/Sai","Tiene factura entrada/salida","Has inflow/outflow invoice","","Sem NF Ent/Sai","Sin factura entrada/salida","No inflow/outflow invoice","Ambos","Ambos","Both","","","",;
		"","","",{},{},{})
		
PutSx1(	cPerg,"10","Saldo zerado?","¿Saldo en cero?","Zeroed balance?","mv_chA",;
		"N",1,0,1,"C","","","","","mv_par10","Sim","Sí","Yes","","Nao","No","No","","","","","","",;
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

Local aAreaAtu := GetArea()
Local cQuery   := ""
Local cSinal   := ""

// Tipo 1 - Pesquisa os Romaneios cujo o TIPO de grao eh o produto principal 
//          do Romaneio.
cQuery := "SELECT LBT_FILIAL, LBT_FORNEC, LBT_LOJA, LBT_ROMANE, LBT_CODOP, LBT_DATA, LBT_QTDSAI, "
cQuery += "LBT_QTDDES, LBT_GRAOS, LBT_KGTRIG, '1' AS TPROM "
cQuery += "FROM "+RetSqlName("LBT")+" LBT, "+RetSqlName("SA2")+" SA2 "
cQuery += "WHERE (A2_FILIAL = '"+xFilial("SA2")+"') AND "
cQuery += "(A2_COD BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR03+"') AND "
Do Case
	Case !Empty(MV_PAR02) .And. !Empty(MV_PAR04)
		cQuery += "(A2_LOJA BETWEEN '"+MV_PAR02+"' AND '"+MV_PAR04+"') AND "
		
	Case Empty(MV_PAR02) .And. !Empty(MV_PAR04)
		cQuery += "(A2_LOJA <= '"+MV_PAR04+"') AND "
	
	Case !Empty(MV_PAR02) .And. Empty(MV_PAR04)    
		cQuery += "(A2_LOJA >= '"+MV_PAR02+"' ) AND "
EndCase
cQuery += "(LBT_FILIAL = '"+xFilial("LBT")+"') AND "
If !Empty(MV_PAR05)
	cQuery += "(LBT_TIPOGR = '"+MV_PAR05+"') AND "
EndIf	
cQuery += "(LBT_FORNEC = SA2.A2_COD AND LBT_LOJA = SA2.A2_LOJA) AND "
If MV_PAR09 == 1
	cQuery += "(LBT_NUMNOT <> '"+Space( TamSX3("LBT_NUMNOT")[1] )+"' Or LBT_NFSAID <> '"+Space( TamSX3("LBT_NFSAID")[1] )+"') AND "
ElseIf MV_PAR09 == 2
	cQuery += "(LBT_NUMNOT = '"+Space( TamSX3("LBT_NUMNOT")[1] )+"' And LBT_NFSAID = '"+Space( TamSX3("LBT_NFSAID")[1] )+"') AND "
EndIf
cQuery += "(LBT_DATA BETWEEN '"+DToS(MV_PAR07)+"' AND '"+DToS(MV_PAR08)+"') AND "
cQuery += "LBT.D_E_L_E_T_ <> '*' AND "
cQuery += "SA2.D_E_L_E_T_ <> '*'"

cQuery += " UNION "

// Tipo 2 - Pesquisa os Romaneios cujo o TIPO de grao eh o produto de descarte 
//          do Romaneio.
cQuery += "SELECT LBT_FILIAL, LBT_FORNEC, LBT_LOJA, LBT_ROMANE, LBT_CODOP, LBT_DATA, LBT_QTDSAI, "
cQuery += "LBT_QTDDES, LBT_GRAOS, LBT_KGTRIG, '2' AS TPROM "
cQuery += "FROM "+RetSqlName("LBT")+" LBT, "+RetSqlName("SA2")+" SA2 "
cQuery += "WHERE (A2_FILIAL = '"+xFilial("SA2")+"') AND "
cQuery += "(A2_COD BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR03+"') AND "
Do Case
	Case !Empty(MV_PAR02) .And. !Empty(MV_PAR04)
		cQuery += "(A2_LOJA BETWEEN '"+MV_PAR02+"' AND '"+MV_PAR04+"') AND "
		
	Case Empty(MV_PAR02) .And. !Empty(MV_PAR04)
		cQuery += "(A2_LOJA <= '"+MV_PAR04+"') AND "
	
	Case !Empty(MV_PAR02) .And. Empty(MV_PAR04)    
		cQuery += "(A2_LOJA >= '"+MV_PAR02+"' ) AND "
EndCase
cQuery += "(LBT_FILIAL = '"+xFilial("LBT")+"') AND "
cQuery += "(LBT_DESCAR IN (SELECT B1_COD "
cQuery += "FROM "+RetSqlName("SB1")+" SB1 "
cQuery += "WHERE B1_FILIAL = '"+xFilial("SB1")+"' AND "
If !Empty(MV_PAR05)
	cQuery += "B1_GRUPO = '"+MV_PAR05+"' AND "
EndIf
cQuery += "SB1.D_E_L_E_T_ <> '*')) AND "
cQuery += "(LBT_FORNEC = SA2.A2_COD AND LBT_LOJA = SA2.A2_LOJA) AND "
If MV_PAR09 == 1
	cQuery += "(LBT_NUMNOT <> '"+Space( TamSX3("LBT_NUMNOT")[1] )+"' Or LBT_NFSAID <> '"+Space( TamSX3("LBT_NFSAID")[1] )+"') AND "
ElseIf MV_PAR09 == 2
	cQuery += "(LBT_NUMNOT = '"+Space( TamSX3("LBT_NUMNOT")[1] )+"' And LBT_NFSAID = '"+Space( TamSX3("LBT_NFSAID")[1] )+"') AND "
EndIf
cQuery += "(LBT_DATA BETWEEN '"+DToS(MV_PAR07)+"' AND '"+DToS(MV_PAR08)+"') AND "
cQuery += "LBT.D_E_L_E_T_ <> '*' AND "
cQuery += "SA2.D_E_L_E_T_ <> '*'"

cQuery += " UNION "

// Tipo 3 - Pesquisa os Romaneios cujo o TIPO de grao eh TRIGUILHO 
cQuery += "SELECT LBT_FILIAL, LBT_FORNEC, LBT_LOJA, LBT_ROMANE, LBT_CODOP, LBT_DATA, LBT_QTDSAI, "
cQuery += "LBT_QTDDES, LBT_GRAOS, LBT_KGTRIG, '3' AS TPROM "
cQuery += "FROM "+RetSqlName("LBT")+" LBT, "+RetSqlName("SA2")+" SA2 "
cQuery += "WHERE (A2_FILIAL = '"+xFilial("SA2")+"') AND "
cQuery += "(A2_COD BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR03+"') AND "
Do Case
	Case !Empty(MV_PAR02) .And. !Empty(MV_PAR04)
		cQuery += "(A2_LOJA BETWEEN '"+MV_PAR02+"' AND '"+MV_PAR04+"') AND "
		
	Case Empty(MV_PAR02) .And. !Empty(MV_PAR04)
		cQuery += "(A2_LOJA <= '"+MV_PAR04+"') AND "
	
	Case !Empty(MV_PAR02) .And. Empty(MV_PAR04)    
		cQuery += "(A2_LOJA >= '"+MV_PAR02+"' ) AND "
EndCase
cQuery += "(LBT_FILIAL = '"+xFilial("LBT")+"') AND "
cQuery += "(LBT_DSCTRG IN (SELECT B1_COD "
cQuery += "FROM "+RetSqlName("SB1")+" SB1 "
cQuery += "WHERE B1_FILIAL = '"+xFilial("SB1")+"' AND "
If !Empty(MV_PAR05)
	cQuery += "B1_GRUPO = '"+MV_PAR05+"' AND "
EndIf	
cQuery += "SB1.D_E_L_E_T_ <> '*')) AND "                             
cQuery += "(LBT_FORNEC = SA2.A2_COD AND LBT_LOJA = SA2.A2_LOJA) AND "
If MV_PAR09 == 1
	cQuery += "(LBT_NUMNOT <> '"+Space( TamSX3("LBT_NUMNOT")[1] )+"' Or LBT_NFSAID <> '"+Space( TamSX3("LBT_NFSAID")[1] )+"') AND "
ElseIf MV_PAR09 == 2
	cQuery += "(LBT_NUMNOT = '"+Space( TamSX3("LBT_NUMNOT")[1] )+"' And LBT_NFSAID = '"+Space( TamSX3("LBT_NFSAID")[1] )+"') AND "
EndIf
cQuery += "(LBT_DATA BETWEEN '"+DToS(MV_PAR07)+"' AND '"+DToS(MV_PAR08)+"') AND "
cQuery += "LBT.D_E_L_E_T_ <> '*' AND "
cQuery += "SA2.D_E_L_E_T_ <> '*' "
cQuery += "ORDER BY LBT_FILIAL, LBT_FORNEC, LBT_LOJA, LBT_DATA, LBT_ROMANE"
cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TMPLBT", .F., .T.)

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
	
	AAdd(aDados,{LBT_FORNEC, LBT_LOJA, LBT_CODOP, LBT_DATA, nValor, cSinal})
	
	cStrAux += LBT_ROMANE+"','"
	dbSkip()                                                                 
End
dbCloseArea()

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
	
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TMPLEW", .F., .T.)
	
	cStrAux := ""    

	dbGoTop()
	While !Eof()    
		cStrAux += LEW_SERIE+LEW_DOC+"','"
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
±±³ Uso		 ³CACMIR04                                          		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PesqNFComp(aDados, cStrAux)

Local aAreaAtu := GetArea()
Local cQuery   := ""

cQuery := "SELECT D1_FILIAL, D1_FORNECE, D1_LOJA, D1_COD, D1_DOC, D1_SERIE, D1_QTDCOMP, D1_DTDIGIT, D1_TES "
cQuery += "FROM "+RetSqlName("SD1")+" SD1 "                 
cQuery += "WHERE (SD1.D1_FILIAL = '"+xFilial("SD1")+"') AND "
//cQuery += "(SD1.D1_SERIORI+SD1.D1_NFORI IN ('"+cStrAux+"')) AND "  // retirado vinculo com romaneios:
// Ricardo Berti, 24/11/05 BOPS 88679: INCLUIR TODAS AS NFS de graos/sementes, inseridos filtros:
cQuery += "(D1_FORNECE BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR03+"') AND "
Do Case
	Case !Empty(MV_PAR02) .And. !Empty(MV_PAR04)
		cQuery += "(D1_LOJA BETWEEN '"+MV_PAR02+"' AND '"+MV_PAR04+"') AND "
		
	Case Empty(MV_PAR02) .And. !Empty(MV_PAR04)
		cQuery += "(D1_LOJA <= '"+MV_PAR04+"') AND "
	
	Case !Empty(MV_PAR02) .And. Empty(MV_PAR04)    
		cQuery += "(D1_LOJA >= '"+MV_PAR02+"' ) AND "
EndCase
cQuery += "(SD1.D1_COD IN (SELECT B1_COD " 
cQuery += "FROM "+RetSqlName("SB1")+" SB1 "
cQuery += "WHERE B1_FILIAL = '"+xFilial("SB1")+"' AND "
cQuery += "B1_GRAO IN ('1','3') AND "  
If !Empty(MV_PAR05)
	cQuery += "B1_GRUPO = '"+MV_PAR05+"' AND "
EndIf	
cQuery += "SB1.D_E_L_E_T_ <> '*')) AND " 

cQuery += "(SD1.D1_DTDIGIT BETWEEN '"+DToS(MV_PAR07)+"' AND '"+DToS(MV_PAR08)+"') AND "
cQuery += "SD1.D_E_L_E_T_ <> '*'"
cQuery += "ORDER BY SD1.D1_FILIAL, SD1.D1_FORNECE, SD1.D1_LOJA, SD1.D1_DTDIGIT, SD1.D1_SERIE, SD1.D1_DOC"
cQuery := ChangeQuery(cQuery)                                      

dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TMPSD1", .F., .T.)

TCSetField("TMPSD1", "D1_DTDIGIT", "D", 8, 0)	
TCSetField("TMPSD1", "D1_QUANT"  , "N", TamSX3("D1_QUANT")[1], TamSX3("D1_QUANT")[2])	

dbGoTop()
While !Eof()  
	AAdd(aDados,{D1_FORNECE, D1_LOJA, D1_TES, D1_DTDIGIT, D1_QTDCOMP, "-"})
	dbSkip()
End                                                                     
dbCloseArea()
             
// Restaura a area original
RestArea(aAreaAtu)

Return(Nil)