#INCLUDE 'PROTHEUS.CH'
#INCLUDE "plsctb05.ch"     
#INCLUDE "PLSCTB06.CH" 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Posicao do array para controle do processamento MultThread³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#DEFINE ARQUIVO		 		1
#DEFINE MARCA		 	  	2
#DEFINE QTD_REGISTROS		3
#DEFINE VAR_STATUS			4     

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Flag de processamento escrito no arquivo de controle ³
//³de threads                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#DEFINE OK		 		"OK"
#DEFINE ERRO		 	"ERRO"
                                                                                                  
static LFWCODFIL := FindFunction("FWCodFil")
static nHorIni   := 0 
static lLogCtb   := .f.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSCTB06³ Autor ³ Angelo Sperandio/Sandro Hoffman ³ Data ³ 15.11.05 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Contabilizacao de Guias                                             ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Sintaxe   ³ PLSCTB06()                                                          ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Uso      ³ Advanced Protheus                                                   ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Alteracoes desde sua construcao inicial                                        ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ Data     ³ BOPS ³ Programador ³ Breve Descricao                                ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±±
±±³ 08/08/08 ³      ³ Roger C.  ³ Modificação para contabilizar e flagar pelo BD7  ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
function PLSCTB06()

local NOPCA := 0
local ASAYS := {}
local ABUTTONS := {}
local AMARCADAS := {}
local ARECNOSM0 := {}
local NI
local LOPEN :=  .F. 
private CCADASTRO := iif((CPAISLOC) $ ("ANG|PTG"),"Contabilização Off-line De Guias","Contabilizacao Off-Line de Guias")
private CPERG := "PLSCTB06"


if (BD7->(fieldpos("BD7_LA"))==0) .or. ((BD7->(fieldpos("BD7_LAPRV"))==0) .or. (BD7->(fieldpos("BD7_DTPRO"))==0))
    AVISO(iif((CPAISLOC) $ ("ANG|PTG"),"Atenção","Atencao"),"Para contabilizar as guias é necessário executar o compatibilizador U_UPDPLSAB()",{"OK"})
    return 
endif

if GETNEWPAR("MV_PLCBD7","1")=="2"
    AVISO(iif((CPAISLOC) $ ("ANG|PTG"),"Atenção","Atencao"),"Para contabilizar as guias é necessario configurar o parametro MV_PLCBD7.",{"OK"})
    return 
endif

PERGUNTE(CPERG, .T. )

aadd(ASAYS,iif((CPAISLOC) $ ("ANG|PTG"),"Este programa tem como objectivo criar os movimentos contabilísticos off-line das","Este programa tem como objetivo gerar os lancamentos contabeis off-line das"))
aadd(ASAYS,iif((CPAISLOC) $ ("ANG|PTG"),"Guias movidas, de forma independente dos títulos criados.","guias lancadas, de forma independente dos titulos gerados."))

aadd(ABUTTONS,{5, .T. ,{|| PERGUNTE(CPERG, .T.  ) }})
aadd(ABUTTONS,{1, .T. ,{|| NOPCA:= 1, IF( CONAOK(), FECHABATCH(), NOPCA:=0 ) }})
aadd(ABUTTONS,{2, .T. ,{|| FECHABATCH() }})

FORMBATCH(CCADASTRO,ASAYS,ABUTTONS)


if NOPCA==1

    //foi necessario acresentar o xfilial do bd7 aqui pois caso a tabela seja compartilhada e o cidadao
    //por alguma razao esqueceu e deixou o parametro igual a sim, o sistema vai executar a query no BD7
    //n vezes iguais, sendo n o numero de filiais o que é um erro... 
    if MV_PAR13==1 .and. !Empty(xFilial('BD7'))
        MSAGUARDE({||UPDEMP(ARECNOSM0,LOPEN)},"Processando","Aguarde , processando preparação dos arquivos", .F. )
        if !(empty(ARECNOSM0))
            CFILBKP := CFILANT
            for NI := 1 to  len(ARECNOSM0) step 1
                if ARECNOSM0[NI,1]

                    dbselectarea("SM0")
                    dbgotop()
                    dbgoto(ARECNOSM0[NI,9])

                    CFILANT := iif(LFWCODFIL,iif(FindFunction("FWCODFIL"),FWCODFIL(),SM0->M0_CODFIL),SM0->M0_CODFIL)


                    MSAGUARDE({|LEND| PLSCTB06PROC(LEND)},iif((CPAISLOC) $ ("ANG|PTG"),"A Criar Contabilização Das Guias","Gerando Contabilizacao Guias")+"-"+SM0->M0_CODFIL+"/"+SM0->M0_FILIAL,"", .T. )
                endif
            next

            CFILANT := CFILBKP
        else 
            AVISO(iif((CPAISLOC) $ ("ANG|PTG"),"Atenção","Atencao"),"Não foram selecionadas as filiais a serem processadas",{"OK"})
            return 
        endif
    else 


        MSAGUARDE({|LEND| PLSCTB06PROC(LEND)},iif((CPAISLOC) $ ("ANG|PTG"),"A Criar Contabilização Das Guias","Gerando Contabilizacao Guias"),"", .T. )
    endif
endif
return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PlsCtb06Proc ³ Autor ³ Angelo Sperandio  ³ Data ³ 15.11.05 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Contabilizacao de Guias                                    ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

static function PLSCTB06PROC(LEND)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Incializa variaveis                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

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
Private CRECGTIPO

lJob := .T.

 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza variaveis com o conteudo dos parametros informados no pergunte ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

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
CRECGTIPO := MV_PAR12

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifico para Custo Real e Provisão se existem registros deletados ou alterados na B3N ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF (MV_PAR12 == 1 .OR. MV_PAR12 == 3 )
	PLSCTBB3N() 
ENDIF
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica a existencia dos Lancamentos Padroes "PA0", "PA1" e "PA9"  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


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
    AVISO(iif((CPAISLOC) $ ("ANG|PTG"),"Atenção","Atencao"),"Para contabilizar as guias é necessário criar seguintes Lançamentos Padronizados: "+cMsg,{"OK"})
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Monta o arquivo de trabalho³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
		//Inicializa as Threads Transação controlada nas Threads
		For nX := 1 to Len(aProcs)
			StartJob("JOBCTBBD7", GetEnvServer(), .F., cEmpAnt,cFilAnt,aProcs[nX][MARCA],aProcs[nX][ARQUIVO],"CTBFLAG",cTabMult,aStruSQL,cTabJob,cValToChar(nX),aProcs[nX][VAR_STATUS],cChave,__cUserId,cUserName,cAcesso,cUsuario,ddatactb)
			Sleep(6000)
		Next nX
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Realiza o controle das Threads³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Abre o arquivo de Lock parao controle externo das threads³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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

//Set o usuário para buscar as perguntas do profile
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza o processamento³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lRet := CtbProcBD7(cTabJob,.T.,ddatactb)

JOBFINEnd(cVarStatus,nHandle,lRet)

If Select(cTabJob) > 0
	(cTabJob)->(dbCloseArea())
EndIf

ConOut("Finished: "+Time())
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ RetArrCTL  Autor  ³Roberto Arruda       º Data ³  04/04/16 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina responsável por retornar o array com o alias e      º±±
±±º          ³ RECNO presentes na CTL vinculados com o lançamento padrão. º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function RetArrCTL(cLctoPadrao)

 local aTabRecOri := {}
 local cAliasCTL

 CTL->(dbsetorder(1))
 
 IF CTL->(DbSeek(xFilial("CTL")+cLctoPadrao))
 
    cAliasCTL := CTL->CTL_ALIAS
    
 	aadd(aTabRecOri,cAliasCTL)
    aadd(aTabRecOri,&(cAliasCTL + "->(RECNO())"))
    	
 EndIf	
 
return aTabRecOri


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbProcBD7ºAutor  ³Microsiga           º Data ³  07/31/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


Static Function CtbProcBD7(cAliasBD7,lMultTh,ddatactb) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Incializa variaveis                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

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
Local AREGBD7X := {}
Local AREGBD5X := {}
Local aAreaZZ	:= {}
Local nZ		:= 0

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
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o N£mero do Lote                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

LOTECONT("PLS")


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se é utilizado protocolo obrigatorio                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona indice nos arquivos                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona indice nos arquivos                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte(cperg,.F.)

PROCREGUA(NPERIODO)

