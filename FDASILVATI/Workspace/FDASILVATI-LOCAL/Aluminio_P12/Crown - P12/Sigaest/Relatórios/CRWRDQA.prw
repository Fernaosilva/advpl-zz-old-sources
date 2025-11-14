#include "rwmake.ch"        // incluido pelo assistente de conversao do AP6 IDE em 31/10/02
#IFNDEF WINDOWS
        #DEFINE PSay SAY
#ENDIF

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤└o    Ё CRWRDQA  Ё Autor ЁEduardo Arcieri        Ё Data Ё 02/12/99 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤└o Ё Emissao de Certificado de Analise                          Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё SIGAEST                                                    Ё╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё         ATUALIZACOES SOFRIDAS DESDE A CONSTRU─AO INICIAL.             Ё╠╠
╠╠цдддддддддддддддбддддддддбдддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё  PROGRAMADOR  Ё  DATA  Ё ALTERACAO OCORRIDA 				          Ё╠╠
╠╠цдддддддддддддддеддддддддедддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁLuiz Cesar     Ё22/11/06ЁDados do Certificado traduzidos p/Portugues   Ё╠╠
╠╠ЁLuiz Cesar     Ё14/12/06ЁFixar valor na espessura do aluminio          Ё╠╠
╠╠ЁLuiz Cesar     Ё02/01/07ЁClassificacao de caracteristica conforme cor  Ё╠╠
╠╠ЁLuiz Cesar     Ё02/03/07ЁRetirar valor fixo na espessura do aluminio   Ё╠╠
╠╠ЁMarion         Ё17/07/07ЁProjeto CEMA                                  Ё╠╠
╠╠юдддддддддддддддаддддддддадддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/

User Function CRWRDQA()        // incluido pelo assistente de conversao do AP6 IDE em 31/10/02

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Declaracao de variaveis utilizadas no programa atraves da funcao    Ё
//Ё SetPrvt, que criara somente as variaveis definidas pelo usuario,    Ё
//Ё identificando as variaveis publicas do sistema utilizadas no codigo Ё
//Ё Incluido pelo assistente de conversao do AP6 IDE                    Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

SetPrvt("TITULO,CDESC1,CDESC2,CDESC3,CSTRING,AORD")
SetPrvt("WNREL,ARETURN,NLASTKEY,CPERG,TAMANHO,NTIPO")
SetPrvt("CRODATXT,NCNTIMPR,CCOND,CNOMARQ,LI,M_PAG")
SetPrvt("CABEC1,CABEC2,MCOD,MTYPE,MKIND,MCOLOR")
SetPrvt("MTABCOLOR,MDATAPR,MMACHINE,MCDIAMET,MUNITS2,MCOPENIN")
SetPrvt("MDEPTH,MPOPFORC,MPUSHFOR,MTABSTRE,MBUCKLE,MMETAL")

#IFNDEF WINDOWS
// Movido para o inicio do arquivo pelo assistente de conversao do AP5 IDE em 31/10/02 ==>         #DEFINE PSay SAY
#ENDIF
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis obrigatorias dos programas de relatorio            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
titulo   := "CERTIFICADO DE ANALISE (Analysis Certificate) - Simples Conferencia"
cDesc1   := "Emite um certificado de analise baseado nos dados fornecidos nos"
cDesc2   := "parametros.                                                     "
cDesc3   := "a rotina ┌ RDMAKE."
cString  := "SZW"
aOrd     := {}
wnrel    := "CRWDQA"

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis padrao de todos os relatorios         				  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aReturn:= { "Zebrado", 1,"Administracao", 1, 2, 1, "",1 }
nLastKey:= 0
cPerg := "CRWDQA"

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica as perguntas selecionadas                           Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis utilizadas para parametros                         Ё
//Ё mv_par01     // Maquina                                      Ё
//Ё mv_par02     // Data de Producao                             Ё
//Ё mv_par03     // Produto                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
pergunte(cPerg,.f.)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Envia controle para a funcao SETPRINT                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd) 

nLastKey:=IIf(LastKey()==27,27,nLastKey)
If nLastKey == 27
   Return
