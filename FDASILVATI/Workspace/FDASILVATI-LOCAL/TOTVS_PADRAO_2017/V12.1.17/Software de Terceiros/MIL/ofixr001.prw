// ÉÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÍ»
// º Versao º 005    º
// ÈÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÍ¼

#INCLUDE "RPTDEF.CH"
#INCLUDE "FWPRINTSETUP.CH"
#INCLUDE "PROTHEUS.CH"
#include "fileio.ch"
#include "OFIXR001.CH"

/*/{Protheus.doc} mil_ver()
    Versao do fonte modelo novo

    @author Andre Luis Almeida
    @since  13/11/2017
/*/
Static Function mil_ver()
	If .F.
		mil_ver()
	EndIf
Return "007398_1"

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | OFIXR001   | Autor |  Luis Delorme         | Data | 05/02/14 |##
##+----------+------------+-------+-----------------------+------+----------+##
##|Descrição | Relatório de Produtos Pendentes                              |##
##+----------+--------------------------------------------------------------+##
##|Uso       | Oficina / AutoPecas                                          |##
##+----------+--------------------------------------------------------------+##
###############################################################################
===============================================================================
*/
Function OFIXR001()

//+-------------------------------------------------------------------------------
//| Declaracoes de variaveis
//+-------------------------------------------------------------------------------

Local cDesc1  := STR0001         
Local cDesc2  := STR0002
Local cDesc3  := STR0003

Private cString  := "SC7"
Private Tamanho  := "M"
Private aReturn  := { STR0004,1,STR0005,2,2,1,"",1 }
Private wnrel    := "OFIXR001"
Private NomeProg := "OFIXR001"
Private nLastKey := 0
Private Limite   := 132
Private Titulo   := STR0006
Private cPerg    := "OXR001"
Private nTipo    := 0
Private cbCont   := 0
Private cbTxt    := STR0007
Private Li       := 80
Private m_pag    := 1
Private aOrd     := {}
Private Cabec1   
Private Cabec2   

#IFNDEF TOP
   MsgInfo(STR0008,STR0041)
   RETURN
#ENDIF

aAdd( aOrd, STR0009 )
aAdd( aOrd, STR0010 )
aAdd( aOrd, STR0011 )
aAdd( aOrd, STR0012 )
aAdd( aOrd, STR0013 )

CriaSx1()

//+-------------------------------------------------------------------------------
//| Disponibiliza para usuario digitar os parametros
//+-------------------------------------------------------------------------------
Pergunte(cPerg,.F.)

//+-------------------------------------------------------------------------------
//| Solicita ao usuario a parametrizacao do relatorio.
//+-------------------------------------------------------------------------------
set printer to &wnrel
set printer on
set device to printer

wnrel := SetPrint(cString,wnrel,cPerg,@Titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.t.,Tamanho,,.F.)

//+-------------------------------------------------------------------------------
//| Se teclar ESC, sair
//+-------------------------------------------------------------------------------
If nLastKey == 27
   Return
Endif

//+-------------------------------------------------------------------------------
//| Estabelece os padroes para impressao, conforme escolha do usuario
//+-------------------------------------------------------------------------------
SetDefault(aReturn,cString)

//+-------------------------------------------------------------------------------
//| Verificar se sera reduzido ou normal
//+-------------------------------------------------------------------------------
nTipo := Iif(aReturn[4] == 1, 15, 18)

//+-------------------------------------------------------------------------------
//| Se teclar ESC, sair
//+-------------------------------------------------------------------------------
If nLastKey == 27
   Return
Endif

//+-------------------------------------------------------------------------------
//| Chama funcao que processa os dados
//+-------------------------------------------------------------------------------

RptStatus({|lEnd| RelSQLImp(@lEnd, wnrel, cString) }, STR0014, STR0015, .T. )

Return

///////////////////////////////////////////////////////////////////////////////////
//+-----------------------------------------------------------------------------+//
//| PROGRAMA  | Relatorio_SQL.prw    | AUTOR | Robson Luiz  | DATA | 18/01/2004 |//
//+-----------------------------------------------------------------------------+//
//| DESCRICAO | Funcao - u_RelSQLImp()                                          |//
//|           | Fonte utilizado no curso oficina de programacao.                |//
//|           | Funcao de impressao                                             |//
//+-----------------------------------------------------------------------------+//
///////////////////////////////////////////////////////////////////////////////////
Static Function RelSQLImp(lEnd,wnrel,cString)
Local cQueryA    := ""
Local aCol      := {}
Local cArqExcel := ""
Local nCntFor

