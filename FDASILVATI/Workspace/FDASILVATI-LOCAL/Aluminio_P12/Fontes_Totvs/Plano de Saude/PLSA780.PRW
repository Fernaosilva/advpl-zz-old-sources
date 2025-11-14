#include "PROTHEUS.CH"
#include "PLSMGER.CH"
#include "PLSA780.CH"
/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFuncao    Ё PLSA780 Ё Autor Ё Tulio Cesar            Ё Data Ё 02.10.00 Ё╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao Ё Geracao do arquivo SIB                                     Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё PLSA780()                                                  Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё Uso      Ё Advanced Protheus                                          Ё╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠Ё            ATUALIZACOES SOFRIDAS DESDE A CONSTRU─AO INICIAL           Ё╠╠
╠╠цддддддддддддбддддддддбддддддбдддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁProgramador Ё Data   Ё BOPS Ё  Motivo da Altera┤└o                     Ё╠╠
╠╠цддддддддддддеддддддддеддддддедддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁHelio FRL   Ё23.08.06Ё 97737Ё  Alterado para nao usar a query devido   Ё╠╠
╠╠цддддддддддддддддддддддддддддЁ  uma inconsistencia na geracao em clienteЁ╠╠
╠╠Ё                            Ё  (Unimed cachoeiro Banco de Dados Oracle)Ё╠╠
╠╠Ё                            Ё  ,a cada execucao e gerado uma qtde de   Ё╠╠
╠╠Ё                            Ё  usuarios diferentes.O mesmo nao         Ё╠╠
╠╠Ё                            Ё  acontece em outros clientes             Ё╠╠
╠╠Ё                            Ё  Foi analisado junto ao DBA Microsiga onde╠╠
╠╠Ё                            Ё  o mesmo nao detectou nenhum problema.   Ё╠╠
╠╠Ё                            Ё  Com a utilizacao da tabela ao inves da  Ё╠╠
╠╠Ё                            Ё  query o problema nao acontece por isso  Ё╠╠
╠╠Ё                            Ё  a alteracao se fez necesaria            Ё╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Function PLSA780()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local nOpca       := 0
Local aSays       := {}, aButtons := {}
Private cCadastro := "Exportacao de Dados Ministerio da Saude"
Private cPerg     := "PLA780"
Private cCodInt 
Private cEmpDe  
Private cEmpAte 
Private dDatDe                                                  
Private dDatAte
Private nDigito
Private cDir
Private nAtuSIB
Private nUsrMatAnt
Private cSeqArq
Private dDatRef
Private nRegua
Private nCriaLog
Private cArqLog     := "PLSSIB.LOG"
Private cIndicador := "0" //indicador para quando for atualizar SIB ele fazer exclusao e inclusao	
BQC->(DBSetOrder(1)) // Sub Contratos

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Ajusta perguntas          	                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
CriaSX1() //nova pergunta...
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se campos novos ja foram criados                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  BA1->(FieldPos("BA1_INCANS")) == 0 .or. ;
    BA1->(FieldPos("BA1_EXCANS")) == 0 .or. ;
    BA1->(FieldPos("BA1_ENVANS")) == 0 .or. ;
    BRP->(FieldPos("BRP_CODSIB")) == 0 .or. ;
    BA1->(FieldPos("BA1_MOTTRA")) == 0 .or. ;
    BQQ->(FieldPos("BQQ_MOTTRA")) == 0 .or. ;
    SA1->(FieldPos("A1_CEINSS"))  == 0 .or. ;
    BQC->(FieldPos("BQC_CNPJ"))   == 0
	msgalert("Campos necessarios a esta rotina nao encontrados: BA1_INCANS, BA1_EXCANS, BA1_ENVANS, BRP_CODSIB, BQC_CNPJ, BA1_MOTTRA, BQQ_MOTTRA, A1_CEINSS","Campos inexistentes") 
	Return()
Endif	
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta texto para janela de processamento                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aadd(aSays,"Esta rotina efetua a geracao do arquivo texto com informacoes do SIB") 
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta botoes para janela de processamento                                Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  GetRpoRelease()=="R1.1"
	If nAtuSIB == 1
		cIndicador := "3"	//Exclusao
	endif
	msAguarde( { || ReguaA780() }, "Aguarde...", "Preparando ambiente para geracao do arquivo SIB", .T. )
	tNewProcess():New("PLSA780",cCadastro,{|oSelf| A780Mov(oSelf) },"Esta rotina efetua a geracao do arquivo texto com informacoes do SIB",cPerg,,.F.,,,.T.,.T. )
Else	
	AADD(aButtons, { 5,.T.,{|| Pergunte(cPerg,.T. ) } } )
	AADD(aButtons, { 1,.T.,{|| nOpca:= 1, If( ConaOk().and.Ver_Perg(), FechaBatch(), nOpca:=0 ) }} )
	AADD(aButtons, { 2,.T.,{|| FechaBatch() }} )

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Exibe janela de processamento                                            Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
	FormBatch(cCadastro,aSays,aButtons)
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Processa importacao do arquivo texto                                     Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If  nOpca == 1
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Quando nAtuSIB = 1-Sim Gera os usuarios como exclusao e depois como inclusaoЁ
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If nAtuSIB == 1
			cIndicador := "3"	//Exclusao
		endif
		msAguarde( { || ReguaA780() }, "Aguarde...", "Preparando ambiente para geracao do arquivo SIB", .T. )
		Processa({|| A780Mov() },"Geracao do arquivo SIB","Processando...") 
	Endif
Endif

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return()

