#include "rwmake.ch"  
#INCLUDE "Topconn.ch"

User Function CEAEST02()

SetPrvt("TITULO,CDESC1,CDESC2,CDESC3,CSTRING,AORD")
SetPrvt("WNREL,ARETURN,NLASTKEY,CPERG,TAMANHO,NTIPO")
SetPrvt("CRODATXT,NCNTIMPR,CNOMARQ,CCOND,LI,M_PAG")
SetPrvt("APROD,I,NFLAG,NPROD,NEFIC,NEFICB")
SetPrvt("NREFUGO,NTPALLETS,NTPL1,NTPL2,NTPL3,CPALLET1")
SetPrvt("CPALLET2,CPALLET3,")
                            
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ CEAEST02 ณ Autor ณMarion                 ณ Data ณ02/05/2006ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Informe de Producao - Maquina - CEA                        ณฑฑ
ฑฑณ          ณ Baseado no CCRPROD.prw                                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ SIGAEst                                                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณAlteracao ณ Dia 19.11.2002 -Analista Alexandre Jos้ Conselvan .        ณฑฑ
ฑฑณ          ณ Efetuado a Troca do comando Say por Psay , e tambem  do    ณฑฑ
ฑฑณ          ณ Comando Pict por Picture.                                  ณฑฑ
ฑฑณ          ณ Incluido no Final de cada fun็ใo o comando Return.         ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑณ          ณ                                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                                                                              
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Variaveis obrigatorias dos programas de relatorio            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
titulo   := "Informe de Producao - Maquinas"
cDesc1   := " Emite listagem com dados produtivos por maquina, por dia, por turno e etc."
cDesc2   := "                                                                  "
cDesc3   := "Rotina e RDMAKE."
cString  := "ZZ5"
aOrd     := {}
wnrel    := "CEAEST02"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Variaveis padrao de todos os relatorios         				  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aReturn := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nLastKey:= 0
cPerg   := "CCRPRO"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica as perguntas selecionadas                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Variaveis utilizadas para parametros                         ณ
//ณ mv_par01     // Maquina De             			 ณ
//ณ mv_par02     // Maquina Ate   		                 ณ
//ณ mv_par03     // Data    De            			 ณ
//ณ mv_par04     // Data    Ate 				 ณ
//ณ mv_par05     // Turno   De                                   ณ
//ณ mv_par06     // Turno   Ate                                  ณ
//ณ mv_par07     // Status  : 1=Em Abetro 2=Fechado 3=Todos      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
pergunte(cPerg,.f.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Envia controle para a funcao SETPRINT                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,"M")

nLastKey:=IIf(LastKey()==27,27,nLastKey)
If nLastKey == 27
	Return
Endif
SetDefault(aReturn,cString)
nLastKey:=IIf(LastKey()==27,27,nLastKey)
If nLastKey == 27
	Return
Endif

RptStatus({|| C885Imp()})