Endif
SetDefault(aReturn,cString)
nLastKey:=IIf(LastKey()==27,27,nLastKey)
If nLastKey == 27
   Return
Endif
#IFDEF WINDOWS
   RptStatus({|| C885Imp()})// Substituido pelo assistente de conversao do AP6 IDE em 31/10/02 ==>    RptStatus({|| Execute(C885Imp)})
// Substituido pelo assistente de conversao do AP6 IDE em 31/10/02 ==>    FUNCTION C885Imp
Static FUNCTION C885Imp()
#ENDIF
/*

эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбддддддддддбдддддддбдддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё C885IMP  Ё Autor Ё Rodrigo de A. SartorioЁ Data Ё 13/01/97 Ё╠╠
╠╠цддддддддддеддддддддддадддддддадддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Chamada do Relatorio                                       Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё CRWRDQA                                                    Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis locais exclusivas deste programa                   Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Tamanho  := "M"
nTipo    := 0
cRodaTxt := "REGISTRO(S)"
nCntImpr := 0

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Condicao de Filtragem do SB1                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды

cCond := 'ZW_FILIAL=="'+xFilial("SZW") //+'.And.'
//cCond :=cCond+ 'B1_COD>="'+mv_par01+'".And.B1_COD<="'+mv_par02+'"'

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Pega o nome do arquivo de indice de trabalho             Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cNomArq := CriaTrab("",.F.)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria o indice de trabalho                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("SZW")
IndRegua("SZW",cNomArq,"ZW_FILIAL+ZW_MACHINE+DTOS(ZW_DATAPR)+ZW_COD",,,"Selecionando Registros...")
dbGoTop()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis para controlar cursor de progressao     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
SetRegua(LastRec())

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa os codigos de caracter Comprimido/Normal da impressora Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nTipo  := IIF(aReturn[4]==1,18,15)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Contadores de linha e pagina                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
li := 80
m_pag := 1

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria o cabecalho.                                        Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cabec1 := "                  "
cabec2 := "                  "


//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona o Arquivo de Cadastro Generico de Produtos na ordem correta.  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
dbSelectArea("SB1")
dbSetOrder(1)
dbSelectArea("SB1")

dbSelectArea("SZW")
dbSetOrder(1)
dbSelectArea("SZW")

dbSeek(xFilial()+MV_par01+DTOS(MV_par02)+MV_par03)
If Found()
   mCOD         := ZW_COD
   mTYPE        := ZW_TYPE
   mKIND        := ZW_KIND
   mCOLOR       := ZW_COLOR
   mTABCOLOR    := ZW_TABCOL
   mDATAPR      := STRZERO(DAY(ZW_DATAPR),2)+"/"+STRZERO(MONTH(ZW_DATAPR),2)+"/"+STRZERO(YEAR(ZW_DATAPR),4)
   mMACHINE     := ZW_MACHINE
   mCDIAMET     := ZW_CDIAMET
   mUNITS2      := ZW_UNITS2
   mCOPENIN     := ZW_COPENIN
   mDEPTH       := ZW_DEPTH
   mPOPFORC     := ZW_POPFORC
   mPUSHFOR     := ZW_PUSHFOR
   mTABSTRE     := ZW_TABSTRE
   mBUCKLE      := ZW_BUCKLE
   mMETAL       := ZW_METAL         
   mA_ESP       := ZW_A_ESP
   mA_INS       := ZW_A_INS
   mA_VED       := ZW_A_VED 
   
   //-*
   cabec(titulo,cabec1,cabec2,wnrel,Tamanho,nTipo)
   //-*

/*---------------------------------------------------------------*
 *  Alterado por Luiz Cesar - 22/11/2006 - Titulos dos campos traduzidos p/ o Portugues       *
 *---------------------------------------------------------------*/

   li:=li+2
   @ li,023 PSay "DEPARTAMENTO DE QUALIDADE ASSEGURADA"
   li:=li+4
   @ li,001 PSay " -------------------------------------------------------------------------------"
   li:=li+1
   @ li,001 PSay "|                                DADOS DA TAMPA                                 |"
   li:=li+1
   @ li,001 PSay "|-------------------------------------------------------------------------------|"
   li:=li+1
   @ li,001 PSay "|        TAMANHO       |      TIPO      |       COR        |     COR DO ANEL    |"
   li:=li+1
   @ li,001 PSay "|----------------------|----------------|------------------|--------------------|"
   li:=li+1
   @ li,001 PSay "|"   
   @ li,009 PSay mTYPE
   @ li,024 PSay "|"
   @ li,032 PSay mKIND
   @ li,041 PSay "|"
   @ li,048 PSay mCOLOR
   @ li,060 PSay "|"
   @ li,069 PSay mTABCOLOR
   @ li,081 PSay "|"
   li:=li+1
   @ li,001 PSay " -------------------------------------------------------------------------------"
   li:=li+2
   @ li,001 PSay " -------------------------------------------------------------------------------"
   li:=li+1
   @ li,001 PSay "|                               DADOS DA PRODUCAO                               |"
   li:=li+1
   @ li,001 PSay "|---------------------------------------|---------------------------------------|"
   li:=li+1
   @ li,001 PSay "|          DATA        |    MAQUINA     |  DATA EXPEDICAO  |    QUANTIDADE      |"
   li:=li+1
   @ li,001 PSay "|----------------------|----------------|------------------|--------------------|"
   li:=li+1
   @ li,001 PSay "|"   
   @ li,009 PSay mDATAPR
   @ li,024 PSay "|"   
   @ li,032 PSay mMACHINE
   @ li,041 PSay "|"   
   @ li,060 PSay "|"
   @ li,081 PSay "|"   
   li:=li+1
   @ li,001 PSay " -------------------------------------------------------------------------------"
   li:=li+6
   @ li,001 PSay "                                                           RESULTADOS"
   li:=li+1
   @ li,001 PSay " ------------------------------------------------------------------------------------------------------ "
   li:=li+1
   @ li,001 PSay "|                                                        |     ESPECIFICACOES    |                     |"
   li:=li+1
   @ li,001 PSay "|--------------------------------------------------------|-----------------------|---------------------|"
   li:=li+1
   @ li,001 PSay "|         CARACTERISTICAS                                |    MIN.   |    MAX.   | UNIDADE|*RESULTADOS |"
   li:=li+1
   @ li,001 PSay "|--------------------------------------------------------|-----------|-----------|--------|------------|"
   li:=li+1
   @ li,001 PSay "|1. CURL DIAMETER (DIAMETRO DA REBORDA)                  |   2,330   |   2.350   |  Inch  |"
   @ li,096 PSay mCDIAMET Picture "@E 9.999"
   @ li,104 PSay "|"
   li:=li+1
   @ li,001 PSay "|2. UNITS PER 2 INCH (UNIDADES POR 2 POLEGADAS)          |    23     |    26     |  Units |"
   @ li,097 PSay mUNITS2  Picture "@E 99"
   @ li,104 PSay "|"
   li:=li+1
   @ li,001 PSay "|3. CURL OPENING (ABERTURA DA REBORDA)                   |   0.107   |     -     |  Inch  |"
   @ li,096 PSay mCOPENIN Picture "@E 9.999"
   @ li,104 PSay "|"
   li:=li+1
   @ li,001 PSay "|4. COUNTERSINK DETPH (PROFUNDIDADE DO ESCAREADO)        |   0.265   |   0.275   |  Inch  |"
   @ li,096 PSay mDEPTH   Picture "@E 9.999"
   @ li,104 PSay "|"
   li:=li+1
   @ li,001 PSay "|5. POP FORCE (FORCA POP)                                |     -     |   5,00    |  Lbf   |"
   @ li,096 PSay mPOPFORC Picture "@E 9.99"
   @ li,104 PSay "|"
   li:=li+1
   @ li,001 PSay "|6. PUSH FORCE (FORCA PUSH)                              |     -     |   6,00    |  Lbf   |"
   @ li,096 PSay mPUSHFOR Picture "@E 9.99"
   @ li,104 PSay "|"
   li:=li+1
   @ li,001 PSay "|7. TAB STRENGTH (RESISTENCIA DO ANEL)                   |   6,00    |    -      |  Lbf   |"
   @ li,096 PSay mTABSTRE Picture "@E 9.99"                    
   @ li,104 PSay "|"
   li:=li+1
   @ li,001 PSay "|8. BUCKLE RESISTANCE (RESISTENCIA AO ESTUFAMENTO)       |   90,0    |    -      |  PSI   |"
   @ li,096 PSay mBUCKLE  Picture "@E 999.9"                    
   @ li,104 PSay "|"
   li:=li+1