//+-----------------------
//| Cria filtro temporario
//+-----------------------
cQueryA := "SELECT SB1.B1_GRUPO,SB1.B1_COD,SC7.C7_FORNECE,SC7.C7_LOJA,SC7.C7_LOCAL,SB1.B1_CODITE,SB1.B1_DESC,SA2.A2_NOME,SC7.C7_NUM,SC7.C7_EMISSAO,SC7.C7_QUANT,SC7.C7_QUJE,SC7.C7_RESIDUO,SC7.C7_PRECO, VEI_TIPPED "
cQueryA += "FROM "+RetSQLName("SB1")+" SB1 "
cQueryA += "INNER JOIN "+RetSQLName("SBM")+" SBM ON ( SBM.BM_FILIAL='"+xFilial("SBM")+"' AND SBM.BM_GRUPO=SB1.B1_GRUPO AND SBM.D_E_L_E_T_=' ' ) "
cQueryA += "INNER JOIN "+RetSQLName("SC7")+" SC7 ON ( SC7.C7_FILIAL='"+xFilial("SC7")+"' AND SC7.C7_PRODUTO=SB1.B1_COD AND SC7.D_E_L_E_T_=' ' ) "
cQueryA += "INNER JOIN "+RetSQLName("SA2")+" SA2 ON ( SA2.A2_FILIAL='"+xFilial("SA2")+"' AND SA2.A2_COD=SC7.C7_FORNECE AND SA2.A2_LOJA=SC7.C7_LOJA AND SA2.D_E_L_E_T_=' ' ) "
cQueryA += "LEFT JOIN "+RetSQLName("VEI")+" VEI ON ( VEI.VEI_FILIAL='"+xFilial("VEI")+"' AND VEI.VEI_CODMAR=SBM.BM_CODMAR AND VEI.VEI_NUM=SC7.C7_NUM AND VEI.D_E_L_E_T_=' ' ) "
cQueryA += "WHERE SB1.B1_FILIAL='"+xFilial("SB1")+"' AND "   

if !Empty(MV_PAR01) .or. !Empty(MV_PAR03)
	cQueryA += "SC7.C7_FORNECE+SC7.C7_LOJA>='"+MV_PAR01+MV_PAR02+"' AND SC7.C7_FORNECE+SC7.C7_LOJA <= '"+MV_PAR03+MV_PAR04+"' AND "      
Endif	
   
if !Empty(MV_PAR05) .or. !Empty(MV_PAR06)
	cQueryA += "SC7.C7_LOCAL>='"+MV_PAR05+"' AND SC7.C7_LOCAL <= '"+MV_PAR06+"' AND "      
Endif	

cQueryA += "( SC7.C7_QUANT-SC7.C7_QUJE > 0 ) AND SC7.C7_RESIDUO=' ' AND "
cQueryA += "SB1.D_E_L_E_T_=' '"                                             
cQueryA += "ORDER BY VEI_TIPPED ASC, "
//+-----------------------
//| Cria indice temporario
//+-----------------------
If aReturn[8] == 1 
   cQueryA += "B1_COD ASC"
Elseif aReturn[8] == 2
   cQueryA += "C7_PRECO DESC"
Elseif aReturn[8] == 3
   cQueryA += "C7_EMISSAO ASC"
Elseif aReturn[8] == 4
   cQueryA += "C7_QUANT DESC"
Elseif aReturn[8] == 5
   cQueryA += "C7_NUM ASC"
Endif

Titulo += aOrd[aReturn[8]]

//+-----------------------
//| Cria uma view no banco
//+-----------------------
dbUseArea( .T., "TOPCONN", TcGenQry(,,cQueryA), "TRB", .T., .F. )

dbSelectArea("TRB")
dbGoTop()
SetRegua( RecCount() )

//+--------------------
//| Coluna de impressao
//+--------------------
aCol := {}
aColT := {}
aAdd( aColT,{ 1 ,STR0017 })  // Tipo de Pedido
aAdd( aColT,{ 27,STR0016 }) // Código
aAdd( aColT,{ 40,STR0018 }) // Descrição 
aAdd( aColT,{ 10,STR0042 }) // Fornecedor
aAdd( aColT,{ 8, STR0043 }) // Armazém
aAdd( aColT,{ 6, STR0019 })  // Número do Pedido
aAdd( aColT,{ 10, STR0020 })  // Data Emissão
aAdd( aColT,{ 6, STR0021} )  // Quantidade
aAdd( aColT,{ 14, STR0022}) // Preço 

cCabec1 := ""
cCabec2 := ""

nInc := 1
for nCntFor := 1 to Len(aColT)
	aAdd( aCol,nInc)
	cCabec1 = Left(cCabec1 + space(100),nInc) + aColT[nCntFor,2]
	nInc = nInc + aColT[nCntFor,1] + 1
next
While !Eof() .And. !lEnd
   
   If Li > 55
      li := Cabec(Titulo,cCabec1,cCabec2,NomeProg,Tamanho,nTipo) + 1
   Endif
   
	@ Li, aCol[1]  PSay TRB->VEI_TIPPED
   	@ Li, aCol[2]  PSay TRB->B1_COD
   	@ Li, aCol[3]  PSay Left(TRB->B1_DESC,40)
   	@ Li, aCol[4]  PSay TRB->C7_FORNECE+"/"+TRB->C7_LOJA
   	@ Li, aCol[5]  PSay TRB->C7_LOCAL
	@ Li, aCol[6]  PSay TRB->C7_NUM
	@ Li, aCol[7]  PSay dtoc(stod(TRB->C7_EMISSAO))
	@ Li, aCol[8]  PSay Transform(TRB->C7_QUANT,"@E 999999")
	@ Li, aCol[9]  PSay Transform(TRB->C7_PRECO,"@E 999,999,999.99")
	Li ++    
	dbSkip()

	If lEnd
	   @ Li, aCol[1] PSay cCancel
	   Return
	Endif