/*/
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддддддбдддддддбддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁFun┤┘o    Ё Ver_Perg    Ё Autor Ё Angelo Sperandio   Ё Data Ё 26/02/04 Ё╠╠
╠╠цддддддддддедддддддддддддадддддддаддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescri┤┘o Ё Verifica se parametros estao ok                            Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁSintaxe   Ё Ver_Perg()                                                 Ё╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠
╠╠ЁRetorno   Ё nenhum                                                     Ё╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Static Function Ver_perg()

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
lRet := .T.
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualiza parametros                                                      Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Pergunte(cPerg,.F.)
cCodInt    := mv_par01
cEmpDe     := mv_par02
cEmpAte    := mv_par03
dDatRef    := mv_par04
dDatDe     := mv_par05
dDatAte    := mv_par06
cSeqArq    := StrZero(val(mv_par07),7)
nDigito    := mv_par08
cDir       := mv_par09
nAtuSIB    := mv_par10
nUsrMatAnt := mv_par11
nCriaLog   := mv_par12
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se informou a operadora                                    Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  Empty(cCodInt)
    msgalert("Operadora nao informada. Verifique.")
    lRet := .F.
Endif    
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Posiciona na instituicao informada nos parametros...                Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA0->(DbSetOrder(1))
If  ! BA0->(msSeek(xFilial("BA0")+cCodInt))
	Help("",1,"PL780INT")
    lRet := .F.
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(lRet)

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё A780MOV Ё Autor Ё Tulio Cesar            Ё Data Ё 02.10.00 Ё╠╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Exportacao de dados para o Ministerio da Saude.            Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Static Function A780Mov(oSelf)

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Incializa variaveis                                                 Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local i,nCnt
Local cNameBA1  := RetSQLName("BA1")
Local cNameBT5  := RetSQLName("BT5")
Local cNameBCA  := RetSQLName("BCA")
Local cNameBX1  := RetSQLName("BX1")
Local cNameBX2  := RetSQLName("BX2")
Local cQryBlq   := ""          
Local cQryLog   := ""          
Local cCodEmp   := ""
Local cCodEmpTmp:= ""
Local cConEmp   := ""
Local cVerCon   := ""
Local cSubCon   := ""
Local cVerSub   := ""
Local lAltUsu   := .F.
Local nI        := 0
Local nIAtu     := 0
Local nTmp      := 0
Local cTmp      := ""
Local cCaminho  := ""
LOCAL aCriticas := {}
LOCAL aUsuGer   := {} // armazena os usuarios gerados para conferencia
local aRegBA1	:= {}
LOCAL aCabec    := { {"Chave","@!",120},{"Descricao","@!",200} }
LOCAL aCabecUsuG:= { {"Chave","@!",100},{"Nome","@!",200},{"Movimentacao","@!",50},{"Data Inclusao","@!",50}, {"Data Exclusao","@!",50} }
LOCAL cVinculo  := ""     
LOCAL aGraPar
LOCAL nPos
LOCAL cCpt      
LOCAL cIdeTit
LOCAL cCnpjTit
LOCAL cCEINSS
LOCAL aCampos
LOCAL cMatAnt      
LOCAL aRetTit  
LOCAL cTipCon
LOCAL cNumRG
LOCAL cOrgRG
LOCAL cEstRG
LOCAL cPis
LOCAL aRetAns
LOCAL cSql
Local cMotAlt   := ""
Local aCamAlt   := {}    
Local nContAlt
LOCAL lProcessa := .F.
LOCAL lTemUsu   := .F.
LOCAL lNaoEnvia := .F.
LOCAL cPlnPort	:= ""
LOCAL nIdadePln:= 0     
LOCAL aStrur01 := {}
LOCAL aStrur02 := {}
LOCAL aStrur06 := {}
LOCAL aStrur07 := {}
LOCAL aStrur08 := {}  
LOCAL dUltBlo	:= date()
LOCAL cCodTit   := GetNewPar("MV_PLCDTIT","T")
LOCAL cCodPais	:=""   
LOCAL c122		:=""
LOCAL dDataREf	:=cTod("  /  /  ")
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Incializa variaveis                                                 Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE lAbortPrint := .F.
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Incializa variaveis                                                 Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE cSusep   := StrZero(Val(BA0->BA0_SUSEP),6)
PRIVATE cCGC     := StrZero(Val(BA0->BA0_CGC),14)
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Dados da estrutura do arquivo de trabalho...                        Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PRIVATE aStruc  := {}
PRIVATE cTrb    

If GetRpoRelease()=="R1.1" 
	if !Ver_Perg()
		Return
	Endif
Endif     
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria arquivo temporario R01				                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aadd(aStruR01,{"Chave","C",008,0})
aadd(aStruR01,{"DADOS" ,"C",533,0})

cNomArq	 := CriaTrab( aStruR01, .T. )
DbUseArea(.T.,,cNomArq,"R01",.T.)
R01->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
DbSelectArea("R01")
R01->(DbSetorder(1))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria arquivo temporario R02				                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aadd(aStruR02,{"Chave","C",008,0})
aadd(aStruR02,{"DADOS" ,"C",541,0})

cNomArq	 := CriaTrab( aStruR02, .T. )
DbUseArea(.T.,,cNomArq,"R02",.T.)
R02->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
DbSelectArea("R02")
R02->(DbSetorder(1))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria arquivo temporario R06				                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aadd(aStruR06,{"Chave","C",008,0})
aadd(aStruR06,{"DADOS" ,"C",68,0})

cNomArq	 := CriaTrab( aStruR06, .T. )
DbUseArea(.T.,,cNomArq,"R06",.T.)
R06->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
DbSelectArea("R06")
R06->(DbSetorder(1))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria arquivo temporario R07				                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aadd(aStruR07,{"Chave","C",008,0})
aadd(aStruR07,{"DADOS" ,"C",68,0})

cNomArq	 := CriaTrab( aStruR07, .T. )
DbUseArea(.T.,,cNomArq,"R07",.T.)
R07->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
DbSelectArea("R07")
R07->(DbSetorder(1))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria arquivo temporario R08				                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aadd(aStruR08,{"Chave","C",008,0})
aadd(aStruR08,{"DADOS" ,"C",36,0})

cNomArq	 := CriaTrab( aStruR08, .T. )
DbUseArea(.T.,,cNomArq,"R08",.T.)
R08->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
DbSelectArea("R08")
R08->(DbSetorder(1))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria arquivo temporario R09				                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aadd(aStruR08,{"Chave","C",008,0})
aadd(aStruR08,{"DADOS" ,"C",79,0})

aadd(aStruc,{"SEQUENC","C",007,0})
aadd(aStruc,{"TIPO   ","C",001,0})
aadd(aStruc,{"RESTO  ","C",598,0})

cTrb    := CriaTrab(aStruc,.T.)

DbUseArea(.T.,,cTrb,"Dados",.T.)

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Quando nAtuSIB = 1-Sim nao coloca indice para jogar as exclusoes primeiro   Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nAtuSIB <> 1
	Dados->(DbCreateInd(cTrb,"TIPO",{|| TIPO }))
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta array com grau de parentesco                                  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aGraPar := {}   
BRP->(dbSetOrder(1))
BRP->(msSeek(xFilial("BRP")))
While ! BRP->(eof()) .and. BRP->BRP_FILIAL == xFilial("BRP")
   aadd(aGraPar,{BRP->BRP_CODIGO,BRP->BRP_CODSIB})
   BRP->(dbSkip())
Enddo   

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Variaveis de totalizacao...                                         Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cFile   := ""
cFileT  := ""
hHorIni := time()
hHorIniA:= time()
cSeq	:= "0000001"
cResto  := ""

nQtdRegInc := 0
nQtdRegAlt := 0
nQtdRegExc := 0
nQtdRegCpt := 0
nQtdRegRin := 0

nQtdRegIT := 0
nQtdRegAT := 0
nQtdRegET := 0
nQtdRegCT := 0
nQtdRegRT := 0
nQtdRegST := 0

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria registro Header...                                             Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
PLSCriaCab()
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Seleciona indices                                                   Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA3->(DbSetOrder(1))
BG1->(DbSetOrder(1))
BG3->(DbSetOrder(1))
BG9->(DbSetOrder(1))
BI3->(DbSetOrder(1))
BQC->(DbSetOrder(1))
BQU->(DbSetOrder(1))
BT5->(DbSetOrder(1))
BT6->(DbSetOrder(1))
SA1->(DbSetOrder(1))      
BA1->(DbSetOrder(2))      
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Quando nAtuSIB = 1-Sim Multiplica o nRegua por 2 para processar duas vezes  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If nAtuSIB == 1
	nRegua := nRegua * 3
Endif

If GetRpoRelease()=="R1.1"
	oSelf:SetRegua1(nRegua)
Else
	ProcRegua( nRegua )
Endif
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё For responsavel pela Atualizacao SIB quando nAtuSIB = 1-Sim              Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For nIAtu := 1 to 3

//Quando estiver no terceiro loop ele coloca o cIndicador = 0 para gerar os dados corretamente
If nIAtu == 3
  	cIndicador := "0"
Endif

	cMatAnt := "" //BA1QRY->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)
	//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Processa BA1-Usuarios...                                            Ё
	//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If Empty(cEmpDe)
		BA1->(msSeek(xFilial("BA1")+cCodInt)) 
	Else
		BA1->(msSeek(xFilial("BA1")+cCodInt+cEmpDe))	
	Endif
		
	While ! BA1->(eof()) .and. BA1->BA1_FILIAL == xFilial("BA1") .AND. ;
	           BA1->BA1_CODINT == cCodInt .AND. ;
			   (BA1->BA1_CODEMP >= cEmpDe .AND. BA1->BA1_CODEMP <= cEmpAte )
        //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Tem usuario no filtro selecionado                                   Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
        lTemUsu := .T.
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Exibe progressao da regua...                                        Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		lProcessa:=.T.
		lAltUsu := .F.
		If GetRpoRelease()=="R1.1"
			oSelf:IncRegua1("Usuario: " + BA1->BA1_NOMUSR)
		Else
			IncProc("Usuario: " + BA1->BA1_NOMUSR )
		Endif
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Realiza as verificacoes dos parametros informados devido a utilizar direto a tabela BA1  Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If BA1->BA1_OPEORI <> cCodInt .OR. ;
			   BA1->BA1_INFANS <> "1" 
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Log para conferencia de usuarios gerados										   Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If nCriaLog == 1
				   PlsLogFil(transform(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!") +"  "+ ;
				   	substr(alltrim(RetPonto(BA1->BA1_NOMUSR))+Space(30),1,30)+ "   Nao   " + "Loop inicial INFANS",cArqLog)
				Endif

				BA1->(DbSkip())
				Loop
			Endif
        
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica se e para atualizar o SIB e se o usuario esta marcado para atualizacao    Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If nAtuSIB == 1 .and. (cIndicador == "3" .or. cIndicador == "1") // exclusao / inclusao
			If BA1->BA1_ATUSIB <> "1" // 1 = Sim
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Log para conferencia de usuarios gerados										   Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If nCriaLog == 1
				   PlsLogFil(transform(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!") +"  "+ ;
				   	substr(alltrim(RetPonto(BA1->BA1_NOMUSR))+Space(30),1,30)+ "   Nao   " + "Loop inicial ATUSIB",cArqLog)
				Endif

				BA1->(DbSkip()) 
				Loop
			Endif
		ElseIf nAtuSIB == 3
			If BA1->BA1_ATUSIB == "1" // 1 = Sim
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Log para conferencia de usuarios gerados										   Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If nCriaLog == 1
				   PlsLogFil(transform(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!") +"  "+ ;
				   	substr(alltrim(RetPonto(BA1->BA1_NOMUSR))+Space(30),1,30)+ "   Nao   " + "Loop inicial ATUSIB",cArqLog)
				Endif

				BA1->(DbSkip()) 
				Loop
			Endif
		Endif		
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Limpa campos de controle em caso de reprocessamento                Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	    If  BA1->BA1_ENVANS == dDatRef .and. ;
	        BA1->BA1_LOCSIB $ "3,4,5"
	   	    BA1->(RecLock("BA1",.F.))
		    If  BA1->BA1_LOCSIB == "3"
		        BA1->BA1_LOCSIB := "0" 
		    Else
		        BA1->BA1_LOCSIB := "1"
		    Endif            
			BA1->BA1_ENVANS := ctod("")
		    If  BA1->BA1_LOCSIB == "5"
			    BA1->BA1_EXCANS := ctod("")
			Endif
		    BA1->(msUnLock())
		Endif
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica se foi abortada a impressao...                            Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If  Interrupcao(lAbortPrint)
			Exit
		Endif
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Quando mudar a matricula, verifico se o Grupo Empresa, Contrato,       Ё
		//Ё SubContrato ou Familia foram alterados. Se foram, reposiciona.	 	   Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If  BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC) <> cMatAnt
	   	    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		    //Ё Busca usuario titular                                                  Ё
		    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	        aRetTit := PL780TIT(BA1->BA1_CODINT,BA1->BA1_CODEMP,BA1->BA1_MATRIC)
	        If  ! aRetTit[1]

				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Log para conferencia de usuarios gerados										   Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If nCriaLog == 1
				   PlsLogFil(transform(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!") +"  "+ ;
				   	substr(alltrim(RetPonto(BA1->BA1_NOMUSR))+Space(30),1,30)+ "   Nao   " + "Titular nao encontrado",cArqLog)
				Endif
		
			    Aadd(aCriticas, {transform(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!"),"Titular nao encontrado"} )
				BA1->(DbSkip()) 
				Loop
	        Else
        		If  nDigito <> 1 // enviar matricula sem digito
	        		cIdeTit := alltrim(substr(aRetTit[2],1,len(aRetTit[2])-1))  
	        	Else
	        		cIdeTit := alltrim(aRetTit[2])  
	        	Endif
        		cIdeTit := substr(cIdeTit+space(30),1,30)
	        Endif            
	   	    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		    //Ё Posiciona BA3                                                          Ё
		    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If  ! BA3->(msSeek(xFilial("BA3")+BA1->BA1_CODINT+BA1->BA1_CODEMP+BA1->BA1_MATRIC))
				//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Log para conferencia de usuarios gerados										   Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				If nCriaLog == 1
				   PlsLogFil(transform(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!") +"  "+ ;
				   	substr(alltrim(RetPonto(BA1->BA1_NOMUSR))+Space(30),1,30)+ "   Nao   " + "Familia nao encontrada",cArqLog)
				Endif

			    Aadd(aCriticas, {transform(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!"), "Familia nao encontrada"} ) 
				BA1->(DbSkip()) 
				Loop
			Endif
	   	    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		    //Ё Posiciona BG9                                                          Ё
		    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	    	If (cCodEmp <> BA1->BA1_CODEMP)
				If  ! BG9->(msSeek(xFilial("BG9")+BA1->BA1_CODINT+BA1->BA1_CODEMP))
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Log para conferencia de usuarios gerados										   Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If nCriaLog == 1
					   PlsLogFil(transform(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!") +"  "+ ;
					   	substr(alltrim(RetPonto(BA1->BA1_NOMUSR))+Space(30),1,30)+ "   Nao   " + "Grupo Empresa nao encontrado",cArqLog)
					Endif
	
			        Aadd(aCriticas, {transform(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!"), "Grupo Empresa nao encontrado"} )
					BA1->(DbSkip()) 
					Loop
				Endif
	    	Endif
		    If  BA3->BA3_TIPOUS <> "1"  // Pessoa Fisica
	      	    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	    	    //Ё Posiciona BT5                                                          Ё
		        //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		    	If ((cCodEmp + cConEmp + cVerCon) <> (BA1->BA1_CODEMP + BA1->BA1_CONEMP + BA1->BA1_VERCON))
		            If  ! BT5->(msSeek(xFilial("BT5")+BA1->BA1_CODINT+BA1->BA1_CODEMP+BA1->BA1_CONEMP+BA1->BA1_VERCON))
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Log para conferencia de usuarios gerados										   Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If nCriaLog == 1
						   PlsLogFil(transform(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!") +"  "+ ;
						   	substr(alltrim(RetPonto(BA1->BA1_NOMUSR))+Space(30),1,30)+ "   Nao   " + "Contrato nao encontrado",cArqLog)
						Endif
	
			            Aadd(aCriticas, {transform(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!"), "Contrato nao encontrado"} )
						BA1->(DbSkip()) 
						Loop
		            Endif
		    	Endif
	      	    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	    	    //Ё Posiciona BQC                                                          Ё
		        //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		    	If ((cCodEmp + cConEmp + cVerCon + cSubCon + cVerSub ) <> (BA1->BA1_CODEMP + BA1->BA1_CONEMP + BA1->BA1_VERCON + BA1->BA1_SUBCON+BA1->BA1_VERSUB))
		            If  ! BQC->(msSeek(xFilial("BQC")+BA3->BA3_CODINT+BA3->BA3_CODEMP+BA3->BA3_CONEMP+BA3->BA3_VERCON+BA3->BA3_SUBCON+BA3->BA3_VERSUB))
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Log para conferencia de usuarios gerados										   Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If nCriaLog == 1
						   PlsLogFil(transform(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!") +"  "+ ;
						   	substr(alltrim(RetPonto(BA1->BA1_NOMUSR))+Space(30),1,30)+ "   Nao   " + "SubContrato nao encontrado",cArqLog)
						Endif

			            Aadd(aCriticas, {transform(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!"), "SubContrato nao encontrado"} )
						BA1->(DbSkip()) 
						Loop
		            Endif
		    	Endif
	    	Endif
	    	cCodEmp := BG9->BG9_CODIGO
	    	cConEmp := BT5->BT5_NUMCON
	    	cVerCon := BT5->BT5_VERSAO
	    	cSubCon := BQC->BQC_SUBCON
	    	cVerSub := BQC->BQC_VERSUB
	    Endif
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica se informa para ANS. Do nivel do usuario ate o nivel do grupo...Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		lNaoEnvia := .F. //Reinicializa a variavel 
		
		IIf(BA1->BA1_INFSIB == "0" .Or. BA1->BA1_INFANS == "0",lNaoEnvia := .T.,lNaoEnvia := .F.)  
			    
	    If !lNaoEnvia .And. BA3->BA3_TIPOUS == "2" //Pessoa-Juridica  
		    IIf(BT5->BT5_INFANS == "0",lNaoEnvia := .T.,lNaoEnvia := .F.) //Verifica o contrato 
		    IIf(lNaoEnvia .Or. BQC->BQC_INFANS == "0",lNaoEnvia := .T.,lNaoEnvia := .F.)//Verifica o sub-contrato 
		EndIf   
		     
	    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Log para conferencia de usuarios gerados										   Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды 
		If lNaoEnvia
		    If nCriaLog == 1
			    PlsLogFil(transform(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!") +"  "+ ;
			    substr(alltrim(RetPonto(BA1->BA1_NOMUSR))+Space(30),1,30)+ "   Nao   " + "Usuario nao precisa ser informado",cArqLog)
			Endif
		
			BA1->(DbSkip()) 
			Loop
		Endif

		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Para cada usuario posiciona no produto principal...                 Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If  ! BI3->(msSeek(xFilial("BI3")+BA1->BA1_CODINT+BA1->BA1_CODPLA+BA1->BA1_VERSAO))
			If  ! BI3->(msSeek(xFilial("BI3")+BA3->BA3_CODINT+BA3->BA3_CODPLA+BA3->BA3_VERSAO))
			    If  BA3->BA3_TIPOUS <> "1"
					If  ! BT6->(msSeek(xFilial("BT6")+ BQC->BQC_CODINT + BQC->BQC_CODEMP + BQC->BQC_NUMCON + BQC->BQC_VERCON + BQC->BQC_SUBCON + BQC->BQC_VERSUB))
						//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Log para conferencia de usuarios gerados										   Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If nCriaLog == 1
						   PlsLogFil(transform(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!") +"  "+ ;
						   	substr(alltrim(RetPonto(BA1->BA1_NOMUSR))+Space(30),1,30)+ "   Nao   " + "Subcontrato nao encontrado",cArqLog)
						Endif

						Aadd(aCriticas, {BQC->BQC_CODINT + "." + BQC->BQC_CODEMP + " " + BQC->BQC_NUMCON + "-" + BQC->BQC_VERCON + " " + BQC->BQC_SUBCON + "-" + BQC->BQC_VERSUB, "Subcontrato nao encontrado"} )  
						BA1->(DbSkip()) 
						Loop
					Else
						If  ! BI3->(msSeek(xFilial("BI3")+ BT6->BT6_CODINT+BT6->BT6_CODPRO+BT6->BT6_VERSAO ))
							//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
							//Ё Log para conferencia de usuarios gerados										   Ё
							//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
							If nCriaLog == 1
							   PlsLogFil(transform(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!") +"  "+ ;
							   	substr(alltrim(RetPonto(BA1->BA1_NOMUSR))+Space(30),1,30)+ "   Nao   " + "Produto nao encontrado",cArqLog)
							Endif
	
							Aadd(aCriticas, {BT6->BT6_CODINT + " " + BT6->BT6_CODPRO + " " + BT6->BT6_VERSAO, "Produto nao encontrado"} )
							BA1->(DbSkip())
							Loop
						Endif
					Endif    
				Else
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Log para conferencia de usuarios gerados										   Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If nCriaLog == 1
					   PlsLogFil(transform(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!") +"  "+ ;
					   	substr(alltrim(RetPonto(BA1->BA1_NOMUSR))+Space(30),1,30)+ "   Nao   " + "Produto nao encontrado",cArqLog)
					Endif
	
	                Aadd(aCriticas, {transform(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!"), "Produto nao encontrado"} )
					BA1->(DbSkip())
					Loop
				Endif	
	        Endif
	    Endif
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica bloqueio...                                                Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cMotBlo := "00"
		cDatBlo := "00000000"
		cNivBlo := ""
		cDatRei := "00000000"
		cDatCan := "00000000"
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica se no fim do periodo o beneficiario estava bloqueado         Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cQryBlq  := " SELECT BCA_TIPO, BCA_DATA, BCA_MOTBLO, BCA_NIVBLQ FROM " + cNameBCA
		cQryBlq  += " WHERE BCA_FILIAL = '" + xFilial("BCA") + "' AND "
		cQryBlq  +=	" BCA_MATRIC = '" + BA1->BA1_CODINT + BA1->BA1_CODEMP + BA1->BA1_MATRIC + "' AND"
		cQryBlq  += " BCA_TIPREG = '" + BA1->BA1_TIPREG + "' AND"
		cQryBlq  += " BCA_DATA <= '" + dtos(dDatAte) + "' AND "	  
		cQryBlq  += cNameBCA + ".D_E_L_E_T_ <> '*' "
		cQryBlq  += " ORDER BY R_E_C_N_O_"

		PLSQuery(cQryBlq,"BCAQRY")
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Se nao existe historico de bloqueio do Usuario e                      Ё
		//Ё    a data de bloqueio do usuario eh anterior ao periodo do SIB        Ё
		//Ё    -> despreza o usuario                                              Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If  BCAQRY->(eof()) .and. ;
		    ! empty(BA1->BA1_DATBLO) .and. ;
		    dtos(BA1->BA1_DATBLO) < dtos(dDatDe)
	    	BCAQRY->(DbCloseArea())
       	    DbSelectArea("BT5")	
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Log para conferencia de usuarios gerados										   Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If nCriaLog == 1
			   PlsLogFil(transform(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!") +"  "+ ;
			   	substr(alltrim(RetPonto(BA1->BA1_NOMUSR))+Space(30),1,30)+ "   Nao   " + "Usuario bloqueado antes do periodo",cArqLog)
			Endif

	        BA1->(DbSkip())
	        Loop          
	    Endif        
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Procssa BCA-Historico de Bloqueio do Usuario                          Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		While ! BCAQRY->(eof()) 
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Caso a data do (des)bloqueio seja maior que a data final, ignoro, exceto
			//  para os usuАrios com critica de exclusЦo (BA1_LOCSIB='8')         Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды    
		
			
			If  (dtos(BCAQRY->BCA_DATA) < dtos(dDatDe) .OR. dtos(BCAQRY->BCA_DATA) > dtos(dDatAte)) .and. BA1->BA1_LOCSIB <> "8" .and.;
				(BA1->BA1_LOCSIB <> "2" .And. ascan(aUsuGer,{|x| x[1] == transform(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!")}) == 0)
			 	BCAQRY->(dbSkip())
			 	Loop
			Endif
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Verifica se o bloqueio interessa a ANS                                Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		 	aRetAns := VerifAns(BCAQRY->BCA_NIVBLQ,BCAQRY->BCA_MOTBLO)
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Verifica Bloqueio...                                                  Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If  BCAQRY->BCA_TIPO == "0" // bloqueio
	            If  aRetAns[1]
						cDatRei := "00000000"
						cMotBlo := aRetAns[2]
						cDatBlo := dtos(BCAQRY->BCA_DATA)
						dUltBlo := BCAQRY->BCA_DATA
						cNivBlo := BCAQRY->BCA_NIVBLQ			   		
	            Endif
		   		cDatCan := dtos(BCAQRY->BCA_DATA)
			Else // desbloqueio
	            If  aRetAns[1]
						cMotBlo := "00"
						cDatBlo := "00000000"
						cNivBlo := ""
				ElseIf cMotBlo $ "01,02,03,04"
				   	cDatCan := dtos(BA1->BA1_EXCANS)
					cDatRei := dtos(BCAQRY->BCA_DATA)
				Endif
			Endif
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Acessa proximo registro                                               Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		 	BCAQRY->(dbSkip())
		Enddo
		BCAQRY->(DbCloseArea())
		If cDatRei <> '00000000' .and.;
			cMotBlo == "00" .and.;
			nAtuSib == 1 .and.;
			BA1->BA1_ATUSIB == '1'
			
			cDatRei:= '00000000'
		ElseIf cDatRei <> '00000000' .and. month(stod(cDatRei))  ==  month(dUltBlo)
			cDatRei:= '00000000'		
		EndIf    
		
		aCamAlt := {} // Inicializa Array de Campos Alterados
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica se houve alteracao atraves do log...                       Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If EMPTY(BA1->BA1_DATBLO) .And. BA1->BA1_LOCSIB <> "0" //verifico alteraГЦo apenas se o usuАrio jА foi enviado
			cTmp := GetNewPar("MV_PLSSIB","BA1_DATNAS;BA1_SEXO;BA1_CPFUSR;BA1_NOMUSR;BA1_MAE;BA1_TIPUSU;BA1_ENDERE;BA1_CEPUSR;BA1_MUNICI;BA1_ESTADO")
			nTmp := len( cTmp )
			cIn  := "('"
			for nI := 1 to nTmp
				If  substr(cTmp,nI,1)==";"
					cIn += "','"
				Else 
					cIn += substr(cTmp,nI,1)
				Endif
			next
			cIn += "')"
			cQryBlq  := " SELECT BX1_DATA,BX2_CAMPO FROM " + cNameBX1 + " X1, " + cNameBX2 + " X2 "
			cQryBlq  += " WHERE X1.BX1_ALIAS='BA1' AND X1.BX1_TIPO='A' AND "
			cQryBlq  += " X1.BX1_DATA>='" + dtos(dDatDe) + "' AND "
			cQryBlq  += " X1.BX1_DATA<='" + dtos(dDatAte) + "' AND "
			cQryBlq  += " X1.BX1_RECNO='" + strzero(BA1->(RECNO()),10) + "' AND "  //H1
			cQryBlq  += " X2.BX2_CAMPO IN " + cIn + " AND "
			cQryBlq  += " X1.BX1_FILIAL = '" + xFilial("BX1") + "' AND "	
			cQryBlq  += " X2.BX2_FILIAL = '" + xFilial("BX2") + "' AND "	
			cQryBlq  += " X1.BX1_SEQUEN = X2.BX2_SEQUEN AND "	
			cQryBlq  += " (X1.BX1_DATA >='" + Dtos(BA1->BA1_DATINC)+"' OR  " 
			cQryBlq  += " X1.BX1_DATA >='" + Dtos(BA1->BA1_INCANS)+"' "
			If !Empty(BA1->BA1_DATTRA)
				cQryBlq  += " OR X1.BX1_DATA >='" + Dtos(BA1->BA1_DATTRA)+"' "
			Endif
			cQryBlq  += ") AND X1.D_E_L_E_T_ <> '*' AND X2.D_E_L_E_T_ <> '*'"
			cQryBlq := ChangeQuery(cQryBlq)      
			dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQryBlq),"LOGQRY",.T.,.F.) 
			TcSetField("LOGQRY","BX2_CAMPO","C",10,0) 
			
			lAltUsu := .F.
			While LOGQRY->(!Eof())  
			    aadd(aCamAlt,{LOGQRY->BX2_CAMPO,LOGQRY->BX1_DATA })
			    lAltUsu := .T.              
		     	LOGQRY->(DbSkip())
			EndDo
			LOGQRY->(DbCloseArea())
		Endif 			
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica o tipo de movimentacao                                     Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	    cTipo := ""  
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Se nAtuSIB = 1-Sim  vai ser feita  exclusao e depois a inclusao do usuario  Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If nAtuSIB <> 1
		    Do Case
		       Case BA1->BA1_LOCSIB $ "0,1,2" // ainda nao enviado a ANS / ativo na ANS / excluido na ANS
		   	        //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			        //Ё Alterados                                                           Ё
			        //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			        If cMotBlo == "00" .and. lAltUsu
				           cTipo   := "2"
				           nQtdRegAlt ++ 
		   	        //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			        //Ё Incluidos                                                           Ё
			        //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		            ElseIf cMotBlo == "00" .and. PL780INC(dDatDe,dDatAte,'1') .and. cDatRei == "00000000"
				           cTipo   := "1"
		 		           nQtdRegInc ++ 
		   	        //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			        //Ё Excluidos                                                           Ё
			        //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			        ElseIf cMotBlo <> "00" .and. PL780INC(dDatDe,dDatAte,'2',cDatBlo)
			               If  BA1->BA1_LOCSIB == "0" 
		                       cTipo   := "" // nao sera enviado, pois foi bloqueado antes de conseguir enviar
				           Else
				               cTipo   := "3"
				               nQtdRegExc ++ 
				           Endif		   	        
				    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			        //Ё Re-InclusЦo                                                         Ё
			        //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
				    ElseIf cMotBlo == "00" .and. cDatRei <> "00000000"
				           cTipo   := "4"
				           nQtdRegRin ++ 
		   	        //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			        //Ё Usuarios sem movimentacao sao desconsiderados                       Ё
			        //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			        Else
		                cTipo   := "" // nao sera enviado
			        Endif
		       Case BA1->BA1_LOCSIB == "6" // criticado por inclusao
			        If  cMotBlo <> "00" .and. PL780INC(ctod(""),dDatAte,'2',cDatBlo)
		                cTipo   := "" // nao sera enviado, pois foi bloqueado antes de conseguir enviar
		            Else
				        cTipo   := "1"
		 		        nQtdRegInc ++ 
		 		    Endif
		       Case BA1->BA1_LOCSIB == "7" // criticado por alteracao
			        If  cMotBlo <> "00" .and. PL780INC(ctod(""),dDatAte,'2',cDatBlo)
		                cTipo   := "3"
		                nQtdRegExc ++ 
		            Else
				        cTipo   := "2"
				        nQtdRegAlt ++ 
		            Endif
		       Case BA1->BA1_LOCSIB == "8" // criticado por exclusao
			        If  cMotBlo <> "00" 
		                cTipo   := "3"
		                nQtdRegExc ++ 
				    Endif
		       Case BA1->BA1_LOCSIB $ "3,4,5"
				    Aadd(aCriticas, {transform(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!"),"Usuario enviado anteriormente e ainda nao teve seu retorno tratado"} )
		    EndCase
		Else 
			If BA1->BA1_LOCSIB <> "2"
				cTipo := cIndicador //3-exclusao e 1-Inclusao
		        If cIndicador == "3"
			        nQtdRegExc ++ 
	    		Else
	    	    	nQtdRegInc ++ 
		    	Endif
		  	ElseIf cIndicador == "3" .And. cMotBlo $ "01,02,03,04"
		  		nQtdRegRin ++
		  		cTipo := "4"
	    	Endif
		Endif
	    If  empty(cTipo)
			//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Log para conferencia de usuarios gerados										   Ё
			//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			If nCriaLog == 1
			   PlsLogFil(transform(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!") +"  "+ ;
			   	substr(alltrim(RetPonto(BA1->BA1_NOMUSR))+Space(30),1,30)+ "   Nao   " + "Usuario sem movimentacao ou ja foi enviado e nao teve o retorno",cArqLog)
			Endif

	        BA1->(DbSkip())
	        Loop          
	    Endif        
	    //зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	    //Ё Inicializa variaveis                                                Ё
	    //юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	    cTipCon  := ""
	   	cCnpjTit := "00000000000000"
	   	cCEINSS  := "00000000000000"
	   	
	   	If BA3->BA3_TIPOUS <> "1"  
	   	    If  ! empty(BQC->BQC_CNPJ)
	     	    cCnpjTit := BQC->BQC_CNPJ
	        Else  
			    If SA1->(msSeek(xFilial("SA1")+BQC->BQC_CODCLI+BQC->BQC_LOJA)) 
				    cCnpjTit := SA1->A1_CGC
				Else
		            aRetCli := PLSRETNCB(BA3->BA3_CODINT,BA3->BA3_CODEMP,BA3->BA3_MATRIC,BA1->BA1_OPEORI)
		            If  aRetCli[1]
					    If  SA1->(msSeek(xFilial("SA1")+BA3->BA3_CODCLI+BA3->BA3_LOJA)) 
			     	        cCnpjTit := SA1->A1_CGC
						Endif     	    	        
		     	    Else
					    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
						//Ё Log para conferencia de usuarios gerados										   Ё
						//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
						If nCriaLog == 1
						    PlsLogFil(transform(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!") +"  "+ ;
							 substr(alltrim(RetPonto(BA1->BA1_NOMUSR))+Space(30),1,30)+ "   Nao   " + "Cliente do nivel de cobranca invalido",cArqLog)
						Endif
						
		                Aadd(aCriticas, {transform(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!"),"Cliente do nivel de cobranca invalido"} )
						BA1->(DbSkip()) 
						If cTipo == "1"
						    nQtdRegInc --   
						ElseIf cTipo == "2"
						    nQtdRegAlt -- 	
						ElseIf cTipo == "3"
						    nQtdRegExc --
						ElseIf cTipo == "4"
						    nQtdRegRin --
						Endif
					    Loop
		            Endif     
		     	Endif
		    Endif
	    Endif
	   	
	    If  empty(cCnpjTit)
	   	    cCnpjTit := "00000000000000"
	    Endif         
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Soma 1 no contador de registros                                     Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cSeq := StrZero(Val(cSeq)+1,7)
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Para cada usuario posiciona no cliente...                           Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If  ! SA1->(msSeek(xFilial("SA1")+BA1->BA1_CODCLI+BA1->BA1_LOJA)) .Or. (SA1->(Found()) .And. BA1->BA1_COBNIV <> "1")
			If  ! SA1->(msSeek(xFilial("SA1")+BA3->BA3_CODCLI+BA3->BA3_LOJA)) .Or. (SA1->(Found()) .And. BA3->BA3_COBNIV <> "1")
			    If  BA3->BA3_TIPOUS <> "1"
					If  ! SA1->(msSeek(xFilial("SA1")+BQC->BQC_CODCLI+BQC->BQC_LOJA)) .Or. (SA1->(Found()) .And. BQC->BQC_COBNIV <> "1")
						If  ! SA1->(msSeek(xFilial("SA1")+BT5->BT5_CODCLI+BT5->BT5_LOJA)) .Or. (SA1->(Found()) .And. BT5->BT5_COBNIV <> "1")
							If  ! SA1->(msSeek(xFilial("SA1")+BG9->BG9_CODCLI+BG9->BG9_LOJA))
								//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
								//Ё Log para conferencia de usuarios gerados										   Ё
								//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
								If nCriaLog == 1
								   PlsLogFil(transform(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!") +"  "+ ;
								   	substr(alltrim(RetPonto(BA1->BA1_NOMUSR))+Space(30),1,30)+ "   Nao   " + "Cliente nao encontrado",cArqLog)
								Endif
				
			                    Aadd(aCriticas, {transform(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!"), "Cliente nao encontrado"} )
								BA1->(DbSkip()) 
						        If cTipo == "1"
						     		nQtdRegInc --   
						        ElseIf cTipo == "2"
							        nQtdRegAlt -- 	
						        ElseIf cTipo == "3"
									nQtdRegExc --
								ElseIf cTipo == "4"
									nQtdRegRin --
						        Endif
								Loop
							Endif
						Endif
					Endif
				Else
					//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
					//Ё Log para conferencia de usuarios gerados										   Ё
					//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
					If nCriaLog == 1
					   PlsLogFil(transform(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!") +"  "+ ;
					   	substr(alltrim(RetPonto(BA1->BA1_NOMUSR))+Space(30),1,30)+ "   Nao   " + "Cliente nao encontrado",cArqLog)
					Endif
	
	                Aadd(aCriticas, {transform(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!"), "Cliente nao encontrado. Usuario:"} ) 
					BA1->(DbSkip())
			        If cTipo == "1"
			     		nQtdRegInc --   
			        ElseIf cTipo == "2"
				        nQtdRegAlt -- 	
			        ElseIf cTipo == "3"
						nQtdRegExc --
					ElseIf cTipo == "4"
						nQtdRegRin --
			        Endif
					Loop			
				Endif	
			Endif
		Endif
		//Cadastro Especifico do INSS
		cCEINSS := strzero(VAL(SA1->A1_CEINSS),14)
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Monta endereco                                                      Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cEnd    := substr(BA1->BA1_ENDERE + space(50),1,50)
		cNum    := substr(BA1->BA1_NR_END + space(05),1,05)
		cComp   := substr(BA1->BA1_COMEND + space(15),1,15)
		cBairro := substr(BA1->BA1_BAIRRO + Space(30),1,30)
		cCidade := substr(BA1->BA1_CODMUN + Space(7),1,7)
		cEstado := BA1->BA1_ESTADO
		cCEP    := AcerCEP(BA1->BA1_CEPUSR)
		IF  Empty(cNum)
			cNum := space(5) // "00000"
		Endif
		IF  Empty(cCep)
			cCep := "00000000"
		Endif 
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Monta demais campos                                                 Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		cSegAss	:= substr(BI3->BI3_CODSEG,2,2)
		cAbrGeo	:= Substr(BI3->BI3_ABRANG,2,1)
	    nPos    := aScan(aGraPar,{|x| x[1] == BA1->BA1_GRAUPA})
	    If  nPos > 0
	        cVinculo := aGraPar[nPos,2]
	    Else
	        cVinculo := "00"
	    Endif
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica CPT                                                        Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	    BF3->(dbSetOrder(1))
	    If  BF3->(msSeek(xFilial("BF3")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG))) .and. ;
	        cTipo == "1"             
	        cCpt := "2" // nao existe cpt
	        While BF3->(!EOF()) .AND. BF3->(BF3_FILIAL+BF3_CODINT+BF3_CODEMP+BF3_MATRIC+BF3_TIPREG)=xFilial("BF3")+BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG)
	            IF BF3->BF3_UNAGR="1" //horas
	               dDataREf:=BF3->BF3_MESAGR
	            ELseIf  BF3->BF3_UNAGR="2"  //dias  
	               dDataREf:=BF3->BF3_DATCPTt+BF3->BF3_MESAGR
	            ELseIf  BF3->BF3_UNAGR="3"  //meses
		           dDataREf:=(BF3->BF3_DATCPT+(BF3->BF3_MESAGR*30))
   	            ELseIf  BF3->BF3_UNAGR="4"  //anos
		           dDataREf:=(BF3->BF3_DATCPT+(BF3->BF3_MESAGR*365))
   	            Endif	                
                If dDataREf>= dDatabase
              	  cCpt := "1" // existe cpt
              	  Exit
                Endif
	           BF3->(DbSkip())
	        Enddo
	    Else
	        cCpt := "2" // nao existe cpt
	    Endif     
	    
   	    c122:=IF(BI3->BI3_APOSRG == "0","1","2")// Tratamento existencia de exclusЦo de cobertura 122 
	    
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Verifica co-participacaco                                           Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	    If  BI3->BI3_MODPAG == "2" .or. ;
	        BI3->BI3_CPFM   == "1"
	        cCop := "1"
	    Else
	        cCop := "0"
	    Endif
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Posiciona na vida                                                   Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	    BTS->(dbSetOrder(1))
	    BTS->(msSeek(xFilial("BTS")+BA1->BA1_MATVID))
	    cNumRG := substr(alltrim(BTS->BTS_DRGUSR)+space(30),1,30)
	    cOrgRG := substr(alltrim(BTS->BTS_ORGEM)+space(30),1,30)
	    cEstRG := BTS->BTS_RGEST
	    cPis   := StrZero(Val(BTS->BTS_PISPAS),11)
	    cCNS   := StrZero(Val(BTS->BTS_NRCRNA),15)
   	    cCodPais 	:= If(Empty(BTS->BTS_CDPAIS),"000",BTS->BTS_CDPAIS)
	    
	    If cTipo == '1'
	    	cDados := Space(8)
	    	
	    	//103 
			nIdadePln := (dDatabase - BA1->BA1_DATINC) / 365
			
			//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
			//Ё Vefifica se o beneficiario sofreu transferencia com alteracao de 	|
			//|	plano para calcular a nova data de adesao                           Ё
			//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды		    
   	    	If !Empty(BA1->BA1_LOTTRA)
		    	cSQL := "SELECT BQQ_CODPRO, BQQ_DATEXC FROM " + RetSQLName("BQQ")
		    	cSQL += " WHERE BQQ_FILIAL = '"+ xFilial("BQQ") +"' AND "
	    		cSQL += "BQQ_LOTTRA = '"+ BA1->BA1_LOTTRA +"' AND "
	    		cSQL += "D_E_L_E_T_ = ' '"                
	    			
				dbUseArea(.T.,"TOPCONN",TcGenQry(,,cSQL),"ARQBQQ",.T.,.F.) 
				TcSetField("ARQBQQ","BQQ_DATEXC","D",8,0) 

				If ! ARQBQQ->(Eof()) .AND. !Empty(ARQBQQ->BQQ_CODPRO)					
					nIdadePln := (dDatabase - ARQBQQ->BQQ_DATEXC) / 365					
				EndIf                             
				ARQBQQ->(dbCloseArea())
		    EndIf    
		    
	    	If 	(BA3->(FieldPos("BA3_PLPOR")) > 0 .AND. !Empty(BA3->BA3_PLPOR)) .OR.;
					(BA1->(FieldPos("BA1_PLPOR")) > 0 .AND. !Empty(BA1->BA1_PLPOR))
				cDados += "41"
		    ElseIf nIdadePln > 5
		    	cDados += "31"		    	
		    Else 
		    	cDados += "15"
		    Endif
		    //104
		    If nAtuSIB == 1	.and. cIndicador == "1" 	//Inclusao // PEGA A MATRIC ATUAL SIGA
				if  nDigito <> 1 // enviar matricula sem digito
	        		cDados += PadR(alltrim(BA1->BA1_CODINT+BA1->BA1_CODEMP+BA1->BA1_MATRIC+BA1->BA1_TIPREG),30)	        					
	   			Else	        					
	        		cDados += PadR(alltrim(BA1->BA1_CODINT+BA1->BA1_CODEMP+BA1->BA1_MATRIC+BA1->BA1_TIPREG+BA1->BA1_DIGITO),30)
	      		Endif						    
        	Else
			    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
				//Ё Quando nUsrMatAnt = 1-Sim usa a matricula antiga e = 2-Nao/usa a matricula atual Ё
				//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
			   	If nUsrMatAnt == 1 
				    If  Empty(BA1->BA1_MATANT) .and. !Empty(BA1->BA1_MATUSB) 
			        	cDados += PadR(alltrim(BA1->BA1_MATUSB),30)		        	
				    Else
					    If  !Empty(BA1->BA1_MATANT)
				        	cDados += PadR(alltrim(BA1->BA1_MATANT),30)
					    Else
							if  nDigito <> 1 // enviar matricula sem digito
	        					cDados += PadR(alltrim(BA1->BA1_CODINT+BA1->BA1_CODEMP+BA1->BA1_MATRIC+BA1->BA1_TIPREG),30)	        					
	        				Else	        					
	        					cDados += PadR(alltrim(BA1->BA1_CODINT+BA1->BA1_CODEMP+BA1->BA1_MATRIC+BA1->BA1_TIPREG+BA1->BA1_DIGITO),30)
	        				Endif						    
					    Endif
					Endif			     
				Else
					if  nDigito <> 1 // enviar matricula sem digito
	   					cDados += PadR(alltrim(BA1->BA1_CODINT+BA1->BA1_CODEMP+BA1->BA1_MATRIC+BA1->BA1_TIPREG),30)	        					
       				Else	        					
       					cDados += PadR(alltrim(BA1->BA1_CODINT+BA1->BA1_CODEMP+BA1->BA1_MATRIC+BA1->BA1_TIPREG+BA1->BA1_DIGITO),30)
       				Endif						    
				Endif
			EndIf
			//105
		    cDados += substr(alltrim(RetPonto(BA1->BA1_NOMUSR))+Space(70),1,70)
		    //106
		    cDados += dtos(BA1->BA1_DATNAS)
		    //107
		    cDados += iIF(BA1->BA1_SEXO=="1","1","3") 
		    //108
   		    If  ! empty(BA1->BA1_CPFUSR)
	        	cDados += StrZero(Val(BA1->BA1_CPFUSR),11)
	  		Else
	  		    If Calc_Idade(dDatRef, BA1->BA1_DATNAS) < 18 .And. BA1->BA1_TIPUSU <> cCodTit 
		            cDados += "00000000000"
		        Else
		            If  ! empty(BA1->BA1_CPFMAE)
		                cDados += StrZero(Val(BA1->BA1_CPFMAE),11)
		            Else
		                If  ! empty(BA1->BA1_CPFPRE)
		                    cDados += StrZero(Val(BA1->BA1_CPFPRE),11)
		                Else
		                    cDados += "00000000000"
		                Endif
		            Endif
		        EndIf    
	    	Endif
	    	//109		    
	    	If BA1->BA1_TIPUSU == cCodTit		    
		        cDados += Space(30)
		    Else
    		    cDados += cIdeTit
		    EndIf    
		    //110
		    cDados += cPis
		    //111
		    cDados += substr(alltrim(RetPonto(BA1->BA1_MAE))+Space(70),1,70)	    	 
		    //112
		    cDados += cCNS
		    //113
		    cDados += cNumRG
		    //114
		    cDados += cOrgRG
		    //115 
		    cDados += cCodPais
		    //116
		    cDados += IIF(BI3->BI3_APOSRG=="1",strzero(val(BI3->BI3_SUSEP),9),Replicate("0",9))
		    //117
		    cDados += IIF(BI3->BI3_APOSRG=="1",space(20),substr(BI3->BI3_SCPA+space(20),1,20))
		    //118
			If 	(BA3->(FieldPos("BA3_PLPOR")) > 0 .AND. !Empty(BA3->BA3_PLPOR)) .OR.;
				(BA1->(FieldPos("BA1_PLPOR")) > 0 .AND. !Empty(BA1->BA1_PLPOR))
				cDados +=  IIF(!Empty(BA1->BA1_PLPOR),BA1->BA1_PLPOR,BA3->BA3_PLPOR)			
			
			Else			
				cDados += "000000000"
			EndIf		         
			//119
		    cDados += Iif(!Empty(BA1->BA1_INCANS),dTos(BA1->BA1_INCANS),dtos(BA1->BA1_DATINC))
		    //120
		    cDados += cVinculo
		    //121
		    cDados += cCpt
		    //122
   		    cDados += c122
		    //123
		    cDados += cCnpjTit 
		    //124
		    cDados += cCEINSS
		    //125
		    cDados += cEnd
		    //126
		    cDados += cNum
	        //127
	    	cDados += cComp
	    	//128
	    	cDados += cBairro
	    	//129
	    	cDados += cCidade
	    	//130
	    	cDados += "0"
	    	//131
	    	cDados += cCEP
	    	//132
	    	cDados += Space(20)
		    
	    	R01->(RecLock("R01",.T.))	
	    	R01->DADOS := cDados	    	
	    	R01->(MsUnLock())
	    	
	  	ElseIf cTipo == '2'	 
	  	    cLastMot := ""     
	  	    cMotAlt  := ""
	  	    For nContAlt :=1 To Len(aCamAlt)      
	  	       //здддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Verifica o tipo de alteracao realizado     Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддды
	  	       If aCamAlt[nContAlt][1] == "BA1_CODPLA" 
	  	          cMotAlt := "06"
	  	       ElseIf aCamAlt[nContAlt][1] == "BA1_PLPOR" 
	  	          cMotAlt := "43"  
	  	       Else
	  	          cMotAlt := "51"
	  	       EndIf
	  	       //здддддддддддддддддддддддддддддддддддддддддддддддд©
			   //Ё Se o motivo ja foi utilizado, nao gera a linha Ё
			   //юдддддддддддддддддддддддддддддддддддддддддддддддды
	  	       If !(cMotAlt $ cLastMot)
	  	          cDados := Space(8)
	  		      //203
	  		      cDados += cMotAlt
	  		      //204
			      cDados += SubStr(StrZero(Val(BA1->BA1_CODCCO),12),1,10)
			      //205
			      cDados += SubStr(StrZero(Val(BA1->BA1_CODCCO),12),11,2)
			      //206
			      cDados += substr(alltrim(RetPonto(BA1->BA1_NOMUSR))+Space(70),1,70)
			      //207
			      cDados += dtos(BA1->BA1_DATNAS)
			      //208
			      cDados += iIF(BA1->BA1_SEXO=="1","1","3") 
			      //209
   			      If  ! empty(BA1->BA1_CPFUSR)
	                  cDados += StrZero(Val(BA1->BA1_CPFUSR),11)
	  		      Else  
	  		         If Calc_Idade(dDatRef, BA1->BA1_DATNAS) < 18 .And. BA1->BA1_TIPUSU <> cCodTit 
		                 cDados += "00000000000"
		             Else
		                 If  ! empty(BA1->BA1_CPFMAE)
		                     cDados += StrZero(Val(BA1->BA1_CPFMAE),11)
		                 Else
		                     If  ! empty(BA1->BA1_CPFPRE)
		                         cDados += StrZero(Val(BA1->BA1_CPFPRE),11)
		                     Else
		                        cDados += "00000000000"
		                     Endif
		                 Endif
		             EndIf    
	    	      Endif
	    	      //210
	    	      If cMotAlt == "51"
	    	          cDados += cIdeTit  
	    	      Else
    	    	      cDados += Space(30)
	    	      EndIf    
	    	      //211
	    	      cDados += cPis
	    	      //212
	    	      cDados += substr(alltrim(RetPonto(BA1->BA1_MAE))+Space(70),1,70)
	    	      //213
			      cDados += cCNS
			      //214
			      cDados += cNumRG
			      //215
			      cDados += cOrgRG
		          //216
		          cDados += "000"	    	
		          //217
		          cDados += IIF(BI3->BI3_APOSRG=="1",strzero(val(BI3->BI3_SUSEP),9),Replicate("0",9))
		          //218
   		          cDados += IIF(BI3->BI3_APOSRG=="1",space(20),substr(BI3->BI3_SCPA+space(20),1,20))
		          //219
		          If (BA3->(FieldPos("BA3_PLPOR")) > 0 .AND. !Empty(BA3->BA3_PLPOR)) .OR.;
			         (BA1->(FieldPos("BA1_PLPOR")) > 0 .AND. !Empty(BA1->BA1_PLPOR))
			         cDados +=  IIF(!Empty(BA1->BA1_PLPOR),BA1->BA1_PLPOR,BA3->BA3_PLPOR)			
			      Else			
	  	             cDados += "000000000"
			      EndIf
			      //220
			      cDados += Iif(!Empty(BA1->BA1_INCANS),dTos(BA1->BA1_INCANS),dtos(BA1->BA1_DATINC))
			      //221
			      cDados += cVinculo
			      //222
			      cDados += cCpt
			      //223
			      cDados += "2"
			      //224
			      cDados += cCnpjTit 
			      //225
			      cDados += cCEINSS
			      //226       
			      If cMotAlt $ "51-06-11-12-43" .And. BA3->BA3_TIPOUS <> "1" .And. !Empty(BA1->BA1_MOTTRA) .and. !lAltUsu  // HOUVE UMA TRANSFERENCIA
			          cDados += DtoS(BA1->BA1_DATTRA)
			      ElseIf cMotAlt $ "51-06-11-12-43" .And. BA3->BA3_TIPOUS <> "1" .And.  lAltUsu  // HOUVE UMA ALTERACAO    
				      cDados += aCamAlt[nContAlt,2]
			      Else
			         cDados += "00000000"  
			      EndIf
		          //227
			      cDados += cEnd
		          //228
		          cDados += cNum
	              //229
	    	      cDados += cComp
	    	      //230
	    	      cDados += cBairro
	    	      //231
	    	      cDados += cCidade
	    	      //232
	    	      cDados += "0"
	    	      //233
	    	      cDados += cCEP			
	    	      //234
	    	      cDados += cDatRei
	    	      //235
	    	      cDados += cDatCan
	    	      //236
	    	      cDados += cMotBlo
	    	      //237
			      cDados += Space(20)
			
			      R02->(RecLock("R02",.T.))	
	    	      R02->DADOS := cDados	    	
	    	      R02->(MsUnLock())   
	    	  
	    	      cLastMot += cMotAlt + "/" //Armazena motivo utilizado
	    	   EndIf
            Next 	  
		ElseIf cTipo == '3'	  		    			
			cDados := Space(8)
			//703
	  		If nAtuSib == 1
	  			cDados += "07"	
	  		Else
	  			cDados += cMotBlo
	  		EndIf
	  		
	  		//704
	  		cDados += SubStr(StrZero(Val(BA1->BA1_CODCCO),12),1,10)
	  		//705
	  		cDados += SubStr(StrZero(Val(BA1->BA1_CODCCO),12),11,2)
	  		//706
	  		cDados += dtos(BA1->BA1_DATNAS)
	  		//707
	  		If nAtuSib == 1
	  			cDados += DtoS(BA1->BA1_DATINC)
	  		Else
	  			cDados += cDatBlo
	  		EndIf	  		
	  		//708
	  		If nAtuSib == 1
				if  nDigito <> 1 // enviar matricula sem digito
	        		cDados += PadR(alltrim(BA1->BA1_CODINT+BA1->BA1_CODEMP+BA1->BA1_MATRIC+BA1->BA1_TIPREG),30)	        					
	   			Else	        					
	        		cDados += PadR(alltrim(BA1->BA1_CODINT+BA1->BA1_CODEMP+BA1->BA1_MATRIC+BA1->BA1_TIPREG+BA1->BA1_DIGITO),30)
	      		Endif						    
	  		ElseIf cMotBlo $ "09,07" 	  		
	  			cDados += IIF(Empty(BA1->BA1_TRADES),PadR(alltrim(BA1->BA1_CODINT+BA1->BA1_CODEMP+BA1->BA1_MATRIC+BA1->BA1_TIPREG),30),PadR(BA1->BA1_TRADES,30))			
	  		Else
	  			cDados += Space(30)
	  		EndIf	  		
	  		
	  		R07->(RecLock("R07",.T.))	
	    	R07->DADOS := cDados	    	
	    	R07->(MsUnLock())
	  
  		ElseIf cTipo == '4'
  			cDados := Space(8)
  			//803
	  		cDados += SubStr(StrZero(Val(BA1->BA1_CODCCO),12),1,10)
	  		//804
	  		cDados += SubStr(StrZero(Val(BA1->BA1_CODCCO),12),11,2) 
	  		//805
	  		cDados += cDatCan
	  		//806
	  		cDados += cDatRei
	  		
  			R08->(RecLock("R08",.T.))	
	    	R08->DADOS := cDados	    	
	    	R08->(MsUnLock())
	    	
	    EndIf
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Adiciona o registro do BA1 para atualizar o registro...             Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
        If ascan(aUsuGer,{|x| x[1] == transform(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!")}) == 0
		Aadd(aRegBA1, {BA1->(RECNO()), cTipo, cDatBlo} )
	    cMatAnt := BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC)
        //Monta usuarios para conferencia em tela
		Aadd(aUsuGer, {transform(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!"),;
		  			   BA1->BA1_NOMUSR, cTipo , Iif(!Empty(BA1->BA1_INCANS),dTos(BA1->BA1_INCANS),dtos(BA1->BA1_DATINC)), cDatBlo } ) 
		EndIf
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Log para conferencia de usuarios gerados										   Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If nCriaLog == 1
		   PlsLogFil(transform(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!") +"  "+ ;
		   	substr(alltrim(RetPonto(BA1->BA1_NOMUSR))+Space(30),1,30)+ "   Sim   " + "Cliente enviado",cArqLog)
		Endif
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Acessa proximo registro...                                          Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		BA1->(DbSkip())	
	Enddo
	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Quando nAtuSIB = 1-Sim Gera os usuarios como exclusao e depois como inclusao simultaneamente Ё
	//Ё caso contrario nao pocessa a rotina duas vezes												 Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If nAtuSIB == 1
	    If cIndicador == "1" 	//Inclusao
		    nAtuSIB := 3
		Endif
	    cIndicador := "1" 	//Inclusao
	Else
		Exit
	Endif
Next	
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Caso nao tenha movimentacao, gera linha do tipo 6                   Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If (nQtdRegInc+nQtdRegAlt+nQtdRegExc+nQtdRegCpt+nQtdRegRin) == 0
   cDados := Space(8)
   //603    
   If lTemUsu  
      cDados += "NAO HOUVE ATUALIZACAO DE DADOS BENEFICIARIOS"
   Else
      cDados += "NAO EXISTEM BENEFICIARIOS CADASTRADOS"
   EndIf  
   nQtdRegST ++ //Incrementa qtde de registros sem alteracao
   
   R06->(RecLock("R06",.T.))	
   R06->DADOS := cDados	    	
   R06->(MsUnLock())
EndIf
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha arquivo de trabalho                                           Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//BA1QRY->(DbCloseArea())
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta registro trailler e Cria o arquivo...                         Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
//If (nQtdRegInc+nQtdRegAlt+nQtdRegExc+nQtdRegCpt+nQtdRegRin) > 0
PLSCriaArq()
//Endif	
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualiza registro do usuario...                                     Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
For nCnt := 1 To Len(aRegBA1)
	BA1->(dbGoto(aRegBA1[nCnt, 1]))
	If  ! BA1->(Eof())
		BA1->(Reclock("BA1",.F.))
		BA1->BA1_ENVANS := dDatRef
		If  Empty(BA1->BA1_INCANS)
			BA1->BA1_INCANS := BA1->BA1_DATINC
		Endif
		//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Se nAtuSIB = 1-Sim  nao verifica o BA1_LOCSIB								Ё
		//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	        If  BA1->BA1_LOCSIB $ "6,7,8"
	            If  aRegBA1[nCnt,2] == "3" // exclusao 
				    BA1->BA1_EXCANS := sTod(aRegBA1[nCnt,3])
			    Endif
	        Else        
	            Do Case
	               Case aRegBA1[nCnt,2] $ "1,4" // inclusao
				        BA1->BA1_LOCSIB := "3" // inclusao enviada
				        BA1->BA1_EXCANS := Ctod("")
	               Case aRegBA1[nCnt,2] == "2" // alteracao
		    		    BA1->BA1_LOCSIB := "4" // alteracao enviada
	               Case aRegBA1[nCnt,2] == "3" // exclusao 
				        BA1->BA1_LOCSIB := "5" // exclusao enviada
					    BA1->BA1_EXCANS := sTod(aRegBA1[nCnt,3])
	            EndCase 
	        Endif
		BA1->(msUnlock())
	Else
	    Aadd(aCriticas,{transform(BA1->(BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO),"@R !!!!.!!!!.!!!!!!.!!-!"), "Usuario nao encontrado"} ) 
	Endif
Next

If GetRpoRelease()=="R1.1" 
	If lProcessa
	 	oSelf:SaveLog("Processamento Arquivo SIB Realizado ! ")
	Else 
		//Para incrementar a regua qdo nЦo houver usuarios para processamento
		for nI:=1 to nRegua 
			oSelf:IncRegua1("Processando...")
		Next nI
	Endif
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Exibe tela com usuario para conferencia...   					    Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If Len(aUsuGer) > 0
	PlsCriGen(aUsuGer, aCabecUsuG, "Conferencia das movimentacoes dos usuarios...")
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Exibe tela com inconsistencias encontradas durante o processo...    Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If Len(aCriticas) > 0
	PlsCriGen(aCriticas, aCabec, "Criticas...")
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Exibe mensagem informativa...                                       Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cExp := "Arquivo gerado com sucesso:  " + cFileT + Chr(13)
cExp += chr(13)
cExp += "Registros processados: " + Chr(13)
cExp += Chr(13)
cExp += "Incluidos: "+Str(nQtdRegIT,5)+Chr(13)     
cExp += "Alterados: "+Str(nQtdRegAT,5)+Chr(13)    
cExp += "Excluidos: "+Str(nQtdRegET,5)+Chr(13) 
cExp += "ReincluМdos: "+Str(nQtdRegRin,5)+Chr(13) 
cExp += chr(13)
cExp += "Inicio:   " + hHorIni + "      Fim:   " + time()
msgalert(cExp,"Informativo")
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fecha arquivo de trabalho e eclui o arquivo...                      Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Dados->(DbCloseArea())     
DbSelectArea("BT5")       
Ferase(cTrb)
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Atualiza proximo numero do arquivo a ser gerado                     Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
DbSelectArea("SX1")
DbSetOrder(1)
If  SX1->(msSeek(cPerg+Space(len(SX1->X1_GRUPO)-len(cPerg))+"07"))
    If  SX1->(RecLock("SX1",.F.))
        SX1->X1_CNT01 := cSeqArq //strzero(val(alltrim(SX1->X1_CNT01))+1,7)
        SX1->(msUnLock())
    Endif
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao...                                                    Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё AcerCep Ё Autor Ё Tulio Cesar            Ё Data Ё 02.10.00 Ё╠╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Exportacao de dados para o Ministerio da Saude.            Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Static Function AcerCep(cCep)

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Corrige campos...                                                   Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cRet  := StrTran(cCep,"-","") 
cRet  := StrTran(cCep,".","")
cCep  := AllTrim(Str(Val(cRet)))
nLen  := Len(cCep)
If  nLen < 8
	nRes := 8-nLen
	cRes := Replicate("0",nRes)
	cRet := cCep+cRes
	cCep := cRet
Endif
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao...                                                    Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(cCep)
  
/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё RetPontoЁ Autor Ё Tulio Cesar            Ё Data Ё 02.10.00 Ё╠╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Retina pontos e outros caracteres invalidos da expressao.  Ё╠╠╠
╠╠юддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Static Function RetPonto(cExp)

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Corrige campos...                                                   Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cExp := StrTran(cExp,"-"," ")
cExp := StrTran(cExp,"."," ") 
cExp := StrTran(cExp,","," ") 
cExp := StrTran(cExp,"("," ") 
cExp := StrTran(cExp,")"," ") 
cExp := StrTran(cExp,"/"," ") 
cExp := StrTran(cExp,"\"," ") 
cExp := StrTran(cExp,":"," ") 
cExp := StrTran(cExp,Chr(166)," ")
cExp := StrTran(cExp,Chr(167)," ")
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao...                                                    Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return(cExp)

Static Function VerifAns(cNivel,cMotBlo)

Local lRet
Local cCod

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Verifica se um bloqueio em determinado Nivel com certo Motivo       Ё
//Ё Interessa para a ANS												Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
lRet := .F.
cCod := ""
// Verifica Nivel do Desbloqueio
do case 
	case cNivel == 'U' // Nivel de Usuario
    	If BG3->(msSeek(xFilial("BG3")+cMotBlo))
    		If ! empty(BG3->BG3_BLQANS)
				lRet := .T.
				cCod := StrZero(Val(BG3->BG3_BLQANS),2)
			Endif	
    	Endif
	case cNivel == 'F' // Nivel de Familia
    	If BG1->(msSeek(xFilial("BG1")+cMotBlo))
    		If ! empty(BG1->BG1_BLQANS)
				lRet := .T.
				cCod := StrZero(Val(BG1->BG1_BLQANS),2)
			Endif	
    	Endif
	case cNivel == 'S' // Nivel de Sub-Contrato
    	If BQU->(msSeek(xFilial("BQU")+cMotBlo))
    		If ! empty(BQU->BQU_BLQANS)
				lRet := .T.
				cCod := StrZero(Val(BQU->BQU_BLQANS),2)
			Endif	
    	Endif
endcase

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Se bloqueio = "01" e contrato PJ, transforma em bloqueio "03",      Ё
//Ё que eh o bloqueio para PJ                                           Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
If  cCod == "01" .and. ;
    BA3->BA3_TIPOUS <> "1"  
    cCod := "03"
Endif

Return({lRet,cCod})

Static Function ReguaA780()
Local cBa1               
Local cSql

	cBa1 := RetSQLName("BA1")
	MsProcTxt( "Preparando Ambiente..." ) 
    //здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
    //Ё Seleciona registros para processamento ...                               Ё
    //юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
    cSql  := " SELECT COUNT(*) QTD "
    cSql  += " FROM " + cBA1
    cSql  += " WHERE BA1_FILIAL = '" + xFilial("BA1") + "' AND "
// H1     cSql  +=       " BA1_CODINT =  '" + cCodInt       + "' AND "
// H1     cSql  +=       " BA1_CODEMP >= '" + cEmpDe        + "' AND "
// H1     cSql  +=       " BA1_CODEMP <= '" + cEmpAte       + "' AND "
// H1     cSql  +=       " BA1_OPEORI =  '" + cCodInt       + "' AND "
// H1     cSql  +=       " BA1_INFANS <> '0' AND "
    cSql  += cBa1 + ".D_E_L_E_T_ <> '*' "
    PLSQuery(cSql,"BA1REG")

	nRegua := BA1REG->QTD

	//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
	//Ё Log para conferencia de usuarios gerados										   Ё
	//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
	If nCriaLog == 1
	   PlsLogFil(" Query Qtde de retorno : " + str(nRegua),cArqLog)
	Endif
	
	BA1REG->(DbCloseArea())
	DbSelectArea("BT5")

Return

/*
эээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠иммммммммммяммммммммммкмммммммяммммммммммммммммммммкммммммяммммммммммммм╩╠╠
╠╠╨Programa  ЁPLSA780   ╨Autor  ЁMicrosiga           ╨ Data Ё  04/07/05   ╨╠╠
╠╠лммммммммммьммммммммммймммммммоммммммммммммммммммммйммммммоммммммммммммм╧╠╠
╠╠╨Desc.     Ё                                                            ╨╠╠
╠╠╨          Ё                                                            ╨╠╠
╠╠лммммммммммьмммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╧╠╠
╠╠╨Uso       Ё AP                                                         ╨╠╠
╠╠хммммммммммомммммммммммммммммммммммммммммммммммммммммммммммммммммммммммм╪╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
*/ 
Static Function PL780INC(dDatDe,dDatAte,cTipo,cDatBlo)

