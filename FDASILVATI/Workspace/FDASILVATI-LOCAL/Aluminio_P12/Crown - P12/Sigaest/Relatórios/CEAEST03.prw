#include "rwmake.ch"

User Function CEAEST03()

SetPrvt("TITULO,CDESC1,CDESC2,CDESC3,CSTRING,AORD")
SetPrvt("WNREL,ARETURN,NLASTKEY,CPERG,TAMANHO,NTIPO")
SetPrvt("CRODATXT,NCNTIMPR,CNOMARQ,CCOND,LI,M_PAG")
SetPrvt("NPSTMPSH,NPSTMPLN,NPSTMPCP,NPSTMPBG,M->ZZ5_TURNO,M->ZZ5_DATA")
SetPrvt("M->ZZ5_SUP,M->ZZ5_FLAG,ASHELL,ALINER,ACONV,ABAGG")
SetPrvt("ALINP,ATURNO,APRCER,ARETOP,ARETIN,APRLIB")
SetPrvt("NPSTMPBSH,NPSTMPBCP,NMETABG,NTAMPASBG,NFLAG4,NPRODLN1")
SetPrvt("NPRODLN2,NPRODLN3,M->ZZ5_SPOILA,I,NEFICLINER,NTLLINER")
SetPrvt("NEFICCONV,NTLCONV,NEFICBAGG,NTLBAGG,NNPALBG1L1,NNPALBG1L2")
SetPrvt("NNPALBG1L3,NNPALBG2L1,NNPALBG2L2,NNPALBG2L3,NTLSUCATA,NSUCSHELL")
SetPrvt("NSUCLINER,NSUCCONV,NSUCBAGG,NSUCBOBINA,NSUCBSHELL,NSUCBCONV")
SetPrvt("NTLTAMPAS,NSPOITUR,NEFICTURN,NEFICSHELL,NPRODBAGG,")

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ CEAEST03 ณ Autor ณMarion                 ณ Data ณ02/05/2006ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Informe de Producao - Turno - CEA                          ณฑฑ
ฑฑณ          ณ Baseado no CCRTURN.prw                                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ SIGAEST                                                    ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Alterado ณ Dia 19.11.2002 - Analista Alexandre Jos้ Conselvan         ณฑฑ
ฑฑณ          ณ Efetuado a troca do comando Say para Psay , trocado o      ณฑฑ
ฑฑณ          ณ comando  Pict por Picture.                                 ณฑฑ
ฑฑณ          ณ Alterado 3 encadeamento de If(s) onde foi incluido a Clau- ณฑฑ
ฑฑณ          ณ sura ElseIf.                                               ณฑฑ
ฑฑณ          ณ Finalizado as fun็๕es com o Return(nil)                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Variaveis obrigatorias dos programas de relatorio            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
titulo   := "Informe de Producao - Turno"
cDesc1   := " Emite listagem com dados produtivos de Turno, por dia, por turno e etc."
cDesc2   := "                                                                  "
cDesc3   := "Rotina e RDMAKE."
cString  := "ZZ5"
aOrd     := 2
wnrel    := "CEAEST03"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Variaveis padrao de todos os relatorios                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aReturn := { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nLastKey:= 0
cPerg   := "CCRPRO"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica as perguntas selecionadas                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Variaveis utilizadas para parametros                         ณ
//ณ mv_par01     // Maquina De             			             ณ
//ณ mv_par02     // Maquina Ate   		                         ณ
//ณ mv_par03     // Data    De            		             	 ณ
//ณ mv_par04     // Data    Ate 		                		 ณ
//ณ mv_par05     // Turno   De                                   ณ
//ณ mv_par06     // Turno   Ate                                  ณ
//ณ mv_par07     // Status  : 1=Em Abetro 2=Fechado 3=Todos      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
pergunte(cPerg,.f.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Envia controle para a funcao SETPRINT                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,,.T.,"M")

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

Return(Nil)
/*

ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ C885IMP  ณ Autor ณ Rodrigo de A. Sartorioณ Data ณ 13/01/97 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Chamada do Relatorio                                       ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ CRWCRI   			                                      ณฑฑ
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
//dbSelectArea("ZZ5")
//IndRegua("ZZ5",cNomArq,"ZZ5_FILIAL+DTOS(ZZ5_DATA)+ZZ5_TURNO+ZZ5_MAQ",,,"Selecionando Registros...")
//dbGoTop()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Condicao de Filtragem do SX5                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

cCond := 'ZZ5_FILIAL=="'+xFilial("ZZ5") //+'.And.'
//cCond :=cCond+ 'X5_TABELA=="'+"02 "

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Inicializa variaveis para controlar cursor de progressao     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//SetRegua(LastRec())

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
dbSetOrder(2)
dbGoTop()

nPSTMPSH := 0.0
nPSTMPLN := 0.0
nPSTMPCP := 0.0
nPSTMPBG := 0.0

*--*
//ALTERADO POR MARCOS CษSAR - CONCEITO EMPRESA FILIAL
_cFilial := ZZ5->ZZ5_FILIAL         
Do While !Eof() .AND. ZZ5->ZZ5_FILIAL = _cFilial  //Do While !Eof()
	If ZZ5->ZZ5_DATA >= mv_par03 .And. ZZ5->ZZ5_DATA <= mv_par04
		If ZZ5->ZZ5_TURNO >= mv_par05 .And. ZZ5->ZZ5_TURNO <= mv_par06
			If !Empty(ZZ5->ZZ5_FLAG) .And. mv_par07 == 1
				DbSkip()
				Loop
			ElseIf Empty(ZZ5->ZZ5_FLAG) .And. mv_par07 == 2
				DbSkip()
				Loop
			Endif
			*--*
			M->ZZ5_TURNO  := ZZ5->ZZ5_TURNO
			M->ZZ5_DATA   := ZZ5->ZZ5_DATA
			M->ZZ5_SUP    := ZZ5->ZZ5_SUP
			M->ZZ5_FLAG   := ZZ5->ZZ5_FLAG
			*--*
			aSHELL   := {}
			aLINER   := {}
			aCONV    := {}
			aBAGG    := {}
			aLINP    := {}
			aTURNO   := {}
			aPRCER   := {}
			aRETOP   := {}
			aRETIN   := {}
			aPRLIB   := {}
			*--*
			Do While ZZ5->ZZ5_DATA == M->ZZ5_DATA  .AND. ZZ5->ZZ5_TURNO == M->ZZ5_TURNO
				If ZZ5->ZZ5_LINHAP=="100" //SHELL  // 1-PRODUCAO  2-EFICIENCIA  3-SUCATA PRODUTO  4-SUCATA BOBINA
					nPSTMPSH      := ZZ5->ZZ5_PSTMP
					nPSTMPBSH     := ZZ5->ZZ5_PSTMPB
					AADD(aSHELL,{ZZ5->ZZ5_DESCRI,ZZ5->ZZ5_PRODUC,ZZ5->ZZ5_EFIC,ROUND(ZZ5->ZZ5_PSSP1+ZZ5->ZZ5_PSSP2+ZZ5->ZZ5_PSSP3+ZZ5->ZZ5_PSSP4+ZZ5->ZZ5_PSSP5+ZZ5->ZZ5_PSSP6+ZZ5->ZZ5_PSSP7+ZZ5->ZZ5_PSSP8+ZZ5->ZZ5_PSSP9+ZZ5->ZZ5_PSSP10+ZZ5->ZZ5_PSSP11+ZZ5->ZZ5_PSSP12,1),ROUND(ZZ5->ZZ5_PSSB1+ZZ5->ZZ5_PSSB2+ZZ5->ZZ5_PSSB3+ZZ5->ZZ5_PSSB4+ZZ5->ZZ5_PSSB5+ZZ5->ZZ5_PSSB6+ZZ5->ZZ5_PSSB7+ZZ5->ZZ5_PSSB8+ZZ5->ZZ5_PSSB9+ZZ5->ZZ5_PSSB10+ZZ5->ZZ5_PSSB11+ZZ5->ZZ5_PSSB12,1)})
				Endif
				*--*
				If ZZ5->ZZ5_LINHAP=="200" //LINER  // 1-PRODUCAO  2-EFICIENCIA  3-SUCATA PRODUTO
					nPSTMPLN      := ZZ5->ZZ5_PSTMP
					AADD(aLINER,{ZZ5->ZZ5_DESCRI,ZZ5->ZZ5_PRODUC,ZZ5->ZZ5_EFIC,ROUND(ZZ5->ZZ5_PSTP1+ZZ5->ZZ5_PSTP2+ZZ5->ZZ5_PSTP3+ZZ5->ZZ5_PSTP4+ZZ5->ZZ5_PSTP5+ZZ5->ZZ5_PSTP6+ZZ5->ZZ5_PSTP7+ZZ5->ZZ5_PSTP8+ZZ5->ZZ5_PSTP9+ZZ5->ZZ5_PSTP10+ZZ5->ZZ5_PSTP11+ZZ5->ZZ5_PSTP12,1)})
				Endif
				*--*
				If ZZ5->ZZ5_LINHAP=="300" //CONVERSION  // 1-PRODUCAO  2-EFICIENCIA  3-SUCATA PRODUTO  4-SUCATA BOBINA
					nPSTMPCP      := ZZ5->ZZ5_PSTMP
					nPSTMPBCP     := ZZ5->ZZ5_PSTMPB
					AADD(aCONV,{ZZ5->ZZ5_DESCRI,ZZ5->ZZ5_PRODUC,ZZ5->ZZ5_EFIC,ROUND(ZZ5->ZZ5_PSSP1+ZZ5->ZZ5_PSSP2+ZZ5->ZZ5_PSSP3+ZZ5->ZZ5_PSSP4+ZZ5->ZZ5_PSSP5+ZZ5->ZZ5_PSSP6+ZZ5->ZZ5_PSSP7+ZZ5->ZZ5_PSSP8+ZZ5->ZZ5_PSSP9+ZZ5->ZZ5_PSSP10+ZZ5->ZZ5_PSSP11+ZZ5->ZZ5_PSSP12,1),ROUND(ZZ5->ZZ5_PSSB1+ZZ5->ZZ5_PSSB2+ZZ5->ZZ5_PSSB3+ZZ5->ZZ5_PSSB4+ZZ5->ZZ5_PSSB5+ZZ5->ZZ5_PSSB6+ZZ5->ZZ5_PSSB7+ZZ5->ZZ5_PSSB8+ZZ5->ZZ5_PSSB9+ZZ5->ZZ5_PSSB10+ZZ5->ZZ5_PSSB11+ZZ5->ZZ5_PSSB12,1)})
				Endif
				*--*
				If ZZ5->ZZ5_LINHAP=="400" //BAGGER
					// 1 - PRODUCAO  2-EFICIENCIA 3-SUCATA
					nPSTMPBG      := ZZ5->ZZ5_PSTMP
					AADD(aBAGG,{ZZ5->ZZ5_DESCRI,ZZ5->ZZ5_PRODUC,ZZ5->ZZ5_EFIC,ROUND(ZZ5->ZZ5_PSTP1+ZZ5->ZZ5_PSTP2+ZZ5->ZZ5_PSTP3+ZZ5->ZZ5_PSTP4+ZZ5->ZZ5_PSTP5+ZZ5->ZZ5_PSTP6+ZZ5->ZZ5_PSTP7+ZZ5->ZZ5_PSTP8+ZZ5->ZZ5_PSTP9+ZZ5->ZZ5_PSTP10+ZZ5->ZZ5_PSTP11+ZZ5->ZZ5_PSTP12,1)})
					*--*
					nMETABG  := ZZ5->ZZ5_META
					nTAMPASBG:= ZZ5->ZZ5_TAMPAS
					nFLAG4   := 1
					nPRODLN1 := 0
					nPRODLN2 := 0
					nPRODLN3 := 0
					*--*
					If !Empty(ZZ5->ZZ5_L01A12)
						NPRODLN1 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L01A12,NPRODLN1)
					ElseIf !Empty(ZZ5->ZZ5_L01A11)
						NPRODLN1 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L01A11,NPRODLN1)
					ElseIf !Empty(ZZ5->ZZ5_L01A10)
						NPRODLN1 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L01A10,NPRODLN1)
					ElseIf !Empty(ZZ5->ZZ5_L01A9)
						NPRODLN1 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L01A9,NPRODLN1)
					ElseIf !Empty(ZZ5->ZZ5_L01A8)
						NPRODLN1 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L01A8,NPRODLN1)
					ElseIf !Empty(ZZ5->ZZ5_L01A7)
						NPRODLN1 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L01A7,NPRODLN1)
					ElseIf !Empty(ZZ5->ZZ5_L01A6)
						NPRODLN1 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L01A6,NPRODLN1)
					ElseIf !Empty(ZZ5->ZZ5_L01A5)
						NPRODLN1 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L01A5,NPRODLN1)
					ElseIf !Empty(ZZ5->ZZ5_L01A4)
						NPRODLN1 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L01A4,NPRODLN1)
					ElseIf !Empty(ZZ5->ZZ5_L01A3)
						NPRODLN1 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L01A3,NPRODLN1)
					ElseIf !Empty(ZZ5->ZZ5_L01A2)
						NPRODLN1 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L01A2,NPRODLN1)
					ElseIf !Empty(ZZ5->ZZ5_L01A1)
						NPRODLN1 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L01A1,NPRODLN1)
					Else
						NPRODLN1 := NPRODLN1
					Endif
					*--*
					If !Empty(ZZ5->ZZ5_L02A12)
						nPRODLN2 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L02A12,nPRODLN2)
					ElseIf !Empty(ZZ5->ZZ5_L02A11)
						nPRODLN2 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L02A11,nPRODLN2)
					ElseIf !Empty(ZZ5->ZZ5_L02A10)
						nPRODLN2 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L02A10,nPRODLN2)
					ElseIf !Empty(ZZ5->ZZ5_L02A9)
						nPRODLN2 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L02A9,nPRODLN2)
					ElseIf !Empty(ZZ5->ZZ5_L02A8)
						nPRODLN2 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L02A8,nPRODLN2)
					ElseIf !Empty(ZZ5->ZZ5_L02A7)
						nPRODLN2 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L02A7,nPRODLN2)
					ElseIf !Empty(ZZ5->ZZ5_L02A6)
						nPRODLN2 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L02A6,nPRODLN2)
					ElseIf !Empty(ZZ5->ZZ5_L02A5)
						nPRODLN2 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L02A5,nPRODLN2)
					ElseIf !Empty(ZZ5->ZZ5_L02A4)
						nPRODLN2 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L02A4,nPRODLN2)
					ElseIf !Empty(ZZ5->ZZ5_L02A3)
						nPRODLN2 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L02A3,nPRODLN2)
					ElseIf !Empty(ZZ5->ZZ5_L02A2)
						nPRODLN2 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L02A2,nPRODLN2)
					ElseIf !Empty(ZZ5->ZZ5_L02A1)
						nPRODLN2 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L02A1,nPRODLN2)
					Else
						nPRODLN2 := nPRODLN2
					Endif
					*--*
					If !Empty(ZZ5->ZZ5_L03A12)
						nPRODLN3 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L03A12,nPRODLN3)
					ElseIf !Empty(ZZ5->ZZ5_L03A11)
						nPRODLN3 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L03A11,nPRODLN3)
					ElseIf !Empty(ZZ5->ZZ5_L03A10)
						nPRODLN3 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L03A10,nPRODLN3)
					ElseIf !Empty(ZZ5->ZZ5_L03A9)
						nPRODLN3 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L03A9,nPRODLN3)
					ElseIf !Empty(ZZ5->ZZ5_L03A8)
						nPRODLN3 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L03A8,nPRODLN3)
					ElseIf !Empty(ZZ5->ZZ5_L03A7)
						nPRODLN3 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L03A7,nPRODLN3)
					ElseIf !Empty(ZZ5->ZZ5_L03A6)
						nPRODLN3 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L03A6,nPRODLN3)
					ElseIf !Empty(ZZ5->ZZ5_L03A5)
						nPRODLN3 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L03A5,nPRODLN3)
					ElseIf !Empty(ZZ5->ZZ5_L03A4)
						nPRODLN3 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L03A4,nPRODLN3)
					ElseIf !Empty(ZZ5->ZZ5_L03A3)
						nPRODLN3 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L03A3,nPRODLN3)
					ElseIf !Empty(ZZ5->ZZ5_L03A2)
						nPRODLN3 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L03A2,nPRODLN3)
					ElseIf !Empty(ZZ5->ZZ5_L03A1)
						nPRODLN3 := Iif(nFLAG4 == 1,ZZ5->ZZ5_L03A1,nPRODLN3)
					Else
						nPRODLN3 := nPRODLN3
					Endif
					*--*
					// 1- 1a LINHA   2- 2a LINHA  3- 3a LINHA
					AADD(aLINP,{nPRODLN1,nPRODLN2,nPRODLN3,ZZ5->ZZ5_PRCER1,ZZ5->ZZ5_PRCER2,ZZ5->ZZ5_PRCER3,ZZ5->ZZ5_RETOP1,ZZ5->ZZ5_RETOP2,ZZ5->ZZ5_RETOP1,ZZ5->ZZ5_RETIN1,ZZ5->ZZ5_RETIN2,ZZ5->ZZ5_RETIN1,ZZ5->ZZ5_PRLIB1,ZZ5->ZZ5_PRLIB2,ZZ5->ZZ5_PRLIB3})
				Endif
				*--*
				If ZZ5->ZZ5_LINHAP=="999"
					// 1-BOLSA S/COMP.INICIAL  2-BOLSA S/COMP.FINAL  3-BOLSA C/COMP.INICIAL  4-BOLSA C/COMP.FINAL 5-SUCATA LAB  6-SUCATA TAMPA INICIAL  7-SUCATA TAMPA FINAL
					AADD(aTURNO,{ZZ5->ZZ5_BLSCI,ZZ5->ZZ5_BLSCF,ZZ5->ZZ5_BLCCI,ZZ5->ZZ5_BLCCF,ZZ5->ZZ5_SUCLAB,ZZ5->ZZ5_SCTPIT,ZZ5->ZZ5_SCTPFT})
					M->ZZ5_TURNO  := ZZ5->ZZ5_TURNO
					M->ZZ5_DATA   := ZZ5->ZZ5_DATA
					M->ZZ5_SUP    := ZZ5->ZZ5_SUP
					M->ZZ5_FLAG   := ZZ5->ZZ5_FLAG
					M->ZZ5_SPOILA := ZZ5->ZZ5_SPOILA
				Endif
				*--*
				DbSkip()
			Enddo
			
			*--*
			fCabec()
			*--*
			//@ li,003 Psay "ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป"
			@ li,003 Psay "-------------------------------------------------------------------------------------"
			li:=li+1
			@ li,003 Psay "บ"
			@ li,005 Psay "Bolsas sem compound (Inicio)........................................: "+TRANSFORM(aTURNO[1,1],"@E 9999999")
			@ li,087 Psay "บ"
			li:=li+1
			@ li,003 Psay "บ"
			@ li,005 Psay "Bolsas sem Compound (Final )........................................: "+TRANSFORM(aTURNO[1,2],"@E 9999999")
			@ li,087 Psay "บ"
			li:=li+1
			@ li,003 Psay "บ"
			@ li,005 Psay "Bolsas sem Compound Feitas, Usadas e/ou Reoperadas no Turno.........: "+TRANSFORM(aTURNO[1,2]-aTURNO[1,1],"@E 9999999")
			@ li,087 Psay "บ"
			li:=li+1
			//@ li,003 Psay "ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ"
			@ li,003 Psay "-------------------------------------------------------------------------------------"
			*--*
			li:=li+1
			//@ li,003 Psay "ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป"
			@ li,003 Psay "-------------------------------------------------------------------------------------"			
			li:=li+1
			@ li,003 Psay "บ"
			@ li,005 Psay "Bolsas com compound (Inicio)........................................: "+TRANSFORM(aTURNO[1,3],"@E 9999999")
			@ li,087 Psay "บ"
			li:=li+1
			@ li,003 Psay "บ"
			@ li,005 Psay "Bolsas com Compound (Final )........................................: "+TRANSFORM(aTURNO[1,4],"@E 9999999")
			@ li,087 Psay "บ"
			li:=li+1
			@ li,003 Psay "บ"
			@ li,005 Psay "Bolsas com Compound Feitas, Usadas e/ou Reoperadas no Turno.........: "+TRANSFORM(aTURNO[1,4]-aTURNO[1,3],"@E 9999999")
			@ li,087 Psay "บ"
			li:=li+1
			//@ li,003 Psay "ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ"
			@ li,003 Psay "-------------------------------------------------------------------------------------"			
			*--*
			li:=li+1
			//@ li,003 Psay "ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป"
			@ li,003 Psay "-------------------------------------------------------------------------------------"			
			li:=li+1
			@ li,003 Psay "บ"
			@ li,005 Psay "Estoque de Tampa Basica(Shell sem Compound) em Milheiro.........: "+TRANSFORM(aTURNO[1,2]*600,"@E 999,999,999")
			@ li,087 Psay "บ"
			li:=li+1
			@ li,003 Psay "บ"
			@ li,005 Psay "Estoque de Tampa Basica(Shell com Compound) em Milheiro.........: "+TRANSFORM(aTURNO[1,4]*600,"@E 999,999,999")
			@ li,087 Psay "บ"
			li:=li+1
			@ li,003 Psay "บ"
			@ li,005 Psay "Saldo Total de Tampa Basica(com e sem Compound) em Milheiro.....: "+TRANSFORM((aTURNO[1,2]+aTURNO[1,4])*600,"@E 999,999,999")
			@ li,087 Psay "บ"
			li:=li+1
			//@ li,003 Psay "ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ"
			@ li,003 Psay "-------------------------------------------------------------------------------------"			
			li:=li+1
			*--*
			// DADOS DE PRODUCAO
			//@ li,003 Psay "ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป"
			@ li,003 Psay "-------------------------------------------------------------------------------------"			
			li:=li+1
			For I := 1 To Len(aSHELL)
				@ li,003 Psay "บ"
				@ li,005 Psay aSHELL[I,1]+"................................: "+TRANSFORM(aSHELL[I,2],"@E 999,999,999")+"  "+TRANSFORM(aSHELL[I,3],"999")+"%"
				@ li,087 Psay "บ"
				li:=li+1
			Next
			//@ li,003 Psay "ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ"
			@ li,003 Psay "-------------------------------------------------------------------------------------"			
			li:=li+1
			*--*
			nEFICLINER := 0
			nTLLINER   := 0
			//@ li,003 Psay "ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป"
			@ li,003 Psay "-------------------------------------------------------------------------------------"			
			li:=li+1
			For I := 1 To Len(aLINER)
				@ li,003 Psay "บ"
				@ li,005 Psay aLINER[I,1]+"................................: "+TRANSFORM(aLINER[I,2],"@E 999,999,999")+"  "+TRANSFORM(aLINER[I,3],"999")+"%"
				@ li,087 Psay "บ"
				li:=li+1
				nEFICLINER := ROUND((nEFICLINER+aLINER[I,3])/I,0)
				nTLLINER   := nTLLINER+aLINER[I,2]
			Next
			@ li,003 Psay "บ"
			@ li,005 Psay "Total "+SUBS(aLINER[1,1],1,5)+"...................................................: "+TRANSFORM(nTLLINER,"@E 999,999,999")+"  "+TRANSFORM(nEFICLINER,"999")+"%"
			@ li,087 Psay "บ"
			li:=li+1
			//@ li,003 Psay "ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ"
			@ li,003 Psay "-------------------------------------------------------------------------------------"			
			li:=li+1
			*--*
			nEFICCONV := 0
			nTLCONV   := 0
			//@ li,003 Psay "ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป"
			@ li,003 Psay "-------------------------------------------------------------------------------------"			
			li:=li+1
			For I := 1 To Len(aCONV)
				@ li,003 Psay "บ"
				@ li,005 Psay  aCONV[I,1]+"................................: "+TRANSFORM(aCONV[I,2],"@E 999,999,999")+"  "+TRANSFORM(aCONV[I,3],"999")+"%"
				@ li,087 Psay "บ"
				nTLCONV := nTLCONV+aCONV[I,2]
				nEFICCONV := ROUND((nEFICCONV+aCONV[I,3])/I,0)
				li:=li+1
			Next
			@ li,003 Psay "บ"
			@ li,005 Psay "Total "+SUBS(aCONV[1,1],1,10)+"..............................................: "+TRANSFORM(nTLCONV,"@E 999,999,999")+"  "+TRANSFORM(nEFICCONV,"999")+"%"
			@ li,087 Psay "บ"
			li:=li+1
			//@ li,003 Psay "ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ"
			@ li,003 Psay "-------------------------------------------------------------------------------------"			
			li:=li+1
			*--*
			nEFICBAGG := 0
			nTLBAGG   := 0
			//@ li,003 Psay "ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป"
			@ li,003 Psay "-------------------------------------------------------------------------------------"			
			li:=li+1
			For I := 1 To Len(aBAGG)
				@ li,003 Psay "บ"
				@ li,005 Psay  aBAGG[I,1]+"................................: "+TRANSFORM(aBAGG[I,2],"@E 999,999,999")+"  "+TRANSFORM(aBAGG[I,3],"999")+"%"
				@ li,087 Psay "บ"
				nTLBAGG := nTLBAGG+aBAGG[I,2]
				nEFICBAGG := ROUND((nEFICBAGG+aBAGG[I,3])/I,0)
				li:=li+1
			Next
			//@ li,003 Psay "ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ"
			@ li,003 Psay "-------------------------------------------------------------------------------------"			
			li:=li+1
			*--*
			nNPALBG1L1 := 0
			nNPALBG1L2 := 0
			nNPALBG1L3 := 0
			nNPALBG2L1 := 0
			nNPALBG2L2 := 0
			nNPALBG2L3 := 0
			*--*
			dbSelectArea("SD3")
			dbSetOrder(7)
			If DbSeek(xFilial("SD3")+DTOS(M->ZZ5_DATA))
				Do While SD3->D3_EMISSAO==M->ZZ5_DATA
  	   	           If SD3->D3_CF == "PR0" .AND. EMPTY(D3_ESTORNO)			
					 If SD3->D3_CLINHA=="1" .AND. SD3->D3_CTURNO == RTRIM(M->ZZ5_TURNO) 
					  	nNPALBG1L1 := nNPALBG1L1 + 1
					 ElseIf SD3->D3_CLINHA=="2" .AND. SD3->D3_CTURNO == RTRIM(M->ZZ5_TURNO) 
						nNPALBG1L2 := nNPALBG1L2 + 1
					 ElseIf SD3->D3_CLINHA=="3" .AND. SD3->D3_CTURNO == RTRIM(M->ZZ5_TURNO) 
						nNPALBG1L3 := nNPALBG1L3 + 1
					 ElseIf SD3->D3_CLINHA=="4" .AND. SD3->D3_CTURNO == RTRIM(M->ZZ5_TURNO) 
						nNPALBG2L1 := nNPALBG2L1 + 1
					 ElseIf SD3->D3_CLINHA=="5" .AND. SD3->D3_CTURNO == RTRIM(M->ZZ5_TURNO) 
						nNPALBG2L2 := nNPALBG2L2 + 1
					 ElseIf SD3->D3_CLINHA=="6" .AND. SD3->D3_CTURNO == RTRIM(M->ZZ5_TURNO) 
						nNPALBG2L3 := nNPALBG2L3 + 1
					 Endif
					*--*
				   Endif
				   dbSkip()
				Enddo
			Endif
			*--*
			dbSelectArea("ZZ5")
			//@ li,003 Psay "ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป"
			@ li,003 Psay "-------------------------------------------------------------------------------------"			
			li:=li+1
			@ li,003 Psay "บ"
			@ li,005 Psay "                        1a LINHA NoPALLETS 2a LINHA NoPALLETS  3a LINHA NoPALLETS"
			@ li,087 Psay "บ"
			*--*
			For I := 1 To Len(aLINP)  // bagger por linha de producao
				li:=li+1
				@ li,003 Psay "บ"
				@ li,005 Psay "BAGGER #"+Iif(I<2,"1","2")+".............: "
				@ li,030 Psay ALINP[I,1] Picture "@E 9999999"
				@ li,041 Psay Iif(I<2,nNPALBG1L1,nNPALBG2L1) Picture "@E 999"
				@ li,049 Psay ALINP[I,2] Picture "@E 9999999"
				@ li,060 Psay Iif(I<2,nNPALBG1L2,nNPALBG2L2) Picture "@E 999"
				@ li,069 Psay ALINP[I,2] Picture "@E 9999999"
				@ li,079 Psay Iif(I<2,nNPALBG1L3,nNPALBG2L3) Picture "@E 999"
				@ li,087 Psay "บ"
				*--*
				//            @ li,005 Psay "Producao So p/Cerveja.:"
				//            @ li,030 Psay ALINP[I,4] Picture "@E 9999999"
				//            @ li,049 Psay ALINP[I,5] Picture "@E 9999999"
				//            @ li,069 Psay ALINP[I,6] Picture "@E 9999999"
				//            li:=li+1
				//            @ li,005 Psay "Prod.Retida p/Reoperar:"
				//            @ li,020 Psay ALINP[I,7] Picture "@E 9999999"
				//            @ li,049 Psay ALINP[I,8] Picture "@E 9999999"
				//            @ li,069 Psay ALINP[I,9] Picture "@E 9999999"
				//            li:=li+1
				//            @ li,005 Psay "Prod.Retida p/Inspecao:"
				//            @ li,030 Psay ALINP[I,10] Picture "@E 9999999"
				//            @ li,049 Psay ALINP[I,11] Picture "@E 9999999"
				//            @ li,069 Psay ALINP[I,12] Picture "@E 9999999"
				//            li:=li+1
				//            @ li,005 Psay "Lib.Retencao/Inspecao.:"
				//            @ li,030 Psay ALINP[I,13] Picture "@E 9999999"
				//            @ li,049 Psay ALINP[I,14] Picture "@E 9999999"
				//            @ li,069 Psay ALINP[I,15] Picture "@E 9999999"
				//            li:=li+2
			Next
			li:=li+1
			//@ li,003 Psay "ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ"
			@ li,003 Psay "-------------------------------------------------------------------------------------"			
			li:=li+1
			
			*--* // DADOS DE SUCATA DE PRODUCAO E BOBINA
			nTLSUCATA := 0
			nSUCSHELL := 0.0
			*--*
			//@ li,003 Psay "ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป"
			@ li,003 Psay "-------------------------------------------------------------------------------------"			
			li:=li+1
			@ li,003 Psay "บ                                                     SUCATA(Kg)      SUCATA(Ends)  บ"
			li:=li+1
			For I := 1 To Len(aSHELL)
				//                         1         2         3         4         5         6         7         8         9
				//               0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
				//               Sucata Prensa 123456789012345678901234567890........................:  99999999.9
				@ li,003 Psay "บ"
				@ li,005 Psay "Sucata Prensa "+aSHELL[I,1]+".......:"+TRANSFORM(aSHELL[I,4],"@E 99999999.9")+"   "+TRANSFORM(aSHELL[I,4]/nPSTMPSH,"@E 999,999,999")
				@ li,087 Psay "บ"
				nTLSUCATA := nTLSUCATA+aSHELL[I,4]
				nSUCSHELL := nSUCSHELL+aSHELL[I,4]
				li:=li+1
			Next
			*--*
			nSUCLINER := 0.0
			For I := 1 To Len(aLINER)
				@ li,003 Psay "บ"
				@ li,005 Psay "Sucata "+aLINER[I,1]+"..............:"+TRANSFORM(aLINER[I,4],"@E 99999999.9")+"   "+TRANSFORM(aLINER[I,4]/nPSTMPLN,"@E 999,999,999")
				@ li,087 Psay "บ"
				nTLSUCATA := nTLSUCATA+aLINER[I,4]
				nSUCLINER := nSUCLINER+aLINER[I,4]
				li:=li+1
			Next
			*--*
			nSUCCONV := 0.0
			For I := 1 To Len(aCONV)
				@ li,003 Psay "บ"
				@ li,005 Psay "Sucata Prensa "+aCONV[I,1]+".......:"+TRANSFORM(aCONV[I,4],"@E 99999999.9")+"   "+TRANSFORM(aCONV[I,4]/nPSTMPCP,"@E 999,999,999")
				@ li,087 Psay "บ"
				nTLSUCATA := nTLSUCATA+aCONV[I,4]
				nSUCCONV  := nSUCCONV+aCONV[I,4]
				li:=li+1
			Next
			nSUCBAGG := 0.0
			For I := 1 To Len(aBAGG)
				@ li,003 Psay "บ"
				@ li,005 Psay "Sucata "+aBAGG[I,1]+"..............:"+TRANSFORM(aBAGG[I,4],"@E 99999999.9")+"   "+TRANSFORM(aBAGG[I,4]/nPSTMPBG,"@E 999,999,999")
				@ li,087 Psay "บ"
				nTLSUCATA := nTLSUCATA+aBAGG[I,4]
				nSUCBAGG  := nSUCBAGG+aBAGG[I,4]
				li:=li+1
			Next
			*--*
			@ li,003 Psay "บ"
			@ li,005 Psay "Sucata Laboratorio.................................:"+TRANSFORM(aTURNO[1,5],"@E 99999999.9")+"   "+TRANSFORM(aTURNO[1,5]/nPSTMPCP,"@E 999,999,999")
			@ li,087 Psay "บ"
			li:=li+1
			*--*
			nSUCBOBINA := 0.0
			nSUCBSHELL := 0.0
			nSUCBCONV  := 0.0
			For I := 1 To Len(aSHELL)
				nSUCBOBINA := nSUCBOBINA+aSHELL[I,5]
				nSUCBSHELL := nSUCBSHELL+aSHELL[I,5]
			Next
			For I := 1 To Len(aCONV)
				nSUCBOBINA := nSUCBOBINA+aCONV[I,5]
				nSUCBCONV   := nSUCBCONV+aCONV[I,5]
			Next
			@ li,003 Psay "บ"
			@ li,005 Psay "Sucata Bobinas.....................................:"+TRANSFORM(nSUCBOBINA,"@E 99999999.9")+"   "+TRANSFORM((nSUCBSHELL/nPSTMPBSH)+(nSUCBCONV/nPSTMPBCP),"@E 999,999,999")
			@ li,087 Psay "บ"
			nTLSUCATA := nTLSUCATA+nSUCBOBINA+aTURNO[1,5]
			nTLTAMPAS := (nSUCBSHELL/nPSTMPBSH)+(nSUCBCONV/nPSTMPBCP)+(aTURNO[1,5]/nPSTMPCP)+(nSUCBAGG/nPSTMPBG)+(nSUCCONV/nPSTMPCP)+(nSUCLINER/nPSTMPLN)+(nSUCSHELL/nPSTMPSH)
			li:=li+1
			@ li,003 Psay "บ"
			@ li,005 Psay "TOTAL SUCATA(Kg)...................................:"+TRANSFORM(nTLSUCATA,"@E 99999999.9")+"   "+TRANSFORM(nTLTAMPAS,"@E 999,999,999")
			@ li,087 Psay "บ"
			nSPOITUR := (nTLTAMPAS/(nTLTAMPAS+nTLBAGG))*100
			*--*
			li:=li+1
			@ li,003 Psay "บ"
			@ li,005 Psay "Spoilage( % ).......................................................:    "+TRANSFORM(nSPOITUR,"@E 999.99")+"%"
			@ li,087 Psay "บ"
			li:=li+1
			//@ li,003 Psay "ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ"
			@ li,003 Psay "-------------------------------------------------------------------------------------"			
			li:=li+1
			*--*
			//@ li,003 Psay "ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป"
			@ li,003 Psay "-------------------------------------------------------------------------------------"			
			li:=li+1
			@ li,003 Psay "บ"
			@ li,005 Psay "Peso da Sucata de Tampas no Inicio do Turno(Kg).....................: "+TRANSFORM(aTURNO[1,6],"@E 99999999.9")
			@ li,087 Psay "บ"
			li:=li+1
			@ li,003 Psay "บ"
			@ li,005 Psay "Peso da Sucata de Tampas no Final  do Turno(Kg).....................: "+TRANSFORM(aTURNO[1,7],"@E 99999999.9")
			@ li,087 Psay "บ"
			li:=li+1
			@ li,003 Psay "บ"
			@ li,087 Psay "บ"
			li:=li+1
			@ li,003 Psay "บ"
			@ li,005 Psay "TOTAL DE SUCATA DO TURNO............................................: "+TRANSFORM(aTURNO[1,7]-aTURNO[1,6],"@E 99999999.9")
			@ li,087 Psay "บ"
			li:=li+1
			//@ li,003 Psay "ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ"
			@ li,003 Psay "-------------------------------------------------------------------------------------"			
			li:=li+1
			*--*
			//@ li,003 Psay "ษอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออป"
			@ li,003 Psay "-------------------------------------------------------------------------------------"			
			li:=li+1
			@ li,003 Psay "บ"
			*--*
			//nEFICTURN := (nTLBAGG/((nMETABG*12*2)*nTAMPASBG))*100 
			nEFICTURN := (nTLBAGG/((nMETABG*12)*nTAMPASBG))*100
			*--*
			@ li,005 Psay "PRODUCAO DA LINHA DE TAMPA....................................:"+TRANSFORM(nTLBAGG,"@E 999,999,999")+"  "+TRANSFORM(nEFICTURN,"999")+"%"
			@ li,087 Psay "บ"
			li:=li+1
			//@ li,003 Psay "ศอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผ"
			@ li,003 Psay "-------------------------------------------------------------------------------------"			
			*--*
			// Eject
			*--*
			
			
			
			*--*  EFICIENCIA
			//         nEFICSHELL := 0
			//         For I := 1 To Len(aSHELL)
			//            nEFICSHELL := ROUND((nEFICSHELL+aSHELL[I,3])/I,0)
			//         Next
			//         *--*
			//         nEFICLINER := 0
			//         For I := 1 To Len(aLINER)
			//            nEFICLINER := ROUND((nEFICLINER+aLINER[I,3])/I,0)
			//         Next
			//         *--*
			//         nEFICCONV := 0
			//         For I := 1 To Len(aCONV)
			//            nEFICCONV := ROUND((nEFICCONV+aCONV[I,3])/I,0)
			//         Next
			//         *--*
			//         nPRODBAGG := 0
			//         nEFICBAGG := 0
			//         For I := 1 To Len(aBAGG)
			//            nPRODBAGG := nPRODBAGG+aBAGG[I,2]
			//            nEFICBAGG := ROUND((nEFICBAGG+aBAGG[I,3])/I,0)
			//         Next
			//         *--*
			//         @ li,005 Psay "EFICIENCIA PRENSA SHELL ( % ).......................................: "+TRANSFORM(nEFICSHELL,"999")+"%"
			//         li:=li+2
			//         @ li,005 Psay "EFICIENCIA LINERS ( % ).............................................: "+TRANSFORM(nEFICLINER,"999")+"%"
			//         li:=li+2
			//         @ li,005 Psay "EFICIENCIA PRENSA CONVERSION ( % )..................................: "+TRANSFORM(nEFICCONV,"999")+"%"
			//         li:=li+1
			//         @ li,005 Psay "EFICIENCIA DA LINHA DE TAMPA ( % )..................................: "+TRANSFORM(nEFICBAGG,"999")+"%"
		Else
			dbSelectArea("ZZ5")
			DbSkip()
		Endif
	Else
		*--*
		dbSelectArea("ZZ5")
		DbSkip()
	Endif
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
// Substituido pelo assistente de conversao do AP6 IDE em 12/11/02 ==> Function fCabec
Static Function fCabec()
li:=0
@ li,005 Psay AVALIMP(80)
li:=li+1
@ li,005 Psay PADC("CROWN EMBALAGENS DA AMAZONIA LTDA.",80)
li:=li+2
@ li,005 Psay PADC("I N F O R M E   D E   P R O D U C A O   D E   T U R N O",80)
li:=li+1
@ li,005 Psay "Data de Producao: " + DTOC(M->ZZ5_DATA) + "  Turno: " + M->ZZ5_TURNO + " Supervisor: " + M->ZZ5_SUP + " Status: "+IIF(Empty(M->ZZ5_FLAG),"ABERTO","FECHADO")
li:=li+1
Return(nil)
