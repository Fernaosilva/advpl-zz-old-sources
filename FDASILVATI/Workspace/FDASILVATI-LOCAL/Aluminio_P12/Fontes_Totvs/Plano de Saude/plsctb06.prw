#INCLUDE 'PROTHEUS.CH'
#INCLUDE "plsctb05.ch"     

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPosicao do array para controle do processamento MultThreadณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
#DEFINE ARQUIVO		 		1
#DEFINE MARCA		 	  	2
#DEFINE QTD_REGISTROS		3
#DEFINE VAR_STATUS			4     

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFlag de processamento escrito no arquivo de controle ณ
//ณde threads                                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
#DEFINE OK		 		"OK"
#DEFINE ERRO		 	"ERRO"
                                                                                                  
static LFWCODFIL := FindFunction("FWCodFil")
static nHorIni   := 0 
static lLogCtb   := .f.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑฑ
ฑฑณFuncao    ณ PLSCTB06ณ Autor ณ Angelo Sperandio/Sandro Hoffman ณ Data ณ 15.11.05 ณฑฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑฑ
ฑฑณDescricao ณ Contabilizacao de Guias                                             ณฑฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑฑ
ฑฑณSintaxe   ณ PLSCTB06()                                                          ณฑฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑฑ
ฑฑณ Uso      ณ Advanced Protheus                                                   ณฑฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑฑ
ฑฑณ Alteracoes desde sua construcao inicial                                        ณฑฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑฑ
ฑฑณ Data     ณ BOPS ณ Programador ณ Breve Descricao                                ณฑฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑฑ
ฑฑณ 08/08/08 ณ      ณ Roger C.  ณ Modifica็ใo para contabilizar e flagar pelo BD7  ณฑฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
function PLSCTB06()

local NOPCA := 0
local ASAYS := {}
local ABUTTONS := {}
local AMARCADAS := {}
local ARECNOSM0 := {}
local NI
local LOPEN :=  .F. 
private CCADASTRO := iif((CPAISLOC) $ ("ANG|PTG"),"Contabiliza็ใo Off-line De Guias","Contabilizacao Off-Line de Guias")
private CPERG := "PLSCTB"


if (BD7->(fieldpos("BD7_LA"))==0) .or. ((BD7->(fieldpos("BD7_LAPRV"))==0) .or. (BD7->(fieldpos("BD7_DTPRO"))==0))
    AVISO(iif((CPAISLOC) $ ("ANG|PTG"),"Aten็ใo","Atencao"),"Para contabilizar as guias ้ necessแrio executar o compatibilizador U_UPDPLSAB()",{"OK"})
    return 
endif

if GETNEWPAR("MV_PLCBD7","1")=="2"
    AVISO(iif((CPAISLOC) $ ("ANG|PTG"),"Aten็ใo","Atencao"),"Para contabilizar as guias ้ necessario configurar o parametro MV_PLCBD7.",{"OK"})
    return 
endif

AtuSXB()
CRIASX1(CPERG)

PERGUNTE(CPERG, .T. )

aadd(ASAYS,iif((CPAISLOC) $ ("ANG|PTG"),"Este programa tem como objectivo criar os movimentos contabilํsticos off-line das","Este programa tem como objetivo gerar os lancamentos contabeis off-line das"))
aadd(ASAYS,iif((CPAISLOC) $ ("ANG|PTG"),"Guias movidas, de forma independente dos tํtulos criados.","guias lancadas, de forma independente dos titulos gerados."))

aadd(ABUTTONS,{5, .T. ,{|| PERGUNTE(CPERG, .T.  ) }})
aadd(ABUTTONS,{1, .T. ,{|| NOPCA:= 1, IF( CONAOK(), FECHABATCH(), NOPCA:=0 ) }})
aadd(ABUTTONS,{2, .T. ,{|| FECHABATCH() }})

FORMBATCH(CCADASTRO,ASAYS,ABUTTONS)


if NOPCA==1

    //foi necessario acresentar o xfilial do bd7 aqui pois caso a tabela seja compartilhada e o cidadao
    //por alguma razao esqueceu e deixou o parametro igual a sim, o sistema vai executar a query no BD7
    //n vezes iguais, sendo n o numero de filiais o que ้ um erro... 
    if MV_PAR13==1 .and. !Empty(xFilial('BD7'))
        MSAGUARDE({||UPDEMP(ARECNOSM0,LOPEN)},"Processando","Aguarde , processando prepara็ใo dos arquivos", .F. )
        if !(empty(ARECNOSM0))
            CFILBKP := CFILANT
            for NI := 1 to  len(ARECNOSM0) step 1
                if ARECNOSM0[NI,1]

                    dbselectarea("SM0")
                    dbgotop()
                    dbgoto(ARECNOSM0[NI,9])

                    CFILANT := iif(LFWCODFIL,iif(FindFunction("FWCODFIL"),FWCODFIL(),SM0->M0_CODFIL),SM0->M0_CODFIL)


                    MSAGUARDE({|LEND| PLSCTB06PROC(LEND)},iif((CPAISLOC) $ ("ANG|PTG"),"A Criar Contabiliza็ใo Das Guias","Gerando Contabilizacao Guias")+"-"+SM0->M0_CODFIL+"/"+SM0->M0_FILIAL,"", .T. )
                endif
            next

            CFILANT := CFILBKP
        else 
            AVISO(iif((CPAISLOC) $ ("ANG|PTG"),"Aten็ใo","Atencao"),"Nใo foram selecionadas as filiais a serem processadas",{"OK"})
            return 
        endif
    else 


        MSAGUARDE({|LEND| PLSCTB06PROC(LEND)},iif((CPAISLOC) $ ("ANG|PTG"),"A Criar Contabiliza็ใo Das Guias","Gerando Contabilizacao Guias"),"", .T. )
    endif
endif
return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑฑ
ฑฑณFuncao    ณ PlsCtb06Proc ณ Autor ณ Angelo Sperandio  ณ Data ณ 15.11.05 ณฑฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑฑ
ฑฑณDescricao ณ Contabilizacao de Guias                                    ณฑฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

static function PLSCTB06PROC(LEND)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Incializa variaveis                                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

local CARQUIVO := ""
local CCHAVBD6 := ""
local CCHAVBD7 := ""
local NHDLPRV := 0

local NVLRLANC := 0
local NPOSBAU
local NPOSBAG
local NPOSBHU
local NPOSSA2
local LLANCTO :=  .F. 
local NVEZ := 0
local LLANCBD5 :=  .F. 
local CCHAVEBD5 := ""
local LLANCBD6 :=  .F. 
local LLANCBD7 :=  .F. 
local AREGBD5 := {}
local AREGBD6 := {}
local AREGBD7 := {}

local AFLAGCTB := {}
local LUSAFLAG := GETNEWPAR("MV_CTBFLAG", .F. )
local DDTLOTE                                       
local LOBRPTO :=  .F.    
Local nX
Local nNumProc := GetNewPar("MV_CBD7THR",  1 ) //                            
Local aArea 		:= GetArea()
Local lRet			:= .T.

Local aProcs 		:= {}
Local cTabMult		:= ""// Tabela fisica para o processamento multi thread
Local cChave 		:= ""

Local nTotalReg	:= 0
Local cRaizNome	:= 'CTBPLSPROC'
Local aStruSQL	:= {}
Local cTabJob	:= "TRBBD7"
Local dDatactb  := DDATABASE             
//Local APADRAO := {{"9CL", .F. },{"9CO", .F. },{"9CR", .F. },{"9CM", .F. },{"9CP", .F. },{"9CS", .F. },{"9CN", .F. },{"9CQ", .F. },{"9CT", .F. },{"9CV", .F. }}
Local APADRAO := {}
Local cIndice   := ""
Local cMsg 		:= ''
private NPERIODO := 1
private CLOTE := space(4)
private LANCEICTB :=  .F. 
private LCABECALHO :=  .F. 
private CALIASCAB
private LDIGITA
private LAGLUT
private NSEPARAPOR
private CCODOPE
private CMESPAG
private CANOPAG
private DDTINI
private DDTFIM
private CRDAINI
private CRDAFIM
private LEXCL
private	aDadRDA := {}
Private NVEZBD7

lJob := .T.

 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Atualiza variaveis com o conteudo dos parametros informados no pergunte ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

LDIGITA := MV_PAR01==1
LAGLUT := MV_PAR02==1
NSEPARAPOR := MV_PAR03
CCODOPE := MV_PAR04
CMESPAG := MV_PAR05
CANOPAG := MV_PAR06
DDTINI := MV_PAR07
DDTFIM := MV_PAR08
CRDAINI := MV_PAR09
CRDAFIM := MV_PAR10           


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica a existencia dos Lancamentos Padroes "PA0", "PA1" e "PA9"  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู


If MV_PAR12 == 1 //provisao
	APADRAO := {{"9CL", .F. },{"9CM", .F. },{"9CN", .F. }}
ElseIf MV_PAR12 == 2 //reversao
	APADRAO  := {{"9CO", .F. },{"9CP", .F. },{"9CQ", .F. },{"9CV", .F. }}
Else //custo real
	APADRAO  := {{"9CR", .F. },{"9CS", .F. },{"9CT", .F. }}
Endif

aeval(APADRAO,{|X| X[2] := VERPADRAO(X[1])})

for NVEZ := 1 to  len(APADRAO) step 1
    if APADRAO[NVEZ,2]
        LLANCTO :=  .T. 
        exit 
    else
        cMsg += APADRAO[NVEZ,1]
        If nVez <> len(APADRAO)
        	cMsg += ','
        Endif
    Endif
next

if !LLANCTO
    AVISO(iif((CPAISLOC) $ ("ANG|PTG"),"Aten็ใo","Atencao"),"Para contabilizar as guias ้ necessแrio criar seguintes Lan็amentos Padronizados: "+cMsg,{"OK"})
    return 
endif

if NSEPARAPOR==3
    if NVEZBD7==3
        cChave  := " BD7_FILIAL+BD7_DTDIG1+ BD7_DTPRV+ BD7_CODOPE+ BD7_CODLDP+ BD7_CODPEG+ BD7_NUMERO+ BD7_ORIMOV+ BD7_SEQUEN+ BD7_CODUNM+ BD7_NLANC "
		cIndice := strtran(cChave+"+ R_E_C_N_O_ + D_E_L_E_T_ ",'+',',')
    else 
        cChave  := " BD7_FILIAL+BD7_DTDIG1+ BD7_CODOPE+ BD7_CODLDP+ BD7_CODPEG+ BD7_NUMERO+ BD7_ORIMOV+ BD7_SEQUEN+ BD7_CODUNM+ BD7_NLANC "
		cIndice := strtran(cChave+"+ R_E_C_N_O_+ D_E_L_E_T_ ",'+',',')
    endif