Return(nil)
/*

ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ C885IMP  ณ Autor ณ Rodrigo de A. Sartorioณ Data ณ 13/01/97 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Chamada do Relatorio                                       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ CRWCRI   			                          ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static FUNCTION C885Imp()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Variaveis locais exclusivas deste programa                   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Tamanho  := "G"
nTipo    := 18
cRodaTxt := "REGISTRO(S)"
nCntImpr := 18

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Pega o nome do arquivo de indice de trabalho             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cNomArq := CriaTrab("",.F.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria o indice de trabalho                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("ZZ5")
IndRegua("ZZ5",cNomArq,"ZZ5_FILIAL+ZZ5_MAQ+DTOS(ZZ5_DATA)+ZZ5_TURNO",,,"Selecionando Registros...")
dbGoTop()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Condicao de Filtragem do SX5                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

cCond := 'ZZ5_FILIAL=="'+xFilial("ZZ5")
//+'.And.'
//cCond :=cCond+ 'X5_TABELA=="'+"02 "

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Inicializa variaveis para controlar cursor de progressao     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
SetRegua(LastRec())

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Inicializa os codigos de caracter Comprimido/Normal da impressora ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nTipo  := 18 //IIF(aReturn[4]==1,18,15)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Contadores de linha e pagina                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
li := 80
m_pag := 1

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Posiciona o Arquivo de Cadastro Generico de Produtos na ordem correta.  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

dbSelectArea("SH1")
dbSetOrder(1)

dbSelectArea("SH2")
dbSetOrder(1)

dbSelectArea("SD3")
dbSetOrder(6)

dbSelectArea("ZZ5")
dbSetOrder(1)

dbSelectArea("SX2")
dbSeek("ZZ5")
cArqZZ5 := AllTrim(SX2->X2_ARQUIVO)


cCmdOra:=         " SELECT  * "
cCmdOra:=cCmdOra+ " FROM "+cArqZZ5+" WHERE "
cCmdOra:=cCmdOra+ "     ZZ5_MAQ   >= '" + mv_par01 + "'"
cCmdOra:=cCmdOra+ " AND ZZ5_MAQ   <= '" + mv_par02 + "'"
cCmdOra:=cCmdOra+ " AND ZZ5_DATA  >= '" + DtoS(MV_PAR03)+"'"
cCmdOra:=cCmdOra+ " AND ZZ5_DATA  <= '" + DtoS(MV_PAR04)+"'"
cCmdOra:=cCmdOra+ " AND ZZ5_TURNO >= '" + mv_par05 +"'"
cCmdOra:=cCmdOra+ " AND ZZ5_TURNO <= '" + mv_par06 +"'"
cCmdOra:=cCmdOra+ " AND D_E_L_E_T_ =  ' ' "

TcQuery cCmdOra New Alias "VZZ5"
cQry   := "VZZ5"
TcSetField(cQry,"ZZ5_DATA","D")
dbSelectArea("VZZ5")
dbGoTop()
Do While !Eof()
	//If ZZ5->ZZ5_MAQ >= mv_par01 .And. ZZ5->ZZ5_MAQ <= mv_par02
	//If ZZ5->ZZ5_DATA >= mv_par03 .And. ZZ5->ZZ5_DATA <= mv_par04
	//If ZZ5->ZZ5_TURNO >= mv_par05 .And. ZZ5->ZZ5_TURNO <= mv_par06
	If !Empty(VZZ5->ZZ5_FLAG) .And. mv_par07 == 1
		DbSkip()
		Loop
	ElseIf Empty(VZZ5->ZZ5_FLAG) .And. mv_par07 == 2
		DbSkip()
		Loop
	Endif
	*--*
	fCabec()
	*--*
	aProd:={}
	For I := 1 to 12
		AADD(aProd,0)
	Next
	*--*
	dbSelectArea("SH1")
	If DbSeek(xFilial("SH1")+VZZ5->ZZ5_MAQ)
		If SH1->H1_LINHAPR=="100"  //SHELL
			*--* inicial
			@ li,000 PSAY "00"
			@ li,005 PSAY VZZ5->ZZ5_APINIC PICTURE "@E 9999999999"
			@ li,033 PSay "No. DE GOLPES NO INICIO DO TURNO             "
			@ li,084 PSAY VZZ5->ZZ5_BOBNI
			@ li,100 PSAY VZZ5->ZZ5_PSBBI PICTURE "@E 9999999999"
			li:=li+1
			*--* 1o.Apontamento
			@ li,000 PSAY "01"
			@ li,005 PSAY VZZ5->ZZ5_APNT1 PICTURE "@E 9999999999"
			@ li,016 PSAY VZZ5->ZZ5_QUEB1 PICTURE "@E 9999999999"
			@ li,028 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT1==0 .Or. VZZ5->ZZ5_APNT1==VZZ5->ZZ5_APINIC,0,IIF(VZZ5->ZZ5_QUEBIN>0 .OR. VZZ5->ZZ5_APNT1<=VZZ5->ZZ5_APINIC,(VZZ5->ZZ5_APNT1-VZZ5->ZZ5_QUEBIN+VZZ5->ZZ5_QUEB1),(VZZ5->ZZ5_APNT1-VZZ5->ZZ5_APINIC+VZZ5->ZZ5_QUEB1)))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,033 PSAY VZZ5->ZZ5_COM1
			@ li,084 PSAY VZZ5->ZZ5_BOBN1
			@ li,100 PSAY VZZ5->ZZ5_PSBB1 PICTURE "@E 9999999999"
			@ li,111 PSAY VZZ5->ZZ5_PSSB1 PICTURE  "@E 99999999.9"
			@ li,122 PSAY VZZ5->ZZ5_PSSP1 PICTURE  "@E 99999999.9"
			li:=li+1
			*--* 2o.Apontamento
			@ li,000 PSAY "02"
			@ li,005 PSAY VZZ5->ZZ5_APNT2 PICTURE  "@E 9999999999"
			@ li,016 PSAY VZZ5->ZZ5_QUEB2 PICTURE  "@E 9999999999"
			@ li,028 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT2==0 .Or. VZZ5->ZZ5_APNT2==VZZ5->ZZ5_APNT1,0,IIF(VZZ5->ZZ5_QUEB1>0 .OR. VZZ5->ZZ5_APNT2<=VZZ5->ZZ5_APNT1,(VZZ5->ZZ5_APNT2-VZZ5->ZZ5_QUEB1+VZZ5->ZZ5_QUEB2),(VZZ5->ZZ5_APNT2-VZZ5->ZZ5_APNT1+VZZ5->ZZ5_QUEB2)))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,033 PSAY VZZ5->ZZ5_COM2
			@ li,084 PSAY VZZ5->ZZ5_BOBN2
			@ li,100 PSAY VZZ5->ZZ5_PSBB2 PICTURE  "@E 9999999999"
			@ li,111 PSAY VZZ5->ZZ5_PSSB2 PICTURE  "@E 99999999.9"
			@ li,122 PSAY VZZ5->ZZ5_PSSP2 PICTURE  "@E 99999999.9"
			li:=li+1
			*--* 3o.Apontamento
			@ li,000 PSAY "03"
			@ li,005 PSAY VZZ5->ZZ5_APNT3 PICTURE  "@E 9999999999"
			@ li,016 PSAY VZZ5->ZZ5_QUEB3 PICTURE  "@E 9999999999"
			@ li,028 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT3==0 .Or. VZZ5->ZZ5_APNT3==VZZ5->ZZ5_APNT2,0,IIF(VZZ5->ZZ5_QUEB2>0 .OR. VZZ5->ZZ5_APNT3<=VZZ5->ZZ5_APNT2,(VZZ5->ZZ5_APNT3-VZZ5->ZZ5_QUEB2+VZZ5->ZZ5_QUEB3),(VZZ5->ZZ5_APNT3-VZZ5->ZZ5_APNT2+VZZ5->ZZ5_QUEB3)))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,033 PSAY VZZ5->ZZ5_COM3
			@ li,084 PSAY VZZ5->ZZ5_BOBN3
			@ li,100 PSAY VZZ5->ZZ5_PSBB3 PICTURE  "@E 9999999999"
			@ li,111 PSAY VZZ5->ZZ5_PSSB3 PICTURE  "@E 99999999.9"
			@ li,122 PSAY VZZ5->ZZ5_PSSP3 PICTURE  "@E 99999999.9"
			li:=li+1
			*--* 4o.Apontamento
			@ li,000 PSAY "04"
			@ li,005 PSAY VZZ5->ZZ5_APNT4 PICTURE  "@E 9999999999"
			@ li,016 PSAY VZZ5->ZZ5_QUEB4 PICTURE  "@E 9999999999"
			@ li,028 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT4==0 .Or. VZZ5->ZZ5_APNT4==VZZ5->ZZ5_APNT3,0,IIF(VZZ5->ZZ5_QUEB3>0 .OR. VZZ5->ZZ5_APNT4<=VZZ5->ZZ5_APNT3,(VZZ5->ZZ5_APNT4-VZZ5->ZZ5_QUEB3+VZZ5->ZZ5_QUEB4),(VZZ5->ZZ5_APNT4-VZZ5->ZZ5_APNT3+VZZ5->ZZ5_QUEB4)))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,033 PSAY VZZ5->ZZ5_COM4
			@ li,084 PSAY VZZ5->ZZ5_BOBN4
			@ li,100 PSAY VZZ5->ZZ5_PSBB4 PICTURE  "@E 9999999999"
			@ li,111 PSAY VZZ5->ZZ5_PSSB4 PICTURE  "@E 99999999.9"
			@ li,122 PSAY VZZ5->ZZ5_PSSP4 PICTURE  "@E 99999999.9"
			li:=li+1
			*--* 5o.Apontamento
			@ li,000 PSAY "05"
			@ li,005 PSAY VZZ5->ZZ5_APNT5 PICTURE  "@E 9999999999"
			@ li,016 PSAY VZZ5->ZZ5_QUEB5 PICTURE  "@E 9999999999"
			@ li,028 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT5==0 .Or. VZZ5->ZZ5_APNT5==VZZ5->ZZ5_APNT4,0,IIF(VZZ5->ZZ5_QUEB4>0 .OR. VZZ5->ZZ5_APNT5<=VZZ5->ZZ5_APNT4,(VZZ5->ZZ5_APNT5-VZZ5->ZZ5_QUEB4+VZZ5->ZZ5_QUEB5),(VZZ5->ZZ5_APNT5-VZZ5->ZZ5_APNT4+VZZ5->ZZ5_QUEB5)))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,033 PSAY VZZ5->ZZ5_COM5
			@ li,084 PSAY VZZ5->ZZ5_BOBN5
			@ li,100 PSAY VZZ5->ZZ5_PSBB5 PICTURE  "@E 9999999999"
			@ li,111 PSAY VZZ5->ZZ5_PSSB5 PICTURE  "@E 99999999.9"
			@ li,122 PSAY VZZ5->ZZ5_PSSP5 PICTURE  "@E 99999999.9"
			li:=li+1
			*--* 6o.Apontamento
			@ li,000 PSAY "06"
			@ li,005 PSAY VZZ5->ZZ5_APNT6 PICTURE  "@E 9999999999"
			@ li,016 PSAY VZZ5->ZZ5_QUEB6 PICTURE  "@E 9999999999"
			@ li,028 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT6==0 .Or. VZZ5->ZZ5_APNT6==VZZ5->ZZ5_APNT5,0,IIF(VZZ5->ZZ5_QUEB5>0 .OR. VZZ5->ZZ5_APNT6<=VZZ5->ZZ5_APNT5,(VZZ5->ZZ5_APNT6-VZZ5->ZZ5_QUEB5+VZZ5->ZZ5_QUEB6),(VZZ5->ZZ5_APNT6-VZZ5->ZZ5_APNT5+VZZ5->ZZ5_QUEB6)))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,033 PSAY VZZ5->ZZ5_COM6
			@ li,084 PSAY VZZ5->ZZ5_BOBN6
			@ li,100 PSAY VZZ5->ZZ5_PSBB6 PICTURE  "@E 9999999999"
			@ li,111 PSAY VZZ5->ZZ5_PSSB6 PICTURE  "@E 99999999.9"
			@ li,122 PSAY VZZ5->ZZ5_PSSP6 PICTURE  "@E 99999999.9"
			li:=li+1
			*--* 7o.Apontamento
			@ li,000 PSAY "07"
			@ li,005 PSAY VZZ5->ZZ5_APNT7 PICTURE  "@E 9999999999"
			@ li,016 PSAY VZZ5->ZZ5_QUEB7 PICTURE  "@E 9999999999"
			@ li,028 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT7==0 .Or. VZZ5->ZZ5_APNT7==VZZ5->ZZ5_APNT6,0,IIF(VZZ5->ZZ5_QUEB6>0 .OR. VZZ5->ZZ5_APNT7<=VZZ5->ZZ5_APNT6,(VZZ5->ZZ5_APNT7-VZZ5->ZZ5_QUEB6+VZZ5->ZZ5_QUEB7),(VZZ5->ZZ5_APNT7-VZZ5->ZZ5_APNT6+VZZ5->ZZ5_QUEB7)))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,033 PSAY VZZ5->ZZ5_COM7
			@ li,084 PSAY VZZ5->ZZ5_BOBN7
			@ li,100 PSAY VZZ5->ZZ5_PSBB7 PICTURE  "@E 9999999999"
			@ li,111 PSAY VZZ5->ZZ5_PSSB7 PICTURE  "@E 99999999.9"
			@ li,122 PSAY VZZ5->ZZ5_PSSP7 PICTURE  "@E 99999999.9"
			li:=li+1
			*--* 8o.Apontamento
			@ li,000 PSAY "08"
			@ li,005 PSAY VZZ5->ZZ5_APNT8 PICTURE  "@E 9999999999"
			@ li,016 PSAY VZZ5->ZZ5_QUEB8 PICTURE  "@E 9999999999"
			@ li,028 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT8==0 .Or. VZZ5->ZZ5_APNT8==VZZ5->ZZ5_APNT7,0,IIF(VZZ5->ZZ5_QUEB7>0 .OR. VZZ5->ZZ5_APNT8<=VZZ5->ZZ5_APNT7,(VZZ5->ZZ5_APNT8-VZZ5->ZZ5_QUEB7+VZZ5->ZZ5_QUEB8),(VZZ5->ZZ5_APNT8-VZZ5->ZZ5_APNT7+VZZ5->ZZ5_QUEB8)))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,033 PSAY VZZ5->ZZ5_COM8
			@ li,084 PSAY VZZ5->ZZ5_BOBN8
			@ li,100 PSAY VZZ5->ZZ5_PSBB8 PICTURE  "@E 9999999999"
			@ li,111 PSAY VZZ5->ZZ5_PSSB8 PICTURE  "@E 99999999.9"
			@ li,122 PSAY VZZ5->ZZ5_PSSP8 PICTURE  "@E 99999999.9"
			li:=li+1
			*--* 9o.Apontamento
			@ li,000 PSAY "09"
			@ li,005 PSAY VZZ5->ZZ5_APNT9 PICTURE  "@E 9999999999"
			@ li,016 PSAY VZZ5->ZZ5_QUEB9 PICTURE  "@E 9999999999"
			@ li,028 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT9==0 .Or. VZZ5->ZZ5_APNT9==VZZ5->ZZ5_APNT8,0,IIF(VZZ5->ZZ5_QUEB8>0 .OR. VZZ5->ZZ5_APNT9<=VZZ5->ZZ5_APNT8,(VZZ5->ZZ5_APNT9-VZZ5->ZZ5_QUEB8+VZZ5->ZZ5_QUEB9),(VZZ5->ZZ5_APNT9-VZZ5->ZZ5_APNT8+VZZ5->ZZ5_QUEB9)))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,033 PSAY VZZ5->ZZ5_COM9
			@ li,084 PSAY VZZ5->ZZ5_BOBN9
			@ li,100 PSAY VZZ5->ZZ5_PSBB9 PICTURE  "@E 9999999999"
			@ li,111 PSAY VZZ5->ZZ5_PSSB9 PICTURE  "@E 99999999.9"
			@ li,122 PSAY VZZ5->ZZ5_PSSP9 PICTURE  "@E 99999999.9"
			li:=li+1
			*--* 10o.Apontamento
			@ li,000 PSAY "10"
			@ li,005 PSAY VZZ5->ZZ5_APNT10 PICTURE  "@E 9999999999"
			@ li,016 PSAY VZZ5->ZZ5_QUEB10 PICTURE  "@E 9999999999"
			@ li,028 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT10==0 .Or. VZZ5->ZZ5_APNT10==VZZ5->ZZ5_APNT9,0,IIF(VZZ5->ZZ5_QUEB9>0 .OR. VZZ5->ZZ5_APNT10<=VZZ5->ZZ5_APNT9,(VZZ5->ZZ5_APNT10-VZZ5->ZZ5_QUEB9+VZZ5->ZZ5_QUEB10),(VZZ5->ZZ5_APNT10-VZZ5->ZZ5_APNT9+VZZ5->ZZ5_QUEB10)))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,033 PSAY VZZ5->ZZ5_COM10
			@ li,084 PSAY VZZ5->ZZ5_BOBN10
			@ li,100 PSAY VZZ5->ZZ5_PSBB10 PICTURE  "@E 9999999999"
			@ li,111 PSAY VZZ5->ZZ5_PSSB10 PICTURE  "@E 99999999.9"
			@ li,122 PSAY VZZ5->ZZ5_PSSP10 PICTURE  "@E 99999999.9"
			li:=li+1
			*--* 11o.Apontamento
			@ li,000 PSAY "11"
			@ li,005 PSAY VZZ5->ZZ5_APNT11 PICTURE  "@E 9999999999"
			@ li,016 PSAY VZZ5->ZZ5_QUEB11 PICTURE  "@E 9999999999"
			@ li,028 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT11==0 .Or. VZZ5->ZZ5_APNT11==VZZ5->ZZ5_APNT10,0,IIF(VZZ5->ZZ5_QUEB10>0 .OR. VZZ5->ZZ5_APNT11<=VZZ5->ZZ5_APNT10,(VZZ5->ZZ5_APNT11-VZZ5->ZZ5_QUEB10+VZZ5->ZZ5_QUEB11),(VZZ5->ZZ5_APNT11-VZZ5->ZZ5_APNT10+VZZ5->ZZ5_QUEB11)))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,033 PSAY VZZ5->ZZ5_COM11
			@ li,084 PSAY VZZ5->ZZ5_BOBN11
			@ li,100 PSAY VZZ5->ZZ5_PSBB11 PICTURE  "@E 9999999999"
			@ li,111 PSAY VZZ5->ZZ5_PSSB11 PICTURE  "@E 99999999.9"
			@ li,122 PSAY VZZ5->ZZ5_PSSP11 PICTURE  "@E 99999999.9"
			li:=li+1
			*--* 12o.Apontamento
			@ li,000 PSAY "12"
			@ li,005 PSAY VZZ5->ZZ5_APNT12 PICTURE  "@E 9999999999"
			@ li,016 PSAY VZZ5->ZZ5_QUEB12 PICTURE  "@E 9999999999"
			@ li,028 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT12==0 .Or. VZZ5->ZZ5_APNT12==VZZ5->ZZ5_APNT11,0,IIF(VZZ5->ZZ5_QUEB11>0 .OR. VZZ5->ZZ5_APNT12<=VZZ5->ZZ5_APNT11,(VZZ5->ZZ5_APNT12-VZZ5->ZZ5_QUEB11+VZZ5->ZZ5_QUEB12),(VZZ5->ZZ5_APNT12-VZZ5->ZZ5_APNT11+VZZ5->ZZ5_QUEB12)))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,033 PSAY VZZ5->ZZ5_COM12
			@ li,084 PSAY VZZ5->ZZ5_BOBN12
			@ li,100 PSAY VZZ5->ZZ5_PSBB12 PICTURE  "@E 9999999999"
			@ li,111 PSAY VZZ5->ZZ5_PSSB12 PICTURE  "@E 99999999.9"
			@ li,122 PSAY VZZ5->ZZ5_PSSP12 PICTURE  "@E 99999999.9"
			li:=li+1
			@ li,000 PSAY "ออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออ"
			li:=li+2
			*--*
			aProd[1] :=ROUND(((IIF(VZZ5->ZZ5_APNT1 ==0 .Or. VZZ5->ZZ5_APNT1 ==VZZ5->ZZ5_APINIC,0,IIF(VZZ5->ZZ5_QUEBIN>0  .OR. VZZ5->ZZ5_APNT1 <=VZZ5->ZZ5_APINIC,(VZZ5->ZZ5_APNT1 -VZZ5->ZZ5_QUEBIN+VZZ5->ZZ5_QUEB1) ,(VZZ5->ZZ5_APNT1 -VZZ5->ZZ5_APINIC+VZZ5->ZZ5_QUEB1))))*23),0)
			aProd[2] :=ROUND(((IIF(VZZ5->ZZ5_APNT2 ==0 .Or. VZZ5->ZZ5_APNT2 ==VZZ5->ZZ5_APNT1 ,0,IIF(VZZ5->ZZ5_QUEB1>0    .OR. VZZ5->ZZ5_APNT2 <=VZZ5->ZZ5_APNT1 ,(VZZ5->ZZ5_APNT2 -VZZ5->ZZ5_QUEB1 +VZZ5->ZZ5_QUEB2) ,(VZZ5->ZZ5_APNT2 -VZZ5->ZZ5_APNT1 +VZZ5->ZZ5_QUEB2))))*23),0)
			aProd[3] :=ROUND(((IIF(VZZ5->ZZ5_APNT3 ==0 .Or. VZZ5->ZZ5_APNT3 ==VZZ5->ZZ5_APNT2 ,0,IIF(VZZ5->ZZ5_QUEB2>0    .OR. VZZ5->ZZ5_APNT3 <=VZZ5->ZZ5_APNT2 ,(VZZ5->ZZ5_APNT3 -VZZ5->ZZ5_QUEB2 +VZZ5->ZZ5_QUEB3) ,(VZZ5->ZZ5_APNT3 -VZZ5->ZZ5_APNT2 +VZZ5->ZZ5_QUEB3))))*23),0)
			aProd[4] :=ROUND(((IIF(VZZ5->ZZ5_APNT4 ==0 .Or. VZZ5->ZZ5_APNT4 ==VZZ5->ZZ5_APNT3 ,0,IIF(VZZ5->ZZ5_QUEB3>0    .OR. VZZ5->ZZ5_APNT4 <=VZZ5->ZZ5_APNT3 ,(VZZ5->ZZ5_APNT4 -VZZ5->ZZ5_QUEB3 +VZZ5->ZZ5_QUEB4) ,(VZZ5->ZZ5_APNT4 -VZZ5->ZZ5_APNT3 +VZZ5->ZZ5_QUEB4))))*23),0)
			aProd[5] :=ROUND(((IIF(VZZ5->ZZ5_APNT5 ==0 .Or. VZZ5->ZZ5_APNT5 ==VZZ5->ZZ5_APNT4 ,0,IIF(VZZ5->ZZ5_QUEB4>0    .OR. VZZ5->ZZ5_APNT5 <=VZZ5->ZZ5_APNT4 ,(VZZ5->ZZ5_APNT5 -VZZ5->ZZ5_QUEB4 +VZZ5->ZZ5_QUEB5) ,(VZZ5->ZZ5_APNT5 -VZZ5->ZZ5_APNT4 +VZZ5->ZZ5_QUEB5))))*23),0)
			aProd[6] :=ROUND(((IIF(VZZ5->ZZ5_APNT6 ==0 .Or. VZZ5->ZZ5_APNT6 ==VZZ5->ZZ5_APNT5 ,0,IIF(VZZ5->ZZ5_QUEB5>0    .OR. VZZ5->ZZ5_APNT6 <=VZZ5->ZZ5_APNT5 ,(VZZ5->ZZ5_APNT6 -VZZ5->ZZ5_QUEB5 +VZZ5->ZZ5_QUEB6) ,(VZZ5->ZZ5_APNT6 -VZZ5->ZZ5_APNT5 +VZZ5->ZZ5_QUEB6))))*23),0)
			aProd[7] :=ROUND(((IIF(VZZ5->ZZ5_APNT7 ==0 .Or. VZZ5->ZZ5_APNT7 ==VZZ5->ZZ5_APNT6 ,0,IIF(VZZ5->ZZ5_QUEB6>0    .OR. VZZ5->ZZ5_APNT7 <=VZZ5->ZZ5_APNT6 ,(VZZ5->ZZ5_APNT7 -VZZ5->ZZ5_QUEB6 +VZZ5->ZZ5_QUEB7) ,(VZZ5->ZZ5_APNT7 -VZZ5->ZZ5_APNT6 +VZZ5->ZZ5_QUEB7))))*23),0)
			aProd[8] :=ROUND(((IIF(VZZ5->ZZ5_APNT8 ==0 .Or. VZZ5->ZZ5_APNT8 ==VZZ5->ZZ5_APNT7 ,0,IIF(VZZ5->ZZ5_QUEB7>0    .OR. VZZ5->ZZ5_APNT8 <=VZZ5->ZZ5_APNT7 ,(VZZ5->ZZ5_APNT8 -VZZ5->ZZ5_QUEB7 +VZZ5->ZZ5_QUEB8) ,(VZZ5->ZZ5_APNT8 -VZZ5->ZZ5_APNT7 +VZZ5->ZZ5_QUEB8))))*23),0)
			aProd[9] :=ROUND(((IIF(VZZ5->ZZ5_APNT9 ==0 .Or. VZZ5->ZZ5_APNT9 ==VZZ5->ZZ5_APNT8 ,0,IIF(VZZ5->ZZ5_QUEB8>0    .OR. VZZ5->ZZ5_APNT9 <=VZZ5->ZZ5_APNT8 ,(VZZ5->ZZ5_APNT9 -VZZ5->ZZ5_QUEB8 +VZZ5->ZZ5_QUEB9) ,(VZZ5->ZZ5_APNT9 -VZZ5->ZZ5_APNT8 +VZZ5->ZZ5_QUEB9))))*23),0)
			aProd[10]:=ROUND(((IIF(VZZ5->ZZ5_APNT10==0 .Or. VZZ5->ZZ5_APNT10==VZZ5->ZZ5_APNT9 ,0,IIF(VZZ5->ZZ5_QUEB9>0   .OR. VZZ5->ZZ5_APNT10<=VZZ5->ZZ5_APNT9 ,(VZZ5->ZZ5_APNT10-VZZ5->ZZ5_QUEB9 +VZZ5->ZZ5_QUEB10),(VZZ5->ZZ5_APNT10-VZZ5->ZZ5_APNT9 +VZZ5->ZZ5_QUEB10))))*23),0)
			aProd[11]:=ROUND(((IIF(VZZ5->ZZ5_APNT11==0 .Or. VZZ5->ZZ5_APNT11==VZZ5->ZZ5_APNT10,0,IIF(VZZ5->ZZ5_QUEB10>0 .OR. VZZ5->ZZ5_APNT11<=VZZ5->ZZ5_APNT10,(VZZ5->ZZ5_APNT11-VZZ5->ZZ5_QUEB10+VZZ5->ZZ5_QUEB11),(VZZ5->ZZ5_APNT11-VZZ5->ZZ5_APNT10+VZZ5->ZZ5_QUEB11))))*23),0)
			aProd[12]:=ROUND(((IIF(VZZ5->ZZ5_APNT12==0 .Or. VZZ5->ZZ5_APNT12==VZZ5->ZZ5_APNT11,0,IIF(VZZ5->ZZ5_QUEB11>0 .OR. VZZ5->ZZ5_APNT12<=VZZ5->ZZ5_APNT11,(VZZ5->ZZ5_APNT12-VZZ5->ZZ5_QUEB11+VZZ5->ZZ5_QUEB12),(VZZ5->ZZ5_APNT12-VZZ5->ZZ5_APNT11+VZZ5->ZZ5_QUEB12))))*23),0)
			*--*
			nFlag := 0
			nProd :=0
			For I:=1 To 12
				nProd := nProd+aProd[I]
				If !Empty(aProd[I])
					nFlag := nFlag + 1
				Endif
			Next
			nEfic := (nProd/((VZZ5->ZZ5_META*nFlag)*23))*100
			*--*
			@ li,000 PSAY "Peso Total de Sucata Bobina: "+TRANSFORM(VZZ5->ZZ5_PSSB1+VZZ5->ZZ5_PSSB2+VZZ5->ZZ5_PSSB3+VZZ5->ZZ5_PSSB4+VZZ5->ZZ5_PSSB5+VZZ5->ZZ5_PSSB6+VZZ5->ZZ5_PSSB7+VZZ5->ZZ5_PSSB8+VZZ5->ZZ5_PSSB9+VZZ5->ZZ5_PSSB10+VZZ5->ZZ5_PSSB11+VZZ5->ZZ5_PSSB12,"@E 99999999.9")+" Kg "
			li:=li+1
			@ li,000 PSAY "Peso Total de Sucata Shells: "+TRANSFORM(VZZ5->ZZ5_PSSP1+VZZ5->ZZ5_PSSP2+VZZ5->ZZ5_PSSP3+VZZ5->ZZ5_PSSP4+VZZ5->ZZ5_PSSP5+VZZ5->ZZ5_PSSP6+VZZ5->ZZ5_PSSP7+VZZ5->ZZ5_PSSP8+VZZ5->ZZ5_PSSP9+VZZ5->ZZ5_PSSP10+VZZ5->ZZ5_PSSP11+VZZ5->ZZ5_PSSP12,"@E 99999999.9")+" Kg"
			li:=li+1
			@ li,000 PSAY "Producao Total Shells: "+TRANSFORM(nProd,"@E 9999,999,999,999")+"   Eficiencia Maquina: "+TRANSFORM(nEfic,"999")+"%"
			*--*
			// Eject
			*--*
		ElseIf SH1->H1_LINHAPR=="200" //LINER
			*--* 1o.Apontamento
			@ li,000 PSAY "01"
			@ li,005 PSAY VZZ5->ZZ5_APNT1 PICTURE  "@E 9999999999"
			@ li,018 PSAY VZZ5->ZZ5_REJ1  PICTURE  "@E 9999999"
			@ li,028 PSAY VZZ5->ZZ5_NPRO1 PICTURE  "@E 9999999"
			@ li,036 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT1==0,0,(VZZ5->ZZ5_APNT1-VZZ5->ZZ5_APINIC))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,041 PSAY VZZ5->ZZ5_PSTP1 PICTURE  "@E 99999999.9"
			@ li,052 PSAY VZZ5->ZZ5_COM1
			li:=li+1
			*--* 2o.Apontamento
			@ li,000 PSAY "02"
			@ li,005 PSAY VZZ5->ZZ5_APNT2 PICTURE  "@E 9999999999"
			@ li,018 PSAY VZZ5->ZZ5_REJ2  PICTURE  "@E 9999999"
			@ li,028 PSAY VZZ5->ZZ5_NPRO2 PICTURE  "@E 9999999"
			@ li,036 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT2==0,0,(VZZ5->ZZ5_APNT2-VZZ5->ZZ5_APNT1))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,041 PSAY VZZ5->ZZ5_PSTP2 PICTURE  "@E 99999999.9"
			@ li,052 PSAY VZZ5->ZZ5_COM2
			li:=li+1
			*--* 3o.Apontamento
			@ li,000 PSAY "03"
			@ li,005 PSAY VZZ5->ZZ5_APNT3 PICTURE  "@E 9999999999"
			@ li,018 PSAY VZZ5->ZZ5_REJ3  PICTURE  "@E 9999999"
			@ li,028 PSAY VZZ5->ZZ5_NPRO3 PICTURE  "@E 9999999"
			@ li,036 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT3==0,0,(VZZ5->ZZ5_APNT3-VZZ5->ZZ5_APNT2))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,041 PSAY VZZ5->ZZ5_PSTP3 PICTURE  "@E 99999999.9"
			@ li,052 PSAY VZZ5->ZZ5_COM3
			li:=li+1
			*--* 4o.Apontamento
			@ li,000 PSAY "04"
			@ li,005 PSAY VZZ5->ZZ5_APNT4 PICTURE  "@E 9999999999"
			@ li,018 PSAY VZZ5->ZZ5_REJ4  PICTURE  "@E 9999999"
			@ li,028 PSAY VZZ5->ZZ5_NPRO4 PICTURE  "@E 9999999"
			@ li,036 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT4==0,0,(VZZ5->ZZ5_APNT4-VZZ5->ZZ5_APNT3))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,041 PSAY VZZ5->ZZ5_PSTP4 PICTURE  "@E 99999999.9"
			@ li,052 PSAY VZZ5->ZZ5_COM4
			li:=li+1
			*--* 5o.Apontamento
			@ li,000 PSAY "05"
			@ li,005 PSAY VZZ5->ZZ5_APNT5 PICTURE  "@E 9999999999"
			@ li,018 PSAY VZZ5->ZZ5_REJ5  PICTURE  "@E 9999999"
			@ li,028 PSAY VZZ5->ZZ5_NPRO5 PICTURE  "@E 9999999"
			@ li,036 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT5==0,0,(VZZ5->ZZ5_APNT5-VZZ5->ZZ5_APNT4))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,041 PSAY VZZ5->ZZ5_PSTP5 PICTURE  "@E 99999999.9"
			@ li,052 PSAY VZZ5->ZZ5_COM5
			li:=li+1
			*--* 6o.Apontamento
			@ li,000 PSAY "06"
			@ li,005 PSAY VZZ5->ZZ5_APNT6 PICTURE  "@E 9999999999"
			@ li,018 PSAY VZZ5->ZZ5_REJ6  PICTURE  "@E 9999999"
			@ li,028 PSAY VZZ5->ZZ5_NPRO6 PICTURE  "@E 9999999"
			@ li,036 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT6==0,0,(VZZ5->ZZ5_APNT6-VZZ5->ZZ5_APNT5))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,041 PSAY VZZ5->ZZ5_PSTP6 PICTURE  "@E 99999999.9"
			@ li,052 PSAY VZZ5->ZZ5_COM6
			li:=li+1
			*--* 7o.Apontamento
			@ li,000 PSAY "07"
			@ li,005 PSAY VZZ5->ZZ5_APNT7 PICTURE  "@E 9999999999"
			@ li,018 PSAY VZZ5->ZZ5_REJ7  PICTURE  "@E 9999999"
			@ li,028 PSAY VZZ5->ZZ5_NPRO7 PICTURE  "@E 9999999"
			@ li,036 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT7==0,0,(VZZ5->ZZ5_APNT7-VZZ5->ZZ5_APNT6))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,041 PSAY VZZ5->ZZ5_PSTP7 PICTURE  "@E 99999999.9"
			@ li,052 PSAY VZZ5->ZZ5_COM7
			li:=li+1
			*--* 8o.Apontamento
			@ li,000 PSAY "08"
			@ li,005 PSAY VZZ5->ZZ5_APNT8 PICTURE  "@E 9999999999"
			@ li,018 PSAY VZZ5->ZZ5_REJ8  PICTURE  "@E 9999999"
			@ li,028 PSAY VZZ5->ZZ5_NPRO8 PICTURE  "@E 9999999"
			@ li,036 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT8==0,0,(VZZ5->ZZ5_APNT8-VZZ5->ZZ5_APNT7))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,041 PSAY VZZ5->ZZ5_PSTP8 PICTURE  "@E 99999999.9"
			@ li,052 PSAY VZZ5->ZZ5_COM8
			li:=li+1
			*--* 9o.Apontamento
			@ li,000 PSAY "09"
			@ li,005 PSAY VZZ5->ZZ5_APNT9 PICTURE  "@E 9999999999"
			@ li,018 PSAY VZZ5->ZZ5_REJ9  PICTURE  "@E 9999999"
			@ li,028 PSAY VZZ5->ZZ5_NPRO9 PICTURE  "@E 9999999"
			@ li,036 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT9==0,0,(VZZ5->ZZ5_APNT9-VZZ5->ZZ5_APNT8))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,041 PSAY VZZ5->ZZ5_PSTP9 PICTURE  "@E 99999999.9"
			@ li,052 PSAY VZZ5->ZZ5_COM9
			li:=li+1
			*--* 10o.Apontamento
			@ li,000 PSAY "10"
			@ li,005 PSAY VZZ5->ZZ5_APNT10 PICTURE  "@E 9999999999"
			@ li,018 PSAY VZZ5->ZZ5_REJ10  PICTURE  "@E 9999999"
			@ li,028 PSAY VZZ5->ZZ5_NPRO10 PICTURE  "@E 9999999"
			@ li,036 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT10==0,0,(VZZ5->ZZ5_APNT10-VZZ5->ZZ5_APNT9))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,041 PSAY VZZ5->ZZ5_PSTP10 PICTURE  "@E 99999999.9"
			@ li,052 PSAY VZZ5->ZZ5_COM10
			li:=li+1
			*--* 11o.Apontamento
			@ li,000 PSAY "11"
			@ li,005 PSAY VZZ5->ZZ5_APNT11 PICTURE  "@E 9999999999"
			@ li,018 PSAY VZZ5->ZZ5_REJ11  PICTURE  "@E 9999999"
			@ li,028 PSAY VZZ5->ZZ5_NPRO11 PICTURE  "@E 9999999"
			@ li,036 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT11==0,0,(VZZ5->ZZ5_APNT11-VZZ5->ZZ5_APNT10))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,041 PSAY VZZ5->ZZ5_PSTP11 PICTURE  "@E 99999999.9"
			@ li,052 PSAY VZZ5->ZZ5_COM11
			li:=li+1
			*--* 12o.Apontamento
			@ li,000 PSAY "12"
			@ li,005 PSAY VZZ5->ZZ5_APNT12 PICTURE  "@E 9999999999"
			@ li,018 PSAY VZZ5->ZZ5_REJ12  PICTURE  "@E 9999999"
			@ li,028 PSAY VZZ5->ZZ5_NPRO12 PICTURE  "@E 9999999"
			@ li,036 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT12==0,0,(VZZ5->ZZ5_APNT12-VZZ5->ZZ5_APNT11))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,041 PSAY VZZ5->ZZ5_PSTP12 PICTURE  "@E 99999999.9"
			@ li,052 PSAY VZZ5->ZZ5_COM12
			li:=li+1
			@ li,000 PSAY "ออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออ"
			li:=li+2
			*--*
			aProd[1] :=ROUND(IIF(VZZ5->ZZ5_APNT1==0,0,(VZZ5->ZZ5_APNT1-VZZ5->ZZ5_APINIC)),0)
			aProd[2] :=ROUND(IIF(VZZ5->ZZ5_APNT2==0,0,(VZZ5->ZZ5_APNT2-VZZ5->ZZ5_APNT1)),0)
			aProd[3] :=ROUND(IIF(VZZ5->ZZ5_APNT3==0,0,(VZZ5->ZZ5_APNT3-VZZ5->ZZ5_APNT2)),0)
			aProd[4] :=ROUND(IIF(VZZ5->ZZ5_APNT4==0,0,(VZZ5->ZZ5_APNT4-VZZ5->ZZ5_APNT3)),0)
			aProd[5] :=ROUND(IIF(VZZ5->ZZ5_APNT5==0,0,(VZZ5->ZZ5_APNT5-VZZ5->ZZ5_APNT4)),0)
			aProd[6] :=ROUND(IIF(VZZ5->ZZ5_APNT6==0,0,(VZZ5->ZZ5_APNT6-VZZ5->ZZ5_APNT5)),0)
			aProd[7] :=ROUND(IIF(VZZ5->ZZ5_APNT7==0,0,(VZZ5->ZZ5_APNT7-VZZ5->ZZ5_APNT6)),0)
			aProd[8] :=ROUND(IIF(VZZ5->ZZ5_APNT8==0,0,(VZZ5->ZZ5_APNT8-VZZ5->ZZ5_APNT7)),0)
			aProd[9] :=ROUND(IIF(VZZ5->ZZ5_APNT9==0,0,(VZZ5->ZZ5_APNT9-VZZ5->ZZ5_APNT8)),0)
			aProd[10]:=ROUND(IIF(VZZ5->ZZ5_APNT10==0,0,(VZZ5->ZZ5_APNT10-VZZ5->ZZ5_APNT9)),0)
			aProd[11]:=ROUND(IIF(VZZ5->ZZ5_APNT11==0,0,(VZZ5->ZZ5_APNT11-VZZ5->ZZ5_APNT10)),0)
			aProd[12]:=ROUND(IIF(VZZ5->ZZ5_APNT12==0,0,(VZZ5->ZZ5_APNT12-VZZ5->ZZ5_APNT11)),0)
			*--*
			nFlag := 0
			nProd :=0
			For I:=1 To 12
				nProd := nProd+aProd[I]
				If !Empty(aProd[I])
					nFlag := nFlag + 1
				Endif
			Next
			nEfic := (nProd/(VZZ5->ZZ5_META*nFlag))*100
			*--*
			@ li,000 PSAY "No. Lote de Compound                       : "+VZZ5->ZZ5_VEDLOT
			li:=li+1
			@ li,000 PSAY "Peso Total de Sucata de Shells com Compound: "+TRANSFORM(VZZ5->ZZ5_PSSB1+VZZ5->ZZ5_PSTP2+VZZ5->ZZ5_PSTP3+VZZ5->ZZ5_PSTP4+VZZ5->ZZ5_PSTP5+VZZ5->ZZ5_PSTP6+VZZ5->ZZ5_PSTP7+VZZ5->ZZ5_PSTP8+VZZ5->ZZ5_PSTP9+VZZ5->ZZ5_PSTP10+VZZ5->ZZ5_PSTP11+VZZ5->ZZ5_PSTP12,"@E 99999999.9")+" Kg "
			li:=li+1
			@ li,000 PSAY "Producao Total Shells com Compound         : "+TRANSFORM(nProd,"@E 9999,999,999,999")+"   Eficiencia Maquina: "+TRANSFORM(nEfic,"999")+"%"
			*--*
			//Eject
			*--*
		ElseIf SH1->H1_LINHAPR=="300"  //CONVERSION
			*--* 1o.Apontamento
			@ li,000 PSAY "01"
			@ li,005 PSAY VZZ5->ZZ5_APNT1 PICTURE  "@E 9999999999"
			@ li,016 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT1==0,0,(VZZ5->ZZ5_APNT1-VZZ5->ZZ5_APINIC))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,021 PSAY VZZ5->ZZ5_BOBN1
			@ li,037 PSAY VZZ5->ZZ5_PSBB1 PICTURE  "@E 9999999999"
			@ li,048 PSAY VZZ5->ZZ5_PSSB1 PICTURE  "@E 99999999.9"
			@ li,059 PSAY VZZ5->ZZ5_PSSP1 PICTURE  "@E 99999999.9"
			@ li,070 PSAY VZZ5->ZZ5_COM1
			li:=li+1
			*--* 2o.Apontamento
			@ li,000 PSAY "02"
			@ li,005 PSAY VZZ5->ZZ5_APNT2 PICTURE  "@E 9999999999"
			@ li,016 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT2==0,0,(VZZ5->ZZ5_APNT2-VZZ5->ZZ5_APNT1))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,021 PSAY VZZ5->ZZ5_BOBN2
			@ li,037 PSAY VZZ5->ZZ5_PSBB2 PICTURE  "@E 9999999999"
			@ li,048 PSAY VZZ5->ZZ5_PSSB2 PICTURE  "@E 99999999.9"
			@ li,059 PSAY VZZ5->ZZ5_PSSP2 PICTURE  "@E 99999999.9"
			@ li,070 PSAY VZZ5->ZZ5_COM2
			li:=li+1
			*--* 3o.Apontamento
			@ li,000 PSAY "03"
			@ li,005 PSAY VZZ5->ZZ5_APNT3 PICTURE  "@E 9999999999"
			@ li,016 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT3==0,0,(VZZ5->ZZ5_APNT3-VZZ5->ZZ5_APNT2))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,021 PSAY VZZ5->ZZ5_BOBN3
			@ li,037 PSAY VZZ5->ZZ5_PSBB3 PICTURE  "@E 9999999999"
			@ li,048 PSAY VZZ5->ZZ5_PSSB3 PICTURE  "@E 99999999.9"
			@ li,059 PSAY VZZ5->ZZ5_PSSP3 PICTURE  "@E 99999999.9"
			@ li,070 PSAY VZZ5->ZZ5_COM3
			li:=li+1
			*--* 4o.Apontamento
			@ li,000 PSAY "04"
			@ li,005 PSAY VZZ5->ZZ5_APNT4 PICTURE  "@E 9999999999"
			@ li,016 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT4==0,0,(VZZ5->ZZ5_APNT4-VZZ5->ZZ5_APNT3))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,021 PSAY VZZ5->ZZ5_BOBN4
			@ li,037 PSAY VZZ5->ZZ5_PSBB4 PICTURE  "@E 9999999999"
			@ li,048 PSAY VZZ5->ZZ5_PSSB4 PICTURE  "@E 99999999.9"
			@ li,059 PSAY VZZ5->ZZ5_PSSP4 PICTURE  "@E 99999999.9"
			@ li,070 PSAY VZZ5->ZZ5_COM4
			li:=li+1
			*--* 5o.Apontamento
			@ li,000 PSAY "05"
			@ li,005 PSAY VZZ5->ZZ5_APNT5 PICTURE  "@E 9999999999"
			@ li,016 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT5==0,0,(VZZ5->ZZ5_APNT5-VZZ5->ZZ5_APNT4))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,021 PSAY VZZ5->ZZ5_BOBN5
			@ li,037 PSAY VZZ5->ZZ5_PSBB5 PICTURE  "@E 9999999999"
			@ li,048 PSAY VZZ5->ZZ5_PSSB5 PICTURE  "@E 99999999.9"
			@ li,059 PSAY VZZ5->ZZ5_PSSP5 PICTURE  "@E 99999999.9"
			@ li,070 PSAY VZZ5->ZZ5_COM5
			li:=li+1
			*--* 6o.Apontamento
			@ li,000 PSAY "06"
			@ li,005 PSAY VZZ5->ZZ5_APNT6 PICTURE  "@E 9999999999"
			@ li,016 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT6==0,0,(VZZ5->ZZ5_APNT6-VZZ5->ZZ5_APNT5))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,021 PSAY VZZ5->ZZ5_BOBN6
			@ li,037 PSAY VZZ5->ZZ5_PSBB6 PICTURE  "@E 9999999999"
			@ li,048 PSAY VZZ5->ZZ5_PSSB6 PICTURE  "@E 99999999.9"
			@ li,059 PSAY VZZ5->ZZ5_PSSP6 PICTURE  "@E 99999999.9"
			@ li,070 PSAY VZZ5->ZZ5_COM6
			li:=li+1
			*--* 7o.Apontamento
			@ li,000 PSAY "07"
			@ li,005 PSAY VZZ5->ZZ5_APNT7 PICTURE  "@E 9999999999"
			@ li,016 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT7==0,0,(VZZ5->ZZ5_APNT7-VZZ5->ZZ5_APNT6))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,021 PSAY VZZ5->ZZ5_BOBN7
			@ li,037 PSAY VZZ5->ZZ5_PSBB7 PICTURE  "@E 9999999999"
			@ li,048 PSAY VZZ5->ZZ5_PSSB7 PICTURE  "@E 99999999.9"
			@ li,059 PSAY VZZ5->ZZ5_PSSP7 PICTURE  "@E 99999999.9"
			@ li,070 PSAY VZZ5->ZZ5_COM7
			li:=li+1
			*--* 8o.Apontamento
			@ li,000 PSAY "08"
			@ li,005 PSAY VZZ5->ZZ5_APNT8 PICTURE  "@E 9999999999"
			@ li,016 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT8==0,0,(VZZ5->ZZ5_APNT8-VZZ5->ZZ5_APNT7))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,021 PSAY VZZ5->ZZ5_BOBN8
			@ li,037 PSAY VZZ5->ZZ5_PSBB8 PICTURE  "@E 9999999999"
			@ li,048 PSAY VZZ5->ZZ5_PSSB8 PICTURE  "@E 99999999.9"
			@ li,059 PSAY VZZ5->ZZ5_PSSP8 PICTURE  "@E 99999999.9"
			@ li,070 PSAY VZZ5->ZZ5_COM8
			li:=li+1
			*--* 9o.Apontamento
			@ li,000 PSAY "09"
			@ li,005 PSAY VZZ5->ZZ5_APNT9 PICTURE  "@E 9999999999"
			@ li,016 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT9==0,0,(VZZ5->ZZ5_APNT9-VZZ5->ZZ5_APNT8))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,021 PSAY VZZ5->ZZ5_BOBN9
			@ li,037 PSAY VZZ5->ZZ5_PSBB9 PICTURE  "@E 9999999999"
			@ li,048 PSAY VZZ5->ZZ5_PSSB9 PICTURE  "@E 99999999.9"
			@ li,059 PSAY VZZ5->ZZ5_PSSP9 PICTURE  "@E 99999999.9"
			@ li,070 PSAY VZZ5->ZZ5_COM9
			li:=li+1
			*--* 10o.Apontamento
			@ li,000 PSAY "10"
			@ li,005 PSAY VZZ5->ZZ5_APNT10 PICTURE  "@E 9999999999"
			@ li,016 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT10==0,0,(VZZ5->ZZ5_APNT10-VZZ5->ZZ5_APNT9))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,021 PSAY VZZ5->ZZ5_BOBN10
			@ li,037 PSAY VZZ5->ZZ5_PSBB10 PICTURE  "@E 9999999999"
			@ li,048 PSAY VZZ5->ZZ5_PSSB10 PICTURE  "@E 99999999.9"
			@ li,059 PSAY VZZ5->ZZ5_PSSP10 PICTURE  "@E 99999999.9"
			@ li,070 PSAY VZZ5->ZZ5_COM10
			li:=li+1
			*--* 11o.Apontamento
			@ li,000 PSAY "11"
			@ li,005 PSAY VZZ5->ZZ5_APNT11 PICTURE  "@E 9999999999"
			@ li,016 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT11==0,0,(VZZ5->ZZ5_APNT11-VZZ5->ZZ5_APNT10))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,021 PSAY VZZ5->ZZ5_BOBN11
			@ li,037 PSAY VZZ5->ZZ5_PSBB11 PICTURE  "@E 9999999999"
			@ li,048 PSAY VZZ5->ZZ5_PSSB11 PICTURE  "@E 99999999.9"
			@ li,059 PSAY VZZ5->ZZ5_PSSP11 PICTURE  "@E 99999999.9"
			@ li,070 PSAY VZZ5->ZZ5_COM11
			li:=li+1
			*--* 12o.Apontamento
			@ li,000 PSAY "12"
			@ li,005 PSAY VZZ5->ZZ5_APNT12 PICTURE  "@E 9999999999"
			@ li,016 PSAY TRANSFORM(ROUND(((IIF(VZZ5->ZZ5_APNT12==0,0,(VZZ5->ZZ5_APNT12-VZZ5->ZZ5_APNT11))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,021 PSAY VZZ5->ZZ5_BOBN12
			@ li,037 PSAY VZZ5->ZZ5_PSBB12 PICTURE  "@E 9999999999"
			@ li,048 PSAY VZZ5->ZZ5_PSSB12 PICTURE  "@E 99999999.9"
			@ li,059 PSAY VZZ5->ZZ5_PSSP12 PICTURE  "@E 99999999.9"
			@ li,070 PSAY VZZ5->ZZ5_COM12
			li:=li+1
			@ li,000 PSAY "ออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออ"
			li:=li+2
			*--*
			aProd[1] :=ROUND(IIF(VZZ5->ZZ5_APNT1==0,0,(VZZ5->ZZ5_APNT1-VZZ5->ZZ5_APINIC)),0)
			aProd[2] :=ROUND(IIF(VZZ5->ZZ5_APNT2==0,0,(VZZ5->ZZ5_APNT2-VZZ5->ZZ5_APNT1)),0)
			aProd[3] :=ROUND(IIF(VZZ5->ZZ5_APNT3==0,0,(VZZ5->ZZ5_APNT3-VZZ5->ZZ5_APNT2)),0)
			aProd[4] :=ROUND(IIF(VZZ5->ZZ5_APNT4==0,0,(VZZ5->ZZ5_APNT4-VZZ5->ZZ5_APNT3)),0)
			aProd[5] :=ROUND(IIF(VZZ5->ZZ5_APNT5==0,0,(VZZ5->ZZ5_APNT5-VZZ5->ZZ5_APNT4)),0)
			aProd[6] :=ROUND(IIF(VZZ5->ZZ5_APNT6==0,0,(VZZ5->ZZ5_APNT6-VZZ5->ZZ5_APNT5)),0)
			aProd[7] :=ROUND(IIF(VZZ5->ZZ5_APNT7==0,0,(VZZ5->ZZ5_APNT7-VZZ5->ZZ5_APNT6)),0)
			aProd[8] :=ROUND(IIF(VZZ5->ZZ5_APNT8==0,0,(VZZ5->ZZ5_APNT8-VZZ5->ZZ5_APNT7)),0)
			aProd[9] :=ROUND(IIF(VZZ5->ZZ5_APNT9==0,0,(VZZ5->ZZ5_APNT9-VZZ5->ZZ5_APNT8)),0)
			aProd[10]:=ROUND(IIF(VZZ5->ZZ5_APNT10==0,0,(VZZ5->ZZ5_APNT10-VZZ5->ZZ5_APNT9)),0)
			aProd[11]:=ROUND(IIF(VZZ5->ZZ5_APNT11==0,0,(VZZ5->ZZ5_APNT11-VZZ5->ZZ5_APNT10)),0)
			aProd[12]:=ROUND(IIF(VZZ5->ZZ5_APNT12==0,0,(VZZ5->ZZ5_APNT12-VZZ5->ZZ5_APNT11)),0)
			*--*
			nFlag := 0
			nProd :=0
			For I:=1 To 12
				nProd := nProd+aProd[I]
				If !Empty(aProd[I])
					nFlag := nFlag + 1
				Endif
			Next
			nProd :=nProd*3
			nEfic := (nProd/((VZZ5->ZZ5_META*3)*nFlag))*100
			nEficb:= (VZZ5->ZZ5_PRODUC/((VZZ5->ZZ5_META*3)*nFlag))*100
			*--*
			@ li,000 PSAY "Peso Total de Sucata Bobina    : "+TRANSFORM(VZZ5->ZZ5_PSSB1+VZZ5->ZZ5_PSSB2+VZZ5->ZZ5_PSSB3+VZZ5->ZZ5_PSSB4+VZZ5->ZZ5_PSSB5+VZZ5->ZZ5_PSSB6+VZZ5->ZZ5_PSSB7+VZZ5->ZZ5_PSSB8+VZZ5->ZZ5_PSSB9+VZZ5->ZZ5_PSSB10+VZZ5->ZZ5_PSSB11+VZZ5->ZZ5_PSSB12,"@E 99999999.9")+" Kg "
			li:=li+1
			@ li,000 PSAY "Peso Total de Sucata Conversion: "+TRANSFORM(VZZ5->ZZ5_PSSP1+VZZ5->ZZ5_PSSP2+VZZ5->ZZ5_PSSP3+VZZ5->ZZ5_PSSP4+VZZ5->ZZ5_PSSP5+VZZ5->ZZ5_PSSP6+VZZ5->ZZ5_PSSP7+VZZ5->ZZ5_PSSP8+VZZ5->ZZ5_PSSP9+VZZ5->ZZ5_PSSP10+VZZ5->ZZ5_PSSP11+VZZ5->ZZ5_PSSP12,"@E 99999999.9")+" Kg"
			li:=li+1
			@ li,000 PSAY "Producao Total Conversion      : "+TRANSFORM(nProd          ,"@E 9999,999,999,999")+"   Eficiencia Maquina: "+TRANSFORM(nEfic ,"999")+"%"
			li:=li+1
			@ li,000 PSAY "Producao Boa Total Conversion  : "+TRANSFORM(VZZ5->ZZ5_PRODUC,"@E 9999,999,999,999")+"   Eficiencia Maquina: "+TRANSFORM(nEficb,"999")+"%"
			*--*
			//Eject
			*--*
		ElseIf SH1->H1_LINHAPR=="400"  //BAGGER
			*--* 1o.Apontamento
			@ li,000 PSAY "01"
			@ li,005 PSAY VZZ5->ZZ5_L01A1 PICTURE  "@E 9999999"
			@ li,013 PSAY VZZ5->ZZ5_L02A1 PICTURE  "@E 9999999"
			@ li,021 PSAY VZZ5->ZZ5_L03A1 PICTURE  "@E 9999999"
			@ li,029 PSAY TRANSFORM(ROUND(IIF(VZZ5->ZZ5_L01A1==0,0,((VZZ5->ZZ5_L01A1+VZZ5->ZZ5_L02A1+VZZ5->ZZ5_L03A1)/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,034 PSAY VZZ5->ZZ5_COM1
			li:=li+1
			*--* 2o.Apontamento
			@ li,000 PSAY "02"
			@ li,005 PSAY VZZ5->ZZ5_L01A2 PICTURE  "@E 9999999"
			@ li,013 PSAY VZZ5->ZZ5_L02A2 PICTURE  "@E 9999999"
			@ li,021 PSAY VZZ5->ZZ5_L03A2 PICTURE  "@E 9999999"
			@ li,029 PSAY TRANSFORM(ROUND(IIF(VZZ5->ZZ5_L01A2==0,0,(((VZZ5->ZZ5_L01A2+VZZ5->ZZ5_L02A2+VZZ5->ZZ5_L03A2)-(VZZ5->ZZ5_L01A1+VZZ5->ZZ5_L02A1+VZZ5->ZZ5_L03A1))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,034 PSAY VZZ5->ZZ5_COM2
			li:=li+1
			*--* 3o.Apontamento
			@ li,000 PSAY "03"
			@ li,005 PSAY VZZ5->ZZ5_L01A3 PICTURE  "@E 9999999"
			@ li,013 PSAY VZZ5->ZZ5_L02A3 PICTURE  "@E 9999999"
			@ li,021 PSAY VZZ5->ZZ5_L03A3 PICTURE  "@E 9999999"
			@ li,029 PSAY TRANSFORM(ROUND(IIF(VZZ5->ZZ5_L01A3==0,0,(((VZZ5->ZZ5_L01A3+VZZ5->ZZ5_L02A3+VZZ5->ZZ5_L03A3)-(VZZ5->ZZ5_L01A2+VZZ5->ZZ5_L02A2+VZZ5->ZZ5_L03A2))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,034 PSAY VZZ5->ZZ5_COM3
			li:=li+1
			*--* 4o.Apontamento
			@ li,000 PSAY "04"
			@ li,005 PSAY VZZ5->ZZ5_L01A4 PICTURE  "@E 9999999"
			@ li,013 PSAY VZZ5->ZZ5_L02A4 PICTURE  "@E 9999999"
			@ li,021 PSAY VZZ5->ZZ5_L03A4 PICTURE  "@E 9999999"
			@ li,029 PSAY TRANSFORM(ROUND(IIF(VZZ5->ZZ5_L01A4==0,0,(((VZZ5->ZZ5_L01A4+VZZ5->ZZ5_L02A4+VZZ5->ZZ5_L03A4)-(VZZ5->ZZ5_L01A3+VZZ5->ZZ5_L02A3+VZZ5->ZZ5_L03A3))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,034 PSAY VZZ5->ZZ5_COM4
			li:=li+1
			*--* 5o.Apontamento
			@ li,000 PSAY "05"
			@ li,005 PSAY VZZ5->ZZ5_L01A5 PICTURE  "@E 9999999"
			@ li,013 PSAY VZZ5->ZZ5_L02A5 PICTURE  "@E 9999999"
			@ li,021 PSAY VZZ5->ZZ5_L03A5 PICTURE  "@E 9999999"
			@ li,029 PSAY TRANSFORM(ROUND(IIF(VZZ5->ZZ5_L01A5==0,0,(((VZZ5->ZZ5_L01A5+VZZ5->ZZ5_L02A5+VZZ5->ZZ5_L03A5)-(VZZ5->ZZ5_L01A4+VZZ5->ZZ5_L02A4+VZZ5->ZZ5_L03A4))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,034 PSAY VZZ5->ZZ5_COM5
			li:=li+1
			*--* 6o.Apontamento
			@ li,000 PSAY "06"
			@ li,005 PSAY VZZ5->ZZ5_L01A6 PICTURE  "@E 9999999"
			@ li,013 PSAY VZZ5->ZZ5_L02A6 PICTURE  "@E 9999999"
			@ li,021 PSAY VZZ5->ZZ5_L03A6 PICTURE  "@E 9999999"
			@ li,029 PSAY TRANSFORM(ROUND(IIF(VZZ5->ZZ5_L01A6==0,0,(((VZZ5->ZZ5_L01A6+VZZ5->ZZ5_L02A6+VZZ5->ZZ5_L03A6)-(VZZ5->ZZ5_L01A5+VZZ5->ZZ5_L02A5+VZZ5->ZZ5_L03A5))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,034 PSAY VZZ5->ZZ5_COM6
			li:=li+1
			*--* 7o.Apontamento
			@ li,000 PSAY "07"
			@ li,005 PSAY VZZ5->ZZ5_L01A7 PICTURE  "@E 9999999"
			@ li,013 PSAY VZZ5->ZZ5_L02A7 PICTURE  "@E 9999999"
			@ li,021 PSAY VZZ5->ZZ5_L03A7 PICTURE  "@E 9999999"
			@ li,029 PSAY TRANSFORM(ROUND(IIF(VZZ5->ZZ5_L01A7==0,0,(((VZZ5->ZZ5_L01A7+VZZ5->ZZ5_L02A7+VZZ5->ZZ5_L03A7)-(VZZ5->ZZ5_L01A6+VZZ5->ZZ5_L02A6+VZZ5->ZZ5_L03A6))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,034 PSAY VZZ5->ZZ5_COM7
			li:=li+1
			*--* 8o.Apontamento
			@ li,000 PSAY "08"
			@ li,005 PSAY VZZ5->ZZ5_L01A8 PICTURE  "@E 9999999"
			@ li,013 PSAY VZZ5->ZZ5_L02A8 PICTURE  "@E 9999999"
			@ li,021 PSAY VZZ5->ZZ5_L03A8 PICTURE  "@E 9999999"
			@ li,029 PSAY TRANSFORM(ROUND(IIF(VZZ5->ZZ5_L01A8==0,0,(((VZZ5->ZZ5_L01A8+VZZ5->ZZ5_L02A8+VZZ5->ZZ5_L03A8)-(VZZ5->ZZ5_L01A7+VZZ5->ZZ5_L02A7+VZZ5->ZZ5_L03A7))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,034 PSAY VZZ5->ZZ5_COM8
			li:=li+1
			*--* 9o.Apontamento
			@ li,000 PSAY "09"
			@ li,005 PSAY VZZ5->ZZ5_L01A9 PICTURE  "@E 9999999"
			@ li,013 PSAY VZZ5->ZZ5_L02A9 PICTURE  "@E 9999999"
			@ li,021 PSAY VZZ5->ZZ5_L03A9 PICTURE  "@E 9999999"
			@ li,029 PSAY TRANSFORM(ROUND(IIF(VZZ5->ZZ5_L01A9==0,0,(((VZZ5->ZZ5_L01A9+VZZ5->ZZ5_L02A9+VZZ5->ZZ5_L03A9)-(VZZ5->ZZ5_L01A8+VZZ5->ZZ5_L02A8+VZZ5->ZZ5_L03A8))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,034 PSAY VZZ5->ZZ5_COM9
			li:=li+1
			*--* 10o.Apontamento
			@ li,000 PSAY "10"
			@ li,005 PSAY VZZ5->ZZ5_L01A10 PICTURE  "@E 9999999"
			@ li,013 PSAY VZZ5->ZZ5_L02A10 PICTURE  "@E 9999999"
			@ li,021 PSAY VZZ5->ZZ5_L03A10 PICTURE  "@E 9999999"
			@ li,029 PSAY TRANSFORM(ROUND(IIF(VZZ5->ZZ5_L01A10==0,0,(((VZZ5->ZZ5_L01A10+VZZ5->ZZ5_L02A10+VZZ5->ZZ5_L03A10)-(VZZ5->ZZ5_L01A9+VZZ5->ZZ5_L02A9+VZZ5->ZZ5_L03A9))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,034 PSAY VZZ5->ZZ5_COM10
			li:=li+1
			*--* 11o.Apontamento
			@ li,000 PSAY "11"
			@ li,005 PSAY VZZ5->ZZ5_L01A11 PICTURE  "@E 9999999"
			@ li,013 PSAY VZZ5->ZZ5_L02A11 PICTURE  "@E 9999999"
			@ li,021 PSAY VZZ5->ZZ5_L03A11 PICTURE  "@E 9999999"
			@ li,029 PSAY TRANSFORM(ROUND(IIF(VZZ5->ZZ5_L01A11==0,0,(((VZZ5->ZZ5_L01A11+VZZ5->ZZ5_L02A11+VZZ5->ZZ5_L03A11)-(VZZ5->ZZ5_L01A10+VZZ5->ZZ5_L02A10+VZZ5->ZZ5_L03A10))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,034 PSAY VZZ5->ZZ5_COM11
			li:=li+1
			*--* 12o.Apontamento
			@ li,000 PSAY "12"
			@ li,005 PSAY VZZ5->ZZ5_L01A12 PICTURE  "@E 9999999"
			@ li,013 PSAY VZZ5->ZZ5_L02A12 PICTURE  "@E 9999999"
			@ li,021 PSAY VZZ5->ZZ5_L03A12 PICTURE  "@E 9999999"
			@ li,029 PSAY TRANSFORM(ROUND(IIF(VZZ5->ZZ5_L01A12==0,0,(((VZZ5->ZZ5_L01A12+VZZ5->ZZ5_L02A12+VZZ5->ZZ5_L03A12)-(VZZ5->ZZ5_L01A11+VZZ5->ZZ5_L02A11+VZZ5->ZZ5_L03A11))/VZZ5->ZZ5_META)*100),0 ),"999")+"%"
			@ li,034 PSAY VZZ5->ZZ5_COM12
			li:=li+1
			*--*
			@ li,000 PSAY "ออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออ"
			li:=li+2
			*--*
			aProd[1] :=ROUND(IIF(VZZ5->ZZ5_L01A1 ==0,0,(VZZ5->ZZ5_L01A1 +VZZ5->ZZ5_L02A1 +VZZ5->ZZ5_L03A1)),0 )
			aProd[2] :=ROUND(IIF(VZZ5->ZZ5_L01A2 ==0,0,(VZZ5->ZZ5_L01A2 +VZZ5->ZZ5_L02A2 +VZZ5->ZZ5_L03A2) -(VZZ5->ZZ5_L01A1 +VZZ5->ZZ5_L02A1 +VZZ5->ZZ5_L03A1)),0 )
			aProd[3] :=ROUND(IIF(VZZ5->ZZ5_L01A3 ==0,0,(VZZ5->ZZ5_L01A3 +VZZ5->ZZ5_L02A3 +VZZ5->ZZ5_L03A3) -(VZZ5->ZZ5_L01A2 +VZZ5->ZZ5_L02A2 +VZZ5->ZZ5_L03A2)),0 )
			aProd[4] :=ROUND(IIF(VZZ5->ZZ5_L01A4 ==0,0,(VZZ5->ZZ5_L01A4 +VZZ5->ZZ5_L02A4 +VZZ5->ZZ5_L03A4) -(VZZ5->ZZ5_L01A3 +VZZ5->ZZ5_L02A3 +VZZ5->ZZ5_L03A3)),0 )
			aProd[5] :=ROUND(IIF(VZZ5->ZZ5_L01A5 ==0,0,(VZZ5->ZZ5_L01A5 +VZZ5->ZZ5_L02A5 +VZZ5->ZZ5_L03A5) -(VZZ5->ZZ5_L01A4 +VZZ5->ZZ5_L02A4 +VZZ5->ZZ5_L03A4)),0 )
			aProd[6] :=ROUND(IIF(VZZ5->ZZ5_L01A6 ==0,0,(VZZ5->ZZ5_L01A6 +VZZ5->ZZ5_L02A6 +VZZ5->ZZ5_L03A6) -(VZZ5->ZZ5_L01A5 +VZZ5->ZZ5_L02A5 +VZZ5->ZZ5_L03A5)),0 )
			aProd[7] :=ROUND(IIF(VZZ5->ZZ5_L01A7 ==0,0,(VZZ5->ZZ5_L01A7 +VZZ5->ZZ5_L02A7 +VZZ5->ZZ5_L03A7) -(VZZ5->ZZ5_L01A6 +VZZ5->ZZ5_L02A6 +VZZ5->ZZ5_L03A6)),0 )
			aProd[8] :=ROUND(IIF(VZZ5->ZZ5_L01A8 ==0,0,(VZZ5->ZZ5_L01A8 +VZZ5->ZZ5_L02A8 +VZZ5->ZZ5_L03A8) -(VZZ5->ZZ5_L01A7 +VZZ5->ZZ5_L02A7 +VZZ5->ZZ5_L03A7)),0 )
			aProd[9] :=ROUND(IIF(VZZ5->ZZ5_L01A9 ==0,0,(VZZ5->ZZ5_L01A9 +VZZ5->ZZ5_L02A9 +VZZ5->ZZ5_L03A9) -(VZZ5->ZZ5_L01A8 +VZZ5->ZZ5_L02A8 +VZZ5->ZZ5_L03A8)),0 )
			aProd[10]:=ROUND(IIF(VZZ5->ZZ5_L01A10==0,0,(VZZ5->ZZ5_L01A10+VZZ5->ZZ5_L02A10+VZZ5->ZZ5_L03A10)-(VZZ5->ZZ5_L01A9 +VZZ5->ZZ5_L02A9 +VZZ5->ZZ5_L03A9)),0 )
			aProd[11]:=ROUND(IIF(VZZ5->ZZ5_L01A11==0,0,(VZZ5->ZZ5_L01A11+VZZ5->ZZ5_L02A11+VZZ5->ZZ5_L03A11)-(VZZ5->ZZ5_L01A10+VZZ5->ZZ5_L02A10+VZZ5->ZZ5_L03A10)),0 )
			aProd[12]:=ROUND(IIF(VZZ5->ZZ5_L01A12==0,0,(VZZ5->ZZ5_L01A12+VZZ5->ZZ5_L02A12+VZZ5->ZZ5_L03A12)-(VZZ5->ZZ5_L01A11+VZZ5->ZZ5_L02A11+VZZ5->ZZ5_L03A11)),0 )
			nRefugo  :=ROUND(IIF(VZZ5->ZZ5_REFL1 ==0,0,(VZZ5->ZZ5_REFL1 +VZZ5->ZZ5_REFL2 +VZZ5->ZZ5_REFL3)),0 )
			*--*
			nFlag := 0
			nPROD :=0
			For I:=1 To 12
				nPROD := nPROD+aProd[I]
				*--*
				If !Empty(aProd[I])
					nFlag := nFlag + 1
				Endif
				*--*
			Next
			*--*
			@ li,000 PSAY "Total de Refugo em No. de Ends: "+TRANSFORM((VZZ5->ZZ5_REFL1+VZZ5->ZZ5_REFL2+VZZ5->ZZ5_REFL3)*VZZ5->ZZ5_TAMPAS,"@E 999,999,999")+"  -  "+TRANSFORM((((VZZ5->ZZ5_REFL1+VZZ5->ZZ5_REFL2+VZZ5->ZZ5_REFL3)*VZZ5->ZZ5_TAMPAS)/(nPROD*VZZ5->ZZ5_TAMPAS))*100,"@E 999,99")+"%"
			li:=li+1
			@ li,000 PSAY "                     1a. Linha: "+TRANSFORM(VZZ5->ZZ5_REFL1*VZZ5->ZZ5_TAMPAS,"@E 9999999")
			li:=li+1
			@ li,000 PSAY "                     2a. Linha: "+TRANSFORM(VZZ5->ZZ5_REFL2*VZZ5->ZZ5_TAMPAS,"@E 9999999")
			li:=li+1
			@ li,000 PSAY "                     3a. Linha: "+TRANSFORM(VZZ5->ZZ5_REFL3*VZZ5->ZZ5_TAMPAS,"@E 9999999")
			li:=li+2
			@ li,000 PSAY "Total Produzido em No. de Ends: "+TRANSFORM(nPROD*VZZ5->ZZ5_TAMPAS,"@E 999,999,999")+" - Eficiencia Maquina: "+TRANSFORM(VZZ5->ZZ5_EFIC,"@E 999")+"%"
			*--*
			li:=li+2
			nTPallets := 0
			nTPL1     := 0
			nTPL2     := 0
			nTPL3     := 0
			cPallet1  := Space(1)
			cPallet2  := Space(1)
			cPallet3  := Space(1)          
			
			dbSelectArea("SD3")
			If DbSeek(xFilial("SD3")+DTOS(VZZ5->ZZ5_DATA))
				While !Eof() .And. SD3->D3_EMISSAO==VZZ5->ZZ5_DATA
  	   	           If SD3->D3_CF == "PR0" .AND. EMPTY(D3_ESTORNO)			
				      If VZZ5->ZZ5_MAQ == "411400"
						If SD3->D3_CLINHA=="1" .AND. SD3->D3_CTURNO==RTRIM(VZZ5->ZZ5_TURNO)
							cPallet1  := Iif(Empty(cPallet1),Rtrim(cPallet1)+SD3->D3_ETIQ,Rtrim(cPallet1)+","+SD3->D3_ETIQ)
							nTPL1     := nTPL1+1
						Elseif SD3->D3_CLINHA=="2" .AND. SD3->D3_CTURNO==RTRIM(VZZ5->ZZ5_TURNO)
							cPallet2  := Iif(Empty(cPallet2),Rtrim(cPallet2)+SD3->D3_ETIQ,Rtrim(cPallet2)+","+SD3->D3_ETIQ)
							nTPL2     := nTPL2+1
						Elseif SD3->D3_CLINHA=="3" .AND. SD3->D3_TURNO==RTRIM(VZZ5->ZZ5_TURNO)
							cPallet3  := Iif(Empty(cPallet3),Rtrim(cPallet3)+SD3->D3_ETIQ,Rtrim(cPallet3)+","+SD3->D3_ETIQ)
							nTPL3     := nTPL3+1
						Endif
						*--*
						nTPallets := nTPL1+nTPL2+nTPL3
					  ElseIf VZZ5->ZZ5_MAQ == "411401"
					     x := 0
						If SD3->D3_CLINHA=="4" .AND. SD3->D3_CTURNO==RTRIM(VZZ5->ZZ5_TURNO)
							cPallet1  := Iif(Empty(cPallet1),Rtrim(cPallet1)+SD3->D3_ETIQ,Rtrim(cPallet1)+","+SD3->D3_ETIQ)
							nTPL1     := nTPL1+1
						Elseif SD3->D3_CLINHA=="5" .AND. SD3->D3_CTURNO==RTRIM(VZZ5->ZZ5_TURNO)
							cPallet2  := Iif(Empty(cPallet2),Rtrim(cPallet2)+SD3->D3_ETIQ,Rtrim(cPallet2)+","+SD3->D3_ETIQ)
							nTPL2     := nTPL2+1
						Elseif SD3->D3_CLINHA=="6" .AND. SD3->D3_CTURNO==RTRIM(VZZ5->ZZ5_TURNO)
							cPallet3  := Iif(Empty(cPallet3),Rtrim(cPallet3)+SD3->D3_ETIQ,Rtrim(cPallet3)+","+SD3->D3_ETIQ)
							nTPL3     := nTPL3+1
						Endif
						*--*
						nTPallets := nTPL1+nTPL2+nTPL3
					Endif
					*--*   
				   Endif
				   dbSkip()
				Enddo
			Endif
			*--*
			@ li,000 PSAY "Total Produzido em No. Pallets: "+TRANSFORM(nTPallets,"@E 999")
			li:=li+1
			@ li,000 PSAY "                     1a. Linha: "+TRANSFORM(nTPL1,"@E 999")+"     - Etiquetas No.: "+cPallet1
			li:=li+1
			@ li,000 PSAY "                     2a. Linha: "+TRANSFORM(nTPL2,"@E 999")+"     - Etiquetas No.: "+cPallet2
			li:=li+1
			@ li,000 PSAY "                     3a. Linha: "+TRANSFORM(nTPL3,"@E 999")+"     - Etiquetas No.: "+cPallet3
			*--*
			dbSelectArea("VZZ5")
		Endif
	Endif
	*--*
	//dbSelectArea("VZZ5")
	//DbSkip()
	//Else
	//	*--*
	//	dbSelectArea("ZZ5")
	//	DbSkip()
	//Endif
	//Else
	//	*--*
	//	dbSelectArea("ZZ5")
	//	DbSkip()
	//Endif
	//Else
	//	*--*
	dbSelectArea("VZZ5")
	DbSkip()
	//Endif
Enddo

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Devolve as ordens originais do arquivo                       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
RetIndex("ZZ5")
RetIndex("SH2")
RetIndex("SH1")
Set Filter to

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Apaga indice de trabalho                                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cNomArq :=cNomArq+ OrdBagExt()
Delete File &(cNomArq)

dbSelectArea("VZZ5")
DbCloseArea("VZZ5")

Set Device to Screen

If aReturn[5] == 1
	Set Printer To
	dbCommitAll()
	OurSpool(wnrel)
Endif

MS_FLUSH()

Return(nil)


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cabecalho                                                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Static Function fCabec()
li:=0
@ li,000 PSAY AVALIMP(132)
li:=li+1
@ li,000 PSAY PADC("CROWN EMBALAGENS DA AMAZONIA LTDA.",132)
li:=li+2
@ li,000 PSAY PADC("Informe de Producao - "+VZZ5->ZZ5_DESCRI,132)
li:=li+2
@ li,000 PSAY "Data de Producao: " + DTOC(VZZ5->ZZ5_DATA) + "  Turno: " + VZZ5->ZZ5_TURNO + " Mecanico: " + VZZ5->ZZ5_MEC + " Status: "+IIF(MV_PAR07==1,"ABERTO","FECHADO")
li:=li+2
*--*
IF VZZ5->ZZ5_LINHAP=="100" //SHELL
	@ li,000 PSAY "HORA  NUMERO DE COMPLEMENTO EFIC COMENTARIOS/OBSERVACOES                              BOBINA NUMERO   PESO      SUCATA      SUCATA  "
ELSEIF VZZ5->ZZ5_LINHAP=="200" //LINER
	@ li,000 PSAY "HORA NUMERO  DE NUMERO DE No.TAMPAS EFIC SUC.SHELLs COMENTARIOS/OBSERVACOES                           "
ELSEIF VZZ5->ZZ5_LINHAP=="300" //CONVERSION
	@ li,000 PSAY "HORA  NUMERO DE EFIC   NUMERO BOBINA    PESO DA  SUCATA DA  SUCATA DE COMENTARIOS/OBSERVACAOES                          "
ELSEIF VZZ5->ZZ5_LINHAP=="400" //BAGGER
	@ li,000 PSAY "HORA    NUMERO DE BOLSAS     EFIC COMENTARIOS                                       "
ENDIF
*--*
li:=li+1
*--*
IF VZZ5->ZZ5_LINHAP=="100" //SHELL
	@ li,000 PSAY "      GOLPES    GOLPES HORA  %                                                                      BOBINA(Kg) BOBINA(Kg) SHELLs(kg)"
ELSEIF VZZ5->ZZ5_LINHAP=="200" //LINER
	@ li,000 PSAY "     APLICACOES REJEICOES NAO PROC. HORA C/COMPOUND                                                   "
ELSEIF VZZ5->ZZ5_LINHAP=="300" //CONVERSION
	@ li,000 PSAY "      GOLPES    HORA                 BOBINA(Kg) BOBINA(Kg) ENDS em Kg                                                   "
ELSEIF VZZ5->ZZ5_LINHAP=="400" //BAGGER
	@ li,000 PSAY "     1aLINHA 2aLINHA 3aLINHA HORA                                                   "
ENDIF
*--*
li:=li+1
*--*
IF VZZ5->ZZ5_LINHAP=="100" //SHELL
	@ li,000 PSAY "ออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออ"
ELSEIF VZZ5->ZZ5_LINHAP=="200" //LINER
	@ li,000 PSAY "ออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออ"
ELSEIF VZZ5->ZZ5_LINHAP=="300" //CONVERSION
	@ li,000 PSAY "ออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออ"
ELSEIF VZZ5->ZZ5_LINHAP=="400" //BAGGER
	@ li,000 PSAY "ออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออ"
ENDIF
*--*
li:=li+1
Return