End

// +-------------------------------------------------------------------------------
// | Gera arquivo do tipo .DBF com extensao .XLS p/ usuario abrir no Excel.
// +-------------------------------------------------------------------------------
cArqExcel := __RELDIR+NomeProg+Substr(cUsuario,7,4)+".XLS"
Copy To &cArqExcel

dbSelectArea("TRB")
dbCloseArea()

If aReturn[5] == 1
   dbCommitAll()
   Set Printer TO
   Ourspool(wnrel)
EndIf

Ms_Flush()

Return

/*
===============================================================================
###############################################################################
##+----------+------------+-------+-----------------------+------+----------+##
##|Função    | CriaSx1    | Autor |  Luis Delorme         | Data | 05/02/14 |##
##+----------+------------+-------+-----------------------+------+----------+##
###############################################################################
===============================================================================
*/

Static Function CriaSx1()
Local aP := {}
Local i := 0
Local cSeq
Local cMvCh
Local cMvPar
Local aHelp := {}

/******
Parametros da funcao padrao
---------------------------
PutSX1(cGrupo,;
       cOrdem,;
       cPergunt,cPerSpa,cPerEng,;
       cVar,;
       cTipo,;
       nTamanho,;
       nDecimal,;
       nPresel,;
       cGSC,;
       cValid,;
       cF3,;
       cGrpSxg,;
       cPyme,;
       cVar01,;
       cDef01,cDefSpa1,cDefEng1,;
       cCnt01,;
       cDef02,cDefSpa2,cDefEng2,;
       cDef03,cDefSpa3,cDefEng3,;
       cDef04,cDefSpa4,cDefEng4,;
       cDef05,cDefSpa5,cDefEng5,;
       aHelpPor,aHelpEng,aHelpSpa,;
       cHelp)

Característica do vetor p/ utilização da função SX1
---------------------------------------------------
[n,1] --> texto da pergunta
[n,2] --> tipo do dado
[n,3] --> tamanho
[n,4] --> decimal
[n,5] --> objeto G=get ou C=choice
[n,6] --> validacao
[n,7] --> F3
[n,8] --> definicao 1
[n,9] --> definicao 2
[n,10] -> definicao 3
[n,11] -> definicao 4
[n,12] -> definicao 5
***/
aAdd(aP,{STR0023,"C",TamSx3("C7_FORNECE")[1],0,"G","","SA2A",""   ,""   ,"","",""})
aAdd(aP,{STR0044,"C",TamSx3("C7_LOJA")[1],0,"G","","",""   ,""   ,"","",""})
aAdd(aP,{STR0024,"C",TamSx3("C7_FORNECE")[1],0,"G","(mv_par03>=mv_par01)","SA2A",""   ,""   ,"","",""})
aAdd(aP,{STR0044,"C",TamSx3("C7_LOJA")[1],0,"G","","",""   ,""   ,"","",""})
aAdd(aP,{STR0045,"C",TamSx3("C7_LOCAL")[1],0,"G","","NNR"   ,""   ,""   ,"","",""})
aAdd(aP,{STR0046,"C",TamSx3("C7_LOCAL")[1],0,"G","","NNR"   ,""   ,""   ,"","",""})

aAdd(aHelp,{STR0032,STR0033})
aAdd(aHelp,{STR0047})
aAdd(aHelp,{STR0032,STR0034})
aAdd(aHelp,{STR0048})
aAdd(aHelp,{STR0049})
aAdd(aHelp,{STR0050})

For i:=1 To Len(aP)
	cSeq   := StrZero(i,2,0)
	cMvPar := "mv_par"+cSeq
	cMvCh  := "mv_ch"+IIF(i<=9,Chr(i+48),Chr(i+87))
	
	PutSx1(cPerg,;
	cSeq,;
	aP[i,1],aP[i,1],aP[i,1],;
	cMvCh,;
	aP[i,2],;
	aP[i,3],;
	aP[i,4],;
	0,;
	aP[i,5],;
	aP[i,6],;
	aP[i,7],;
	"",;
	"",;
	cMvPar,;
	aP[i,8],aP[i,8],aP[i,8],;
	"",;
	aP[i,9],aP[i,9],aP[i,9],;
	aP[i,10],aP[i,10],aP[i,10],;
	aP[i,11],aP[i,11],aP[i,11],;
	aP[i,12],aP[i,12],aP[i,12],;
	aHelp[i],;
	{},;
	{},;
	"")
Next i

Return