LOCAL lRet := .F.

If cTipo == '1' // inclusao

//  apenas para resolver o problema em 10/05/2005 para botucatu
//  AGS - 09/06/2005 - comentei as linhas abaixo para voltar ao normal
//  If  plsintpad() == "0024"
//	    If  dtos(BA1->BA1_DATINC) < dtos(dDatDe)
//          Return(lRet)
//      Endif
//  Endif

	If (dtos(BA1->BA1_INCANS) >= dtos(dDatDe)  .and. ;
		dtos(BA1->BA1_INCANS) <= dtos(dDatAte)) .or. ;
	   (dtos(BA1->BA1_DATINC) >= dtos(dDatDe)  .and. ;
		dtos(BA1->BA1_DATINC) <= dtos(dDatAte)) .or. ;
	   (dtos(BA1->BA1_DATTRA) >= dtos(dDatDe)  .and. ;
		dtos(BA1->BA1_DATTRA) <= dtos(dDatAte)) 
		
		If dtos(BA1->BA1_DATINC) <= dtos(dDatAte)
			lRet := .T.
		Endif		

	Endif

Elseif cTipo == '2' // exclusao
	If  ! Empty(BA1->BA1_EXCANS)
		If (dtos(BA1->BA1_EXCANS) >= dtos(dDatDe) .and. ;
			dtos(BA1->BA1_EXCANS) <= dtos(dDatAte))
			lRet := .T.
		Endif