/*---------------------------------------------------------------*
 *  Alterado por Luiz Cesar - 02/01/2006 - Mudanca de descricao e limites conforme classificacao da cor
 *---------------------------------------------------------------*/
   if     alltrim(MCOLOR)="GOLD"
      @ li,001 PSay "|9. METAL EXPOSURE(BEVERAGE)(METAL EXPOSTO-CERVEJA)      |     -     |   25,0    |  mA    |"
   elseif alltrim(MCOLOR)="SILVER"
      @ li,001 PSay "|9. METAL EXPOSURE(BEVERAGE)(METAL EXPOSTO-REFRIGERANTE) |     -     |    5,0    |  mA    |"
   else
      @ li,001 PSay "|9. METAL EXPOSURE(BEVERAGE)(METAL EXPOSTO)              |     -     |   25,0    |  mA    |"
   endif
   @ li,096 PSay mMETAL   Picture "@E 99.9"                    
   @ li,104 PSay "|"
   li:=li+1
   @ li,001 PSay "|10. ESPESSURA DO ALUMINIO S/ REVESTIMENTO               |   0,0083  |   0,0093  |  pol   |"
/*---------------------------------------------------------------*
 *  Alterado por Luiz Cesar - 02/03/2007 
 *---------------------------------------------------------------*/
   @ li,096 PSay mA_ESP   Picture "@E 9.9999"                    
   @ li,104 PSay "|"
   li:=li+1
   @ li,001 PSay "|11. ESPECIFICACAO DO VEDANTE                            |    16     |    24     |  mg    |"
   @ li,097 PSay mA_VED   Picture "@E 99"
   @ li,104 PSay "|"
   li:=li+1
   @ li,001 PSay "|12. INSPECAO VISUAL / DESEMPENHO DE ABERTURA            |     -     |     -     |   -    |"
   @ li,096 PSay mA_INS   Picture "@!"                    
   @ li,104 PSay "|"
   li:=li+1 
   @ li,001 PSay " ------------------------------------------------------------------------------------------------------ "
   li:=li+3
   @ li,001 PSay "   * Medias obtidas diretamente do sistema de CEP da producao do dia"
   li:=li+1
   @ li,001 Psay "   * O prazo de validade para as tampas e de 2 anos"
   li:=li+7
   @ li,001 PSay "            Aprovado por: ____________________________         Telefone.    "
   li:=li+1
   *--------------------------------------------*
   * Alterado por Marion em 17/07/07 - Projeto CEMA *
   *--------------------------------------------*
   //If SM0->M0_CODIGO+SM0->M0_CODFIL $ "3301"                                                              
   If SM0->M0_CODIGO+SM0->M0_CODFIL $ "0101"                                                             
   *--------------------------------------------*   
      @ li,001 PSay "                             Inspetor da Qualidade         055 (092) 2126 4971 / 4972"	
   else
      @ li,001 PSay "                             Inspetor da Qualidade         055 (079) 2106 3000"
   endif   