// Limpa variáveis de registros que devem ser marcados após contabilização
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


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa BD6-Itens da Guia                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If PlsCtbLog()   
	PlsLogFil("->  Inicio do loop principal CtbProcBD7 : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
	nHorIni := Seconds()
Endif

while !(cAliasBD7)->(Eof())
    

    
    if CCHAVEBD5<>(cAliasBD7)->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona Cabecalho da Guia - BD5 (Consulta/Servico) ou BE4 (Internacao)    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

        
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
   		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Chama rotina para posicionar tabelas auxiliares que poderao ser     ³
		//³ utilizadas no momento da contabilizacao off-line pelo Lancamentos   ³
		//³ Padroes PA0, PA1 e PA9                                              ³
		//³ Tabelas Posicionadas: BAU, BAG, BHU, SA2, BA1, BA3, BG9, BT5 e BQC  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	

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

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Contabiliza o Cabecalho da Guia                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		// PADRAO: tratar flag no BD5
        if APADRAO[1,2] .and. BD5->BD5_LA<>"S"
        	If PlsCtbLog()   
				PlsLogFil("->  Antes  do PLSCTBCABEC 1 : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
				nHorIni := Seconds()
			Endif
	
            if !LCABECALHO
                PLSCTBCABEC(@NHDLPRV,@CARQUIVO)
                LCABECALHO := .T.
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

            NVLRLANC := DETPROVA(NHDLPRV,APADRAO[1,1],"PLSCTB06",CLOTE,,,,,,,,@AFLAGCTB,RetArrCTL(APADRAO[1,1]))
            NTOTLANC += NVLRLANC
            
            If PlsCtbLog()   
				PlsLogFil("->  Depois do DETPROVA 1 "+APADRAO[1,1]+": "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
				nHorIni := Seconds()
			Endif

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza Flag de Lan‡amento Cont bil - BD7 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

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

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chama rotina para posicionar tabelas auxiliares que poderao ser     ³
	//³ utilizadas no momento da contabilizacao off-line pelos Lancamentos  ³
	//³ Padroes PA1 e PA9                                                   ³
	//³ Tabelas Posicionadas: BI3, BT6                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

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
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Contabiliza os Procedimentos da Guia                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

    if APADRAO[2,2] .and. iif(NVEZBD7==1,BD6->BD6_LAPRO<>"S",BD6->BD6_LA<>"S")
    	If PlsCtbLog()   
				PlsLogFil("->  Antes  do PLSCTBCABEC 2 : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
				nHorIni := Seconds()
		Endif

        if !LCABECALHO
            PLSCTBCABEC(@NHDLPRV,@CARQUIVO)
            LCABECALHO := .T.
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
	
        NVLRLANC := DETPROVA(NHDLPRV,APADRAO[2,1],"PLSCTB06",CLOTE,,,,,,,,@AFLAGCTB, RetArrCTL(APADRAO[2,1]))
        NTOTLANC += NVLRLANC

		If PlsCtbLog()   
			PlsLogFil("->  Depois do DETPROVA 2 "+APADRAO[2,2]+" : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
			nHorIni := Seconds()
		Endif
        
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza Flag de Lan‡amento Cont bil - BD7 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


       if NVLRLANC>0

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza Flag de Lan‡amento Cont bil - BD6 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	       aadd(AREGBD6,BD6->(recno()))
	       LLANCBD6 :=  .T. 
			
			aAreaZZ := BD5->(getArea())
			BD5->(DbSetOrder(2))
				If BD5->(MsSeek(xFilial("BD7") + BD6->(BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_FASE+BD6_SITUAC) ) )
					If ascan(AREGBD5X, BD5->(Recno())) == 0
						aadd(AREGBD5X, BD5->(Recno()))
					EndIf
				EndIf
			//BD5_FILIAL+BD5_CODOPE+BD5_CODLDP+BD5_CODPEG+BD5_NUMERO
			restArea(aAreaZZ)
			
			//Montamos o array para marcar as Bd7 correspondentes com a flag de contabilização
	       aAreaZZ := BD7->(getArea())
	       BD7->(DbSetOrder(2))
		       If BD7->(MsSeek(xFilial("BD7") + BD6->(BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO + BD6_ORIMOV + BD6_CODPAD + BD6_CODPRO)))
			       nZ := 0
			       While( (BD6->(BD6_CODOPE + BD6_CODLDP + BD6_CODPEG + BD6_NUMERO + BD6_ORIMOV + BD6_CODPAD + BD6_CODPRO) == BD7->(BD7_CODOPE + BD7_CODLDP + BD7_CODPEG + BD7_NUMERO + BD7_ORIMOV + BD7_CODPAD + BD7_CODPRO)) .AND. !(BD7->(EoF())) )
				       if (nZ == 0)
				       	aadd(AREGBD7X,{BD7->(recno()), dDataBase, NVLRLANC / 2}) //O valor provisionado será gravado no primeiro item da composição, pois não temos como proporcionalizar
				       else
				       	aadd(AREGBD7X,{BD7->(recno()), dDataBase, 0})
						EndIf				       
				       nZ++
				       BD7->(DbSkip())
			       EndDo
		       EndIf
	       RestArea(aAreaZZ)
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
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Alimenta variaveis														 |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
   		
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
       
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Exibe progressao da regua...                                        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        /*/
        If !lMultTh
        	MSPROCTXT(iif((CPAISLOC) $ ("ANG|PTG"),"Proc guia ","Proc Guia ")+transform(BD7QRY->(BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_ORIMOV+BD7_SEQUEN),"@R 9999.9999.99999999.99999999.9.999")+"... ")
			ProcessMessages()
        Endif
        /*/
   		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Chama rotina para posicionar tabelas auxiliares que poderao ser     ³
		//³ utilizadas no momento da contabilizacao off-line pelo Lancamentos   ³
		//³ Padroes PA9                                                         ³
		//³ Tabelas Posicionadas: BAU, BAG, BHU e SA2                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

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
                LCABECALHO := .T.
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
        
            NVLRLANC := DETPROVA(NHDLPRV,APADRAO[npadrao,1],"PLSCTB06",CLOTE,,,,,,,,@AFLAGCTB, RetArrCTL(APADRAO[npadrao,1]))
            NTOTLANC += NVLRLANC
            
            If PlsCtbLog()   
				PlsLogFil("->  Depois do DETPROVA 3 "+APADRAO[npadrao,1]+" : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
				nHorIni := Seconds()
			Endif
        
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza Flag de Lan‡amento Cont bil - BD7 ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


            if NVLRLANC>0
                aadd(AREGBD7,{BD7->(RECNO()),NVLRLANC,DDTLOTE})
                LLANCBD7 :=  .T. 
            endif
        endif

		If PlsCtbLog()   
			PlsLogFil("->  Antes  do dbskip 2 : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
			nHorIni := Seconds()
		Endif
        
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Acessa proximo registro                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	
		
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
		LCABECALHO := .T.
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

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava rodape - por Guia                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    
	If PlsCtbLog()   
		PlsLogFil("->  Antes  do PLSCTBINCL : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
		nHorIni := Seconds()
	Endif

    if LCABECALHO .and. NTOTLANC>0 .and. ( NSEPARAPOR>=2 .and. !(&(cCondQbra))==cQuebra  )
    	/*/
    	If !lMultTh
        	MSPROCTXT(iif((CPAISLOC) $ ("ANG|PTG"),"A encerrar contabilização da guia... ","Encerrando Contabilizacao Guia... "))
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

	//Marca a flag no cabeçalho, rferente ao registro na BD6
    for NVEZ := 1 to  len(AREGBD5X) step 1
        BD5->(dbgoto(AREGBD5[NVEZ]))
        BD5->(RECLOCK("BD5", .F. ))
        	BD5->BD5_LA := "S"
        BD5->(MSUNLOCK())
    next
    	
	//Marca as Flags na BD7, referente aos registros da BD6
	For NVEZ := 1 To Len(AREGBD7X) step 1
		BD7->(DbGoTo(AREGBD7X[nVez][1]))
		BD7->(RecLock("BD7", .F.))
			BD7->BD7_LAPRV := "S"
			BD7->BD7_DTPRV := AREGBD7X[NVEZ][2]
			BD7->BD7_VLPRV := AREGBD7X[NVEZ][3]
			BD7->BD7_COMPCT := CANOPAG+CMESPAG   
	   BD7->(MsUnLock())
	Next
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha arquivo de trabalho                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If PlsCtbLog()   
	PlsLogFil("->  Antes  do PLSCTBINCL : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
	nHorIni := Seconds()
Endif

if LCABECALHO .and. NTOTLANC>0 .and. NSEPARAPOR==1
    /*/
    If !lMultTh
    	MSPROCTXT(iif((CPAISLOC) $ ("ANG|PTG"),"A encerrar contabilização do período... ","Encerrando Contabilizacao Periodo... "))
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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSCTB06  ºAutor  ³Microsiga           º Data ³  05/29/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
static function PLSCTBCABEC(NHDLPRV,CARQUIVO,LCRIAR,LCABECALHO,lMultTh)


LCRIAR := iif(LCRIAR=NIL, .F. ,LCRIAR)
NHDLPRV := HEADPROVA(CLOTE,"PLSCTB06", substr(CUSUARIO,7,6),@CARQUIVO,LCRIAR)
LCABECALHO :=  .T. 

return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSCTB06  ºAutor  ³Microsiga           º Data ³  05/29/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


Function PLSCTBINCL(CARQUIVO,NHDLPRV,CLOTE,NTOTAL,LCABECALHO,AFLAGCTB,DDTLOTE)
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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSCTB06  ºAutor  ³Microsiga           º Data ³  05/29/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


static function FPOSTABCAB(CCODRDA,COPEUSR,CCODEMP,CMATRIC,CTIPREG,CDIGITO)


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona BAU-Cadastro RDA                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

if BAU->(BAU_FILIAL+BAU_CODIGO)<>XFILIAL("BAU")+CCODRDA
// Indice 1: BAU_FILIAL + BAU_CODIGO
    BAU->(MSSEEK(XFILIAL("BAU")+CCODRDA))
endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona BAG-Cadastro Classes da RDA                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

if BAG->(BAG_FILIAL+BAG_CODIGO)<>XFILIAL("BAG")+BAU->BAU_TIPPRE
// Indice 1: BAG_FILIAL + BAG_CODIGO
    BAG->(MSSEEK(XFILIAL("BAG")+BAU->BAU_TIPPRE))
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona SA2-Cadastro de Fornecedores                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if SA2->(A2_FILIAL+A2_COD+A2_LOJA)<>XFILIAL("SA2")+BAU->(BAU_CODSA2+BAU_LOJSA2)
// Indice 1: A2_FILIAL+A2_COD+A2_LOJA
    SA2->(MSSEEK(XFILIAL("SA2")+BAU->(BAU_CODSA2+BAU_LOJSA2)))
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona BHU-Cadastro Parametros Contabilidade da RDA              ³
//³           (RDA Cadastro / Complemento / Parametros Contabilidade)   ³
//³ Cod Lan 101 - Producao Medica                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

if BHU->(BHU_FILIAL+BHU_CODIGO+BHU_CODINT+BHU_CODOCO)<>XFILIAL("BHU")+CCODRDA+COPEUSR+"101"

    BHU->(MSSEEK(XFILIAL("BHU")+CCODRDA+COPEUSR+"101"))
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona BA1 - Usuarios                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

if BA1->(BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)<>XFILIAL("BA1")+COPEUSR+CCODEMP+CMATRIC+CTIPREG+CDIGITO
	// Indice  2: BA1_FILIAL + BA1_CODINT + BA1_CODEMP + BA1_MATRIC + BA1_TIPREG + BA1_DIGITO
    BA1->(MSSEEK(XFILIAL("BA1")+COPEUSR+CCODEMP+CMATRIC+CTIPREG+CDIGITO))
endif


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona BA3 - Familias                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if BA3->(BA3_FILIAL+BA3_CODINT+BA3_CODEMP+BA3_MATRIC+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB)<>XFILIAL("BA3")+COPEUSR+BA1->(BA1_CODEMP+BA1_MATRIC+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)
	// Indice 1: BA3_FILIAL + BA3_CODINT + BA3_CODEMP + BA3_MATRIC + BA3_CONEMP + BA3_VERCON + BA3_SUBCON + BA3_VERSUB
    if BA3->(MSSEEK(XFILIAL("BA3")+COPEUSR+BA1->(BA1_CODEMP+BA1_MATRIC+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona BG9 - Grupo/Empresa                                       ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       if BG9->(BG9_FILIAL+BG9_CODINT+BG9_CODIGO+BG9_TIPO)<>XFILIAL("BG9")+COPEUSR+BA3->(BA3_CODEMP+BA3_TIPOUS)
        	// Indice 1: BG9_FILIAL + BG9_CODINT + BG9_CODIGO + BG9_TIPO
            BG9->(MSSEEK(XFILIAL("BG9")+COPEUSR+BA3->(BA3_CODEMP+BA3_TIPOUS)))
        endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona BT5 - Contrato                                            ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

        if BT5->(BT5_FILIAL+BT5_CODINT+BT5_CODIGO+BT5_NUMCON+BT5_VERSAO)<>XFILIAL("BT5")+COPEUSR+BA1->(BA1_CODEMP+BA1_CONEMP+BA1_VERCON)
		// Indice 1: BT5_FILIAL + BT5_CODINT + BT5_CODIGO + BT5_NUMCON + BT5_VERSAO
            BT5->(MSSEEK(XFILIAL("BT5")+COPEUSR+BA1->(BA1_CODEMP+BA1_CONEMP+BA1_VERCON)))
        endif

   		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Posiciona BQC - Sub-Contrato                                        ³
		//³ BQC_CODIGO eh composto por COD OPER + COD EMPR                      ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
        if BQC->(BQC_FILIAL+BQC_CODIGO+BQC_NUMCON+BQC_VERCON+BQC_SUBCON+BQC_VERSUB)<>XFILIAL("BQC")+COPEUSR+BA1->(BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)
			// Indice 1: BQC_FILIAL + BQC_CODIGO + BQC_NUMCON + BQC_VERCON + BQC_SUBCON + BQC_VERSUB
            BQC->(MSSEEK(XFILIAL("BQC")+COPEUSR+BA1->(BA1_CODEMP+BA1_CONEMP+BA1_VERCON+BA1_SUBCON+BA1_VERSUB)))
        endif
    endif
endif

return 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSCTB06  ºAutor  ³Microsiga           º Data ³  05/29/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


function FPOSTABPROC()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona BI3-Produto Saude                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

if BI3->(BI3_FILIAL+BI3_CODINT+BI3_CODIGO)<>XFILIAL("BI3")+BD6->(BD6_OPEUSR+BD6_CODPLA)
	// Indice 5: BI3_FILIAL + BI3_CODINT + BI3_CODIGO
    BI3->(MSSEEK(XFILIAL("BI3")+BD6->(BD6_OPEUSR+BD6_CODPLA)))
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona BT6-Contrato x Produto                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

if BA3->BA3_TIPOUS="2"// Contrato Pessoa Juridica
    if BT6->(BT6_FILIAL+BT6_CODINT+BT6_CODIGO+BT6_NUMCON+BT6_VERCON+BT6_SUBCON+BT6_VERSUB+BT6_CODPRO)<>XFILIAL("BT6")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB)+BD6->BD6_CODPLA
		// Indice 1: BT6_FILIAL + BT6_CODINT + BT6_CODIGO + BT6_NUMCON + BT6_VERCON + BT6_SUBCON + BT6_VERSUB + BT6_CODPRO + BT6_VERSAO
        BT6->(MSSEEK(XFILIAL("BT6")+BA3->(BA3_CODINT+BA3_CODEMP+BA3_CONEMP+BA3_VERCON+BA3_SUBCON+BA3_VERSUB)+BD6->BD6_CODPLA))
    endif
endif

return 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSCTB06  ºAutor  ³Microsiga           º Data ³  05/29/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


static function FPOSTABCOMP()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona BAU-Cadastro RDA                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

if BAU->(BAU_FILIAL+BAU_CODIGO)<>XFILIAL("BAU")+BD7->BD7_CODRDA
	// Indice 1: BAU_FILIAL + BAU_CODIGO
    BAU->(MSSEEK(XFILIAL("BAU")+BD7->BD7_CODRDA))
endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona BAG-Cadastro Classes da RDA                               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

if BAG->(BAG_FILIAL+BAG_CODIGO)<>XFILIAL("BAG")+BAU->BAU_TIPPRE
	// Indice 1: BAG_FILIAL + BAG_CODIGO
    BAG->(MSSEEK(XFILIAL("BAG")+BAU->BAU_TIPPRE))
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona SA2-Cadastro de Fornecedores                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

if SA2->(A2_FILIAL+A2_COD+A2_LOJA)<>XFILIAL("SA2")+BAU->(BAU_CODSA2+BAU_LOJSA2)
	// Indice 1: A2_FILIAL+A2_COD+A2_LOJA
    SA2->(MSSEEK(XFILIAL("SA2")+BAU->(BAU_CODSA2+BAU_LOJSA2)))
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona BHU-Cadastro Parametros Contabilidade da RDA              ³
//³           (RDA Cadastro / Complemento / Parametros Contabilidade)   ³
//³ Cod Lan 101 - Producao Medica                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

if BHU->(BHU_FILIAL+BHU_CODIGO+BHU_CODINT+BHU_CODOCO)<>XFILIAL("BHU")+BD7->(BD7_CODRDA+BD7_OPEUSR)+"101"
	// Indice 1: BHU_FILIAL + BHU_CODIGO + BHU_CODINT + BHU_CODOCO
    BHU->(MSSEEK(XFILIAL("BHU")+BD7->(BD7_CODRDA+BD7_OPEUSR)+"101"))
endif

return 



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSCTB06  ºAutor  ³Microsiga           º Data ³  05/29/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  

static function UPDEMP(ARECNOSM0)

local CVAR := NIL
local ODLG := NIL
local CTITULO := "Escolha a(s) Empresa(s) que será(ão) Atualizada(s)"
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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSCTB06  ºAutor  ³Microsiga           º Data ³  07/26/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PLVLPROD(cAliasCab,aDadUsr,aDadRda)       

//LOCAL aDadRda    	:= {}
//LOCAL aDadUsr    	:= {}
LOCAL cOpeUsu 	 	:= ""
LOCAL nPerVia   	:= 100
LOCAL nJ			:= 0     
Local cMatricUsr
Local cChavBD7           
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa BD6-Itens da Guia                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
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


	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Monta matriz rdas														|
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	aRdas := PLS720IBD7("0",0,BD6->BD6_CODPAD,BD6->BD6_CODPRO,"",;
                           &(cAliasCab+"->"+cAliasCab+"_OPERDA"),&(cAliasCab+"->"+cAliasCab+"_CODRDA"),&(cAliasCab+"->"+cAliasCab+"_REGEXE"),;
                           cSigla,&(cAliasCab+"->"+cAliasCab+"_ESTEXE"),&(cAliasCab+"->"+cAliasCab+"_CDPFRE"),;
                           &(cAliasCab+"->"+cAliasCab+"_CODESP"),&(cAliasCab+"->"+cAliasCab+"_CODLOC"),;
                           "3",BD6->BD6_SEQUEN,cOriMov,cTipGui)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se e cirurgico ou nao													|
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Calcula o valor do procedimento										     |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
	                                                                 
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Exibe progressao da regua...                                        ³
		//ÀÄÄÄÄÄÄÄ?ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
			
	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Acessa proximo registro                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		BD7->(DbSkip())
	EndDo
	


Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbGrvRec  ºAutor  ³Alvaro Camillo Netoº Data ³  15/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava arquivo temporario dos titulos a receber              º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbGrvRec(cChave,cIndice)
Local cPerg 	 := "PLSCTB"
Local aStruSQL		:= {}
Local cTab			:= ""
Local cCampos 		:= ""
local cSql
Local LOBRPTO :=.F.
Local cSqlAux	:= ""
DEFAULT cIndice 	:= ''
cTab := FINNextAlias()
LOBRPTO := PLSOBRPRDA()

Pergunte(cPerg,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa financeiro - RECEBER                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
NVEZBD7 := MV_PAR12

// Limpa variáveis de registros que devem ser marcados após contabilização

LVERIFIL := MV_PAR13==1

dbSelectArea("BD7")
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem da estrtura do arquivo                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aStruBD7  := BD7->(dbStruct())
aStruSQL := aClone(aStruBD7)
AADD(aStruSQL,{"BD7RECNO"    	,"N",08,00})
AADD(aStruSQL,{"CTBFLAG" 		,"C",02,00})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga tabela temporaria                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsErase(cTab)
MsCreate(cTab, aStruSQL, 'TOPCONN' )
Sleep(1000)
dbUseArea( .T., 'TOPCONN', cTab, cTab, .T., .F. )
//Cria o Indice
IndRegua(cTab/*cAlias*/,cTab,cChave,,)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem da Query                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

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
// Somente na provisão deve ser filtrado os ativos, porque nas demais rotinas as outras
// situações devem ser contabilizadas
if NVEZBD7==1	// Provisão

	cSqlAux += " BD7_SITUAC  = '1' AND " // 1 - Ativo / 2 - Cancelado / 3 - Bloqueado
	cSqlAux += " BD7_FASE   != '4' AND "// 1 - Digitacao / 2 - Conferencia / 3 - Pronta / 4 - Faturada
	cSqlAux += " BD7_LAPRV  = '"+space(TAMSX3("BD7_LAPRV")[1])+"' "

elseif NVEZBD7==2 // Reversão
	cSqlAux += "(( BD7_FASE IN ('1','2','3') AND BD7_SITUAC IN ('2','3') ) OR "// FASE 1-Digit/2-Conf/3-Pronta / SITUAC 2-Cancelado/3-Bloqueado
	cSqlAux += " (BD7_FASE = '4') OR (BD7_FASE!='4' AND BD7_LAPRV !='"+space(TAMSX3("BD7_LAPRV")[1])+"' ))  AND "// FASE 4-Faturada o SITUAC sempre deverá estar 1-Ativo
	cSqlAux += " BD7_LAREV  = '"+space(TAMSX3("BD7_LAREV")[1])+"' AND "
	cSqlAux += " BD7_LAPRV  = 'S' "
else // Custo Real 
	cSqlAux += " BD7_FASE   = '4' AND " // 1 - Digitacao / 2 - Conferencia / 3 - Pronta / 4 - Faturada
	cSqlAux += " BD7_LA     = '"+space(TAMSX3("BD7_LA")[1])+"' "
endif
	
if EXISTBLOCK("PLSCT06PRC")
    cSqlAux := EXECBLOCK("PLSCT06PRC", .F. , .F. ,{NVEZBD7, cSqlAux})
Endif

CSQL += cSqlAux

If !Empty(dDtIni) .AND. CRECGTIPO == 1 //Provisão 
	CSQL += " AND BD7_DTDIG1 >= '" + DtoS(dDtIni) + "' AND "
elseIf !Empty(dDtIni) .AND. CRECGTIPO == 2 //Reversão
	CSQL += " AND BD7_DTDIG1 >= '" + DtoS(dDtIni) + "' AND "
elseIf !Empty(dDtIni) .AND. CRECGTIPO == 3 //Custo Real
	CSQL += " AND BD7_DTPAGT >= '" + DtoS(dDtIni) + "' AND "
EndIf

If !Empty(dDtFim) .AND. CRECGTIPO == 1 //Provisão
	CSQL += " BD7_DTDIG1 <= '" + DtoS(dDtFim) + "' AND "
elseIf !Empty(dDtFim) .AND. CRECGTIPO == 2 //Reversão
	CSQL += " BD7_DTDIG1 <= '" + DtoS(dDtIni) + "' AND "
elseIf !Empty(dDtFim) .AND. CRECGTIPO == 3 //Custo Real
	CSQL += " BD7_DTPAGT <= '" + DtoS(dDtIni) + "' AND "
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
//procurou-se com esta implementação ganhar performance -> para inserir 1 milhao de registros estava demorando 4 hrs... 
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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CTBPrepFIN  ºAutor³Alvaro Camillo Netoº Data ³  15/04/10    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Prepara as informacoes para o processamento multithread     º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CTBPrepFIN(nNumProc,cTabTemp,nTotalReg,cCpoFlag,cRaizNome,cCpoCond)
Local aProcs 		:= Array(nNumProc)
Local nX		 	:= 0
Local cDirSem  		:= "\Semaforo\"
Local cNomeArq		:= ""
Local cMarca  		:= ""
Local nRegAProc		:= 0 // Registros a processar
Local nRegJProc		:= 0 // Total de registros já processados
Local cVarStatus	:= ""

Default cCpoCond := ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Cria a pasta do semaforo caso não exista³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !ExistDir(cDirSem)
	MontaDir(cDirSem)
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza o calculos das quantidades de registros³
//³que cada thread irá processar e                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Realiza o Update dos campos de flag setando quais registros³
//³cada thread irá processar.                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FINFlag(cTabTemp,aProcs,cCpoFlag,cCpoCond)

Return aProcs

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FINFlag  ºAutor ³ALvaro Camillo Netoº Data ³  15/04/10      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Realiza o Update dos campos de flag setando quais registros º±±
±±º          ³cada thread irá processar.                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function FINFlag(cTabMult,aProcs,cCpoFlag,cCpoCond)
Local aArea		:= GetArea()
Local nX		:= 0
Local nY		:= 0
Local nCount	:= 0
Local cQuery	:= ""
Local cChave	:= ""
Local cCompar	:= ""

// Campos que serão utilizados para definir a condição de divisão dos registros
// Enquanto a expressão estiver na tabela esse conjunto ficara com a mesma marca.
Default cCpoCond := ''

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Descobre o Recno Máximo e Minimo de cada ³
//³intervalo                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FINMonitorºAutor³Alvaro Camillo Netoº Data ³  15/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função responsavel por monitorar as threads de processamen º±±
±±º          ³ to                                                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica se todas a threads foram processadas corretamente³
//³libera o recurso e apaga o arquivo                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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



//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Verifica quais threads deram erro³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !lRet
	cRotErro := " Erro no processamento  "

	
	For nX := 1 to Len(aProcs)
		cStatus := GetGlbValue(aProcs[nX][VAR_STATUS])
		If cStatus != '3' // Concluido com sucesso
			Do Case
				Case cStatus == "1" // Erro na Conexão
					cTipoErro := " Erro na inicialização do processo"
				Case cStatus == "2" // Erro no Processamento
					cTipoErro := " Erro no processo de contabilização"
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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³SelFINJob  ºAutor  ³Alvaro Camillo Netoº Data ³  15/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Seleciona os registros para o processamento da Thread      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function SelFINJob(cTabMaster,aStructTab,cCpoFlag,cMarca,cTabJob,cChave)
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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FINLock ºAutor  ³Alvaro Camillo Netoº Data ³  15/04/10   º±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Cria arquivo para travar processos e garantir que sao unicos³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³JOBFINEnd   ºAutor  ³Microsiga           º Data ³  06/21/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³  Finaliza a Thread verificando se ocorrer help (erro)      º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³FINUnLock³ Autor ³Marcos Justo            ³ Data ³ 15/04/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Encerra a trava                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function FINUnLock(nHandle,lOk)
Local cMsg := IIF(lOk,OK,ERRO)
FWRITE(nHandle,cMsg)
FCLOSE(nHandle)
Return
                
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FINNextAliasºAutor  ³Alvaro Camillo Netoº Data ³  15/04/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Proteção para retornar o próximo alias disponivel no Banco  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function FINNextAlias()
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
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsLogCtb	ºAutor  ³Daher				 º Data ³  01/10/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Log da contabilidade										  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function PlsCtbLog()
Return (lLogCtb)   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsFlCtbLogºAutor  ³Daher				 º Data ³  01/10/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Log da contabilidade										  º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PlsFlCtbLog()
cFileLog := "PLSCTBLOG_"+DToS(Date())+"_"+AllTrim(Str(ThReadID()))+"_"+ALLTRIM(GetComputerName())+".LOG"
Return cFileLog


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSCTBB3N  ³ Autor ³ Renan Martins  ³      Data ³ 01/2016  ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Verifico se existem registro deletados ou alterados que    ³±±±
±±³ estão gravados na tabela B3N                                          ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

static function PLSCTBB3N ()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Incializa variaveis                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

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
Local APADRAO := {}
Local cIndice   := ""
Local cMsg 		:= ''

lJob := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza variaveis com o conteudo dos parametros informados no pergunte ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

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

//Proteção para verificar se a tabela B3N existe no ambiente
IF (!PLSALIASEX("B3N"))
	msgalert (STR0001)  // "Não existe a tabela B3N - Histórico Contábil das Guias."
	Return
ELSE

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica a existencia dos Lancamentos Padroes "PA0", "PA1" e "PA9"  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	APADRAO := {{"9CU", .F. }}
	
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
	    AVISO(iif((CPAISLOC) $ ("ANG|PTG"),"Atenção","Atencao"),"Para contabilizar as guias é necessário criar seguintes Lançamentos Padronizados: "+cMsg,{"OK"})
	    return 
	endif
	
	if NSEPARAPOR==3 //Se é Guia/Documento/processo. Logo, Aqui é por processo
	    if NVEZBD7==3  //Se é Custo Real. 
	        cChave  := " B3N_FILIAL+ B3N_DTHIST + B3N_DTPRV+ B3N_CODOPE+ B3N_CODLDP+ B3N_CODPEG+ B3N_NUMERO+ B3N_ORIMOV+ B3N_SEQEVN + B3N_CODUNM+ B3N_NLANC "
			cIndice := strtran(cChave+"+ R_E_C_N_O_ + D_E_L_E_T_ ",'+',',')
	    else 
	        cChave  := " B3N_FILIAL+ B3N_DTHIST+ B3N_CODOPE+ B3N_CODLDP+ B3N_CODPEG+ B3N_NUMERO+ B3N_ORIMOV+ B3N_SEQEVN + B3N_CODUNM+ B3N_NLANC "
			cIndice := strtran(cChave+"+ R_E_C_N_O_+ D_E_L_E_T_ ",'+',',')
	    endif
	else 
	    cChave  := " B3N_FILIAL+ B3N_CODOPE+ B3N_CODLDP+ B3N_CODPEG+ B3N_NUMERO+ B3N_ORIMOV+ B3N_SEQEVN + B3N_CODUNM+ B3N_NLANC "
		cIndice := strtran(cChave+"+ R_E_C_N_O_ + D_E_L_E_T_ ",'+',',')
	endif
	
	lLogCtb := GetNewPar("MV_PLSLGCT","0")=="1"
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Monta o arquivo de trabalho³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If PlsCtbLog() 
	   PlsLogFil("-> Inicio do Log de Reversão B3N", PlsFlCtbLog())
	   nHorIni := Seconds()
	Endif
	
	cTabMult := CtbGrvB3N(cChave,cIndice)
	
	If PlsCtbLog()   
	   PlsLogFil("->  Chamada funcao CtbGrvB3N : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
	   nHorIni := Seconds()
	Endif
	
	If !Empty(cTabMult) .And. (cTabMult)->(!EOF())
	
	//Alert, perguntando se deseja reverter
	If !MsgYesNo(STR0002)//"Deseja realizar a reversão de alterações realizadas em guias já Provisionadas/Contabilizadas ?"
		(cTabMult)->( dbCloseArea() )
		MsErase(cTabMult)
		Return
	ENDIF
	
	//fim do alert
	
		
		(cTabMult)->(dbGoTop())
		(cTabMult)->(dbEval({|| nTotalReg++ }))
		(cTabMult)->(dbGoTop())
	
		If PlsCtbLog()   
		   PlsLogFil("->  Execucao DbEval (CtbGrvB3N): "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
		   nHorIni := Seconds()
		Endif
			
		If nNumProc > 15
			nNumProc := 15
		Endif
		
		aStruSQL := (cTabMult)->( DbStruct() )
	
		If  nTotalReg >= nNumProc .And. nNumProc > 1 // MultiThread
			aStruSQL := (cTabMult)->( DbStruct() )
			aProcs := CTBPrepFIN(nNumProc,cTabMult,nTotalReg,"CTBFLAG",cRaizNome)
			//Inicializa as Threads Transação controlada nas Threads
			For nX := 1 to Len(aProcs)
				StartJob("JOBCTBBD7", GetEnvServer(), .F., cEmpAnt,cFilAnt,aProcs[nX][MARCA],aProcs[nX][ARQUIVO],"CTBFLAG",cTabMult,aStruSQL,cTabJob,cValToChar(nX),aProcs[nX][VAR_STATUS],cChave,__cUserId,cUserName,cAcesso,cUsuario,ddatactb)
				Sleep(6000)
			Next nX
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Realiza o controle das Threads³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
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
	
			lRet 	 := CtbProcB3N(cTabJob)
			If Select(cTabJob) > 0
				(cTabJob)->(dbCloseArea())
			EndIf
		EndIf
	EndIf
	
	CtbGrvB3N(cChave,cIndice)
	
	(cTabMult)->( dbCloseArea() )
	MsErase(cTabMult)
	RestArea(aArea)

ENDIF
Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±ºPrograma  ³CtbGrvB3N  ºAutor  ³Renan Martins        Data ³  01/2015    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Grava arquivo temporario dos titulos a receber              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CtbGrvB3N(cChave,cIndice)
Local cPerg 	 := "PLSCTB"
Local aStruSQL		:= {}
Local cTab			:= ""
Local cCampos 		:= ""
local cSql
Local LOBRPTO :=.F.

Local aAreaBD6	:= BD6->(GetArea())
Local cChvBD6		:= ""
Local cChvBD6Ant	:= ""

DEFAULT cIndice 	:= ''
cTab := FINNextAlias()
LOBRPTO := PLSOBRPRDA()

Pergunte(cPerg,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa financeiro - RECEBER                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
NVEZBD7 := MV_PAR12

// Limpa variáveis de registros que devem ser marcados após contabilização

LVERIFIL := MV_PAR13==1

dbSelectArea("B3N")
dbSetOrder(1)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem da estrtura do arquivo                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aStruB3N  := B3N->(dbStruct())
aStruSQL := aClone(aStruB3N)
AADD(aStruSQL,{"B3NRECNO"    	,"N",08,00})
AADD(aStruSQL,{"CTBFLAG" 		,"C",02,00})

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Apaga tabela temporaria                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MsErase(cTab)
MsCreate(cTab, aStruSQL, 'TOPCONN' )
Sleep(1000)
dbUseArea( .T., 'TOPCONN', cTab, cTab, .T., .F. )
//Cria o Indice
IndRegua(cTab/*cAlias*/,cTab,cChave,,)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Montagem da Query                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  
/*ATENCAO SE CRIAR UM CAMPO NOVO NO SELECT TEM QUE ADICIONA-LO NO cCampos*/ 
cCampos := "B3N_FILIAL, B3N_SEQUEN, B3N_CODOPE, B3N_CODLDP, B3N_CODPEG, B3N_NUMERO, B3N_CODUNM, B3N_CODRDA, B3N_VLRPAG, B3N_NLANC, B3N_MESPAG, B3N_ANOPAG, B3N_DATPRO, B3N_NUMLOT, B3N_VLRAPR, B3N_VLRMAN, B3N_VLRGLO, "
cCampos += "B3N_ORIMOV, B3N_VLRTPF, B3N_DTPRV, B3N_VLPRV, B3N_DTPRO, B3N_LAREV, B3N_QTDPRV, B3N_TPUNIM, B3N_TPHIST, B3N_DTHIST, B3N_DTLOTE, B3N_TIPGUI, B3N_SEQEVN, B3NRECNO, CTBFLAG, R_E_C_N_O_ " 
CSQL := " SELECT B3N_FILIAL, B3N_SEQUEN, B3N_CODOPE, B3N_CODLDP, B3N_CODPEG, B3N_NUMERO, B3N_CODUNM, B3N_CODRDA, B3N_VLRPAG, B3N_NLANC, B3N_MESPAG, B3N_ANOPAG, B3N_DATPRO, B3N_NUMLOT, B3N_VLRAPR, B3N_VLRMAN, B3N_VLRGLO, "
cSQL += " B3N_ORIMOV, B3N_VLRTPF, B3N_DTPRV, B3N_VLPRV, B3N_DTPRO, B3N_LAREV, B3N_QTDPRV, B3N_TPUNIM, B3N_TPHIST, B3N_DTHIST, B3N_DTLOTE, B3N_TIPGUI, B3N_SEQEVN, B3N.R_E_C_N_O_ B3NRECNO, ' ' CTBFLAG, B3N.R_E_C_N_O_ B3NRECNO " 

CSQL += " FROM "+PLSSQLNAME("B3N")+" B3N "

if !empty(MV_PAR11)
    CSQL += ", "+PLSSQLNAME("BAU")+" BAU "
endif

CSQL += " WHERE B3N_FILIAL = '" + XFILIAL("B3N") + "' AND "
CSQL += " B3N_CODOPE =  '" + CCODOPE + "' AND "
CSQL += " B3N_ANOPAG =  '" + CANOPAG + "' AND "
CSQL += " B3N_MESPAG =  '" + CMESPAG + "' AND "                              

cSQl += " B3N_LAREV = '' AND "  //Se vazio, significa que o histórico não foi revertido

If !Empty(dDtIni)
	CSQL += " B3N_DATPRO >= '" + DtoS(dDtIni) + "' AND "
EndIf

If !Empty(dDtFim)
	CSQL += " B3N_DATPRO <= '" + DtoS(dDtFim) + "' AND "
EndIf

If !Empty(cRdaIni)
	CSQL += " B3N_CODRDA >= '" + cRdaIni + "' AND "
EndIf

If !Empty(cRdaFim)
	CSQL += " B3N_CODRDA <= '" + cRdaFim + "' AND "
EndIf
If !Empty(MV_PAR11)
	cVarRda := StrTran(AllTrim(MV_PAR11),",","','") 
	CSQL += " BAU_TIPPRE IN ('"+Alltrim(cVarRda)+"') AND "
	CSQL += " BAU_CODIGO = B3N_CODRDA AND "
	CSQL += " BAU.D_E_L_E_T_ = ' ' AND "
EndIf

if LOBRPTO
    CSQL += " ( B3N_CODLDP <> '"+PLSRETLDP(9)+"' ) AND "
endif

CSQL += " B3N.D_E_L_E_T_ = ' ' "

cSQl += " ORDER BY " + SqlOrder(cChave)

/* MELHORIA DE PERMORMANCE DA ROTINA - DAHER */
//antes usava-se o SqlToTrb(cSQl, aStruSQL, cTab), entretanto, esta rotina faz insert por insert no banco e como se trata de uma rotina critica
//procurou-se com esta implementação ganhar performance -> para inserir 1 milhao de registros estava demorando 4 hrs... 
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

//Desmarca eventuais contabilizações na BD6 para que as guias possam ser contabilizadas novamente, visto a reversão
BD6->(DbSetOrder(1))
BD6->(DbGoTop())
//tiro o arquivo de eof
(ctab)->(DbgoTop())

while ( !((ctab)->(EoF())) )
	//BD6_FILIAL+BD6_CODOPE+BD6_CODLDP+BD6_CODPEG+BD6_NUMERO+BD6_ORIMOV+BD6_SEQUEN+BD6_CODPAD+BD6_CODPRO
	cChvBD6 := (ctab)->(B3N_CODOPE+B3N_CODLDP+B3N_CODPEG+B3N_NUMERO+B3N_ORIMOV+B3N_SEQEVN)

	if (cChvBD6 <> cChvBD6Ant)
		if BD6->(DbSeek(Xfilial("BD6")+cChvBD6))
			BD6->(RecLock("BD6", .F.))
				BD6->BD6_LA 	 := ""
				BD6->BD6_LAPRO := ""
				BD6->BD6_DTPRO := CtoD("")
			BD6->(MsUnLock())
		EndIf
	EndIf
	cChvBD6Ant := cChvBD6
	(ctab)->(Dbskip())
EndDo

//tiro o arquivo de eof
(ctab)->(dbseek(xFilial('B3N')))
(ctab)->(dbGoTop())

restarea(aAreaBD6)

RETURN ctab


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³CtbProcB3N  ºAutor  ³Renan          º Data ³  07/31/13 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gravação na B3N                                             º±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


Static Function CtbProcB3N(cAliasB3N,lMultTh,ddatactb) 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Incializa variaveis                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

local CARQUIVO := ""
local CCHAVBD6 := ""
local CCHAVB3N := ""
local NHDLPRV := 0
local cPerg := "PLSCTB"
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
local LLANCB3N :=  .F. 
local AREGBD5 := {}
local AREGBD6 := {}
local AREGB3N := {}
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
Private NVEZB3N
         
Default lMultTh := .F.      
Default ddatactb := ddatabase

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica o N£mero do Lote                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOTECONT("PLS")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona indice nos arquivos                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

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

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona indice nos arquivos                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
pergunte(cperg,.F.)

PROCREGUA(NPERIODO)

// Limpa variáveis de registros que devem ser marcados após contabilização
AREGBD5    := {}
AREGBD6    := {}
AREGB3N    := {}
LDIGITA    := MV_PAR01==1
LAGLUT     := MV_PAR02==1
LVERIFIL   := MV_PAR13==1
NSEPARAPOR := MV_PAR03              
CMESPAG    := MV_PAR05
CANOPAG    := MV_PAR06
NVEZB3N    := MV_PAR12

dbSelectArea( cAliasB3N )   
(cAliasB3N)->(Dbgotop())


//Lançamento Padrão de Reversão - 9CU
APADRAO := {{"9CU", .F. }}


aeval(APADRAO,{|X| X[2] := VERPADRAO(X[1])})


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processa BD6-Itens da Guia                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If PlsCtbLog()   
	PlsLogFil("->  Inicio do loop principal CtbProcB3N : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
	nHorIni := Seconds()
Endif

while !(cAliasB3N)->(Eof())
    
	B3N->(DbGoto((cAliasB3N)->(B3NRECNO)))
    
    if CCHAVEBD5<>(cAliasB3N)->(B3N_CODOPE+B3N_CODLDP+B3N_CODPEG+B3N_NUMERO)  //aqui começa o problema r7
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Posiciona Cabecalho da Guia - BD5 (Consulta/Servico) ou BE4 (Internacao)    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		If PlsCtbLog()   
			PlsLogFil("->  Antes  do PlRetAlias : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
			nHorIni := Seconds()
		Endif
	            
       cAliasCab:=PlRetAlias((cAliasB3N)->B3N_CODOPE,(cAliasB3N)->B3N_TIPGUI)  //Sem tipgui na chave r7
       If Empty(cAliasCab)
       	PlsLogFil(DTOC(dDataBase) + " as: " + Time() + " : Alias nao definido para a guia: " + (cAliasB3N)->(B3N_CODOPE+B3N_CODLDP+B3N_CODPEG+B3N_NUMERO) + ". Nao sera contabilizada.",cArqLogCri)
       	(cAliasB3N)->(dbSkip())
       	Loop
      	EndIf                       
		
		DbSelectArea(cAliasCab)
       DbSeek(XFILIAL(cAliasCab)+(cAliasB3N)->(B3N_CODOPE+B3N_CODLDP+B3N_CODPEG+B3N_NUMERO))
   		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Chama rotina para posicionar tabelas auxiliares que poderao ser     ³
		//³ utilizadas no momento da contabilizacao off-line pelo Lancamentos   ³
		//³ Padroes PA0, PA1 e PA9                                              ³
		//³ Tabelas Posicionadas: BAU, BAG, BHU, SA2, BA1, BA3, BG9, BT5 e BQC  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	

		If PlsCtbLog()   
			PlsLogFil("->  Antes  do fPosTabCab : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
			nHorIni := Seconds()
		Endif
	    
		fPosTabCab( (cAliasB3N)->(B3N_CODRDA), ;
		&(cAliasCab+"->"+cAliasCab+"_OPEUSR"), ;
		&(cAliasCab+"->"+cAliasCab+"_CODEMP"), ;
		&(cAliasCab+"->"+cAliasCab+"_MATRIC"), ;
		&(cAliasCab+"->"+cAliasCab+"_TIPREG"), ;
		&(cAliasCab+"->"+cAliasCab+"_DIGITO") )

		If PlsCtbLog()   
			PlsLogFil("->  Depois do fPosTabCab : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
			nHorIni := Seconds()
		Endif

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Contabiliza o Cabecalho da Guia                                     ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		// PADRAO: tratar flag no BD5
        if APADRAO[1,2] .and. BD5->BD5_LA<>"S"
        	If PlsCtbLog()   
				PlsLogFil("->  Antes  do PLSCTBCABEC 1 : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
				nHorIni := Seconds()
			Endif
	
            if !LCABECALHO
                PLSCTBCABEC(@NHDLPRV,@CARQUIVO)
                LCABECALHO := .T.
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
/* Não pode calcular aqui o NVLRLANC, já vai calcular lá em baixo
            NVLRLANC := DETPROVA(NHDLPRV,APADRAO[1,1],"PLSCTB06",CLOTE,,,,,,,,@AFLAGCTB, RetArrCTL(APADRAO[1,1]))
            NTOTLANC += NVLRLANC
 */           
            If PlsCtbLog()   
				PlsLogFil("->  Depois do DETPROVA 1 "+APADRAO[1,1]+": "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
				nHorIni := Seconds()
			Endif

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza Flag de Lançamento Contábil - B3N ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

            if NVLRLANC>0
                aadd(AREGBD5,BD5->(recno()))
                LLANCBD5 :=  .T. 
            endif 
        endif
        CCHAVEBD5 := (cAliasB3N)->(B3N_CODOPE+B3N_CODLDP+B3N_CODPEG+B3N_NUMERO)
    endif

    CCHAVBD6 := (cAliasB3N)->(B3N_CODOPE+B3N_CODLDP+B3N_CODPEG+B3N_NUMERO+B3N_ORIMOV+B3N_SEQEVN)
    if NSEPARAPOR==3
        if NVEZB3N==3
            CCONDIC := cAliasB3N+"->(B3N_FILIAL+dtos(B3N_DTLOTE)+ dtos(B3N_DTPRV)+ B3N_CODOPE+ B3N_CODLDP+ B3N_CODPEG+ B3N_NUMERO+ B3N_ORIMOV+ B3N_SEQEVN)"
            CCHAVB3N := (cAliasB3N)->(B3N_FILIAL+dtos(B3N_DTLOTE)+ dtos(B3N_DTPRV)+ B3N_CODOPE+ B3N_CODLDP+ B3N_CODPEG+ B3N_NUMERO+ B3N_ORIMOV+ B3N_SEQEVN) 
            cQuebra  :=(cAliasB3N)->(B3N_FILIAL+dtos(B3N_DTLOTE)+ dtos(B3N_DTPRV)) 
            cCondQbra := cAliasB3N+"->(B3N_FILIAL+dtos(B3N_DTLOTE)+ dtos(B3N_DTPRV))"
        else 
            CCONDIC := cAliasB3N+"->(B3N_FILIAL+dtos(B3N_DTLOTE)+ B3N_CODOPE+ B3N_CODLDP+ B3N_CODPEG+ B3N_NUMERO+ B3N_ORIMOV+ B3N_SEQEVN)"
            CCHAVB3N := (cAliasB3N)->(B3N_FILIAL+dtos(B3N_DTLOTE)+ B3N_CODOPE+ B3N_CODLDP+ B3N_CODPEG+ B3N_NUMERO+ B3N_ORIMOV+ B3N_SEQEVN)    
            cQuebra  :=(cAliasB3N)->(B3N_FILIAL+dtos(B3N_DTLOTE))
            cCondQbra  :=cAliasB3N+"->(B3N_FILIAL+dtos(B3N_DTLOTE))"
   
        endif
    else 
        CCONDIC := cAliasB3N+"->(B3N_FILIAL+B3N_CODOPE+B3N_CODLDP+B3N_CODPEG+B3N_NUMERO+B3N_ORIMOV+B3N_SEQEVN)"
        CCHAVB3N := (cAliasB3N)->(B3N_FILIAL+B3N_CODOPE+B3N_CODLDP+B3N_CODPEG+B3N_NUMERO+B3N_ORIMOV+B3N_SEQEVN)
        cQuebra :=  (cAliasB3N)->(B3N_FILIAL+B3N_CODOPE+B3N_CODLDP+B3N_CODPEG+B3N_NUMERO+B3N_ORIMOV)
        cCondQbra :=  cAliasB3N+"->(B3N_FILIAL+B3N_CODOPE+B3N_CODLDP+B3N_CODPEG+B3N_NUMERO+B3N_ORIMOV)"
        
    endif
    
    BD6->(dbseek(XFILIAL("BD6")+CCHAVBD6))

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Chama rotina para posicionar tabelas auxiliares que poderao ser     ³
	//³ utilizadas no momento da contabilizacao off-line pelos Lancamentos  ³
	//³ Padroes PA1 e PA9                                                   ³
	//³ Tabelas Posicionadas: BI3, BT6                                      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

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
    	PlsLogFil("-> Processando PEG numero "+ (cAliasB3N)->(B3N_CODOPE+B3N_CODLDP+B3N_CODPEG+B3N_NUMERO+B3N_ORIMOV+B3N_SEQEVN),PlsFlCtbLog())
	Endif
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Contabiliza os Procedimentos da Guia                                ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

    if APADRAO[1,2] .and. iif(NVEZB3N==1,BD6->BD6_LAPRO<>"S",BD6->BD6_LA<>"S") //alteração do array
    	If PlsCtbLog()   
				PlsLogFil("->  Antes  do PLSCTBCABEC 2 : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
				nHorIni := Seconds()
		Endif

        if !LCABECALHO
            PLSCTBCABEC(@NHDLPRV,@CARQUIVO)
            LCABECALHO := .T.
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
			PlsLogFil("->  Antes  do DETPROVA 2 "+APADRAO[1,2]+" : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
			nHorIni := Seconds()
		Endif
/*	Não pode caluclar aqui, já vai calcular lá em baixo
        NVLRLANC := DETPROVA(NHDLPRV,APADRAO[1,1],"PLSCTB06",CLOTE,,,,,,,,@AFLAGCTB, RetArrCTL(APADRAO[1,1]))  //alterei apadrao
        NTOTLANC += NVLRLANC
*/
		If PlsCtbLog()   
			PlsLogFil("->  Depois do DETPROVA 2 "+APADRAO[1,2]+" : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
			nHorIni := Seconds()
		Endif
        
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza Flag de Lan‡amento Cont bil - B3N ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


        if NVLRLANC>0

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Atualiza Flag de Lan‡amento Cont bil - BD6 ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

            aadd(AREGBD6,BD6->(recno()))
            LLANCBD6 :=  .T. 
        endif
    endif

   	If PlsCtbLog()   
		PlsLogFil("->  Antes  do PLSDADRDA : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
		nHorIni := Seconds()
	Endif

   	cMatricUsr= &(cAliasCab+"->"+cAliasCab+"_OPEUSR")+&(cAliasCab+"->"+cAliasCab+"_CODEMP")+&(cAliasCab+"->"+cAliasCab+"_MATRIC")+&(cAliasCab+"->"+cAliasCab+"_TIPREG")+&(cAliasCab+"->"+cAliasCab+"_DIGITO")


    aDadRDA := PLSDADRDA(Plsintpad(),(cAliasB3N)->B3N_CODRDA,'1',BD6->BD6_DATPRO,(cAliasB3N)->B3N_CODLOC)  //r7 codloc

   	If PlsCtbLog()   
		PlsLogFil("->  Depois do PLSDADRDA : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
		nHorIni := Seconds()
	Endif
	aDadUsr	:=  PLSDADUSR(cMatricUsr,'1',.T.,ddatactb)

   	If PlsCtbLog()   
		PlsLogFil("->  Depois do PLSDADUSR : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
		nHorIni := Seconds()
	Endif

	If nVezB3N == 1 .and. lDuplic .and. aDadUsr[1] .and. aDadRda[1]    
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Alimenta variaveis														 |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ  
   		
        aRet:={.T.}
   		PLSDUPGUI(BD6->BD6_CODPAD,BD6->BD6_CODPRO,aDadUsr,BD6->(recno()),aDadRDA,BD6->BD6_OPEUSR,@aRet,BD6->BD6_DATPRO,BD6->BD6_CODESP,.T.)
		If !aRet[1] 
		    While !(cAliasB3N)->(Eof()) .and. cChavBD6 == (cAliasB3N)->(B3N_CODOPE+B3N_CODLDP+B3N_CODPEG+B3N_NUMERO+B3N_ORIMOV+B3N_SEQEVN)
			(cAliasB3N)->(Dbskip())	
		    Enddo 
		    loop
		Endif    
	Endif
    
   If PlsCtbLog()   
		PlsLogFil("->  Depois do PLSDUPGUI : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
		nHorIni := Seconds()
	Endif

	lFirst:=.T.
    While !(cAliasB3N)->(Eof()) .and. &(CCONDIC)==CCHAVB3N   
    

		B3N->(dbgoto((cAliasB3N)->B3NRECNO))
    
		If lfirst.and. nVezB3N == 1 .and. lValorar
			PLVLPROD(cAliasCab,aDadUsr,aDadRDA)	
			lFirst:=.F.	
		Endif	
       
		B3N->(dbgoto((cAliasB3N)->B3NRECNO))   
		
        DDTLOTE := iif(NVEZB3N==1 .and. NSEPARAPOR==3,B3N->B3N_DTLOTE,iif(NSEPARAPOR==3 .and. NVEZB3N==3 .and. empty(B3N->B3N_DTPRV),B3N->B3N_DTLOTE,ddatactb))
        BA1->(dbseek(XFILIAL("BA1")+B3N->B3N_CODOPE+B3N->B3N_CODEMP+B3N->B3N_MATRIC+B3N->B3N_TIPREG)) //r7 erro
        BA3->(dbseek(XFILIAL("BA3")+B3N->B3N_CODOPE+B3N->B3N_CODEMP+B3N->B3N_MATRIC))
       

   		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Chama rotina para posicionar tabelas auxiliares que poderao ser     ³
		//³ utilizadas no momento da contabilizacao off-line pelo Lancamentos   ³
		//³ Padroes PA9                                                         ³
		//³ Tabelas Posicionadas: BAU, BAG, BHU e SA2                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		If PlsCtbLog()   
			PlsLogFil("->  Antes  do FPOSTABCOMP : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
			nHorIni := Seconds()
		Endif
	
        FPOSTABCOMP()

		If PlsCtbLog()   
			PlsLogFil("->  Depois do FPOSTABCOMP : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
			nHorIni := Seconds()
		Endif
        
       	npadrao:= 1	   
		IF  (ddatactb-B3N->B3N_DTPRV) > nPrazoRev.and. nPrazoRev > 0.and. NVEZB3N == 2 .and. B3N->B3N_FASE !="4"
			npadrao:= 1	 
					
		Elseif nVezB3N==2 .and. B3N->B3N_FASE!="4".and.(B3N->B3N_situac <> "2".and.B3N->B3N_situac<>'3')//!B3N->B3N_SITUAC$('2','3')  
			
			If PlsCtbLog()   
				PlsLogFil("->  Antes  do DbSkip 1: "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
				nHorIni := Seconds()
			Endif
        
	        (cAliasB3N)->(dbskip())		
			
			If PlsCtbLog()   
				PlsLogFil("->  Depois do DbSkip 1: "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
				nHorIni := Seconds()
			Endif
        
			Loop                  
    	Endif 
		
        if APADRAO[npadrao,2] //erro
            if !LCABECALHO
                PLSCTBCABEC(@NHDLPRV,@CARQUIVO, .F. ,@LCABECALHO)
                LCABECALHO := .T.
            endif
            if LUSAFLAG
                CCAMPOFLG := iif(NVEZB3N==1,"B3N_LAPRV",iif(NVEZB3N==2,"B3N_LAREV","B3N_LA"))
                aadd(AFLAGCTB,{CCAMPOFLG,"S","B3N",B3N->(RECNO()),0,0,0})
                dbselectarea("B3N")
            endif
            	
			If PlsCtbLog()   
				PlsLogFil("->  Antes  do DETPROVA 3 "+APADRAO[npadrao,1]+" : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
				nHorIni := Seconds()
			Endif
        
            NVLRLANC := DETPROVA(NHDLPRV,APADRAO[npadrao,1],"PLSCTB06",CLOTE,,,,,,,,@AFLAGCTB, RetArrCTL(APADRAO[npadrao,1]))
            NTOTLANC += NVLRLANC
            
            If PlsCtbLog()   
				PlsLogFil("->  Depois do DETPROVA 3 "+APADRAO[npadrao,1]+" : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
				nHorIni := Seconds()
			Endif
        
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Atualiza Flag de Lan‡amento Cont bil - B3N ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


            if NVLRLANC>0
                aadd(AREGB3N,{B3N->(RECNO()),NVLRLANC,DDTLOTE})
                LLANCB3N :=  .T. 
            endif
        endif

		If PlsCtbLog()   
			PlsLogFil("->  Antes  do dbskip 2 : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
			nHorIni := Seconds()
		Endif
        
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Acessa proximo registro                                             ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	
		
        (cAliasB3N)->(dbskip())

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
		LCABECALHO := .T.
	endif

	If PlsCtbLog()   
		PlsLogFil("->  Depois do PLSCTBCABEC : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
		nHorIni := Seconds()
	Endif

    If NTOTLANC>0
		lLancB3N:=.T.    
    Endif
    
    if (LLANCBD5) .or. ((LLANCBD6) .or. (LLANCB3N))
        LANCEICTB :=  .T. 
    endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Grava rodape - por Guia                                             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    
	If PlsCtbLog()   
		PlsLogFil("->  Antes  do PLSCTBINCL : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
		nHorIni := Seconds()
	Endif

    if LCABECALHO .and. NTOTLANC>0 .and. ( NSEPARAPOR>=2 .and. !(&(cCondQbra))==cQuebra  )
    	/*/
    	If !lMultTh
        	MSPROCTXT(iif((CPAISLOC) $ ("ANG|PTG"),"A encerrar contabilização da guia... ","Encerrando Contabilizacao Guia... "))
	        ProcessMessages()
		Endif  
		/*/      
        PLSCTBINCL(CARQUIVO,@NHDLPRV,CLOTE,@NTOTLANC,@LCABECALHO,@AFLAGCTB,DDTLOTE)
        LCABECALHO := .F.
    endif 

	If PlsCtbLog()   
		PlsLogFil("->  Depois do PLSCTBINCL : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
		nHorIni := Seconds()
	Endif
    
enddo

// Atualiza as guias com flag de contabilizadas

if NVEZB3N==2 .and. LLANCBD5 .and. BD5->(fieldpos("BD5_LA"))>0 .and.  len(AREGBD5)>0
    for NVEZ := 1 to  len(AREGBD5) step 1
        BD5->(dbgoto(AREGBD5[NVEZ]))
        BD5->(RECLOCK("BD5", .F. ))
        BD5->BD5_LA := "S"
        BD5->(MSUNLOCK())
    next
endif

if NVEZB3N==1 .and. LLANCBD6 .and. BD6->(fieldpos("BD6_LAPRO"))>0 .and.  len(AREGBD6)>0
    for NVEZ := 1 to  len(AREGBD6) step 1
        BD6->(dbgoto(AREGBD6[NVEZ]))
        BD6->(RECLOCK("BD6", .F. ))
        BD6->BD6_LAPRO := "S"
        BD6->BD6_DTPRO := ddatactb
        BD6->(MSUNLOCK())
    next
endif

if NVEZB3N==2 .and. LLANCBD6 .and. BD6->(fieldpos("BD6_LA"))>0 .and.  len(AREGBD6)>0
    for NVEZ := 1 to  len(AREGBD6) step 1
        BD6->(dbgoto(AREGBD6[NVEZ]))
        BD6->(RECLOCK("BD6", .F. ))
        BD6->BD6_LA := "S"
        BD6->(MSUNLOCK())
    next
endif

if LLANCB3N .and. B3N->(fieldpos("B3N_LAREV"))>0 .and.  len(AREGB3N)>0
    for NVEZ := 1 to  len(AREGB3N) step 1
        B3N->(dbgoto(AREGB3N[NVEZ,1]))
        B3N->(RECLOCK("B3N", .F. ))
            B3N->B3N_LAREV := "S"
        B3N->(MSUNLOCK())
    next
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fecha arquivo de trabalho                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If PlsCtbLog()   
	PlsLogFil("->  Antes  do PLSCTBINCL : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
	nHorIni := Seconds()
Endif

if LCABECALHO .and. NTOTLANC>0 .and. NSEPARAPOR==1
 
    PLSCTBINCL(CARQUIVO,@NHDLPRV,CLOTE,@NTOTLANC,@LCABECALHO,@AFLAGCTB)
    LCABECALHO := .F.
endif

If PlsCtbLog()   
	PlsLogFil("->  Fim do loop principal CtbProcB3N : "+AllTrim(Str(PlsHorIni(),10,3))+" Segundo(s)",PlsFlCtbLog())
	nHorIni := Seconds()
Endif

return(.T.) 