else 
    cChave  := " BD7_FILIAL+ BD7_CODOPE+ BD7_CODLDP+ BD7_CODPEG+ BD7_NUMERO+ BD7_ORIMOV+ BD7_SEQUEN+ BD7_CODUNM+ BD7_NLANC "
	cIndice := strtran(cChave+"+ R_E_C_N_O_ + D_E_L_E_T_ ",'+',',')
endif

lLogCtb := GetNewPar("MV_PLSLGCT","0")=="1"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta o arquivo de trabalhoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If PlsCtbLog() 
   PlsLogFil("-> Inicio do Log da Contabilidade",PlsFlCtbLog())
   nHorIni := Seconds()
Endif

cTabMult := CtbGrvRec(cChave,cIndice)

If PlsCtbLog()   
   PlsLogFil("->  Chamada funcao CtbGrvRec : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
   nHorIni := Seconds()
Endif

If !Empty(cTabMult) .And. (cTabMult)->(!EOF())
	
	(cTabMult)->(dbGoTop())
	(cTabMult)->(dbEval({|| nTotalReg++ }))
	(cTabMult)->(dbGoTop())

	If PlsCtbLog()   
	   PlsLogFil("->  Execucao DbEval : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
	   nHorIni := Seconds()
	Endif
		
	If nNumProc > 15
		nNumProc := 15
	Endif
	
	aStruSQL := (cTabMult)->( DbStruct() )

	If  nTotalReg >= nNumProc .And. nNumProc > 1 // MultiThread
		aStruSQL := (cTabMult)->( DbStruct() )
		aProcs := CTBPrepFIN(nNumProc,cTabMult,nTotalReg,"CTBFLAG",cRaizNome)
		//Inicializa as Threads Transa็ใo controlada nas Threads
		For nX := 1 to Len(aProcs)
			StartJob("JOBCTBBD7", GetEnvServer(), .F., cEmpAnt,cFilAnt,aProcs[nX][MARCA],aProcs[nX][ARQUIVO],"CTBFLAG",cTabMult,aStruSQL,cTabJob,cValToChar(nX),aProcs[nX][VAR_STATUS],cChave,__cUserId,cUserName,cAcesso,cUsuario,ddatactb)
			Sleep(6000)
		Next nX
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณRealiza o controle das Threadsณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Sleep(3000)
		lRet := FINMonitor(aProcs)
	Else
		If PlsCtbLog()   
		   PlsLogFil("->  Antes  do SelFINJob : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
		   nHorIni := Seconds()
		Endif
	
		cTabJob	 := SelFINJob(cTabMult,aStruSQL,"CTBFLAG","",cTabJob,cChave)

		If PlsCtbLog()   
		   PlsLogFil("->  Depois do SelFINJob : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
		   nHorIni := Seconds()
		Endif

		lRet 	 := CtbProcBD7(cTabJob)
		If Select(cTabJob) > 0
			(cTabJob)->(dbCloseArea())
		EndIf
	EndIf
EndIf

(cTabMult)->( dbCloseArea() )
MsErase(cTabMult)
RestArea(aArea)

Return lRet


Function JOBCTBBD7(cEmpX,cFilX,cMarca,cFileLck,cCpoFlag,cTabMaster,aStructTab,cTabJob,cId,cVarStatus,cChave,cXUserId,cXUserName,cXAcesso,cXUsuario,ddatactb)
Local nHandle	 := 0
Local lRet		 := .T.   

Private lMsErroAuto 
Private lMsHelpAuto 
Private lAutoErrNoFile 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAbre o arquivo de Lock parao controle externo das threadsณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nHandle := FINLock(cFileLck)

// STATUS 1 - Iniciando execucao do Job
PutGlbValue(cVarStatus, "1" )
GlbUnLock()

//Seta job para nao consumir licensas
RpcSetType(3)
RpcClearEnv()
// Seta job para empresa filial desejada
RpcSetEnv( cEmpX,cFilX,,,,,)

// STATUS 2 - Conexao efetuada com sucesso
PutGlbValue(cVarStatus, "2" )
GlbUnLock()

//Set o usuแrio para buscar as perguntas do profile
lMsErroAuto := .F.
lMsHelpAuto := .T. 
lAutoErrNoFile := .T.

__cUserId := cXUserId 
cUserName := cXUserName
cAcesso   := cXAcesso
cUsuario  := cXUsuario

ConOut("Starting: "+Time())
cTabJob	 := SelFINJob(cTabMaster,aStructTab,cCpoFlag,cMarca,cTabJob,cChave)

lLogCtb := GetNewPar("MV_PLSLGCT","0")=="1"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRealiza o processamentoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
lRet := CtbProcBD7(cTabJob,.T.,ddatactb)

JOBFINEnd(cVarStatus,nHandle,lRet)

If Select(cTabJob) > 0
	(cTabJob)->(dbCloseArea())
EndIf

ConOut("Finished: "+Time())
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCtbProcBD7บAutor  ณMicrosiga           บ Data ณ  07/31/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


Static Function CtbProcBD7(cAliasBD7,lMultTh,ddatactb) 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Incializa variaveis                                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

local CARQUIVO := ""
local CCHAVBD6 := ""
local CCHAVBD7 := ""
local NHDLPRV := 0
local cPerg := "PLSCTB"
//Local APADRAO := {{"9CL", .F. },{"9CO", .F. },{"9CR", .F. },{"9CM", .F. },{"9CP", .F. },{"9CS", .F. },{"9CN", .F. },{"9CQ", .F. },{"9CT", .F. },{"9CV", .F. }}
LOCAL APADRAO := {}
local NVLRLANC := 0
local nTOTLANC := 0
local NPOSBAU
local NPOSBAG
local NPOSBHU
local NPOSSA2
local LLANCTO :=  .F. 
local NVEZ := 0
local LLANCBD5 :=  .F. 
local CCHAVEBD5 := ""
local LLANCBD6 :=  .F. 
local LLANCBD7 :=  .F. 
local AREGBD5 := {}
local AREGBD6 := {}
local AREGBD7 := {}
local aRet    := {.T.}
local AFLAGCTB := {}
local LUSAFLAG := GETNEWPAR("MV_CTBFLAG", .F. )    
Local lValorar := GETNEWPAR("MV_PLSVLCT", .F. )
Local lDuplic  := GETNEWPAR("MV_PLSGDCT", .F. )        
local DDTLOTE
local LOBRPTO :=  .F.    
Local nX       
Local lFirst    
Local cQuebra :=  ""
Local cCondQbra := ""
Local nPrazoRev := GetNewPar("MV_PLPRREV",0)	
Local cArqLogCri := "PlsLogCriCTB06.log"
private NPERIODO := 1
private CLOTE := space(4)
private LANCEICTB :=  .F. 
private LCABECALHO :=  .F. 
private CALIASCAB
private LDIGITA
private LAGLUT
private NSEPARAPOR
private CCODOPE
private CMESPAG
private CANOPAG
private DDTINI
private DDTFIM
private CRDAINI
private CRDAFIM
private LEXCL
private	aDadRDA := {}
Private NVEZBD7
         
Default lMultTh := .F.      
Default ddatactb := ddatabase
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica o Nฃmero do Lote                                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

LOTECONT("PLS")


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica se ้ utilizado protocolo obrigatorio                       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Posiciona indice nos arquivos                                       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

BA1->(dbsetorder(2))
BA3->(dbsetorder(1))
BAG->(dbsetorder(1))
BAU->(dbsetorder(1))
BD5->(dbsetorder(1))
BD6->(dbsetorder(1))
BE4->(dbsetorder(1))
BG9->(dbsetorder(1))
BHU->(dbsetorder(1))
BI3->(dbsetorder(5))
BQC->(dbsetorder(1))
BT5->(dbsetorder(1))
BT6->(dbsetorder(1))
SA2->(dbsetorder(1))

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Posiciona indice nos arquivos                                       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
pergunte(cperg,.F.)

PROCREGUA(NPERIODO)

// Limpa variแveis de registros que devem ser marcados ap๓s contabiliza็ใo
AREGBD5    := {}
AREGBD6    := {}
AREGBD7    := {}
LDIGITA    := MV_PAR01==1
LAGLUT     := MV_PAR02==1
LVERIFIL   := MV_PAR13==1
NSEPARAPOR := MV_PAR03              
CMESPAG    := MV_PAR05
CANOPAG    := MV_PAR06
NVEZBD7    := MV_PAR12

dbSelectArea( cAliasBD7 )   
(cAliasBD7)->(Dbgotop())

If MV_PAR12 == 1 //provisao
	APADRAO := {{"9CL", .F. },{"9CM", .F. },{"9CN", .F. }}
ElseIf MV_PAR12 == 2 //reversao
	APADRAO  := {{"9CO", .F. },{"9CP", .F. },{"9CQ", .F. },{"9CV", .F. }}
Else //custo real
	APADRAO  := {{"9CR", .F. },{"9CS", .F. },{"9CT", .F. }}
Endif

aeval(APADRAO,{|X| X[2] := VERPADRAO(X[1])})


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processa BD6-Itens da Guia                                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If PlsCtbLog()   
	PlsLogFil("->  Inicio do loop principal CtbProcBD7 : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
	nHorIni := Seconds()
Endif

while !(cAliasBD7)->(Eof())
    

    
    if CCHAVEBD5<>(cAliasBD7)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO)
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Posiciona Cabecalho da Guia - BD5 (Consulta/Servico) ou BE4 (Internacao)    ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

        
/*/
        if ((cAliasBD7)->BD7_TIPGUI) $ ("01,02,04")

            BD5->(MSSEEK(XFILIAL("BD5")+(cAliasBD7)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO)))
            CALIASCAB := "BD5"
        else 

            BE4->(MSSEEK(XFILIAL("BE4")+(cAliasBD7)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO)))
            CALIASCAB := "BE4"
        endif
         /*/
		If PlsCtbLog()   
			PlsLogFil("->  Antes  do PlRetAlias : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
			nHorIni := Seconds()
		Endif
	            
       	cAliasCab:=PlRetAlias((cAliasBD7)->BD7_CODOPE,(cAliasBD7)->BD7_TIPGUI)                       
       If Empty(cAliasCab)
       	   PlsLogFil(DTOC(dDataBase) + " as: " + Time() + " : Alias nao definido para a guia: " + (cAliasBD7)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO) + ". Nao sera contabilizada.",cArqLogCri)
       	   (cAliasBD7)->(dbSkip())
       	   Loop
       EndIf                       
		DbSelectArea(cAliasCab)
        DbSeek(XFILIAL(cAliasCab)+(cAliasBD7)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO))
   		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Chama rotina para posicionar tabelas auxiliares que poderao ser     ณ
		//ณ utilizadas no momento da contabilizacao off-line pelo Lancamentos   ณ
		//ณ Padroes PA0, PA1 e PA9                                              ณ
		//ณ Tabelas Posicionadas: BAU, BAG, BHU, SA2, BA1, BA3, BG9, BT5 e BQC  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	

		If PlsCtbLog()   
			PlsLogFil("->  Antes  do fPosTabCab : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
			nHorIni := Seconds()
		Endif
	    
		fPosTabCab( (cAliasBD7)->(BD7_CODRDA), ;
		&(cAliasCab+"->"+cAliasCab+"_OPEUSR"), ;
		&(cAliasCab+"->"+cAliasCab+"_CODEMP"), ;
		&(cAliasCab+"->"+cAliasCab+"_MATRIC"), ;
		&(cAliasCab+"->"+cAliasCab+"_TIPREG"), ;
		&(cAliasCab+"->"+cAliasCab+"_DIGITO") )

		If PlsCtbLog()   
			PlsLogFil("->  Depois do fPosTabCab : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
			nHorIni := Seconds()
		Endif

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Contabiliza o Cabecalho da Guia                                     ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		// PADRAO: tratar flag no BD5
        if APADRAO[1,2] .and. BD5->BD5_LA<>"S"
        	If PlsCtbLog()   
				PlsLogFil("->  Antes  do PLSCTBCABEC 1 : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
				nHorIni := Seconds()
			Endif
	
            if !LCABECALHO
                PLSCTBCABEC(@NHDLPRV,@CARQUIVO)
            endif

        	If PlsCtbLog()   
				PlsLogFil("->  Depois do PLSCTBCABEC 1 : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
				nHorIni := Seconds()
			Endif

            if LUSAFLAG
                aadd(AFLAGCTB,{"BD5_LA","S","BD5",BD5->(recno()),0,0,0})
                dbselectarea("BD5")
            endif
            
            If PlsCtbLog()   
				PlsLogFil("->  Antes  do DETPROVA 1 "+APADRAO[1,1]+": "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
				nHorIni := Seconds()
			Endif

            NVLRLANC := DETPROVA(NHDLPRV,APADRAO[1,1],"PLSCTB06",CLOTE,,,,,,,,@AFLAGCTB)
            NTOTLANC += NVLRLANC
            
            If PlsCtbLog()   
				PlsLogFil("->  Depois do DETPROVA 1 "+APADRAO[1,1]+": "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
				nHorIni := Seconds()
			Endif

			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Atualiza Flag de Lanamento Cont bil - BD7 ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

            if NVLRLANC>0
                aadd(AREGBD5,BD5->(recno()))
                LLANCBD5 :=  .T. 
            endif 
        endif
        CCHAVEBD5 := (cAliasBD7)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO)
    endif

    CCHAVBD6 := (cAliasBD7)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
    if NSEPARAPOR==3
        if NVEZBD7==3
            CCONDIC := cAliasBD7+"->(BD7_FILIAL+dtos(BD7_DTDIG1)+ dtos(BD7_DTPRV)+ BD7_CODOPE+ BD7_CODLDP+ BD7_CODPEG+ BD7_NUMERO+ BD7_ORIMOV+ BD7_SEQUEN)"
            CCHAVBD7 := (cAliasBD7)->(BD7_FILIAL+dtos(BD7_DTDIG1)+ dtos(BD7_DTPRV)+ BD7_CODOPE+ BD7_CODLDP+ BD7_CODPEG+ BD7_NUMERO+ BD7_ORIMOV+ BD7_SEQUEN) 
            cQuebra  :=(cAliasBD7)->(BD7_FILIAL+dtos(BD7_DTDIG1)+ dtos(BD7_DTPRV)) 
            cCondQbra := cAliasBD7+"->(BD7_FILIAL+dtos(BD7_DTDIG1)+ dtos(BD7_DTPRV))"
        else 
            CCONDIC := cAliasBD7+"->(BD7_FILIAL+dtos(BD7_DTDIG1)+ BD7_CODOPE+ BD7_CODLDP+ BD7_CODPEG+ BD7_NUMERO+ BD7_ORIMOV+ BD7_SEQUEN)"
            CCHAVBD7 := (cAliasBD7)->(BD7_FILIAL+dtos(BD7_DTDIG1)+ BD7_CODOPE+ BD7_CODLDP+ BD7_CODPEG+ BD7_NUMERO+ BD7_ORIMOV+ BD7_SEQUEN)    
            cQuebra  :=(cAliasBD7)->(BD7_FILIAL+dtos(BD7_DTDIG1))
            cCondQbra  :=cAliasBD7+"->(BD7_FILIAL+dtos(BD7_DTDIG1))"
   
        endif
    else 
        CCONDIC := cAliasBD7+"->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)"
        CCHAVBD7 := (cAliasBD7)->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
        cQuebra :=  (cAliasBD7)->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV)
        cCondQbra :=  cAliasBD7+"->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV)"
        
    endif
    
    BD6->(dbseek(XFILIAL("BD6")+CCHAVBD6))

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Chama rotina para posicionar tabelas auxiliares que poderao ser     ณ
	//ณ utilizadas no momento da contabilizacao off-line pelos Lancamentos  ณ
	//ณ Padroes PA1 e PA9                                                   ณ
	//ณ Tabelas Posicionadas: BI3, BT6                                      ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

	If PlsCtbLog()   
		PlsLogFil("->  Antes  do FPOSTABPROC : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
		nHorIni := Seconds()
	Endif

    FPOSTABPROC()

	If PlsCtbLog()   
		PlsLogFil("->  Depois do FPOSTABPROC : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
		nHorIni := Seconds()
	Endif
    
    If PlsCtbLog()             
    	PlsLogFil("-> Processando PEG numero "+ (cAliasBD7)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN),PlsFlCtbLog())
	Endif
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Contabiliza os Procedimentos da Guia                                ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

    if APADRAO[2,2] .and. iif(NVEZBD7==1,BD6->BD6_LAPRO<>"S",BD6->BD6_LA<>"S")
    	If PlsCtbLog()   
				PlsLogFil("->  Antes  do PLSCTBCABEC 2 : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
				nHorIni := Seconds()
		Endif

        if !LCABECALHO
            PLSCTBCABEC(@NHDLPRV,@CARQUIVO)
        endif
        
        If PlsCtbLog()   
				PlsLogFil("->  Depois do PLSCTBCABEC 2 : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
				nHorIni := Seconds()
		Endif

        if LUSAFLAG
            aadd(AFLAGCTB,{"BD6_LA","S","BD6",BD6->(recno()),0,0,0})
            dbselectarea("BD6")
        endif
        
		If PlsCtbLog()   
			PlsLogFil("->  Antes  do DETPROVA 2 "+APADRAO[2,2]+" : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
			nHorIni := Seconds()
		Endif
	
        NVLRLANC := DETPROVA(NHDLPRV,APADRAO[2,1],"PLSCTB06",CLOTE,,,,,,,,@AFLAGCTB)
        NTOTLANC += NVLRLANC

		If PlsCtbLog()   
			PlsLogFil("->  Depois do DETPROVA 2 "+APADRAO[2,2]+" : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
			nHorIni := Seconds()
		Endif
        
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Atualiza Flag de Lanamento Cont bil - BD7 ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู


        if NVLRLANC>0

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Atualiza Flag de Lanamento Cont bil - BD6 ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

            aadd(AREGBD6,BD6->(recno()))
            LLANCBD6 :=  .T. 
        endif
    endif

   	If PlsCtbLog()   
		PlsLogFil("->  Antes  do PLSDADRDA : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
		nHorIni := Seconds()
	Endif

   	cMatricUsr= &(cAliasCab+"->"+cAliasCab+"_OPEUSR")+&(cAliasCab+"->"+cAliasCab+"_CODEMP")+&(cAliasCab+"->"+cAliasCab+"_MATRIC")+&(cAliasCab+"->"+cAliasCab+"_TIPREG")+&(cAliasCab+"->"+cAliasCab+"_DIGITO")


    aDadRDA := PLSDADRDA(Plsintpad(),(cAliasBD7)->BD7_CODRDA,'1',BD6->BD6_DATPRO,(cAliasBD7)->BD7_CODLOC)  

   	If PlsCtbLog()   
		PlsLogFil("->  Depois do PLSDADRDA : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
		nHorIni := Seconds()
	Endif
	aDadUsr	:=  PLSDADUSR(cMatricUsr,'1',.T.,ddatactb)

   	If PlsCtbLog()   
		PlsLogFil("->  Depois do PLSDADUSR : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
		nHorIni := Seconds()
	Endif

	If nVezBD7 == 1 .and. lDuplic .and. aDadUsr[1] .and. aDadRda[1]    
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Alimenta variaveis														 |
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู  
   		
        aRet:={.T.}
   		PLSDUPGUI(BD6->BD6_CODPAD,BD6->BD6_CODPRO,aDadUsr,BD6->(recno()),aDadRDA,BD6->BD6_OPEUSR,@aRet,BD6->BD6_DATPRO,BD6->BD6_CODESP,.T.)
		If !aRet[1] 
		    While !(cAliasBD7)->(Eof()) .and. cChavBD6 == (cAliasBD7)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN)
			(cAliasBD7)->(Dbskip())	
		    Enddo 
		    loop
		Endif    
	Endif
    
   If PlsCtbLog()   
		PlsLogFil("->  Depois do PLSDUPGUI : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
		nHorIni := Seconds()
	Endif

	lFirst:=.T.
    While !(cAliasBD7)->(Eof()) .and. &(CCONDIC)==CCHAVBD7   
    

		BD7->(dbgoto((cAliasBD7)->BD7RECNO))
    
		If lfirst.and. nVezBD7 == 1 .and. lValorar
			PLVLPROD(cAliasCab,aDadUsr,aDadRDA)	
			lFirst:=.F.	
		Endif	
       
		BD7->(dbgoto((cAliasBD7)->BD7RECNO))   
		
        DDTLOTE := iif(NVEZBD7==1 .and. NSEPARAPOR==3,BD7->BD7_DTDIG1,iif(NSEPARAPOR==3 .and. NVEZBD7==3 .and. empty(BD7->BD7_DTPRV),BD7->BD7_DTDIG1,ddatactb))
        BA1->(dbseek(XFILIAL("BA1")+BD7->BD7_CODOPE+BD7->BD7_CODEMP+BD7->BD7_MATRIC+BD7->BD7_TIPREG))
        BA3->(dbseek(XFILIAL("BA3")+BD7->BD7_CODOPE+BD7->BD7_CODEMP+BD7->BD7_MATRIC))
       
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Exibe progressao da regua...                                        ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
        /*/
        If !lMultTh
        	MSPROCTXT(iif((CPAISLOC) $ ("ANG|PTG"),"Proc guia ","Proc Guia ")+transform(BD7QRY->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN),"@R 9999.9999.99999999.99999999.9.999")+"... ")
			ProcessMessages()
        Endif
        /*/
   		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Chama rotina para posicionar tabelas auxiliares que poderao ser     ณ
		//ณ utilizadas no momento da contabilizacao off-line pelo Lancamentos   ณ
		//ณ Padroes PA9                                                         ณ
		//ณ Tabelas Posicionadas: BAU, BAG, BHU e SA2                           ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

		If PlsCtbLog()   
			PlsLogFil("->  Antes  do FPOSTABCOMP : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
			nHorIni := Seconds()
		Endif
	
        FPOSTABCOMP()

		If PlsCtbLog()   
			PlsLogFil("->  Depois do FPOSTABCOMP : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
			nHorIni := Seconds()
		Endif
        
       	npadrao:= 3	   
		IF  (ddatactb-BD7->BD7_DTPRV) > nPrazoRev.and. nPrazoRev > 0.and. NVEZBD7 == 2 .and. BD7->BD7_FASE !="4"
			npadrao:= 4	 
					
		Elseif nVezBD7==2 .and. BD7->BD7_FASE!="4".and.(bd7->bd7_situac <> "2".and.bd7->bd7_situac<>'3')//!BD7->BD7_SITUAC$('2','3')  
			
			If PlsCtbLog()   
				PlsLogFil("->  Antes  do DbSkip 1: "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
				nHorIni := Seconds()
			Endif
        
	        (cAliasBD7)->(dbskip())		
			
			If PlsCtbLog()   
				PlsLogFil("->  Depois do DbSkip 1: "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
				nHorIni := Seconds()
			Endif
        
			Loop                  
    	Endif 
		
        if APADRAO[npadrao,2]
            if !LCABECALHO
                PLSCTBCABEC(@NHDLPRV,@CARQUIVO, .F. ,@LCABECALHO)
            endif
            if LUSAFLAG
                CCAMPOFLG := iif(NVEZBD7==1,"BD7_LAPRV",iif(NVEZBD7==2,"BD7_LAREV","BD7_LA"))
                aadd(AFLAGCTB,{CCAMPOFLG,"S","BD7",BD7->(RECNO()),0,0,0})
                dbselectarea("BD7")
            endif
            	
			If PlsCtbLog()   
				PlsLogFil("->  Antes  do DETPROVA 3 "+APADRAO[npadrao,1]+" : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
				nHorIni := Seconds()
			Endif
        
            NVLRLANC := DETPROVA(NHDLPRV,APADRAO[npadrao,1],"PLSCTB06",CLOTE,,,,,,,,@AFLAGCTB)
            NTOTLANC += NVLRLANC
            
            If PlsCtbLog()   
				PlsLogFil("->  Depois do DETPROVA 3 "+APADRAO[npadrao,1]+" : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
				nHorIni := Seconds()
			Endif
        
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Atualiza Flag de Lanamento Cont bil - BD7 ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู


            if NVLRLANC>0
                aadd(AREGBD7,{BD7->(RECNO()),NVLRLANC,DDTLOTE})
                LLANCBD7 :=  .T. 
            endif
        endif

		If PlsCtbLog()   
			PlsLogFil("->  Antes  do dbskip 2 : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
			nHorIni := Seconds()
		Endif
        
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Acessa proximo registro                                             ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

	
		
        (cAliasBD7)->(dbskip())

		If PlsCtbLog()   
			PlsLogFil("->  Depois do dbskip 2 : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
			nHorIni := Seconds()
		Endif

    enddo
    

	If PlsCtbLog()   
		PlsLogFil("->  Antes  do PLSCTBCABEC : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
		nHorIni := Seconds()
	Endif
	
	if !LCABECALHO
		PLSCTBCABEC(@NHDLPRV,@CARQUIVO, .F. ,@LCABECALHO,.T.)
			
	endif

	If PlsCtbLog()   
		PlsLogFil("->  Depois do PLSCTBCABEC : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
		nHorIni := Seconds()
	Endif

    If NTOTLANC>0
		lLancBD7:=.T.    
    Endif
    
    if (LLANCBD5) .or. ((LLANCBD6) .or. (LLANCBD7))
        LANCEICTB :=  .T. 
    endif

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Grava rodape - por Guia                                             ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    
	If PlsCtbLog()   
		PlsLogFil("->  Antes  do PLSCTBINCL : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
		nHorIni := Seconds()
	Endif

    if LCABECALHO .and. NTOTLANC>0 .and. ( NSEPARAPOR>=2 .and. !(&(cCondQbra))==cQuebra  )
    	/*/
    	If !lMultTh
        	MSPROCTXT(iif((CPAISLOC) $ ("ANG|PTG"),"A encerrar contabiliza็ใo da guia... ","Encerrando Contabilizacao Guia... "))
	        ProcessMessages()
		Endif  
		/*/      
        PLSCTBINCL(CARQUIVO,@NHDLPRV,CLOTE,@NTOTLANC,@LCABECALHO,@AFLAGCTB,DDTLOTE)
    endif 

	If PlsCtbLog()   
		PlsLogFil("->  Depois do PLSCTBINCL : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
		nHorIni := Seconds()
	Endif
    
enddo

// Atualiza as guias com flag de contabilizadas

if NVEZBD7==2 .and. LLANCBD5 .and. BD5->(fieldpos("BD5_LA"))>0 .and.  len(AREGBD5)>0
    for NVEZ := 1 to  len(AREGBD5) step 1
        BD5->(dbgoto(AREGBD5[NVEZ]))
        BD5->(RECLOCK("BD5", .F. ))
        BD5->BD5_LA := "S"
        BD5->(MSUNLOCK())
    next
endif

if NVEZBD7==1 .and. LLANCBD6 .and. BD6->(fieldpos("BD6_LAPRO"))>0 .and.  len(AREGBD6)>0
    for NVEZ := 1 to  len(AREGBD6) step 1
        BD6->(dbgoto(AREGBD6[NVEZ]))
        BD6->(RECLOCK("BD6", .F. ))
        BD6->BD6_LAPRO := "S"
        BD6->BD6_DTPRO := ddatactb
        BD6->(MSUNLOCK())
    next
endif

if NVEZBD7==2 .and. LLANCBD6 .and. BD6->(fieldpos("BD6_LA"))>0 .and.  len(AREGBD6)>0
    for NVEZ := 1 to  len(AREGBD6) step 1
        BD6->(dbgoto(AREGBD6[NVEZ]))
        BD6->(RECLOCK("BD6", .F. ))
        BD6->BD6_LA := "S"
        BD6->(MSUNLOCK())
    next
endif

if LLANCBD7 .and. BD7->(fieldpos("BD7_LAPRV"))>0 .and.  len(AREGBD7)>0
    for NVEZ := 1 to  len(AREGBD7) step 1
        BD7->(dbgoto(AREGBD7[NVEZ,1]))
        BD7->(RECLOCK("BD7", .F. ))
        if NVEZBD7==1
            BD7->BD7_LAPRV := "S"
            BD7->BD7_DTPRV := AREGBD7[NVEZ,3]//iif(NSEPARAPOR=3,BD7->BD7_DTDIG1,ddatactb)
            BD7->BD7_VLPRV := AREGBD7[NVEZ,2]
            BD7->BD7_COMPCT := CANOPAG+CMESPAG
        elseif NVEZBD7==2
            BD7->BD7_LAREV := "S"
            BD7->BD7_DTREV := AREGBD7[NVEZ,3]
            BD7->BD7_COMPCT := ""
        else 
            BD7->BD7_LA := "S"
            BD7->BD7_DTPRO := AREGBD7[NVEZ,3]//iif(empty(BD7->BD7_DTPRV),BD7->BD7_DTDIG1,ddatactb)
            BD7->BD7_COMPCT := CANOPAG+CMESPAG
        endif
        BD7->(MSUNLOCK())
    next
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Fecha arquivo de trabalho                                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If PlsCtbLog()   
	PlsLogFil("->  Antes  do PLSCTBINCL : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
	nHorIni := Seconds()
Endif

if LCABECALHO .and. NTOTLANC>0 .and. NSEPARAPOR==1
    /*/
    If !lMultTh
    	MSPROCTXT(iif((CPAISLOC) $ ("ANG|PTG"),"A encerrar contabiliza็ใo do perํodo... ","Encerrando Contabilizacao Periodo... "))
	    ProcessMessages()
	Endif	 
	/*/   
    PLSCTBINCL(CARQUIVO,@NHDLPRV,CLOTE,@NTOTLANC,@LCABECALHO,@AFLAGCTB)
endif

If PlsCtbLog()   
	PlsLogFil("->  Fim do loop principal CtbProcBD7 : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
	nHorIni := Seconds()
Endif

return(.T.) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSCTB06  บAutor  ณMicrosiga           บ Data ณ  05/29/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
static function PLSCTBCABEC(NHDLPRV,CARQUIVO,LCRIAR,LCABECALHO,lMultTh)


LCRIAR := iif(LCRIAR=NIL, .F. ,LCRIAR)
NHDLPRV := HEADPROVA(CLOTE,"PLSCTB06", substr(CUSUARIO,7,6),@CARQUIVO,LCRIAR)
LCABECALHO :=  .T. 

return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSCTB06  บAutor  ณMicrosiga           บ Data ณ  05/29/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


static function PLSCTBINCL(CARQUIVO,NHDLPRV,CLOTE,NTOTAL,LCABECALHO,AFLAGCTB,DDTLOTE)
DDTLOTE := iif(DDTLOTE==NIL,DDATABASE,DDTLOTE)



if NHDLPRV>0
    RODAPROVA(NHDLPRV,NTOTAL)



    CA100INCL(CARQUIVO,NHDLPRV,3,CLOTE,LDIGITA,LAGLUT,,DDTLOTE,,@AFLAGCTB)

    LCABECALHO :=  .F. 
    NHDLPRV := 0
    NTOTAL := 0
endif
AFLAGCTB := {}

return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSCTB06  บAutor  ณMicrosiga           บ Data ณ  05/29/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


static function FPOSTABCAB(CCODRDA,COPEUSR,CCODEMP,CMATRIC,CTIPREG,CDIGITO)


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Posiciona BAU-Cadastro RDA                                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

if BAU->(BAU_FILIAL+BAU_CODIGO)<>XFILIAL("BAU")+CCODRDA
// Indice 1: BAU_FILIAL + BAU_CODIGO
    BAU->(MSSEEK(XFILIAL("BAU")+CCODRDA))
endif


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Posiciona BAG-Cadastro Classes da RDA                               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

if BAG->(BAG_FILIAL+BAG_CODIGO)<>XFILIAL("BAG")+BAU->BAU_TIPPRE
// Indice 1: BAG_FILIAL + BAG_CODIGO
    BAG->(MSSEEK(XFILIAL("BAG")+BAU->BAU_TIPPRE))
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Posiciona SA2-Cadastro de Fornecedores                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if SA2->(A2_FILIAL+A2_COD+A2_LOJA)<>XFILIAL("SA2")+BAU->(BAU_CODSA2+BAU_LOJSA2)
// Indice 1: A2_FILIAL+A2_COD+A2_LOJA
    SA2->(MSSEEK(XFILIAL("SA2")+BAU->(BAU_CODSA2+BAU_LOJSA2)))
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Posiciona BHU-Cadastro Parametros Contabilidade da RDA              ณ
//ณ           (RDA Cadastro / Complemento / Parametros Contabilidade)   ณ
//ณ Cod Lan 101 - Producao Medica                                       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

if BHU->(BHU_FILIAL+BHU_CODIGO+BHU_CODINT+BHU_CODOCO)<>XFILIAL("BHU")+CCODRDA+COPEUSR+"101"

    BHU->(MSSEEK(XFILIAL("BHU")+CCODRDA+COPEUSR+"101"))
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Posiciona BA1 - Usuarios                                            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

if BA1->(BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)<>XFILIAL("BA1")+COPEUSR+CCODEMP+CMATRIC+CTIPREG+CDIGITO
	// Indice  2: BA1_FILIAL + BA1_CODINT + BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO
    BA1->(MSSEEK(XFILIAL("BA1")+COPEUSR+CCODEMP+CMATRIC+CTIPREG+CDIGITO))
endif


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Posiciona BA3 - Familias                                            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if BA3->(BA3_FILIAL+BA3_CODINT+BA3_CODEMP+BA3_MATRIC+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB)<>XFILIAL("BA3")+COPEUSR+BA1->(BA1_CODEMP+BA1_MATRIC+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)
	// Indice 1: BA3_FILIAL + BA3_CODINT + BA3_CODEMP + BA3_MATRIC + BA3_CONEMP + BA3_VERCON + BA3_SUBCON + BA3_VERSUB
    if BA3->(MSSEEK(XFILIAL("BA3")+COPEUSR+BA1->(BA1_CODEMP+BA1_MATRIC+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Posiciona BG9 - Grupo/Empresa                                       ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
       if BG9->(BG9_FILIAL+BG9_CODINT+BG9_CODIGO+BG9_TIPO)<>XFILIAL("BG9")+COPEUSR+BA3->(BA3_CODEMP+BA3_TIPOUS)
        	// Indice 1: BG9_FILIAL + BG9_CODINT + BG9_CODIGO + BG9_TIPO
            BG9->(MSSEEK(XFILIAL("BG9")+COPEUSR+BA3->(BA3_CODEMP+BA3_TIPOUS)))
        endif

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Posiciona BT5 - Contrato                                            ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

        if BT5->(BT5_FILIAL+BT5_CODINT+BT5_CODIGO+BT5_NUMCON+BT5_VERSAO)<>XFILIAL("BT5")+COPEUSR+BA1->(BA1_CODEMP+BA1_CONEMP+BA1_VERCON)
		// Indice 1: BT5_FILIAL + BT5_CODINT + BT5_CODIGO + BT5_NUMCON + BT5_VERSAO
            BT5->(MSSEEK(XFILIAL("BT5")+COPEUSR+BA1->(BA1_CODEMP+BA1_CONEMP+BA1_VERCON)))
        endif

   		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Posiciona BQC - Sub-Contrato                                        ณ
		//ณ BQC_CODIGO eh composto por COD OPER + COD EMPR                      ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
        if BQC->(BQC_FILIAL+BQC_CODIGO+BQC_NUMCON+BQC_VERCON+BQC_SUBCON+BQC_VERSUB)<>XFILIAL("BQC")+COPEUSR+BA1->(BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)
			// Indice 1: BQC_FILIAL + BQC_CODIGO + BQC_NUMCON + BQC_VERCON + BQC_SUBCON + BQC_VERSUB
            BQC->(MSSEEK(XFILIAL("BQC")+COPEUSR+BA1->(BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))
        endif
    endif
endif

return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSCTB06  บAutor  ณMicrosiga           บ Data ณ  05/29/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


static function FPOSTABPROC()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Posiciona BI3-Produto Saude                                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

if BI3->(BI3_FILIAL+BI3_CODINT+BI3_CODIGO)<>XFILIAL("BI3")+BD6->(BD6_OPEUSR+BD6_CODPLA)
	// Indice 5: BI3_FILIAL + BI3_CODINT + BI3_CODIGO
    BI3->(MSSEEK(XFILIAL("BI3")+BD6->(BD6_OPEUSR+BD6_CODPLA)))
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Posiciona BT6-Contrato x Produto                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

if BA3->BA3_TIPOUS="2"// Contrato Pessoa Juridica
    if BT6->(BT6_FILIAL+BT6_CODINT+BT6_CODIGO+BT6_NUMCON+BT6_VERCON+BT6_SUBCON+BT6_VERSUB+BT6_CODPRO)<>XFILIAL("BT6")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB)+BD6->BD6_CODPLA
		// Indice 1: BT6_FILIAL + BT6_CODINT + BT6_CODIGO + BT6_NUMCON + BT6_VERCON + BT6_SUBCON + BT6_VERSUB + BT6_CODPRO + BT6_VERSAO
        BT6->(MSSEEK(XFILIAL("BT6")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB)+BD6->BD6_CODPLA))
    endif
endif

return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSCTB06  บAutor  ณMicrosiga           บ Data ณ  05/29/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/


static function FPOSTABCOMP()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Posiciona BAU-Cadastro RDA                                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

if BAU->(BAU_FILIAL+BAU_CODIGO)<>XFILIAL("BAU")+BD7->BD7_CODRDA
	// Indice 1: BAU_FILIAL + BAU_CODIGO
    BAU->(MSSEEK(XFILIAL("BAU")+BD7->BD7_CODRDA))
endif
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Posiciona BAG-Cadastro Classes da RDA                               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

if BAG->(BAG_FILIAL+BAG_CODIGO)<>XFILIAL("BAG")+BAU->BAU_TIPPRE
	// Indice 1: BAG_FILIAL + BAG_CODIGO
    BAG->(MSSEEK(XFILIAL("BAG")+BAU->BAU_TIPPRE))
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Posiciona SA2-Cadastro de Fornecedores                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

if SA2->(A2_FILIAL+A2_COD+A2_LOJA)<>XFILIAL("SA2")+BAU->(BAU_CODSA2+BAU_LOJSA2)
	// Indice 1: A2_FILIAL+A2_COD+A2_LOJA
    SA2->(MSSEEK(XFILIAL("SA2")+BAU->(BAU_CODSA2+BAU_LOJSA2)))
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Posiciona BHU-Cadastro Parametros Contabilidade da RDA              ณ
//ณ           (RDA Cadastro / Complemento / Parametros Contabilidade)   ณ
//ณ Cod Lan 101 - Producao Medica                                       ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

if BHU->(BHU_FILIAL+BHU_CODIGO+BHU_CODINT+BHU_CODOCO)<>XFILIAL("BHU")+BD7->(BD7_CODRDA+BD7_OPEUSR)+"101"
	// Indice 1: BHU_FILIAL + BHU_CODIGO + BHU_CODINT + BHU_CODOCO
    BHU->(MSSEEK(XFILIAL("BHU")+BD7->(BD7_CODRDA+BD7_OPEUSR)+"101"))
endif

return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSCTB06  บAutor  ณMicrosiga           บ Data ณ  05/29/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
static function CRIASX1(CPERG)

local APERGS := {}
dbselectarea("SX1")
if dbseek(padr(CPERG, len(SX1->X1_GRUPO))+"03") .and. empty(SX1->X1_DEF03)
    SX1->(RECLOCK("SX1", .F. ))
    SX1->(dbdelete())
    SX1->(MSUNLOCK())
endif

AHELPPOR := {}
AHELPENG := {}
AHELPSPA := {}
aadd(AHELPPOR,"Indique se mostra o lan็amento contแbil.")
aadd(AHELPENG,"")
aadd(AHELPSPA,"")
aadd(APERGS,{"Mostra Lanc Contab.  ?","","","mv_ch1","N",1,0,1,"C","","mv_par01","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","","","",AHELPPOR,AHELPENG,AHELPSPA})

AHELPPOR := {}
AHELPENG := {}
AHELPSPA := {}
aadd(AHELPPOR,"Indique se deve aglutinar os lan็amentos.")
aadd(AHELPENG,"")
aadd(AHELPSPA,"")
aadd(APERGS,{"Aglutina Lanc Contab.?","","","mv_ch2","N",1,0,1,"C","","mv_par02","Sim","","","","","Nao","","","","","","","","","","","","","","","","","","","","","","",AHELPPOR,AHELPENG,AHELPSPA})

AHELPPOR := {}
AHELPENG := {}
AHELPSPA := {}
aadd(AHELPPOR,"Indique se deve separar lan็amentos por  ")
aadd(AHELPPOR,"Perํodo, Guia ou Data de Reconhecimento. ")
aadd(AHELPENG,"")
aadd(AHELPSPA,"")
aadd(APERGS,{"Separa por           ?","","","mv_ch3","N",1,0,1,"C","","mv_par03","Periodo","","","","","Guia","","","","","Data Reconh.","","","","","","","","","","","","","","","","","",AHELPPOR,AHELPENG,AHELPSPA})

AHELPPOR := {}
AHELPENG := {}
AHELPSPA := {}
aadd(AHELPPOR,"Informe a Operadora para executar ")
aadd(AHELPPOR,"o processo.")
aadd(AHELPENG,"")
aadd(AHELPSPA,"")
aadd(APERGS,{"Operadora            ?","","","mv_ch4","C",4,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","B89","","","",AHELPPOR,AHELPENG,AHELPSPA})

AHELPPOR := {}
AHELPENG := {}
AHELPSPA := {}
aadd(AHELPPOR,"Informe qual o m๊s de compet๊ncia.")
aadd(AHELPENG,"")
aadd(AHELPSPA,"")
aadd(APERGS,{"Mes Compet๊ncia      ?","","","mv_ch5","C",2,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","","","","",AHELPPOR,AHELPENG,AHELPSPA})

AHELPPOR := {}
AHELPENG := {}
AHELPSPA := {}
aadd(AHELPPOR,"Informe qual o ano de compet๊ncia")
aadd(AHELPENG,"")
aadd(AHELPSPA,"")
aadd(APERGS,{"Ano Compet๊ncia      ?","","","mv_ch6","C",4,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","","","","",AHELPPOR,AHELPENG,AHELPSPA})

AHELPPOR := {}
AHELPENG := {}
AHELPSPA := {}
aadd(AHELPPOR,"Informe a data inํcio dos procedimentos.")
aadd(AHELPPOR,"Este parโmetros nใo ้ obrigat๓rio.")
aadd(AHELPENG,"")
aadd(AHELPSPA,"")
aadd(APERGS,{"Data De  ?","","","mv_ch7","D",8,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","","","","",AHELPPOR,AHELPENG,AHELPSPA})

AHELPPOR := {}
AHELPENG := {}
AHELPSPA := {}
aadd(AHELPPOR,"Informe a data t้rmino dos procedimentos.")
aadd(AHELPPOR,"Este parโmetros nใo ้ obrigat๓rio.")
aadd(AHELPENG,"")
aadd(AHELPSPA,"")
aadd(APERGS,{"Data At้ ?","","","mv_ch8","D",8,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","","","","",AHELPPOR,AHELPENG,AHELPSPA})

AHELPPOR := {}
AHELPENG := {}
AHELPSPA := {}
aadd(AHELPPOR,"Informe o prestador inicial.")
aadd(AHELPPOR,"Este parโmetros nใo ้ obrigat๓rio.")
aadd(AHELPENG,"")
aadd(AHELPSPA,"")
aadd(APERGS,{"Prestador De         ?","","","mv_ch9","C",6,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","BAUPLS","","","",AHELPPOR,AHELPENG,AHELPSPA})

AHELPPOR := {}
AHELPENG := {}
AHELPSPA := {}
aadd(AHELPPOR,"Informe o prestador final.")
aadd(AHELPPOR,"Este parโmetros nใo ้ obrigat๓rio.")
aadd(AHELPENG,"")
aadd(AHELPSPA,"")
aadd(APERGS,{"Prestador At้        ?","","","mv_cha","C",6,0,0,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","BAUPLS","","","",AHELPPOR,AHELPENG,AHELPSPA})

AHELPPOR := {}
AHELPENG := {}
AHELPSPA := {}
aadd(AHELPPOR,"Informa a Classe do Prestador.")
aadd(AHELPPOR,"Este parโmetros nใo ้ obrigat๓rio.")
aadd(AHELPENG,"")
aadd(AHELPSPA,"")
aadd(APERGS,{"Classe do Prestador    ?","","","mv_chb","C",60,0,0,"G","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","BZ9PLS","","","",AHELPPOR,AHELPENG,AHELPSPA})

AHELPPOR := {}
AHELPENG := {}
AHELPSPA := {}
aadd(AHELPPOR,"Informe o Tipo de Contabiliza็ใo.")
aadd(AHELPPOR,"Provis็ao: atualiza o valor da provisใo ")
aadd(AHELPPOR," e contabiliza.")
aadd(AHELPPOR,"Reversใo : contabiliza a reversใo ")
aadd(AHELPPOR,"dos lan็amentos.")
aadd(AHELPPOR,"Custo Real: contabiliza o custo real.")
aadd(AHELPENG,"")
aadd(AHELPSPA,"")
aadd(APERGS,{"Tipo de Contabiliza็ใo?","","","mv_chc","N",1,0,1,"C","","mv_par12","Provisใo","","","","","Reversใo","","","","","Custo Real","","","","","","","","","","","","","","","","","",AHELPPOR,AHELPENG,AHELPSPA})

AHELPPOR := {}
AHELPENG := {}
AHELPSPA := {}
aadd(AHELPPOR,"Informe se a rotina deve consolidar  ")
aadd(AHELPPOR,"informa็๕es das filiais quando as ")
aadd(AHELPPOR,"tabelas de guias forem configuradas ") 
aadd(AHELPPOR,"como filial compartilhada. ") 
aadd(AHELPPOR,"SIM: Consolida, Nใo: Contabiliza filial") 
aadd(AHELPPOR,"logada.")
aadd(AHELPENG,"")
aadd(AHELPSPA,"")
aadd(APERGS,{"Cons.Filial Compart.?","","","mv_chd","N",1,0,1,"C","","mv_par13","Sim","","","","","Nใo","","","","","","","","","","","","","","","","","","","","","","",AHELPPOR,AHELPENG,AHELPSPA})

AJUSTASX1(CPERG,APERGS)

return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSCTB06  บAutor  ณMicrosiga           บ Data ณ  05/29/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/  

static function UPDEMP(ARECNOSM0)

local CVAR := NIL
local ODLG := NIL
local CTITULO := "Escolha a(s) Empresa(s) que serแ(ใo) Atualizada(s)"
local LMARK :=  .F. 
local OOK := LOADBITMAP(GETRESOURCES(),"CHECKED")
local ONO := LOADBITMAP(GETRESOURCES(),"UNCHECKED")
local OCHK := NIL

local NI := 0
local ARECSM0 := {}

private LCHK :=  .F. 
private OLBX := NIL


dbselectarea("SM0")
dbgotop()

ARECSM0 := FWLOADSM0()


for NI := 1 to  len(ARECSM0) step 1
    if ARECSM0[NI,1]==CEMPANT
        aadd(ARECNOSM0,{LMARK,ARECSM0[NI,1],ARECSM0[NI,6],ARECSM0[NI,2],ARECSM0[NI,3],ARECSM0[NI,4],ARECSM0[NI,5],ARECSM0[NI,7],ARECSM0[NI,12]})
    endif
next

if  len(ARECNOSM0)==0
    AVISO(CTITULO,"Nao existe bancos a consultar",{"Ok"})
    return 
endif

ODLG := MSDIALOG():NEW(0,0,240,700,CTITULO,,, .F. ,,,,,, .T. ,,, .F. )



OLBX:= TWBROWSE():NEW(10,10,430,95,,{" ","Grupo Emp","Descricao","Codigo","Empresa","Unidade","Filial","Descricao","Recno"},,ODLG,,,,,{|NROW,NCOL,NFLAGS|(ARECNOSM0[OLBX:NAT,1]:=!ARECNOSM0[OLBX:NAT,1],OLBX:REFRESH())},,,,,,, .F. ,, .T. ,, .F. ,,,) 
//= OLBX = VAR = CVAR

OLBX:SETARRAY(ARECNOSM0)
OLBX:BLINE := {|| {IIF(ARECNOSM0[OLBX:NAT,1],OOK,ONO), ARECNOSM0[OLBX:NAT,2], ARECNOSM0[OLBX:NAT,3], ARECNOSM0[OLBX:NAT,4], ARECNOSM0[OLBX:NAT,5], ARECNOSM0[OLBX:NAT,6], ARECNOSM0[OLBX:NAT,7], ARECNOSM0[OLBX:NAT,8], ALLTRIM(STR(ARECNOSM0[OLBX:NAT,9]))}}
OCHK := TCHECKBOX():NEW(110,10,"Marca/Desmarca",{ | U | IF( PCOUNT() == 0, LCHK, LCHK := U ) },ODLG,60,7,,{|| (AEVAL(ARECNOSM0,{|X|X[1]:=LCHK}),OLBX:REFRESH())},,,,, .F. , .T. ,, .F. ,)

PIXEL := SBUTTON():NEW(107,213,1,{||  ODLG:END()},ODLG, .T. ,,)
ODLG:ACTIVATE(ODLG:BLCLICKED,ODLG:BMOVED,ODLG:BPAINTED, .T. ,,,,ODLG:BRCLICKED,)

return        
                    
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSCTB06  บAutor  ณMicrosiga           บ Data ณ  07/26/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function PLVLPROD(cAliasCab,aDadUsr,aDadRda)       

//LOCAL aDadRda    	:= {}
//LOCAL aDadUsr    	:= {}
LOCAL cOpeUsu 	 	:= ""
LOCAL nPerVia   	:= 100
LOCAL nJ			:= 0     
Local cMatricUsr
Local cChavBD7           
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processa BD6-Itens da Guia                                          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	If !aDadUsr[1] 
		Return	
	Endif
	
	If !aDadRda[1] 
		Return	
	Endif
	
	cChavBD7 := BD7->(BD7_FILIAL + BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO + BD7_ORIMOV + BD7_SEQUEN )
	cCodPad := BD6->BD6_CODPAD
	cCodPro	:= BD6->BD6_CODPRO  
    //dDatCir := &(cAliasCab+"->"+cAliasCab+"_DATPRO")
	//cHorCir := &(cAliasCab+"->"+cAliasCab+"_HORPRO")
	BR8->(dbSeek(xFilial("BR8")+cCodPad+cCodPro))
      
	DbSelectArea(cAliasCab)
	If !DbSeek(XFILIAL(cAliasCab)+BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO))
		Return	
	Endif 
	cMatricUsr= &(cAliasCab+"->"+cAliasCab+"_OPEUSR")+&(cAliasCab+"->"+cAliasCab+"_CODEMP")+&(cAliasCab+"->"+cAliasCab+"_MATRIC")+&(cAliasCab+"->"+cAliasCab+"_TIPREG")+&(cAliasCab+"->"+cAliasCab+"_DIGITO")


    cPadInt := &(cAliasCab+"->"+cAliasCab+"_PADINT")
    cPadCon := &(cAliasCab+"->"+cAliasCab+"_PADCON")
    If cAliasCab == 'BE4'
       cRegAte := "1" //regime internacao
       cSigla  := &(cAliasCab+"->"+cAliasCab+"_SIGLA")
       cTipGui := "03"       
       cOriMov := "2"
    Else
		cSigla  := &(cAliasCab+"->"+cAliasCab+"_SIGEXE")
		cRegAte := If(PLSUSRINTE(cMatricUsr,&(cAliasCab+"->"+cAliasCab+"_DATPRO"),&(cAliasCab+"->"+cAliasCab+"_HORPRO"),.F.,.T.,),"1","2")
		cTipGui := &(cAliasCab+"->"+cAliasCab+"_TIPGUI")
		cOriMov := &(cAliasCab+"->"+cAliasCab+"_ORIMOV")
	EndIf


	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Monta matriz rdas														|
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	aRdas := PLS720IBD7("0",0,BD6->BD6_CODPAD,BD6->BD6_CODPRO,"",;
                           &(cAliasCab+"->"+cAliasCab+"_OPERDA"),&(cAliasCab+"->"+cAliasCab+"_CODRDA"),&(cAliasCab+"->"+cAliasCab+"_REGEXE"),;
                           cSigla,&(cAliasCab+"->"+cAliasCab+"_ESTEXE"),&(cAliasCab+"->"+cAliasCab+"_CDPFRE"),;
                           &(cAliasCab+"->"+cAliasCab+"_CODESP"),&(cAliasCab+"->"+cAliasCab+"_CODLOC"),;
                           "3",BD6->BD6_SEQUEN,cOriMov,cTipGui)
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Se e cirurgico ou nao													|
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	lCirurgico := (BR8->BR8_TIPEVE == "2") //1=Clinico;2=Cirurgico;3=Ambos

   If PLSALIASEXI("B43")
		aRetB43 := PlRetPac(&(cAliasCab+"->"+cAliasCab+"_OPERDA"),&(cAliasCab+"->"+cAliasCab+"_CODRDA"),cCodPad,cCodPro,nil,&(cAliasCab+"->"+cAliasCab+"_DATPRO"))
		aPacote := {0,0,{},""}
		For nJ:=1 To Len(aRetB43)
			aadd(aPacote[3],{aRetB43[nJ][1],aRetB43[nJ][2],aRetB43[nJ][5],aRetB43[nJ][4],aRetB43[nJ][6],aRetB43[nJ][9]})
			aPacote[1] += aRetB43[nJ][5] //_VALFIX
			aPacote[2] += aRetB43[nJ][4] //_VALCH
			aPacote[4] := aRetB43[nJ][10]
		Next
	Else
		aPacote := {0,0,{},""}
	Endif
    
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Calcula o valor do procedimento										     |
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	aValor := PLSCALCEVE(BD6->BD6_CODPAD, BD6->BD6_CODPRO,&(cAliasCab+"->"+cAliasCab+"_MESPAG"),&(cAliasCab+"->"+cAliasCab+"_ANOPAG"),;
		PlsIntPad(),&(cAliasCab+"->"+cAliasCab+"_CODRDA"),&(cAliasCab+"->"+cAliasCab+"_CODESP"),;
	    aDadRda[21],&(cAliasCab+"->"+cAliasCab+"_CODLOC"),BD6->BD6_QTDPRO,;
		&(cAliasCab+"->"+cAliasCab+"_DATPRO"),aDadUsr[48],cPadInt,cRegAte,0,aDadUsr,cPadCon,;
	    {},Nil,Nil,Nil,Nil,&(cAliasCab+"->"+cAliasCab+"_HORPRO"),aRdas,Nil,Nil,Nil,;
	    {},Nil,&(cAliasCab+"->"+cAliasCab+"_DATPRO"),&(cAliasCab+"->"+cAliasCab+"_HORPRO"),{},cTipGui,.F.,0,{},Nil,;
	    lCirurgico,nPerVia,"","",BD6->BD6_QTDPRO,0,aPacote)

    aAux:=aValor[1]
    BD7->(Dbseek(cChavBD7))
    
	While !BD7->(Eof()) .And. ;
		BD7->(BD7_FILIAL+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN) == cChavBD7
	                                                                 
	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Exibe progressao da regua...                                        ณ
		//ภฤฤฤฤฤฤฤ?ฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
//		MsProcTxt("Proc Guia " + Transform(BD7->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN), "@R 9999.9999.99999999.99999999.9.999" ) + "... ")
  //		ProcessMessages()
        nPos:= ascan(aAux,{|x| Alltrim(x[1])== Alltrim(BD7->BD7_CODUNM)})	
		If nPos >0 
			BD7->(Reclock("BD7",.F.))
			
			BD7->BD7_PERPRO := (aAux[nPos][5][1][4]/aValor[2])*100 
			BD7->BD7_VLPRV  := IIf(BD6->BD6_VLRAPR>0, BD6->BD6_VLRAPR*(BD7->BD7_PERPRO/100) , aAux[nPos][5][1][4] )
			If BD7->(FieldPos("BD7_QTDPRV")) > 0
			
				BD7->BD7_QTDPRV:= BD6->BD6_QTDPRO			
			Endif
			
			BD7->(MsUnlock())
			
		Endif 	
			
	
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Acessa proximo registro                                             ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		BD7->(DbSkip())
	EndDo
	


Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCtbGrvRec  บAutor  ณAlvaro Camillo Netoบ Data ณ  15/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGrava arquivo temporario dos titulos a receber              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CtbGrvRec(cChave,cIndice)
Local cPerg 	 := "PLSCTB"
Local aStruSQL		:= {}
Local cTab			:= ""
Local cCampos 		:= ""
local cSql
Local LOBRPTO :=.F.
DEFAULT cIndice 	:= ''
cTab := FINNextAlias()
LOBRPTO := PLSOBRPRDA()

Pergunte(cPerg,.F.)
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processa financeiro - RECEBER                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
NVEZBD7 := MV_PAR12

// Limpa variแveis de registros que devem ser marcados ap๓s contabiliza็ใo

LVERIFIL := MV_PAR13==1

dbSelectArea("BD7")
dbSetOrder(1)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Montagem da estrtura do arquivo                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aStruBD7  := BD7->(dbStruct())
aStruSQL := aClone(aStruBD7)
AADD(aStruSQL,{"BD7RECNO"    	,"N",08,00})
AADD(aStruSQL,{"CTBFLAG" 		,"C",02,00})

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Apaga tabela temporaria                                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
MsErase(cTab)
MsCreate(cTab, aStruSQL, 'TOPCONN' )
Sleep(1000)
dbUseArea( .T., 'TOPCONN', cTab, cTab, .T., .F. )
//Cria o Indice
IndRegua(cTab/*cAlias*/,cTab,cChave,,)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Montagem da Query                                            ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

if (BD7->(fieldpos("BD7_MSFIL"))==0) .or. (BD7->(fieldpos("BD7_MSEMP"))==0)
    
	/*ATENCAO SE CRIAR UM CAMPO NOVO NO SELECT TEM QUE ADICIONA-LO NO cCampos*/
    cCampos := "BD7_FILIAL,BD7_DTDIG1,BD7_DTPRV,BD7_DTREV,BD7_CODOPE,BD7_CODLDP,BD7_CODPEG,BD7_NUMERO,BD7_ORIMOV,BD7_TIPGUI,BD7_SEQUEN,BD7_CODRDA,BD7_CODUNM,BD7_NLANC,BD7_CODLOC,BD7RECNO,CTBFLAG,R_E_C_N_O_ 
    CSQL := " SELECT BD7_FILIAL,BD7_DTDIG1, BD7_DTPRV,BD7_DTREV,BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_ORIMOV, BD7_TIPGUI, BD7_SEQUEN, BD7_CODRDA, BD7_CODUNM, BD7_NLANC,BD7_CODLOC, BD7.R_E_C_N_O_ BD7RECNO, ' ' CTBFLAG,BD7.R_E_C_N_O_ BD7RECNO "
    
    LVERIFIL :=  .F. 
else 
    /*ATENCAO SE CRIAR UM CAMPO NOVO NO SELECT TEM QUE ADICIONA-LO NO cCampos*/
    cCampos := "BD7_MSEMP,BD7_MSFIL,BD7_FILIAL,BD7_DTDIG1,BD7_DTPRV,BD7_DTREV,BD7_CODOPE,BD7_CODLDP,BD7_CODPEG,BD7_NUMERO,BD7_ORIMOV,BD7_TIPGUI,BD7_SEQUEN,BD7_CODRDA,BD7_CODUNM,BD7_NLANC,BD7_CODLOC,BD7RECNO,CTBFLAG,R_E_C_N_O_ 
    CSQL := " SELECT BD7_MSEMP, BD7_MSFIL, BD7_FILIAL, BD7_DTDIG1, BD7_DTPRV,BD7_DTREV,BD7_CODOPE, BD7_CODLDP, BD7_CODPEG, BD7_NUMERO, BD7_ORIMOV, BD7_TIPGUI, BD7_SEQUEN, BD7_CODRDA, BD7_CODUNM, BD7_NLANC,BD7_CODLOC, BD7.R_E_C_N_O_ BD7RECNO, ' ' CTBFLAG,BD7.R_E_C_N_O_ BD7RECNO "
endif

CSQL += " FROM "+PLSSQLNAME("BD7")+" BD7 "
if !empty(MV_PAR11)
    CSQL += ", "+PLSSQLNAME("BAU")+" BAU "
endif
CSQL += " WHERE BD7_FILIAL = '"+XFILIAL("BD7")+"' AND "
CSQL += " BD7_CODOPE =  '"+CCODOPE+"' AND "
if EXISTBLOCK("PLSCT06F")
    CSQL += EXECBLOCK("PLSCT06F", .F. , .F. ,{NVEZBD7})
else 
    CSQL += " BD7_ANOPAG =  '"+CANOPAG+"' AND "
    CSQL += " BD7_MESPAG =  '"+CMESPAG+"' AND "
endif                                         
// Somente na provisใo deve ser filtrado os ativos, porque nas demais rotinas as outras
// situa็๕es devem ser contabilizadas

if NVEZBD7==1	// Provisใo
    CSQL += " BD7_SITUAC  = '1' AND " // 1 - Ativo / 2 - Cancelado / 3 - Bloqueado
    CSQL += " BD7_FASE   != '4' AND "// 1 - Digitacao / 2 - Conferencia / 3 - Pronta / 4 - Faturada
    CSQL += " BD7_LAPRV  = '"+space(TAMSX3("BD7_LAPRV")[1])+"' AND "
elseif NVEZBD7==2 // Reversใo
    CSQL += "(( BD7_FASE IN ('1','2','3') AND BD7_SITUAC IN ('2','3') ) OR "// FASE 1-Digit/2-Conf/3-Pronta / SITUAC 2-Cancelado/3-Bloqueado
    CSQL += " (BD7_FASE = '4') OR (BD7_FASE!='4' AND BD7_LAPRV !='"+space(TAMSX3("BD7_LAPRV")[1])+"' ))  AND "// FASE 4-Faturada o SITUAC sempre deverแ estar 1-Ativo
    CSQL += " BD7_LAREV  = '"+space(TAMSX3("BD7_LAREV")[1])+"' AND "
    CSQL += " BD7_LAPRV  = 'S' AND "
else // Custo Real 
    CSQL += " BD7_FASE   = '4' AND " // 1 - Digitacao / 2 - Conferencia / 3 - Pronta / 4 - Faturada
    CSQL += " BD7_LA     = '"+space(TAMSX3("BD7_LA")[1])+"' AND "
endif

If !Empty(dDtIni) .and. NSEPARAPOR == 3
	CSQL += " BD7_DTDIG1 >= '" + DtoS(dDtIni) + "' AND "
ElseIf !Empty(dDtFim)
	CSQL += " BD7_DATPRO >= '" + DtoS(dDtIni) + "' AND "
EndIf

If !Empty(dDtFim) .and. NSEPARAPOR == 3
	CSQL += " BD7_DTDIG1 <= '" + DtoS(dDtFim) + "' AND "
ElseIf !Empty(dDtFim)
	CSQL += " BD7_DATPRO <= '" + DtoS(dDtFim) + "' AND "
EndIf

If !Empty(cRdaIni)
	CSQL += " BD7_CODRDA >= '" + cRdaIni + "' AND "
EndIf

If !Empty(cRdaFim)
	CSQL += " BD7_CODRDA <= '" + cRdaFim + "' AND "
EndIf
If !Empty(MV_PAR11)
	cVarRda := StrTran(AllTrim(MV_PAR11),",","','") 
	CSQL += " BAU_TIPPRE IN ('"+Alltrim(cVarRda)+"') AND "
	CSQL += " BAU_CODIGO = BD7_CODRDA AND "
	CSQL += " BAU.D_E_L_E_T_ = ' ' AND "
EndIf

if LOBRPTO
    CSQL += " ( BD7_CODLDP <> '"+PLSRETLDP(9)+"' ) AND "
endif


CSQL += " BD7.D_E_L_E_T_ = ' ' "

if LVERIFIL
    CSQL += " AND BD7.BD7_MSEMP = '"+CEMPANT+"' "
    CSQL += " AND BD7.BD7_MSFIL = '"+CFILANT+"' "
endif     

cSQl += " ORDER BY " + SqlOrder(cChave)

/* MELHORIA DE PERMORMANCE DA ROTINA - DAHER */
//antes usava-se o SqlToTrb(cSQl, aStruSQL, cTab), entretanto, esta rotina faz insert por insert no banco e como se trata de uma rotina critica
//procurou-se com esta implementa็ใo ganhar performance -> para inserir 1 milhao de registros estava demorando 4 hrs... 
//agora demora menos de 5 min
cSQL2 := " INSERT "
If alltrim(tcGetdb()) == "ORACLE"
	cSQL2 += " /*+ APPEND */ "
Endif
cSQL2 += " INTO "+cTab+" ("+cCampos+") " + cSQL
TcSqlExec(cSQL2)
//crio indices pro oracle, direto tambem no progama pois eh uma rotina critica - estou maximizando os recursos do banco 
cSQL2 := " CREATE INDEX "+cTab+"Ind"+" ON "+cTab+" ("+cIndice+")"
TcSqlExec(cSQL2) 
//esse indice aqui sera usado no momento de buscar os registros para cada thread na funcao SelFINJob
cSQL2 := " CREATE INDEX "+cTab+"Ind2"+" ON "+cTab+" (CTBFLAG)"
TcSqlExec(cSQL2)
//tiro o arquivo de eof
(ctab)->(dbseek(xFilial('BD7')))
(ctab)->(dbGoTop())
RETURN ctab


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCTBPrepFIN  บAutorณAlvaro Camillo Netoบ Data ณ  15/04/10    บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณPrepara as informacoes para o processamento multithread     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CTBPrepFIN(nNumProc,cTabTemp,nTotalReg,cCpoFlag,cRaizNome,cCpoCond)
Local aProcs 		:= Array(nNumProc)
Local nX		 	:= 0
Local cDirSem  		:= "\Semaforo\"
Local cNomeArq		:= ""
Local cMarca  		:= ""
Local nRegAProc		:= 0 // Registros a processar
Local nRegJProc		:= 0 // Total de registros jแ processados
Local cVarStatus	:= ""

Default cCpoCond := ""

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria a pasta do semaforo caso nใo existaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !ExistDir(cDirSem)
	MontaDir(cDirSem)
EndIf
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRealiza o calculos das quantidades de registrosณ
//ณque cada thread irแ processar e                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nX := 1 to Len(aProcs)
	cNomeArq 	:= cDirSem + cRaizNome +cEmpAnt + cFilAnt +cValtoChar(nX)+cValtoChar(INT(Seconds())) + '.lck'
	cMarca		:= GetMark()
	nRegAProc	:= IIf( nX == Len(aProcs), nTotalReg-nRegJProc, Int(nTotalReg / nNumProc) )
	nRegJProc	+= nRegAProc
	cVarStatus  :="cFINP"+cEmpAnt+cFilAnt+StrZero(nX,2)+cMarca
	PutGlbValue(cVarStatus,"0")
	GlbUnLock()
	aProcs[nX]	:= {cNomeArq ,cMarca,nRegAProc,cVarStatus }
Next nX

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRealiza o Update dos campos de flag setando quais registrosณ
//ณcada thread irแ processar.                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
FINFlag(cTabTemp,aProcs,cCpoFlag,cCpoCond)

Return aProcs

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFINFlag  บAutor ณALvaro Camillo Netoบ Data ณ  15/04/10      บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRealiza o Update dos campos de flag setando quais registros บฑฑ
ฑฑบ          ณcada thread irแ processar.                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FINFlag(cTabMult,aProcs,cCpoFlag,cCpoCond)
Local aArea		:= GetArea()
Local nX		:= 0
Local nY		:= 0
Local nCount	:= 0
Local cQuery	:= ""
Local cChave	:= ""
Local cCompar	:= ""

// Campos que serใo utilizados para definir a condi็ใo de divisใo dos registros
// Enquanto a expressใo estiver na tabela esse conjunto ficara com a mesma marca.
Default cCpoCond := ''

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDescobre o Recno Mแximo e Minimo de cada ณ
//ณintervalo                                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
(cTabMult)->(dbGoTop())
If (cTabMult)->(!EOF())
	For nX := 1 to Len(aProcs)
		nCount  := 0		
		While (cTabMult)->(!EOF())
			
			If !Empty(cCpoCond)
				cCompar := (cTabMult)->&(cCpoCond)
			EndIf
			
			nCount++
			If ( nCount <= aProcs[nX][QTD_REGISTROS] .Or. ( !Empty( cCpoCond ) .AND. cChave == ALLTRIM( cCompar ) ) )
				RecLock(cTabMult,.F.)
				(cTabMult)->&(cCpoFlag) := aProcs[nX][MARCA]
				MsUnlock()
			Else
				RecLock(cTabMult,.F.)
				(cTabMult)->&(cCpoFlag) := aProcs[nX + 1][MARCA]
				MsUnlock()
				Exit
			EndIf
			
			If !Empty(cCpoCond)
				cChave := ALLTRIM((cTabMult)->&(cCpoCond))
			EndIf
			
			(cTabMult)->(dbSkip())
		End
	Next nX
EndIf

RestArea(aArea)
Return
  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFINMonitorบAutorณAlvaro Camillo Netoบ Data ณ  15/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo responsavel por monitorar as threads de processamen บฑฑ
ฑฑบ          ณ to                                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ                                                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FINMonitor(aProcs)
Local lRet			:= .T.
Local nX			:= 0
Local aConcluido	:= {}
Local nHandle		:= 0
Local cMsg			:= ""
Local cRotErro		:= ""
Local cTipoErro		:= ""
Local cMsgErro		:= ""
Local aErros		:= {}


While .T.
	For nX := 1 to Len(aProcs)
		nHandle := FINLock(aProcs[nX][ARQUIVO])
		If  nHandle >= 0
			fClose(nHandle)
			If aScan(aConcluido,{|aItem| aItem[3] == aProcs[nX][MARCA]} ) == 0
				AADD(aConcluido, { nHandle, aProcs[nX][ARQUIVO], aProcs[nX][MARCA]})
			EndIf
		EndIf
	Next nX
	
	If Len(aConcluido) >= Len(aProcs)
		Exit
	EndIF
	Sleep(5000)
End

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se todas a threads foram processadas corretamenteณ
//ณlibera o recurso e apaga o arquivo                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
For nX := 1 to Len(aConcluido)
	FT_FUse(aConcluido[nX][2])
	FT_FGoTop()
	cMsg := FT_FReadLn()
	FT_FUse()
	fErase(aConcluido[nX][2])
	If lRet .And. ALLTRIM(cMsg) != OK
		lRet := .F.
	EndIf
Next nX



//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica quais threads deram erroณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !lRet
	cRotErro := " Erro no processamento  "

	
	For nX := 1 to Len(aProcs)
		cStatus := GetGlbValue(aProcs[nX][VAR_STATUS])
		If cStatus != '3' // Concluido com sucesso
			Do Case
				Case cStatus == "1" // Erro na Conexใo
					cTipoErro := " Erro na inicializa็ใo do processo"
				Case cStatus == "2" // Erro no Processamento
					cTipoErro := " Erro no processo de contabiliza็ใo"
			EndCase
			cMsgErro := cRotErro + cTipoErro + " processo numero " + cValTochar(nX) //" processo numero "
			ProcLogAtu("ERRO","Erro no Processamento",cMsgErro)//"Erro no Processamento"
			aAdd(aErros,cMsgErro)
		EndIf
	Next nX
EndIf

If !lRet
	If MsgYesNo("Ocorreram inconsistencia no processo, deseja imprimir o relatorio de erros?")//"Ocorreram inconsistencia no processo, deseja imprimir o relatorio de erros?"
		CtRConOut(aErros)
	EndIf
EndIf

Return lRet



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณSelFINJob  บAutor  ณAlvaro Camillo Netoบ Data ณ  15/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Seleciona os registros para o processamento da Thread      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function SelFINJob(cTabMaster,aStructTab,cCpoFlag,cMarca,cTabJob,cChave)
Local cQuery	 := ""
Local nX		 := 0

Default cTabJob	 := FINNextAlias()
Default cChave   := ""
 
cQuery += " SELECT "
For nX := 1 to Len(aStructTab)
	cQuery += " "+aStructTab[nX][1]+"  ,"
Next nX
cQuery := Left(cQuery,Len(cQuery)-1)
cQuery +=" FROM "+cTabMaster+ " "
cQuery +=" WHERE " + cCpoFlag + " = '"+cMarca+"' "
If !Empty(cChave)
	cQuery += " ORDER BY " + SqlOrder(cChave)         
EndIf
 
cQuery := ChangeQuery(cQuery)
dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cTabJob, .F., .T.)

For nX := 1 to Len(aStructTab)
	If aStructTab[nX][2] <> "C"
		TcSetField(cTabJob ,aStructTab[nX][1],aStructTab[nX][2],aStructTab[nX][3],aStructTab[nX][4])
	EndIf
Next nX
(cTabJob)->(dbGotop())


Return cTabJob
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณFINLock บAutor  ณAlvaro Camillo Netoบ Data ณ  15/04/10   บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณCria arquivo para travar processos e garantir que sao unicosณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ                                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function FINLock(cFile)
Local nHJob := 0
If File(cFile)
	nHJob := FOPEN(cFile,2)
Else
	nHJob := FCREATE(cFile)
EndIf
Return nHJob

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณJOBFINEnd   บAutor  ณMicrosiga           บ Data ณ  06/21/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ  Finaliza a Thread verificando se ocorrer help (erro)      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/                                                      
Static Function JOBFINEnd(cVarStatus,nHandle,lRet)
Local nX	:= 0
Local aLog  := {}
Local cMsg	:= ""
aLog  := GETAUTOGRLOG()

If !Empty(aLog)
	For nX := 1 to Len(aLog)
		cMsg := aLog[nX] 	
	Next
	UserException( "Error CTBAFIN- " + cMsg )	
Else
	// STATUS 3 - Processado com Sucesso
	PutGlbValue(cVarStatus, "3" )
	GlbUnLock()
	FINUnLock(nHandle,lRet)
Endif

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณFINUnLockณ Autor ณMarcos Justo            ณ Data ณ 15/04/10 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณEncerra a trava                                             ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ                                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function FINUnLock(nHandle,lOk)
Local cMsg := IIF(lOk,OK,ERRO)
FWRITE(nHandle,cMsg)
FCLOSE(nHandle)
Return
                
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณFINNextAliasบAutor  ณAlvaro Camillo Netoบ Data ณ  15/04/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณProte็ใo para retornar o pr๓ximo alias disponivel no Banco  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function FINNextAlias()
Local cNextAlias := ""
Local aArea := GetArea()

While .T.
	cNextAlias := GetNextAlias()
	If !TCCanOpen(cNextAlias) .And. Select(cNextAlias) == 0
		Exit
	EndIf
EndDo

RestArea(aArea)
Return cNextAlias        
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPlsLogCtb	บAutor  ณDaher				 บ Data ณ  01/10/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLog da contabilidade										  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function PlsCtbLog()
Return (lLogCtb)   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPlsFlCtbLogบAutor  ณDaher				 บ Data ณ  01/10/13   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLog da contabilidade										  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function PlsFlCtbLog()
cFileLog := "PLSCTBLOG_"+DToS(Date())+"_"+AllTrim(Str(ThReadID()))+"_"+ALLTRIM(GetComputerName())+".LOG"
Return cFileLog
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAtuSxb  บAutor  ณ Patricia Duca        บ Data ณ  02/15/16   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static function AtuSXB() 
                   
If SXB->( DbSeek("BZ9PLS5",.F.) ) .and. Upper(AllTrim(SXB->XB_CONTEM)) <> 'MV_PAR11'
	RecLock('SXB',.F.)
	SXB->XB_CONTEM := 'MV_PAR11'
	msUnlock()
EndIf	

Return