Endif

//IF li != 80
//	Roda(nCntImpr,cRodaTxt,Tamanho)
//EndIF

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Devolve as ordens originais do arquivo                       Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
RetIndex("SZW")
Set Filter to

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Apaga indice de trabalho                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cNomArq :=cNomArq+ OrdBagExt()
Delete File &(cNomArq)

Set Device to Screen

If aReturn[5] == 1
   Set Printer To
   dbCommitAll()
   OurSpool(wnrel)
Endif

MS_FLUSH()



//
//
//         1        2         3         4         5         6         7         8         9        10        11        12        13
//1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//                      DEPARTAMENTO DE QUALIDADE ASSEGURADA                    
//
//
//
//
//         1         2         3         4         5         6         7         8         9        10        11        12        13
//1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
// -------------------------------------------------------------------------------
//|                                DADOS DA TAMPA                                 |
//|-------------------------------------------------------------------------------|
//|        TAMANHO       |      TIPO      |       COR        |     COR DO ANEL    |
//|----------------------|----------------|------------------|--------------------|
//|       SOT - 202      |       STD      |      SILVER      |        BLUE        |
// ------------------------------------------------------------------------------- 
//
//         1        2         3         4         5         6         7         8         9        10        11        12        13
//1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
// ------------------------------------------------------------------------------- 
//|            DADOS DA PRODUCAO          |                                       |
//|---------------------------------------|---------------------------------------|
//|          DATA        |    MAQUINA     |  DATA EXPEDICAO  |    QUANTIDADE      |
//|----------------------|----------------|------------------|--------------------|
//|       XX/XX/XXXX     |       X        |    XX/XX/XXXX    |    XXX.XXX.XXX     |
// ------------------------------------------------------------------------------- 
//
//
//
//
//
//         1        2         3         4         5         6         7         8         9        10        11        12        13
//1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//                                                           RESULTADOS
// ------------------------------------------------------------------------------------------------------ 
//|                                                        |     ESPECIFICACOES    |                     |
//|--------------------------------------------------------|-----------------------|---------------------|
//|         CARACTERISTICAS                                |    MIN.   |    MAX.   | UNIDADE|*RESULTADOS |
//|--------------------------------------------------------|-----------|-----------|--------|------------|
//|1. CURL DIAMETER (DIAMETRO DA REBORDA)                  |   X.XXX   |   X.XXX   |  Inch  |    X.XXX   |
//|2. UNITS PER 2 INCH (UNIDADES POR 2 POLEGADAS)          |    XX     |    XX     |  Units |     XX     |
//|3. CURL OPENING (ABERTURA DA REBORDA)                   |   X.XXX   |   X.XXX   |  Inch  |    X.XXX   |
//|4. COUNTERSINK DETPH (PROFUNDIDADE DO ESCAREADO)        |   X.XXX   |   X.XXX   |  Inch  |    X.XXX   |
//|5. POP FORCE (FORCA POP)                                |     -     |     -     |  Lbf   |      -     |
//|6. PUSH FORCE (FORCA PUSH)                              |     -     |     -     |  Lbf   |      -     |
//|7. TAB STRENGTH (RESISTENCIA DO ANEL)                   |    X.X    |    X.X    |  Lbf   |     X.X    |
//|8. BUCKLE RESISTANCE (RESISTENCIA AO ESTUFAMENTO)       |   XX.X    |   XX.X    |  PSI   |    XX.X    |
//|9. METAL EXPOSURE(BEVERAGE)(METAL EXPOSTO-REFRIGERANTE) |     X     |     X     |  mA    |      X     |
// ------------------------------------------------------------------------------------------------------ 
//
//
//         1        2         3         4         5         6         7         8         9        10        11        12        13
//1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//   * Medias obtidas diretamente do sistema de CEP da producao do dia
//   * O prazo de validade para as tampas e de 2 anos
//
//   TICKETS:
//           XXXXXX, XXXXXX, XXXXXX, XXXXXX, XXXXXX, XXXXXX, XXXXXX, XXXXXX, XXXXXX
//           XXXXXX, XXXXXX, XXXXXX, XXXXXX, XXXXXX, XXXXXX, XXXXXX, XXXXXX, XXXXXX
//           XXXXXX, XXXXXX, XXXXXX, XXXXXX, XXXXXX, XXXXXX, XXXXXX, XXXXXX, XXXXXX
//           XXXXXX, XXXXXX, XXXXXX, XXXXXX, XXXXXX, XXXXXX, XXXXXX, XXXXXX, XXXXXX
//           XXXXXX, XXXXXX, XXXXXX, XXXXXX, XXXXXX, XXXXXX, XXXXXX, XXXXXX, XXXXXX
//         1        2         3         4         5         6         7         8         9        10        11        12        13
//1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//                                                                  
//             Approved by: ____________________________         Phone Nunber.
//                                Quality Inspector           055 (079) 249 1386
//
//         1        2         3         4         5         6         7         8         9        10        11        12        13
//1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//
//