// AGS - 09/06/2005 - comentei as linhas abaixo e inclui as linhas acima
//      Else
//			If !Empty(BA1->BA1_INCANS)
//				If (dtos(BA1->BA1_INCANS) >= dtos(dDatDe) .and. ;
//					dtos(BA1->BA1_INCANS) <= dtos(dDatAte))
//					lRet := .T.
//				Endif
//			Else
//				If (dtos(BA1->BA1_DATINC) >= dtos(dDatDe) .and. ;
//					dtos(BA1->BA1_DATINC) <= dtos(dDatAte)) .or. ;
//					(dtos(BA1->BA1_DATTRA) >= dtos(dDatDe) .and. ;
//					dtos(BA1->BA1_DATTRA) <= dtos(dDatAte))
//					lRet := .T.
//				Endif
//			Endif
//		Endif
	Else
		If (cDatBlo >= dtos(dDatDe) .and. ;
		    cDatBlo <= dtos(dDatAte))    //.or. ;
//		   (dtos(BA1->BA1_DATTRA) >= dtos(dDatDe) .and. ;
//			dtos(BA1->BA1_DATTRA) <= dtos(dDatAte))
			lRet := .T.
		Endif				
	Endif			
Endif

Return(lRet)

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠зддддддддддбдддддддддбдддддддбддддддддддддддддддддддддбддддддбдддддддддд©╠╠╠
╠╠ЁFuncao    Ё PL780TITЁ Autor Ё Angelo Sperandio       Ё Data Ё 09.05.05 Ё╠╠╠
╠╠цддддддддддедддддддддадддддддаддддддддддддддддддддддддаддддддадддддддддд╢╠╠╠
╠╠ЁDescricao Ё Busca o usuario titular da familia                         Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠ЁSintaxe   Ё PL780TIT(cCodInt,cCodEmp,cMatric)                          Ё╠╠╠
╠╠цддддддддддедддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠Ё Uso      Ё Advanced Protheus                                          Ё╠╠╠
╠╠цддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд╢╠╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
ъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъъ
/*/

Function PL780TIT(cCodInt,cCodEmp,cMatric)

//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Local nPosBA1
Local nIndBA1
Local cIdeTit := ""
Local lRet    := .F.
Local cCodTit   := GetNewPar("MV_PLCDTIT","T")
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Salva posicao do BA1                                                     Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
nPosBA1 := BA1->(RecNo())
nIndBA1 := BA1->(IndexOrd())
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Acessa BA1                                                               Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA1->(dbSetOrder(2))
BA1->(msSeek(xFilial("BA1")+cCodInt+cCodEmp+cMatric))
While ! BA1->(eof()) .and. BA1->BA1_FILIAL+BA1->BA1_CODINT+BA1->BA1_CODEMP+BA1->BA1_MATRIC == ;
                            xFilial("BA1")+cCodInt+cCodEmp+cMatric
   If  BA1->BA1_TIPUSU == cCodTit
       lRet    := .T.
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Qdo for excluir os usuarios na matricula antiga e incluir na nova            Ё
		//Ё o sistema pega na inclusao a matric nova siga e na exclusao pega mat antiga  Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		If nAtuSIB == 1	.and. cIndicador == "1" 	//Inclusao // PEGA A MATRIC ATUAL SIGA
			cIdeTit := BA1->(BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)
        Else
		//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
		//Ё Quando nUsrMatAnt = 1-Sim usa a matricula antiga e = 2-Nao usa a matricula atual Ё
		//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
		   If nUsrMatAnt == 1 
		   	   If  ! Empty(BA1->BA1_MATANT)
		        	cIdeTit := BA1->BA1_MATANT
			   Else
		           cIdeTit := BA1->(BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)
			   Endif			     
		   Else
			   cIdeTit := BA1->(BA1_FILIAL+BA1_CODINT+BA1_CODEMP+BA1_MATRIC+BA1_TIPREG+BA1_DIGITO)			
           Endif	
       Endif    
       Exit
   Endif
   
   BA1->(dbSkip())                            
EndDo
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Restaura posicao do BA1                                                  Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
BA1->(dbGoTo(nPosBA1))
BA1->(dbSetOrder(nIndBA1))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Fim da funcao                                                            Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Return({lRet,cIdeTit})

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё PLSCriaCabЁ Autor Ё Helio F. R. Lecchi   Ё Data Ё 23.03.06 Ё╠╠
╠╠цдддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Cria Cabecalho do arquivo texto                            Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/

Static Function PLSCriaCab()

//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Inicializa variaveis                                                Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cDatGer := dtos(dDataBase)
cHorGer := SUBSTR(TIME(), 1, 2) + SUBSTR(TIME(), 4, 2) + SUBSTR(TIME(), 7, 2)
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Monta campos do registro Header...                                  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSeq	:= "0000001"
cResto  := ""
cResto  += "BENEF"
cResto  += cDatGer
cResto  += cSusep
cResto  += cCGC
cResto  += cSeqArq
cResto  += space(03)
cResto  += "O"
cResto  += cHorGer
cResto  += space(1)
cResto  += space(266)
cResto  += space(49)
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Grava registro Header...                                            Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
Dados->(DbAppend())
//Dados->SEQUENC := cSeq
Dados->TIPO    := "0"
Dados->RESTO   := cResto
Dados->(MsUnLock())

Return

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё PLSCriaArqЁ Autor Ё Helio F. R. Lecchi   Ё Data Ё 23.03.06 Ё╠╠
╠╠цдддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Cria o arquivo texto                                       Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/

Static Function PLSCriaArq()

Local nHdl
LOCAL aStrur00 := {}
LOCAL aStrur09 := {}
LOCAL cDados   := ""
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria arquivo temporario R00				                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aadd(aStruR00,{"Chave","C",008,0})
aadd(aStruR00,{"DADOS" ,"C",88,0})

cNomArq	 := CriaTrab( aStruR00, .T. )
DbUseArea(.T.,,cNomArq,"R00",.T.)
R00->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
DbSelectArea("R00")
R00->(DbSetorder(1))
//здддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Cria arquivo temporario R09				                                 Ё
//юдддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
aadd(aStruR09,{"Chave","C",008,0})
aadd(aStruR09,{"DADOS" ,"C",78,0})

cNomArq	 := CriaTrab( aStruR09, .T. )
DbUseArea(.T.,,cNomArq,"R09",.T.)
R09->(DbCreateInd(cNomArq, "Chave",{|| Chave }))
DbSelectArea("R09")
R09->(DbSetorder(1))
//Totaliza Variaveis
nQtdRegIT += R01->(RecCount())
nQtdRegAT += R02->(RecCount())
nQtdRegET += R07->(RecCount())
nQtdRegCT += nQtdRegCpt
nQtdRegRT += R08->(RecCount())

//Carrega R00
cDados := Space(13)
//004
cDados += dToS(dDatRef)
//005
cDados += cSusep
//006
cDados += cCgc
//007
cDados += cSeqArq
//008
cDados += Space(4)
//009
cDados += SUBSTR(hHorIniA, 1, 2)+SUBSTR(hHorIniA, 4, 2)+SUBSTR(hHorIniA,7,2)
//009
cDados += Space(30)
R00->(RecLock("R00",.T.))	
R00->DADOS := cDados	    	
R00->(MsUnLock())
//Carrega R09
cDados := Space(8)
//903
cDados += Strzero(nQtdRegIT,7)
//904
cDados += Strzero(nQtdRegAT,7)
//905
cDados += Strzero(nQtdRegST,7)
//906
cDados += Strzero(nQtdRegET,7)
//907
cDados += Strzero(nQtdRegRT,7)
//908
cDados += Space(35)
R09->(RecLock("R09",.T.))	
R09->DADOS := cDados	    	
R09->(MsUnLock())
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё Gera arquivo texto                                                  Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cDir  := alltrim(cDir)
If  len(cDir) > 0 .and. ;
    right(cDir,1) <> "\"
    cDir += "\"
Endif    
cFile := Left(cSusep,06)+dToS(dDatRef)+SUBSTR(hHorIniA, 1, 2)+SUBSTR(hHorIniA, 4, 2)+SUBSTR(hHorIniA,7,2)+".SIB"

R01->(DbGoTop())
R02->(DbGoTop())
R06->(DbGoTop())
R07->(DbGoTop())
R08->(DbGoTop())

PlsPTU(PadR("SIB", 6),cFile,cDir,.F.)

If !File(cDir+"RENAME.BAT")
  	If (nHdl := FCreate(cDir+"RENAME.BAT",0)) == -1
		 Return
	EndIf
Else
	If (nHdl := FOpen(cDir+"RENAME.BAT",2)) == -1
   		Return
	EndIf
EndIf
FWrite(nHdl,"MOVE " + cDir+cFile + " " + cDir+cFile)
FClose(nHdl)

winexec(cDir+"RENAME.BAT")


R00->(dbCloseArea())
R01->(dbCloseArea())
R02->(dbCloseArea())
R06->(dbCloseArea())
R07->(dbCloseArea())
R08->(dbCloseArea())
R09->(dbCloseArea())
//зддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддд©
//Ё soma 1 na sequencia do arquivo 										Ё
//юддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды
cSeqArq := StrZero(val(cSeqArq)+1,7)

Return

/*/
ээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээээ
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
╠╠здддддддддддбдддддддддддбдддддддбддддддддддддддддддддддбддддддбдддддддддд©╠╠
╠╠ЁPrograma   Ё CriaSX1   Ё Autor Ё Angelo Sperandio     Ё Data Ё 03.02.05 Ё╠╠
╠╠цдддддддддддедддддддддддадддддддаддддддддддддддддддддддаддддддадддддддддд╢╠╠
╠╠ЁDescricao  Ё Atualiza SX1                                               Ё╠╠
╠╠юдддддддддддадддддддддддддддддддддддддддддддддддддддддддддддддддддддддддды╠╠
╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠╠
/*/

Static Function CriaSX1()

Local aRegs	:=	{}

//Verifica versao e corrige o pergunte
If  SX1->(msSeek(cPerg+"    08"))
	If SubStr(Alltrim(SX1->X1_PERGUNT),1,9) == "Considera" 
		   If SX1->(msSeek(cPerg+"    13"))	
	           SX1->(RecLock("SX1",.F.))
    	       SX1->(dbDelete())
        	   SX1->(msUnLock())
           Endif
		   If SX1->(msSeek(cPerg+"    12"))	
	           SX1->(RecLock("SX1",.F.))
    	       SX1->(dbDelete())
        	   SX1->(msUnLock())
           Endif
    Endif
Endif
If PlsGetVersao() >= 8
	If  SX1->(msSeek(cPerg+"    01"))
		If Alltrim(SX1->X1_F3) == "B89" 
			   If SX1->(msSeek(cPerg+"    13"))	
		           SX1->(RecLock("SX1",.F.))
	    	       SX1->(dbDelete())
	        	   SX1->(msUnLock())
	           Endif
			   If SX1->(msSeek(cPerg+"    12"))	
		           SX1->(RecLock("SX1",.F.))
	    	       SX1->(dbDelete())
	        	   SX1->(msUnLock())
	           Endif
	    Endif
	Endif
Endif

If  ! SX1->(msSeek(cPerg+"    12"))
    While .T.
       If  SX1->(msSeek(cPerg))
           SX1->(RecLock("SX1",.F.))
           SX1->(dbDelete())
           SX1->(msUnLock())
       Else
           Exit
       Endif
    Enddo
Endif

aadd(aRegs,{cPerg,"01","Operadora"          ,"","","mv_ch1","C", 4,0,0,"G","","mv_par01",""       ,"","","","",""       ,"","","","",""         ,"","","","",""       ,"","","","","","","","",IIf(PlsGetVersao() >= 8,"B89PLS","B89"),""})
aadd(aRegs,{cPerg,"02","Grupo/Empresa De"   ,"","","mv_ch2","C", 4,0,0,"G","","mv_par02",""       ,"","","","",""       ,"","","","",""         ,"","","","",""       ,"","","","","","","","",IIf(PlsGetVersao() >= 8,"B7APLS","B7A"),""})
aadd(aRegs,{cPerg,"03","Grupo/Empresa Ate"  ,"","","mv_ch3","C", 4,0,0,"G","","mv_par03",""       ,"","","","",""       ,"","","","",""         ,"","","","",""       ,"","","","","","","","",IIf(PlsGetVersao() >= 8,"B7APLS","B7A"),""})
aadd(aRegs,{cPerg,"04","Data Referencia"    ,"","","mv_ch4","D", 8,0,0,"G","","mv_par04",""       ,"","","","",""       ,"","","","",""         ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"05","Movimento De"       ,"","","mv_ch5","D", 8,0,0,"G","","mv_par05",""       ,"","","","",""       ,"","","","",""         ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"06","Movimento Ate"      ,"","","mv_ch6","D", 8,0,0,"G","","mv_par06",""       ,"","","","",""       ,"","","","",""         ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"07","Numero Seq Arquivo" ,"","","mv_ch7","C", 7,0,0,"G","","mv_par07",""       ,"","","","",""       ,"","","","",""         ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"08","Envia Mat c/ Digito","","","mv_ch8","N", 1,0,0,"C","","mv_par08","Sim"    ,"","","","","Nao"    ,"","","","",""         ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"09","Diretorio"          ,"","","mv_ch9","C",30,0,0,"G","","mv_par09",""       ,"","","","",""       ,"","","","",""         ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"10","Atualiza SIB"       ,"","","mv_cha","N", 1,0,0,"C","","mv_par10","Sim"    ,"","","","","Nao"    ,"","","","",""         ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"11","Usar Matric. Antiga","","","mv_chb","N", 1,0,0,"C","","mv_par11","Sim"    ,"","","","","Nao"    ,"","","","",""         ,"","","","",""       ,"","","","","","","","",""   ,""})
aadd(aRegs,{cPerg,"12","Gerar arquivo LOG  ","","","mv_chc","N", 1,0,0,"C","","mv_par12","Sim"    ,"","","","","Nao"    ,"","","","",""         ,"","","","",""       ,"","","","","","","","",""   ,""})
PlsVldPerg( aRegs )
    
Return
