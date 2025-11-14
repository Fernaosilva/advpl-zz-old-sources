#include "rwmake.ch"
#include "Topconn.ch"

User Function CRWRELMV()

SetPrvt("CSTRING,WNREL,CDESC,TAMANHO,ARETURN,CPERG")
SetPrvt("NLASTKEY,NOMEPROG,M_PAG,NTIPO,LI,CABEC2")
SetPrvt("CABEC1,TITULO,nTotal")

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ CRWRELMV ³ Autor ³ Adriano Marion        ³ Data ³ 30/05/03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Relatorio de Movimentacao                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³ Marion   ³05/03/07³ Alteracao para listar numero da OS SIM            ³±±
±±³ Alberto  ³30/07/07³ Incluir a variavel cFiltro na query               ³±±
±±³ Katia o  ³24/11/08³ Ajustes nas colunas da nota de 06 p/ 09 dígitos   ³±±
±±³ Fabrício ³21/09/11³ Alteracao para listar numero da OS MNT CH 227844  ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis Ambientais 				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros			 ³
//³ mv_par01             // Data de                              ³
//³ mv_par02             // Data ate                             ³
//³ mv_par03             // Produto de                           ³
//³ mv_par04             // Produto Ate                          ³
//³ mv_par05             // Local de                             ³
//³ mv_par06             // Local Ate                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cString  := "SD3"
wnrel    := "CRWRELMV"
cDesc    := "Este programa ira imprimir o Relatorio de Movimentacao."
tamanho  := "G"
aReturn  := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1,.T.}
cPerg    :="RELMOV"
nLastKey := 0
nomeprog := "CRWRELMV"
m_pag    := 1
nTipo    := 0
nTotal   := 0
Li       := 61
cabec1   := "TM Emissao Documento                    Produto                  Quantidade        CF        Valor      Turno Maquina Local"
cabec2   := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica as perguntas selecionadas				 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

pergunte("RELMOV",.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Envia controle para a funcao SETPRINT			 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

titulo := "Relatorio de Movimentacao"
wnrel := SetPrint(cString,wnrel,cPerg,@titulo,cDesc,"","",.F.)

If nLastKey == 27
	dbClearFilter()
	Return
Endif

SetDefault(aReturn,cString)

If nLastKey == 27
	dbClearFilter()
	Return
Endif

nTipo  := Iif(aReturn[4]==1,15,18)

li     := 80
m_pag  := 1
           
dbSelectArea("SX2")
dbSeek("SD3")
cArqSD3 := AllTrim(X2_ARQUIVO)
cCmdOra := "SELECT * FROM " + cArqSD3 + " WHERE D3_FILIAL  = '" + xFilial("SD3") + "'"  
cCmdOra := cCmdOra +                    " AND   D3_EMISSAO >= '" + Dtos(MV_PAR01) + "'" 
cCmdOra := cCmdOra +                    " AND   D3_EMISSAO <= '" + Dtos(MV_PAR02) + "'"
cCmdOra := cCmdOra +                    " AND   D3_COD     >= '" + MV_PAR03 + "'" 
cCmdOra := cCmdOra +                    " AND   D3_COD     <= '" + MV_PAR04 + "'"
cCmdOra := cCmdOra +                    " AND   D3_LOCAL   >= '" + MV_PAR05 + "'"
cCmdOra := cCmdOra +                    " AND   D3_LOCAL   <= '" + MV_PAR06 + "'"

*-------------------------
* Alberto  30/07/07
*-------------------------

//If !empty(aReturn[7])
//	cCmdOra := cCmdora + " AND "+aReturn[7]
//Endif
*-------------------------

TcQuery cCmdOra New Alias "MOV"    
dbSelectArea("MOV")
dbGoTop()
Do While !Eof()

*-------------------------
* Alberto  30/07/07
*-------------------------
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Considera filtro do usuario                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	dbSelectArea("MOV")
	If (!Empty(aReturn[7])) .And. (!&(aReturn[7]))
		dbSkip()
		Loop
	Endif
*-------------------------

	
	If Li > 60
		titulo := "Relatorio de Movimentacao"
		cabec1   := "TM Emissao Documento                    Produto                  Quantidade        CF        Valor      Turno Maq Alm. Etiqueta Usuario  OS    "
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	Endif
	
	DbSelectArea("SB1")
	DbSetOrder(1)
	DbSeek(xFilial("SB1") + MOV->D3_COD)
	
	@Li,001 PSAY MOV->D3_TM 
	@Li,005 PSAY MOV->D3_EMISSAO
*-------------------------
* Katia Bugov (JMJ) 24/11/08
*-------------------------
	@Li,014 PSAY MOV->D3_DOC
	@Li,030 PSAY Substr(MOV->D3_COD,1,15)
	@Li,047 PSAY SubStr(SB1->B1_DESC,1,20)
*-------------------------
	@Li,068 PSAY MOV->D3_QUANT Picture "@E 999,999,999.999"
    @Li,084 PSAY MOV->D3_CF	
    If Substr(MOV->D3_CF,1,2)=="DE"	
       @Li,088 PSAY (MOV->D3_CUSTO1 * -1) Picture "@E 999,999,999,999.99"
    Else                                                           
       @Li,088 PSAY MOV->D3_CUSTO1 Picture "@E 999,999,999,999.99"
    Endif   
	@Li,107 PSAY MOV->D3_CTURNO
	@Li,109 PSAY MOV->D3_CRWMAQ        
	@Li,116 PSAY MOV->D3_LOCAL 
	@Li,119 PSAY MOV->D3_ETIQ	
	@Li,127 PSAY MOV->D3_USUARIO
	//Fabricio 21/09/11 - Tratamento os Manutençaõ de Ativos
	If Len(AllTrim(MOV->D3_ORDEM)) <= 0
		@Li,142 PSAY MOV->D3_A_OS Picture "999999999" //Incluido por Marion em 05/03/07
	Else
		@Li,142 PSAY MOV->D3_ORDEM Picture "999999999"
	EndIf
	Li := Li + 1
	
    IF Substr(MOV->D3_CF,1,2)=="DE"
       nTotal := nTotal - MOV->D3_CUSTO1
    Else   
       nTotal := nTotal + MOV->D3_CUSTO1
    Endif   
		
	dbSelectArea("MOV")
	DbSkip()
	
Enddo           

Li := Li + 1              
@Li,010 PSAY "Total ----> "
@Li,088 PSAY nTotal Picture "@E 999,999,999,999.99"

set device to screen

If aReturn[5] == 1
	Set Printer To
	dbCommitAll()
	ourspool(wnrel)
Endif

MS_FLUSH()

DbCloseArea("MOV")

Return