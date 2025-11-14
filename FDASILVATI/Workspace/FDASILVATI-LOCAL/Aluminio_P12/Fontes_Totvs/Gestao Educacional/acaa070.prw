#Include "Protheus.ch"   
#Include "Acaa070.ch"                                                                     
#Include "MsOle.ch"                                           
                                                                 
// Definicao das posicoes do array de retorno da funcao ACRetFaseValidPerg
#define DEF_FASE 	1
#define DEF_DTFASE  2
#define DEF_LOCAL   3
#define DEF_CODPRE  4        
#define DEF_ANDAR   5
#define DEF_SALA    6
#define DEF_HIFASE  8
#define DEF_HFFASE  9

#define DEF_DATA    1
#define DEF_HORADE  2
#define DEF_HORAATE 3
#define DEF_ITEM	 4
Static aPrefixo  := {} 
Static nLoc      := 0				// Contador de locais para prova



/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAcaa070   บAutor  ณAndre Veiga         บ Data ณ  06/11/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณControle das inscricoes dos candidatos que participarao do  บฑฑ
ฑฑบ          ณprocesso seletivo, inclusive candidatos para cursos de      บฑฑ
ฑฑบ          ณextensao.                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGenerico                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/

Function Acaa070()
Local cArquivo  := ""
Local cChave    := ""
Local cFor		:= ""
Local nIndex	:= ""
Local aPeFil    := {}

Local aCores 		:= {{"JA1_STATUS == '01'", "BR_AMARELO"},;	   		// Aprovado no vestibular
						{"JA1_STATUS == '02'", "BR_PRETO"},;			// Nao aprovado no vestibular
						{"JA1_STATUS == '03'", "BR_VERDE"},; 			// Inscri็ใo paga
						{"JA1_STATUS == '04'", "BR_AZUL"},; 			// Inscri็ใo free(nใo precisa efetuar pgto)
						{"JA1_STATUS == '05'", "BR_VERMELHO"},; 		// Inscri็ใo nใo paga.
						{"JA1_STATUS == '06'", "BR_LARANJA"},; 	     	// Inscri็ใo free nใo confirmada.
						{"JA1_STATUS == '07'", "BR_PINK"},; 			// Treineiro aprovado
						{"JA1_STATUS == '08'", "BR_CINZA"},; 			// Aprovado para a pr๓xima fase
						{"JA1_STATUS == '09'", "BR_MARRON"},; 			// Lista de espera
						{"JA1_STATUS == '10'", "BR_BRANCO"},; 			// Dados incompletos
						{"JA1_STATUS == '11'", "BR_PRETO"}}             // Candidato desclassificado.


Private lExistJDP := TCCanOpen(RetSqlName("JDP"))
Private lExistJH9 := TCCanOpen(RetSqlName("JH9"))
Private lExistJDM := TCCanOpen(RetSqlName("JDM"))
Private lExistJEM := TCCanOpen(RetSqlName("JEM"))
Private lAgenda	 := ACUPD32()

Private aHeader 	:= {}
Private aCols 		:= {}
Private aColsF1		:= {}
Private aColsF2		:= {}
Private aColsF3		:= {}
Private aColsF4		:= {}
Private aHeaderF1	:= {}
Private aHeaderF2	:= {}
Private aHeaderF3	:= {}
Private aHeaderF4	:= {}
Private aRotina     := MenuDef() //Implementa menu funcional
Private cCadastro 	:= STR0013		// Candidatos
Private cFase 	    := AllTrim(Posicione("SX5",1,xFilial("SX5") + "F6","X5_CHAVE"))
Private oGetF1
Private oGetF2
Private oGetF3
Private oGetF4
Private oFolder
Private oEnch

Private nLinhaF1	:= 1
Private nLinhaF2	:= 1
Private nLinhaF3	:= 1
Private nLinhaF4	:= 1
Private nEstou 		:= 1

Private lRefresh
Private lVisual
Private lInclui
Private lAltera
Private lExclui
Private lConfFree	:= .F.                         
Private lMarcado    := .F.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณRealiza a Validacao da chave de acesso ao modulo do GE na versao 11ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
ACAA999()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAjuste do dicionario de dados         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AjustaSX()
    
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPonto de Entrada Ac070Fil permite filtrar os dados apresentados na mBrowseณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if ExistBlock('Ac070Fil')
	aPeFil := ExecBlock("Ac070Fil",.F., .F., {SM0->M0_CODIGO,SM0->M0_CODFIL,__cUserId,cUserName})
	
	dbSelectArea("JA1")
	cArquivo := CriaTrab(,.F.)
	cChave 	 := alltrim(aPeFil[1])
	cFor 	 := alltrim(aPeFil[2])
	IndRegua("JA1",cArquivo,cChave,,cFor)
	dbSelectArea("JA1")
	nIndex 	 := RetIndex("JA1")
	dbSetOrder(nIndex+1)
	
	//Exibe a mBrowse
	mBrowse( 6, 1,22,75,"JA1",,,,,,aCores,,,,,.F. )
	
	//Exclui os arquivos do indice temporario
	dbSelectArea("JA1")
	RetIndex("JA1")
	FErase(cArquivo+OrdBagExt())
else
	ACmBrowse( 6, 1,22,75,"JA1",,,,,,aCores,, )
endif	


Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAca070Inc บAutor  ณAndre Veiga         บ Data ณ  08/11/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณInclusใo de candidatos                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณAca070Inc( ExpC1, ExpN1, ExpN2 )                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1: Alias do cabecalho do pedido de venda                บฑฑ
ฑฑบ          ณExpN1: Recno do cabecalho do pedido de venda                บฑฑ
ฑฑบ          ณExpN2: Opcao do arotina                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa070                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Aca070Inc(cAlias,nReg,nOpc)
Static cNumBol	:= ""	// No. do boleto do cadastro de locais x faixa de inscricao.
Local cArqTRB	:= ""
Local nX 		:= 0
Local nOpca		:= 0
Local aSizeAut 	:= MsAdvSize()
Local aObjects	:= {}
Local aInfo 	:= {}
Local aPosObj	:= {}
Local aTitles 	:= {}
Local aButtons 	:= {}
Local lAC070BUT := ExistBlock("AC070BUT") //Variavel logica que verifica se o ponto de entrada "ACO70BUT" existe.
Local aDadosJA1 := {}
Local aDadosJAX := {}
Local aDadosJAQ := {}
Local aDadosJDP := {}
Local aDadosJH9 := {}
Local aListColumns := {}
Local aTitulo 	:= {}
Local aAreaSXA	:= SXA->(GetArea())
Local nPosCodCur:= 0
Local cQuery 	:= ""
Local lDeleta	:= .F.
Local bOk
Local bCancel
Local oList
Local cCliente 	:= GetMv("MV_CLICAND")
Local cCodIns   := ""
Local aArea
// Cria arquivo de Trabalho para a tabela JBY
Local aCampoTRB :=	{ { "TRB_OK"  , "C", 2, 0 },; 
					  { "TRB_DTFASE", "D", 8, 0 },; 
					  { "TRB_HRDE", "C" , TamSX3("JAI_HRNDE")[1], 0 },;
					  { "TRB_HRATE", "C", TamSX3("JAI_HRNATE")[1], 0 },;
					  { "TRB_ITEM", "C" , TamSX3("JAI_ITEM")[1], 0 } } // Para o caso de provas no mesmo dia e horแrios diferentes
					   					

Local nSaveSX8 := GetSX8Len()

Private aTela[0][0],aGets[0]
Private lLocRes	:= .F.	// Utilizada na inclusao no X3_WHEN do campo JA1_LOCINS
Private cMarca  := GetMark()
Private aLugar  := { "", "", "", "" }

Private aTitPg2 := {}    // incluido por carlos queiroz para validar se existe titulo jah incluido na rotina Dados Basicos do Candidato.
Private oDlgCandidato

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInicializa a variavel de controle WHEN do campo JA1_LOCALณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
lMarcado := .F.

aAdd( aTitles, STR0015 ) // "Op็๕es de Curso"
aAdd( aTitles, STR0016 )	// "Formas de Comunica็ใo"

If lExistJDP
	aAdd( aTitles, STR0085 ) //"ENEM"
Endif

If lExistJH9
	aAdd( aTitles, STR0086 ) //"Hist๓rico Escolar"
Endif

if nOpc <> 3
	aAdd( aTitles, STR0022 )  	// "Financeiro"
endif

lVisual 	:= (nOpc == 2)
lInclui		:= (nOpc == 3)
lAltera		:= (nOpc == 4)
lExclui 	:= (nOpc == 5)
lConfFree	:= .F.
nEstou 		:= 1

if laltera .or. lExclui
	if !SoftLock("JA1") // bloqueia o registro nas rotinas de alteracao e exclusao
		Return
	endif
End if

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria o Arquivo de Trabalho que tera as datas de realizacao de prova.     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cArqTRB := CriaTrab(aCampoTRB, .T.)

dbUseArea(.T.,,cArqTRB,"TRB",.f.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Cria Indice 1 do Arquivo de Trabalho com as datas de prova para o candidato ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cInd1TRB := CriaTrab(Nil, .F.)

IndRegua("TRB",cInd1TRB,"DTOS(TRB_DTFASE) + TRB_ITEM",,,STR0057)  //"Gerando arquivo de trabalho..."

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Abre os indices do Arquivo de Trabalho.                                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("TRB")
dbSetIndex(cInd1TRB + OrdBagExt())

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDeve existir um cliente cadastrado no SA1 e seu codigo indicado ณ
//ณno parametro MV_CLICAND. Sera para gerar o SE1.                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If !lVisual
	
	SA1->(dbSetOrder(1))
	
	If !SA1->(dbSeek(xFilial("SA1")+cCliente))
		Help(" ",1,"ACAA070_01")	// "O cliente deverแ estar cadastrado
		TRB->(dbCloseArea())
		Return
	Endif
	
	If !lInclui
		
		dbSelectArea("JA6")
		dbSetOrder(1)
		
		dbSeek(xFilial("JA6")+JA1->JA1_PROSEL)
		
		If !Empty(JA6->JA6_STATUS)
			if lExclui .and. ! JA1->JA1_STATUS $ "05;06"
				Help(" ",1,"ACAA070_09")	// "Gabarito ja processado para este candidato"
				TRB->(dbCloseArea())
				Return
			EndIf
		EndIf
		
	EndIf
	
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInicializacao das variaveis para o gerenciamento das getdados ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aHeader 	:= {}
aCols 		:= {}
aColsF1		:= {}
aColsF2		:= {}
aColsF3		:= {}
aColsF4		:= {}
aHeaderF1	:= {}
aHeaderF2	:= {}
aHeaderF3	:= {}
aHeaderF4	:= {}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCarrega definicoes de objetos para calculo automatico         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aAdd( aObjects, { 200, 200, .T., .T. })
aAdd( aObjects, { 130, 130, .T., .T. })

aInfo := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects, .T. )


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAlimenta as variaveis de memoria da enchoice                ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SX3")
dbSetOrder(1)
dbSeek("JA1")
While !Eof() .And. (X3_ARQUIVO == "JA1")
	If X3Uso(SX3->X3_USADO) .And. (cNivel >= SX3->X3_NIVEL)
		If lInclui
			if AllTrim(SX3->X3_CAMPO) == "JA1_CODINS" // tratamento para respeitar o codigo de incri็ใo
				cCodIns := CriaVar("JA1_CODINS")
				M->&(SX3->X3_CAMPO) := cCodIns
			else
				M->&(SX3->X3_CAMPO) := CriaVar(SX3->X3_CAMPO)
			endif
			aAdd(aDadosJA1, { SX3->X3_CAMPO,if(alltrim(SX3->X3_CAMPO) == "JA1_CODINS", cCodIns,CriaVar(SX3->X3_CAMPO)), SX3->X3_CONTEXT } )
		Else
			dbSelectArea("JA1")
			If Alltrim(SX3->X3_CAMPO) == "JA1_DESCPR"
				M->&(SX3->X3_CAMPO) := Posicione("JA6",1,xFilial("JA6")+JA1->JA1_PROSEL,"JA6_DESC")
			ElseIf Alltrim(SX3->X3_CAMPO) == "JA1_DCAMPU"
				M->&(SX3->X3_CAMPO) := Posicione("JA3",1,xFilial("JA3")+JA1->JA1_CAMPUS,"JA3_DESLOC")
			ElseIf Alltrim(SX3->X3_CAMPO) == "JA1_DLOCIN"
				M->&(SX3->X3_CAMPO) := Posicione("JA3",1,xFilial("JA3")+JA1->JA1_LOCINS,"JA3_DESLOC")
			ElseIf Alltrim(SX3->X3_CAMPO) == "JA1_DLOCAL"
				M->&(SX3->X3_CAMPO) := Posicione("JA3",1,xFilial("JA3")+JA1->JA1_LOCAL,"JA3_DESLOC")
			ElseIf Alltrim(SX3->X3_CAMPO) == "JA1_DSALA"
				M->&(SX3->X3_CAMPO) := Posicione("JA5",1,xFilial("JA5")+JA1->JA1_LOCAL+JA1->JA1_CODPRE+JA1->JA1_CODAND+JA1->JA1_CODSAL,"JA5_DESCSA")
			ElseIf Alltrim(SX3->X3_CAMPO) == "JA1_DACAO"
				iF lExistJEM
					M->&(SX3->X3_CAMPO) := Posicione("JEM",1,xFilial("JEM")+JA1->JA1_ACAO,"JEM_DESC")
				Else
					M->&(SX3->X3_CAMPO) := ""
				endif
			Else
				M->&(SX3->X3_CAMPO) := FieldGet( FieldPos(SX3->X3_CAMPO) )
			Endif
			aAdd(aDadosJA1, { SX3->X3_CAMPO, FieldGet( FieldPos(SX3->X3_CAMPO) ), SX3->X3_CONTEXT } )
			dbSelectArea("SX3")
		Endif
	Endif
	dbSkip()
Enddo

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAlimenta o aCols e aHeader do Folder de "Opcoes de Curso"   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SX3")
dbSeek("JAX")
While !Eof() .And. (X3_ARQUIVO == "JAX")
	If !(Alltrim(X3_CAMPO) $ "JAX_CODCAN^JAX_DESCAN^JAX_CODPRO") .And. (X3Uso(X3_USADO)) .And. (cNivel >= X3_NIVEL)
		aAdd( aHeaderF1, {	Alltrim(X3Titulo()),;
		X3_CAMPO,;
		X3_PICTURE,;
		X3_TAMANHO,;
		X3_DECIMAL,;
		X3_VALID,;
		X3_USADO,;
		X3_TIPO,;
		X3_ARQUIVO } )
		
		aAdd( aDadosJAX, { X3_CAMPO, X3_CONTEXT } )
	Endif
	dbSkip()
Enddo

dbSelectArea("JAX")
dbSetOrder(1)
If !lInclui
	dbSeek(xFilial("JAX")+M->JA1_CODINS)
	While !Eof() .And. xFilial("JAX")+M->JA1_CODINS == JAX->JAX_FILIAL+JAX->JAX_CODCAN
		aAdd( aColsF1, Array(Len(aHeaderF1)+1))
		For nX := 1 to Len(aColsF1[1])-1
			If Alltrim(aDadosJAX[nX][1]) == "JAX_DCURSO"
				aColsF1[Len(aColsF1)][nX] := Posicione("JAH",1,xFilial("JAH")+JAX->JAX_CODCUR,"JAH_DESC")
			ElseIf Alltrim(aDadosJAX[nX][1]) == "JAX_ANOLET"
				aColsF1[Len(aColsF1)][nX] := AC070GTANO(JAX->JAX_CODCUR,M->JA1_PROSEL)
			ElseIf Alltrim(aDadosJAX[nX][1]) == "JAX_DTURNO"
				aColsF1[Len(aColsF1)][nX] := Tabela('F5',Posicione("JAH",1,xFilial("JAH")+JAX->JAX_CODCUR,"JAH_TURNO"),.F.)
			ElseIf Alltrim(aDadosJAX[nX][1]) == "JAX_UNIDAD"
				aColsF1[Len(aColsF1)][nX] := Posicione("JAH",1,xFilial("JAH")+JAX->JAX_CODCUR,"JAH_UNIDAD")
			ElseIf Alltrim(aDadosJAX[nX][1]) == "JAX_DUNID"
				cUnidade := Posicione("JAH",1,xFilial("JAH")+JAX->JAX_CODCUR,"JAH_UNIDAD")
				aColsF1[Len(aColsF1)][nX] := Posicione("JA3",1,xFilial("JA3")+cUnidade,"JA3_DESLOC")
			Elseif Alltrim(aDadosJAX[nX][1]) == "JAX_FLGSIT"
				aColsF1[Len(aColsF1)][nX] := A070FLGOPC(JAX->JAX_STATUS)
			Else
				aColsF1[Len(aColsF1)][nX] := FieldGet( FieldPos(aDadosJAX[nX][1]) )
			Endif
		Next nX
		aColsF1[Len(aColsF1)][Len(aHeaderF1)+1] := .F.
		dbSkip()
	Enddo
Endif

If lInclui .or. Empty(aColsF1)
	aColsF1 := Array(1,Len(aHeaderF1)+1)
	For nX:=1 to Len(aHeaderF1)
		If Alltrim(aHeaderF1[nX][2]) == "JAX_ITEM"
			aColsF1[1][nX] := "01"
		Else
			aColsF1[1][nX] := CriaVar(aHeaderF1[nX][2])
		Endif
	Next nX
	aColsF1[1][Len(aHeaderF1)+1] := .F.
Endif


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAlimenta o aCols e aHeader do Folder de "Formas de Comunicacao ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SX3")
dbSeek("JAQ")
While !Eof() .And. (X3_ARQUIVO == "JAQ")
	If !(Alltrim(X3_CAMPO) $ "JAQ_CODCAN^JAQ_DCAND") .And. (X3Uso(X3_USADO)) .And. (cNivel >= X3_NIVEL)
		aAdd( aHeaderF2, { Alltrim(X3Titulo()),;
		X3_CAMPO,;
		X3_PICTURE,;
		X3_TAMANHO,;
		X3_DECIMAL,;
		X3_VALID,;
		X3_USADO,;
		X3_TIPO,;
		X3_ARQUIVO } )
		
		aAdd( aDadosJAQ, { X3_CAMPO, X3_CONTEXT } )
	Endif
	dbSkip()
Enddo

dbSelectArea("JAQ")
dbSetOrder(3)
If !lInclui
	dbSeek(xFilial("JAQ")+M->JA1_CODINS)
	While !Eof() .And. xFilial("JAQ")+M->JA1_CODINS == JAQ->JAQ_FILIAL+JAQ->JAQ_CODCAN
		aAdd( aColsF2, Array(Len(aHeaderF2)+1) )
		For nX := 1 To Len(aColsF2[1])-1
			If Alltrim(aDadosJAQ[nX][1]) == "JAQ_DFORMA"
				aColsF2[Len(aColsF2)][nX] := Left(Posicione("SX5",1,xFilial("SX5")+"FZ"+JAQ->JAQ_FORMA,"X5_DESCRI"),40)
			Else
				aColsF2[Len(aColsF2)][nX] := FieldGet( FieldPos(aDadosJAQ[nX][1]) )
			Endif
		Next nX
		aColsF2[Len(aColsF2)][Len(aHeaderF2)+1] := .F.
		dbSkip()
	Enddo
Endif

If lInclui .or. Empty(aColsF2)
	aColsF2 := Array(1,Len(aHeaderF2)+1)
	For nX:=1 to Len(aHeaderF2)
		If Alltrim(aHeaderF2[nX][2]) == "JAQ_ITEM"
			aColsF2[1][nX] := "01"
		Else
			aColsF2[1][nX] := CriaVar(aHeaderF2[nX][2])
		Endif
	Next nX
	aColsF2[1][Len(aHeaderF2)+1] := .F.
Endif


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณIncluido por Carlos Queiroz - 25/05/05   ณ
//ณMonta aHeader do ENEM.                   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If lExistJDP
	dbSelectArea("SX3")
	dbSeek("JDP")
	While !Eof() .And. (X3_ARQUIVO == "JDP")
		If (X3Uso(X3_USADO)) .And. (cNivel >= X3_NIVEL)
			aAdd( aHeaderF3, {	Alltrim(X3Titulo()),;
			X3_CAMPO,;
			X3_PICTURE,;
			X3_TAMANHO,;
			X3_DECIMAL,;
			X3_VALID,;
			X3_USADO,;
			X3_TIPO,;
			X3_ARQUIVO } )
			
			aAdd( aDadosJDP, { X3_CAMPO, X3_CONTEXT } )
		Endif
		dbSkip()
	Enddo

	if !lInclui
		dbSelectArea("JDP")
		dbSetOrder(1)
		
		If dbSeek(xFilial("JDP")+M->JA1_CODINS)
			While !EOF() .and. xFilial("JDP")+M->JA1_CODINS == JDP->JDP_FILIAL+JDP->JDP_CODINS
				aAdd( aColsF3, Array(Len(aHeaderF3)+1))
				
				aArea := JDP->(GetArea())
				For nX := 1 to Len(aColsF3[1])-1
					
					If Alltrim(aDadosJDP[nX][1]) == "JDP_TIPO"
						aColsF3[Len(aColsF3)][nX] := JDP->JDP_TIPO
					ElseIf Alltrim(aDadosJDP[nX][1]) == "JDP_DISCIP"
						aColsF3[Len(aColsF3)][nX] := JDP->JDP_DISCIP
					ElseIf Alltrim(aDadosJDP[nX][1]) == "JDP_DDISCI"
						dbSelectArea("JAE")
						aColsF3[Len(aColsF3)][nX] :=  Posicione("JAE",1,XFILIAL("JAE")+aColsF3[Len(aColsF3)][nX-1],"JAE_DESC")
					ElseIf Alltrim(aDadosJDP[nX][1]) == "JDP_NOTA"
						aColsF3[Len(aColsF3)][nX] := JDP->JDP_NOTA
					Elseif Alltrim(aDadosJDP[nX][1]) == "JDP_CONCEI"
						aColsF3[Len(aColsF3)][nX] := JDP->JDP_CONCEI
						
					Endif
				Next nX
				RestArea(aArea)
				aColsF3[Len(aColsF3)][Len(aHeaderF3)+1] := .F.
				
				JDP->(dbSkip())
			ENDDO
		Endif
	ENDIF
Endif
	
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณIncluido por Carlos Queiroz - 25/05/05   ณ
//ณMonta aHeader do Historico Escolar.      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If lExistJH9

	dbSelectArea("SX3")
	dbSeek("JH9")
	While !Eof() .And. (X3_ARQUIVO == "JH9")
		If (X3Uso(X3_USADO)) .And. (cNivel >= X3_NIVEL)
			aAdd( aHeaderF4, {	Alltrim(X3Titulo()),;
			X3_CAMPO,;
			X3_PICTURE,;
			X3_TAMANHO,;
			X3_DECIMAL,;
			X3_VALID,;
			X3_USADO,;
			X3_TIPO,;
			X3_ARQUIVO } )
			
			aAdd( aDadosJH9, { X3_CAMPO, X3_CONTEXT } )
		Endif
		dbSkip()
	Enddo
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณIncluido por Carlos Queiroz - 25/05/05                          ณ
	//ณCaso nao seje inclusao, carrega o conteudo da tabela Historico  ณ
	//ณescolar nos campos.                                             ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	if !lInclui
		dbSelectArea("JH9")
		dbSetOrder(1)
		
		If dbSeek(xFilial("JH9")+M->JA1_CODINS)
			While !EOF() .and. xFilial("JH9")+M->JA1_CODINS == JH9->JH9_FILIAL+JH9->JH9_CODINS
				aAdd( aColsF4, Array(Len(aHeaderF4)+1))
				
				aArea := JH9->(GetArea())
				For nX := 1 to Len(aColsF4[1])-1
					
					If Alltrim(aDadosJH9[nX][1]) == "JH9_TIPO"
						aColsF4[Len(aColsF4)][nX] := JH9->JH9_TIPO
					ElseIf Alltrim(aDadosJH9[nX][1]) == "JH9_DISCIP"
						aColsF4[Len(aColsF4)][nX] := JH9->JH9_DISCIP
					ElseIf Alltrim(aDadosJH9[nX][1]) == "JH9_DDISCI"
						dbSelectArea("JAE")
						aColsF4[Len(aColsF4)][nX] :=  Posicione("JAE",1,XFILIAL("JAE")+aColsF4[Len(aColsF4)][nX-1],"JAE_DESC")
					ElseIf Alltrim(aDadosJH9[nX][1]) == "JH9_NOTA1"
						aColsF4[Len(aColsF4)][nX] := JH9->JH9_NOTA1
					ElseIf Alltrim(aDadosJH9[nX][1]) == "JH9_NOTA2"
						aColsF4[Len(aColsF4)][nX] := JH9->JH9_NOTA2
					ElseIf Alltrim(aDadosJH9[nX][1]) == "JH9_NOTA3"
						aColsF4[Len(aColsF4)][nX] := JH9->JH9_NOTA3
					Elseif Alltrim(aDadosJH9[nX][1]) == "JH9_CONCE1"
						aColsF4[Len(aColsF4)][nX] := JH9->JH9_CONCE1
					Elseif Alltrim(aDadosJH9[nX][1]) == "JH9_CONCE2"
						aColsF4[Len(aColsF4)][nX] := JH9->JH9_CONCE2
					Elseif Alltrim(aDadosJH9[nX][1]) == "JH9_CONCE3"
						aColsF4[Len(aColsF4)][nX] := JH9->JH9_CONCE3
						
					Endif
				Next nX
				RestArea(aArea)
				aColsF4[Len(aColsF4)][Len(aHeaderF4)+1] := .F.
				
				JH9->(dbSkip())
			ENDDO
		Endif
	ENDIF
Endif
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica se existe titulo para o candidato. (caso nao seja   ณ
//ณ inclusao                                                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If !lInclui
	dbSelectArea("SA1")
	dbSetOrder(1)
	dbSeek(xFilial("SA1")+cCliente)
	
	dbSelectArea("SE1")
	dbSetOrder(2)
	dbSeek(xFilial("SE1")+SA1->A1_COD+SA1->A1_LOJA+JA1->JA1_PRFTIT+JA1->JA1_NUMTIT)
	While !Eof() .And. SE1->E1_FILIAL+SE1->E1_CLIENTE+SE1->E1_LOJA+SE1->E1_PREFIXO+SE1->E1_NUM == ;
		xFilial("SE1")+SA1->A1_COD+SA1->A1_LOJA+JA1->JA1_PRFTIT+JA1->JA1_NUMTIT
		
		aAdd( aTitulo, { SE1->E1_NUM, SE1->E1_PREFIXO, SE1->E1_PARCELA, SE1->E1_VENCTO, SE1->E1_VALOR, SE1->E1_SALDO, SE1->E1_TIPO, SE1->E1_EMISSAO, SE1->E1_PORTADO, SE1->E1_AGEDEP, SE1->E1_CONTA } )
		dbSkip()
	Enddo
	
Endif
aTitPg2 := aClone(aTitulo)
If lInclui .or. Empty(aTitulo)
	aAdd(aTitulo, {	Space(TamSx3("E1_NUM")[1]),;
	Space(TamSx3("E1_PREFIXO")[1]),;
	Space(TamSx3("E1_PARCELA")[1]),;
	Ctod(Space(8)),;
	0.00,;
	0.00,;
	Space(TamSx3("E1_TIPO")[1]) })	// 	"Numero"###"Prefixo"###"Parc."###"Vencto"###"Valor"###"Saldo"###"Tipo"
	
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Gera possiveis datas de prova para o arquivo de trabalho ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if ! lInclui
	A070GerData()
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDeclaracao dos botoes da EnchoiceBar ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if ExistBlock("AC70Decl")
	aAdd( aButtons, { 'EDIT', {|| U_AC70Decl() }, STR0017 , STR0066 } ) 		// "Declara็ใo de Comparecimento" 	- "Declar."
endif
aAdd( aButtons, { 'CHAVE2'  , {|| Aca070Free() }, STR0032 , STR0067 } ) 		// "Confirma candidato free" 		- "Can.Free"
aAdd( aButtons, { 'S4WB014A', {|| Aca070Data() }, STR0056 , STR0068 } ) 		// "Informar Data de Prova"			- "Dt.Prova"
aADD( aButtons, { 'BRANCO'  , {|| A070LegOpc() } ,STR0006 , STR0006 } )         // "Legenda"
if ! lInclui // .AND. JA1->( FieldPos( "JA1_CENEM" )) > 0
	aAdd( aButtons, { 'PROJETPMS'  , {|| Aca070Prot() }, STR0072 , STR0072 } ) 	// "Protocolo" 					- "Protocolo"
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPonto de entrada criado para adicionar botoes na EnchoiceBar.ณ
//ณCriado por: Cristina S. Souza - Siga 6374        		    ณ
//ณData:  23/10/2006                                    		ณ  
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aButtons := Iif(lAC070BUT, ExecBlock( "AC070BUT",.F., .F., {aButtons, nOpc } ), aButtons)
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta tela de entrada                                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
DEFINE MSDIALOG oDlgCandidato TITLE OemToAnsi(STR0013) FROM aSizeAut[7],0 TO aSizeAut[6],aSizeAut[5] OF oMainWnd PIXEL

oEnch := MsMGet():New("JA1", nReg, nOpc, , , , , aPosObj[1], , 3, , , , , , .T. )
oFolder := TFolder():New(aPosObj[2,1],aPosObj[2,2],aTitles,{} ,oDlgCandidato,,,, .T., .F.,aPosObj[2,4]-aPosObj[2,2],aPosObj[2,3]-aPosObj[2,1],)

oFolder:bSetOption := ( {|nNewOption| Aca070Option( nNewOption, aDadosJDP, aDadosJH9 ) })

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDados do primeiro folder - "Opcoes de Curso"    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aHeader := aClone(aHeaderF1)
aCols 	:= aClone(aColsF1)
oGetF1 	:= MsGetDados():New(2, 2, aPosObj[2,3]-aPosObj[2,1]-15, aPosObj[2,4]-7, iif( (JA1->JA1_STATUS $ "03|04|05|06|10" .Or. Empty(JA1->JA1_STATUS ).Or. lInclui) .and. Ac070PrGab() , nOpc,1), "Aca070LinOk(nEstou)", "AC070TudOk(nEstou)" , "+JAX_ITEM", iif( (JA1->JA1_STATUS $ "03|04|05|06|10" .Or. Empty(JA1->JA1_STATUS ).Or. lInclui) .and. Ac070PrGab()  ,.T., .F.), , , , , , , , , oFolder:aDialogs[1] )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDados do segundo folder - "Formas de Comunicacao"  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aHeader := aClone(aHeaderF2)
aCols := aClone(aColsF2)
oGetF2 := MsGetDados():New(2, 2, aPosObj[2,3]-aPosObj[2,1]-15, aPosObj[2,4]-7, nOpc, "Aca070LinOk(nEstou)", , "+JAQ_ITEM", .T., , , , , , , , , oFolder:aDialogs[2] )
oGetF2:oBrowse:lDisablePaint := .t.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDados do terceiro folder - Enem                    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

If lExistJDP
	aHeader := aClone(aHeaderF3)
	aCols := aClone(aColsF3)
	oGetF3 := MsGetDados():New(2, 2, aPosObj[2,3]-aPosObj[2,1]-15, aPosObj[2,4]-7, nOpc, "Aca070LinOk(nEstou)", , , .f., , , , , , , , , oFolder:aDialogs[3] )
	
	if lAltera
		oGetF3:nMax := Len(acolsF3)
	endif
	oGetF3:oBrowse:lDisablePaint := .t.
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณDados do quarto folder - Historico Escolar         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lExistJH9
	aHeader := aClone(aHeaderF4)
	aCols := aClone(aColsF4)
	oGetF4 := MsGetDados():New(2, 2, aPosObj[2,3]-aPosObj[2,1]-15, aPosObj[2,4]-7, nOpc, "Aca070LinOk(nEstou)", , , .f., , , , , , , , , oFolder:aDialogs[4] )
	
	if lAltera
		oGetF4:nMax := Len(acolsF4)
	endif
	oGetF4:oBrowse:lDisablePaint := .t.
Endif
	
if !lInclui
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณDados do quinto folder  -  "Financeiro" ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lExistJH9 .AND. lExistJDP
		aListColumns := {STR0023,STR0024,STR0025,STR0026,STR0027,STR0028} //"Numero"###"Prefixo"###"Parc."###"Vencto"###"Valor"###"Status"
		oList := TWBrowse():New( 2, 42, aPosObj[2,4]-49, aPosObj[2,3]-aPosObj[2,1]-17,,aListColumns,{35,35,20,35,60,40},oFolder:aDialogs[5],,,,,,,,,,,,.F.,,.T.,,.F.,,, )
		oList:lAutoEdit	:= .F.
		oList:SetArray(aTitulo)
		oList:bLine := { || Aca070FLine( aTitulo,oList ) }
		
		@ 02,2 BUTTON STR0031 SIZE 40,13 ACTION (Aca070Fin( @aTitulo[oList:nAt], oList ),oList:Refresh()) OF oFolder:aDialogs[5] PIXEL // "Baixar"
		@ 12,2 BUTTON STR0044 SIZE 40,13 ACTION ShellExecute("open", GetMV("MV_ACLHOST")+"/w_alu_b00.apw?cNum="+ACAWCrip(padr(aTitulo[oList:nAt][2],TamSX3("E1_PREFIXO")[1])+padr(aTitulo[oList:nAt][1],TamSx3("E1_NUM")[1])+padr(aTitulo[oList:nAt][3],TamSx3("E1_PARCELA")[1])+padr(aTitulo[oList:nAt][7],TamSx3("E1_TIPO")[1]))+"&cEmp="+SM0->M0_CODIGO+"&cFil="+SM0->M0_CODFIL+"&cTipo=L","", "", 1) OF oFolder:aDialogs[5] PIXEL // "Boleto"

	Else
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณDados do terceiro folder  -  "Financeiro" ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		aListColumns := {STR0023,STR0024,STR0025,STR0026,STR0027,STR0028} //"Numero"###"Prefixo"###"Parc."###"Vencto"###"Valor"###"Status"
		oList := TWBrowse():New( 2, 42, aPosObj[2,4]-49, aPosObj[2,3]-aPosObj[2,1]-17,,aListColumns,{35,35,20,35,60,40},oFolder:aDialogs[3],,,,,,,,,,,,.F.,,.T.,,.F.,,, )
		oList:lAutoEdit	:= .F.
		oList:SetArray(aTitulo)
		oList:bLine := { || Aca070FLine( aTitulo,oList ) }
		
		@ 02,2 BUTTON STR0031 SIZE 40,13 ACTION (Aca070Fin( @aTitulo[oList:nAt], oList ),oList:Refresh()) OF oFolder:aDialogs[3] PIXEL // "Baixar"
		@ 12,2 BUTTON STR0044 SIZE 40,13 ACTION ShellExecute("open", GetMV("MV_ACLHOST")+"/w_alu_b00.apw?cNum="+ACAWCrip(padr(aTitulo[oList:nAt][2],TamSX3("E1_PREFIXO")[1])+padr(aTitulo[oList:nAt][1],TamSx3("E1_NUM")[1])+padr(aTitulo[oList:nAt][3],TamSx3("E1_PARCELA")[1])+padr(aTitulo[oList:nAt][7],TamSx3("E1_TIPO")[1]))+"&cEmp="+SM0->M0_CODIGO+"&cFil="+SM0->M0_CODFIL+"&cTipo=L","", "", 1) OF oFolder:aDialogs[3] PIXEL // "Boleto"	

	Endif
endif

aHeader := aClone(aHeaderF1)
aCols := aClone(aColsF1)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณBlocos de codigo para a EnchoiceBarณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
bOk := {|| aEval(aDadosJA1, {|x| x[2] := M->&(x[1]), If(oFolder:nOption==1,aColsF1:=aClone(aCols),If(oFolder:nOption==2,aColsF2:=aClone(aCols),))}),;
IIf( Obrigatorio(aGets,aTela) .And. A070ValDPr() .And. oGetF1:TudoOk() .And. oGetF2:TudoOk() .And.	Aca070Grava( aDadosJA1, aDadosJAX, aDadosJAQ, aDadosJDP, aDadosJH9, aColsF1, aColsF2, aColsF3, aColsF4,,,,, nSaveSX8,,,nOpc ),(nOpcA:=1,oDlgCandidato:End()),nOpcA:=0) }

bOkExclui := { || If( Aca070Exc(), oDlgCandidato:End(), ) }
bCancel := {|| nOpcA:=0, oDlgCandidato:End() }

ACTIVATE MSDIALOG oDlgCandidato ON INIT EnchoiceBar( oDlgCandidato, If(nOpc==5,bOkExclui,bOk), bCancel, , aButtons )

If nOpca == 0
	while GetSX8Len() > nSaveSX8
		RollBackSX8()
	end
EndIf
     
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณTratamento caso o usuario tenha alterado a opcao de curso do candidatoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
nPosCodCur := aScan( aHeader, { |x| Alltrim(x[2])== "JAX_CODCUR" } )
If FunName() == "ACAA070" .and. nOpc == 4 .and. nPosCodCur > 0 .and. JA1->JA1_STATUS $ "03|04|05|06|10"
		
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se todas as opcoes do candidato na JAV se existem na aColsF1	ณ
	//ณSe nao existirem eh prq foram alteradas/substituidas, entao DELETA da JAVณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	cQuery := "SELECT JAV.JAV_CODCAN CODCAN, JAV.JAV_CODPRO CODPRO, "
	cQuery += " JAV.JAV_CODFAS CODFAS, JAV.JAV_CODCUR CODCUR, JAV.R_E_C_N_O_ RECN FROM " + retsqlname('JAV') + " JAV "
	cQuery += " WHERE JAV.JAV_FILIAL = '" + xFilial('JAV') + "'"
	cQuery += " 	AND JAV.JAV_CODCAN = '" + JA1->JA1_CODINS + "'"
	cQuery += " 	AND JAV.JAV_CODPRO = '" + JA1->JA1_PROSEL + "'"
	cQuery += " 	AND JAV.D_E_L_E_T_ = ' ' "
	cQuery := ChangeQuery(cQuery)
	iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F., .F.)
	While TCQ->(!Eof())
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณProcura por este codigo na aColsF1ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		lDeleta := .T.
		For nX := 1 to len(aColsF1)
			if alltrim(TCQ->CODCUR) == alltrim(aColsF1[nX,nPosCodCur]) .and. !aColsF1[nX,len(aColsF1[nX])] //nao deletada
				lDeleta := .F.
				exit
			endif
		Next nI
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณSe nao encontrou deletaณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู		
		if lDeleta
		  	dbSelectArea('JAV')
		  	JAV->(dbGoTo(TCQ->RECN))
		  	RecLock('JAV',.F.)
		  	JAV->(dbDelete())
		  	JAV->(msUnlock())
		endif
		TCQ->(dbSkip())
	EndDo
Endif

RestArea(aAreaSXA)

dbSelectArea("TRB")
TRB->(dbCloseArea())
JA1->(MsUnlock())
FErase(cArqTRB  + ".DBF")
FErase(cInd1TRB + OrdBagExt())  

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA070FLGOPCบAutor  ณCesar A. Bianchi    บ Data ณ  26/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna a cor da legenda para a getDados de Opcoes do Candi-บฑฑ
ฑฑบ          ณdato                                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - SIGAGE - Candidatos                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A070FLGOPC(cStatus)
Local nI   := 0
Local cCor   := "BR_VERMELHO"
Local aCores := {{"01","BR_AMARELO"},;		    // Aprovado no opcao
				{"02", "BR_PRETO"},;			// Nao aprovado no opcao
				{"03", "BR_VERMELHO"},;			// Opc็ใo ainda nao processada
				{"07", "BR_PINK"},; 			// Treineiro aprovado na opcao
				{"08", "BR_CINZA"},; 			// Aprovado para a proxima fase
				{"09", "BR_MARRON"},; 			// Lista de espera
				{"10", "BR_BRANCO"},; 			// Dados incompletos 
				{"11", "BR_PRETO"}}             // Opcao Desclassificada (exibe como nao aprovado)

For nI := 1 to len(aCores)
	if aCores[nI,1] == alltrim(cStatus)
	 	cCor := aCores[nI,2]
	 	exit
	endif 
Next nI
            
Return cCor


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAca070Leg บAutor  ณAndre Veiga         บ Data ณ  06/11/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLegenda da MBrowse do cadastro de Candidatos.               บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa070                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Aca070Leg

Local aLegenda	:= {{"BR_AMARELO",	STR0007 },;		// "Aprovado no vestibular"
					{"BR_PRETO", 	STR0008 },;		// "Nใo aprovado no vestibular"
					{"BR_VERDE", 	STR0009 },; 	// "Inscri็ใo paga"
					{"BR_AZUL", 	STR0010 },; 	// "Inscri็ใo Free. Nao precisa efetuar pagto"
					{"BR_VERMELHO",	STR0011 },; 	// "Inscri็ใo nao paga"
					{"BR_LARANJA", 	STR0012 },;		// "Inscri็ใo Free nao confirmada"
					{"BR_PINK", 	STR0043 },;		// "Treineiro aprovado"
					{"BR_CINZA", 	STR0041 },;		// "Aprovado para a pr๓xima fase"
					{"BR_MARRON", 	STR0042 },;		// "Aprovado para a pr๓xima fase"
					{"BR_BRANCO", 	STR0091 }} 		// "Lista de espera" //"Dados Incompletos"


BrwLegenda(STR0013,STR0014,aLegenda)		   		// "Candidatos" , "Legenda"

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA070LegOpcบAutor  ณCesar A. Bianchi    บ Data ณ  26/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณLegenda da getDados "Opcoes" do candidato                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa070                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function A070LegOpc()                                                       

Local aLegenda	:= {{"BR_AMARELO",	STR0108 },;		// "Aprovado na op็ใo"
					{"BR_PRETO", 	STR0107 },;		// "Nใo aprovado na opcao
					{"BR_VERMELHO",  STR0113 },;	// Opcao ainda nao processada.
					{"BR_PINK", 	STR0112 },;		// "Treineiro aprovado na opcao"
					{"BR_CINZA", 	STR0041 },;		// "Aprovado para a pr๓xima fase"
					{"BR_MARRON", 	STR0110 },;		// "Opcao na lista de espera
					{"BR_BRANCO", 	STR0111 }} 		// "Dados Incompletos"


BrwLegenda(STR0015,STR0014,aLegenda)		   		// "Candidatos" , "Legenda"

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAca070OptionบAutorณAndre Veiga         บ Data ณ  08/11/01   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica a mudanca dos folders para identificar qual aCols  บฑฑ
ฑฑบ          ณdeve ser utilizado                                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa070                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Aca070Option( nNewOption, aDadosJDP, aDadosJH9 )
Local lRet := .T.
Local nX   := 0
Local aSizeAut 	:= MsAdvSize()
Local aObjects	:= {}
Local aInfo 	:= {}
Local aPosObj	:= {}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se eh ou nao possivel trocar de folder. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If oFolder:nOption == 1 .Or. oFolder:nOption == 2 .or. oFolder:nOption == 3 .or. oFolder:nOption == 4
	If ! Aca070LinOk(oFolder:nOption, nNewOption)
		lRet := .F.
	Endif
Endif

If lRet
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณDesabilita os controles ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If oFolder:nOption == 1
		aColsF1 	:= aClone(aCols)
		aHeaderF1 	:= aClone(aHeader)
		nLinhaF1	:= n
		oGetF1:oBrowse:lDisablePaint := .T.
	ElseIf oFolder:nOption == 2
		aColsF2 	:= aClone(aCols)
		aHeaderF2 	:= aClone(aHeader)
		nLinhaF2 	:= n
		oGetF2:oBrowse:lDisablePaint := .T.
	Endif
	If lExistJDP
		If oFolder:nOption == 3	//Incluido por Carlos Queiroz - 25/05/05
			aColsF3 	:= aClone(aCols)
			aHeaderF3 	:= aClone(aHeader)
			nLinhaF3 	:= n
			oGetF3:oBrowse:lDisablePaint := .t.
		Endif
	Endif
	If lExistJH9
		If oFolder:nOption == 4		//Incluido por Carlos Queiroz - 25/05/05
			aColsF4 	:= aClone(aCols)
			aHeaderF4 	:= aClone(aHeader)
			nLinhaF4 	:= n
			oGetF4:oBrowse:lDisablePaint := .T.
		Endif
	Endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณHabilita os controles  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If nNewOption == 1
		aCols 		:= aClone(aColsF1)
		aHeader 	:= aClone(aHeaderF1)
		n 			:= nLinhaF1
		oGetF1:oBrowse:lDisablePaint := .F.
		oGetF1:ForceRefresh()
	ElseIf nNewOption == 2
		aCols 		:= aClone(aColsF2)
		aHeader		:= aClone(aHeaderF2)
		n 			:= nLinhaF2
		oGetF2:oBrowse:lDisablePaint := .F.
		oGetF2:ForceRefresh()
	Endif
	
	If nNewOption == 3
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณIncluido por Carlos Queiroz - 25/05/05                                             ณ
		//ณCarrega as disciplinas relacionadas ao Processo Seletivo escolhido no preenchimentoณ
		//ณdo usuario. Eh executado quando a opcao escolhida for de Inclusao ou alteracao que ณ
		//ณnao tenham sido digitados as disciplinas do ENEM.                                  ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If JA1->( FieldPos( "JA1_CENEM" )) > 0 .AND. lExistJDP
			If M->JA1_CENEM == "1"
				
				If (lInclui .or. lAltera) .and. empty(aColsF3) .AND. M->JA1_CENEM == "1"//.and. nEstou == 1
					
					
					If oFolder:nOption == 1
						aColsF1 	:= aClone(aCols)
						aHeaderF1 	:= aClone(aHeader)
						nLinhaF1	:= n
						oGetF1:oBrowse:lDisablePaint := .T.
					EndIf
					If oFolder:nOption == 2
						aColsF2 	:= aClone(aCols)
						aHeaderF2 	:= aClone(aHeader)
						nLinhaF2 	:= n
						oGetF2:oBrowse:lDisablePaint := .T.
					Endif
					
					If oFolder:nOption == 4
						aColsF4 	:= aClone(aCols)
						aHeaderF4 	:= aClone(aHeader)
						nLinhaF4 	:= n
						oGetF4:oBrowse:lDisablePaint := .T.
					Endif
					If lExistJDM
						dbSelectArea("JDM")
						dbSetOrder(1)
						
						If dbSeek(xFilial("JDM")+M->JA1_PROSEL+"1")//+JDM->JDM_ITEM)
							While !EOF() .and. xFilial("JDM")+M->JA1_PROSEL+"1" == JDM->JDM_FILIAL+JDM->JDM_PROSEL+JDM->JDM_FORMA
								aAdd( aColsF3, Array(Len(aHeaderF3)+1))
								
								aArea := JDM->(GetArea())
								For nX := 1 to Len(aColsF3[1])-1
									
									If Alltrim(aDadosJDP[nX][1]) == "JDP_TIPO"
										aColsF3[Len(aColsF3)][nX] := JDM->JDM_TIPO
									ElseIf Alltrim(aDadosJDP[nX][1]) == "JDP_DISCIP"
										aColsF3[Len(aColsF3)][nX] := JDM->JDM_DISCIP
									ElseIf Alltrim(aDadosJDP[nX][1]) == "JDP_DDISCI"
										dbSelectArea("JAE")
										aColsF3[Len(aColsF3)][nX] :=  Posicione("JAE",1,XFILIAL("JAE")+aColsF3[Len(aColsF3)][nX-1],"JAE_DESC")
									Else
										aColsF3[Len(aColsF3)][nX] := CriaVar(aHeaderF3[nX][2])
										
									Endif
								Next nX
								RestArea(aArea)
								aColsF3[Len(aColsF3)][Len(aHeaderF3)+1] := .F.
								
								JDM->(dbSkip())
							ENDDO
							
							//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
							//ณCarrega definicoes de objetos para calculo automatico         ณ
							//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
							aAdd( aObjects, { 200, 200, .T., .T. })
							aAdd( aObjects, { 130, 130, .T., .T. })
							
							aInfo := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
							aPosObj := MsObjSize( aInfo, aObjects, .T. )
							
							aHeader := aClone(aHeaderF3)
							aCols := aClone(aColsF3)
							oGetF3 := MsGetDados():New(2, 2, aPosObj[2,3]-aPosObj[2,1]-15, aPosObj[2,4]-7, 4, "Aca070LinOk(nEstou)", , , .f., , , , , , , , , oFolder:aDialogs[3] )
							oGetF3:nMax := Len(acolsF3)
							
						ENDIF
					Endif
				ENDIF
				
				aCols 		:= aClone(aColsF3)
				aHeader		:= aClone(aHeaderF3)
				n 				:= nLinhaF3
				oGetF3:oBrowse:lDisablePaint := .F.
				oGetF3:ForceRefresh()
				
			Else
				msgalert(STR0092,STR0073) //'Sim'###'Formas de Acesso') //"Para preencher esta pasta, escolha a op็ใo '###' no campo ENEM na pasta '###'."###"Aviso!" //'Sim'###'Formas de Acesso' //"Para preencher esta pasta, escolha a op็ใo Sim no campo ENEM na pasta Formas de Acesso."###"Aviso!" //"Para preencher esta pasta, escolha a op็ใo Sim no campo ENEM na pasta Formas de Acesso."###"Aviso!"
				lRet := .f.
			EndIf
		Endif
	EndIf
	
	If nNewOption == 4
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณIncluido por Carlos Queiroz - 25/05/05                                             ณ
		//ณCarrega as disciplinas relacionadas ao Processo Seletivo escolhido no preenchimentoณ
		//ณdo usuario. Eh executado quando a opcao escolhida for de Inclusao ou alteracao que ณ
		//ณnao tenham sido digitados as disciplinas do Historico Escolar.                     ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		
		If JA1->( FieldPos( "JA1_CHIST" )) > 0 .AND. lExistJH9
			If M->JA1_CHIST == "1"
				
				If (lInclui .or. lAltera) .and. empty(aColsF4) .AND. M->JA1_CHIST == "1"
					
					
					If oFolder:nOption == 1
						aColsF1 	:= aClone(aCols)
						aHeaderF1 	:= aClone(aHeader)
						nLinhaF1	:= n
						oGetF1:oBrowse:lDisablePaint := .T.
					EndIf
					If oFolder:nOption == 2
						aColsF2 	:= aClone(aCols)
						aHeaderF2 	:= aClone(aHeader)
						nLinhaF2 	:= n
						oGetF2:oBrowse:lDisablePaint := .T.
					Endif
					
					If oFolder:nOption == 3
						aColsF3 	:= aClone(aCols)
						aHeaderF3 	:= aClone(aHeader)
						nLinhaF3 	:= n
						oGetF3:oBrowse:lDisablePaint := .T.
					Endif
					If lExistJDM
						dbSelectArea("JDM")
						dbSetOrder(1)
						
						If dbSeek(xFilial("JDM")+M->JA1_PROSEL+"2")
							While !EOF() .and. xFilial("JDM")+M->JA1_PROSEL+"2" == JDM->JDM_FILIAL+JDM->JDM_PROSEL+JDM->JDM_FORMA
								aAdd( aColsF4, Array(Len(aHeaderF4)+1))
								
								aArea := JDM->(GetArea())
								For nX := 1 to Len(aColsF4[1])-1
									
									If Alltrim(aDadosJH9[nX][1]) == "JH9_TIPO"
										aColsF4[Len(aColsF4)][nX] := JDM->JDM_TIPO
									ElseIf Alltrim(aDadosJH9[nX][1]) == "JH9_DISCIP"
										aColsF4[Len(aColsF4)][nX] := JDM->JDM_DISCIP
									ElseIf Alltrim(aDadosJH9[nX][1]) == "JH9_DDISCI"
										dbSelectArea("JAE")
										aColsF4[Len(aColsF4)][nX] :=  Posicione("JAE",1,XFILIAL("JAE")+aColsF4[Len(aColsF4)][nX-1],"JAE_DESC")
									Else
										aColsF4[Len(aColsF4)][nX] := CriaVar(aHeaderF4[nX][2])
										
									Endif
								Next nX
								RestArea(aArea)
								aColsF4[Len(aColsF4)][Len(aHeaderF4)+1] := .F.
								
								JDM->(dbSkip())
							ENDDO
							
							//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
							//ณCarrega definicoes de objetos para calculo automatico         ณ
							//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
							aAdd( aObjects, { 200, 200, .T., .T. })
							aAdd( aObjects, { 130, 130, .T., .T. })
							
							aInfo := { aSizeAut[ 1 ], aSizeAut[ 2 ], aSizeAut[ 3 ], aSizeAut[ 4 ], 3, 3 }
							aPosObj := MsObjSize( aInfo, aObjects, .T. )
							
							aHeader := aClone(aHeaderF4)
							aCols := aClone(aColsF4)
							oGetF4 := MsGetDados():New(2, 2, aPosObj[2,3]-aPosObj[2,1]-15, aPosObj[2,4]-7, 4, "Aca070LinOk(nEstou)", , , .f., , , , , , , , , oFolder:aDialogs[4] )
							oGetF4:nMax := Len(acolsF4)
							
						ENDIF
					Endif
				ENDIF
				
				aCols 		:= aClone(aColsF4)
				aHeader		:= aClone(aHeaderF4)
				n 			:= nLinhaF4
				oGetF4:oBrowse:lDisablePaint := .F.
				oGetF4:ForceRefresh()
			Else
				msgalert(STR0074,STR0073) //"Para preencher esta pasta, escolha a op็ใo Sim no campo Hist๓rico Escolar na pasta Formas de Acesso."###"Aviso!"
				lRet := .f.
			EndIf
		Endif
	EndIf
	
	nEstou := nNewOption
	
eNDiF
Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAca070GravaบAutor ณAndre Veiga         บ Data ณ  09/11/01   บฑฑ
ฑฑฬออออออออออุอออออออออออสออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz a gravacao dos dados do candidato                       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa070                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Aca070Grava( aDadosJA1, aDadosJAX, aDadosJAQ, aDadosJDP, aDadosJH9, aColsF1, aColsF2, aColsF3, aColsF4, aWeb, aPesq, aMemo, cDPrvWeb, nSaveSX8,cHoraI,cHoraF,nOpc )

Local cRet          := "" // retorno do numero do boleto criptografado ( uso web )
Local aRet          := {} // utilizado para o retorno para web ( uso web )
Local lAlocar 		:= .F.

Local cCodCand 		:= CriaVar("JAX_CODCAN")
Local cItem 		:= Repl("0",TamSx3("JAX_ITEM")[1])
Local cCliente 		:= GetMV("MV_CLICAND")
Local cTitulo

Local nX
Local nPosCodCur	:= 0
Local nPosItem 		:= 0
Local nPosForma		:= 0
Local nPosJAQItem   := 0
Local nPosWFree     := 0
Local aLocal 		:= {}
Local aRetFase		:= {}

// USO WEB
Local aCep          := {} // uso web
Local aCepPRF       := {} // uso web
Local nErro         := 0 // uso web
// utilizado para a regra do cep
Local nPEnd		    := aScan( aDadosJA1, { |x| Alltrim(x[1]) == "JA1_END"	} )
Local nPEndPrf	    := aScan( aDadosJA1, { |x| Alltrim(x[1]) == "JA1_ENDPRF"} )
Local nPBai		    := aScan( aDadosJA1, { |x| Alltrim(x[1]) == "JA1_BAIRRO"} )
Local nPBaiPrf	    := aScan( aDadosJA1, { |x| Alltrim(x[1]) == "JA1_BAIPRF"} )
Local bCep          := GetMV("MV_ACWCEP") // valida cep sim ou nao

Local cEnd		    := if( nPEnd	> 0, aDadosJA1[ nPEnd	 ][ 2 ], "" )
Local cEndPrf	    := if( nPEndPrf	> 0, aDadosJA1[ nPEndPrf ][ 2 ], "" )
Local cBai		    := if( nPBai	> 0, aDadosJA1[ nPBai	 ][ 2 ], "" )
Local cBaiPrf	    := if( nPBaiPrf	> 0, aDadosJA1[ nPBaiPrf ][ 2 ], "" )
Local cEnderecoTmp  := "" // usado no site
Local cBairroTmp    := "" // usado no site
Local cCidadeTmp    := "" // usado no site
Local cEstadoTmp    := "" // usado no site
Local cEndPrfTmp	:= "" // usado no site
Local cBaiPrfTmp	:= "" // usado no site
Local cCidPrfTmp	:= "" // usado no site
Local cEstPrfTmp	:= "" // usado no site
Local cSE1Cli       := "" // armazenar o cliente padrao
Local cSE1Loja      := "" // armazenar a filial do cliente padrao
Local cPrfPS 		:= &(GetMv("MV_ACPRFPS"))
Local cParPS 		:= GetMV("MV_1DUP")
Local cTipPS 		:= GetMv("MV_ACTPTPS")

Local aCursos       := {} // utilizado no retorno do tipo web
Local cFree         := "" // verifica se o processo seletivo eh gratuito, nao gera titulo
Local cLocalAnt     := ""
Local cPredioAnt    := ""
Local cAndarAnt     := ""
Local cSalaAnt      := ""

Local nPosCpo		:= 0  // utilizada pela funcao de gravacao - posicao de campos na base
Local aWebFREE      := {} // sera usado para substituir variaveis de memoria pela informacao da session do site ( INSCRICOES FREE )
Local aWebRet       := {} // sera usado para pegar o retorno da funcao de alocacao do aluno
Local aCodGab		:= {}// gabaritos disponiveis

Local nPosN1        := 0
Local nPosN2        := 0
Local nJDL          := 0
Local nY            := 0
Local nI            := 0
Local nPosLoc       := 0
Local aDataCand		:= {}
Local cTpCand       := ""
Local lMudaConv		:= .F.
Local lSe1          := .T.
Local dVencto		:= &(GetMv("MV_ACVCTPS"))	// Data de vencimento do titulo obtida do parametro. 
Local nPosTipDef	:= 0	// Identifica a posicao do Tipo de Deficiencia selecionado na WEB
Local nPosTipRel	:= 0	// Identifica a posicao da Religiao selecionada na WEB
Local cTipDef		:= ""	// Identifica o Tipo de Deficiencia selecionado na WEB
Local cTipRel  		:= ""  	// Identifica a Religiao selecionada na WEB
Local bSeek         := ""
Local aRetorn		:= {}
Local aArea			:= {} 
Local cAux			:= ''
Local lAgenda	 	:= ACUPD32()
Local nB			:= 0
Local aJaxAnt		:= {}
Default aWeb        := {} // sera usado para subsitutir variaveis de memoria pela informacao da session do site
Default aPesq       := {} // respostas das pesquisas
Default aMemo       := {} // respostas dissertativas
Default cDPrvWeb    := "" // data selecionada pelo usuario como data da prova
Default nSaveSX8	:= GetSX8Len()
Default cHoraI      := ''
Default cHoraF		:= ''
Default nOpc := 3
// passar nil ou array vazio para uso no erp

if len(aWeb) == 0 // versใo para erp
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณIncluido por Carlos Queiroz - 25/05/05ณ
	//ณValida se foi digitado pelo menos uma ณ
	//ณforma de acesso.                      ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

	If JA1->( FieldPos( "JA1_CVEST" ) > 0 .AND. FieldPos( "JA1_CENEM" ) > 0 .AND. FieldPos( "JA1_CHIST" ) > 0)
		if M->JA1_CVEST <> "1" .AND. M->JA1_CENEM <> "1" .AND. M->JA1_CHIST <> "1"
			MSGALERT(STR0075+chr(13)+STR0076,STR0077) //"Pelo menos uma forma de acesso deve estar preenchida na pasta Formas de Acesso."###"Definir se o Processo serแ por Vestibular, ENEM ou Hist๓rico Escolar."###"Defini็ใo obrigat๓ria!!!"
			Return .f.
		endif
	Endif
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณIncluido por Carlos Queiroz - 25/05/05						   ณ
	//ณClona os aCols caso estejam no folder Enem ou Historico Escolar.ณ
	//ณSe for preenchido um dos folder e logo em seguida for dada a in-ณ
	//ณclusao como OK, como nao houve troca de folders, o acols atual  ณ
	//ณnao foi clonado. Esta validacao corrige este detalhe.           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	If lExistJDP
		if (lInclui .or. lAltera) .and. oFolder:nOption == 3
			aColsF3 	:= aClone(aCols)
			aHeaderF3 	:= aClone(aHeader)
			nLinhaF3 	:= n
			oGetF3:oBrowse:lDisablePaint := .t.
		endif
	Endif
	
	If lExistJH9
		if (lInclui .or. lAltera) .and. oFolder:nOption == 4
			aColsF4 	:= aClone(aCols)
			aHeaderF4 	:= aClone(aHeader)
			nLinhaF4 	:= n
			oGetF3:oBrowse:lDisablePaint := .t.
		endif
	Endif
	nPosCodCur	    := aScan( aHeaderF1, { |x| Alltrim(x[2])=="JAX_CODCUR" } )
	nPosItem 		:= aScan( aHeaderF1, { |x| Alltrim(x[2])=="JAX_ITEM" } )
	nPosForma		:= aScan( aHeaderF2, { |x| Alltrim(x[2])=="JAQ_FORMA" } )
	nPosJAQItem     := aScan( aHeaderF2, { |x| Alltrim(x[2])=="JAQ_ITEM" } )
	
	If !(lInclui .Or. lAltera .Or. lExclui)
		Return .T.
	Endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณFaz a gravacao do JA1 - Cadastro de Candidatos ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("JA1")
	dbSetOrder(1)
	If lAltera .And. !dbSeek(xFilial("JA1")+M->JA1_CODINS)
		lInclui := .T.
	Endif
	
	lMudaConv := lAltera .and. M->JA1_DESCON <> JA1->JA1_DESCON
	
	if lAltera .and. JA1->JA1_STATUS == "10"
		lInclui := .f.
	endif
	// Gravacao de boleto incluido pela rotina Dados Basicos do Candidato e inclusao de candidatos - incluido por carlos queiroz em 25/05/05
	
	RecLock("JA1",lInclui)
	For nX := 1 To Len(aDadosJA1)
		JA1->JA1_FILIAL := xFilial("JA1")
		
		if !empty(aTitPg2)
			JA1->JA1_FASATU := cFase
			
			
			If Trim(aDadosJA1[nX][1]) == "JA1_CODINS"
				cCodCand := aDadosJA1[nX][2]
			Endif
			
			If aDadosJA1[nX][3] <> "V" .and. Trim(aDadosJA1[nX][1]) <> "JA1_FASATU"
				FieldPut( FieldPos(aDadosJA1[nX][1]), aDadosJA1[nX][2] )
			Endif
		else
			If Trim(aDadosJA1[nX][1]) == "JA1_CODINS"
				cCodCand := aDadosJA1[nX][2]
			Endif
			
			If aDadosJA1[nX][3] <> "V"
				FieldPut( FieldPos(aDadosJA1[nX][1]), aDadosJA1[nX][2] )
			EndIf
		endif
		
	Next nX
	MsUnlock()
	
	
	////Padrao - comentado em 25/05/05 por carlos queiroz em virtude de novo tipo de gravacao considerando um boleto jah criado pela rotina Dados Basicos do Candidato.
	/*
	RecLock("JA1",lInclui)
	For nX := 1 To Len(aDadosJA1)
		JA1->JA1_FILIAL := xFilial("JA1")
		If Trim(aDadosJA1[nX][1]) == "JA1_CODINS"
			cCodCand := aDadosJA1[nX][2]
		Endif
		If aDadosJA1[nX][3] <> "V"
			FieldPut( FieldPos(aDadosJA1[nX][1]), aDadosJA1[nX][2] )
		Endif
	Next nX
	JA1->( msUnlock() )
	*/
	
	
	JA6->(dbSetOrder(1))
	JA6->(dbSeek(xFilial("JA6")+M->JA1_PROSEL))
	
	// Se mudou o status de Free
	if lMudaConv
		RecLock("JA1",.F.)
		if JA1->JA1_DESCON < 100 .and. JA6->JA6_VALOR > 0
			JA1->JA1_STATUS 	:= "05"
		else
			if JA6->JA6_CONFRE == "1" .And. !lConfFree .and. JA1->JA1_STATUS <> "04"	// Confirma a inscricao free ? 1=Sim 2=Nao
				JA1->JA1_STATUS := "06"
			else
				JA1->JA1_STATUS := "04"
				lAlocar := .T.
			endif
		endif
		JA1->( msUnlock() )
	endif
	
	If lAltera .and. JA1->JA1_STATUS = "10"
		lInclui := .t.
	EndIf
	
	if lInclui
		
		RecLock("JA1",.F.)
		
		If JA1->JA1_DESCON < 100 .and. JA6->JA6_VALOR > 0
			JA1->JA1_STATUS 	:= "05"
		Else
			If JA6->JA6_CONFRE == "1" .And. !lConfFree 	// Confirma a inscricao free ? 1=Sim 2=Nao
				JA1->JA1_STATUS := "06"
			Else
				JA1->JA1_STATUS := "04"
				lAlocar := .T.
			Endif
		Endif
		
		MsUnlock()

		while GetSX8Len() > nSaveSX8
			ConfirmSX8()
		end
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Busca a data de prova selecinada pelo candidato ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		
		aDataCand := A070DtFase()
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Verifica se existe mais que um gabarito para a data de prova selecionada ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		aCodGab := ACRetGab( JA1->JA1_PROSEL, cFase, aDataCand[1][1], aDataCand )
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Grava tabela de Candidatos x Fase x Opcao de Curso ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		for nX := 1 to Len( aColsF1 )
			
			if ! aColsF1[nX][Len(aColsF1[nX])]  .and. alltrim(JA1->JA1_STATUS) $ "|03|04|05|06|10|"

				If JA1->( FieldPos( "JA1_CVEST" ) > 0 .AND. FieldPos( "JA1_CENEM" ) > 0 .AND. FieldPos( "JA1_CHIST" ) > 0)
					If JA1->JA1_CVEST == "1"
						Reclock( "JAV", .T. )
						JAV->JAV_FILIAL := xFilial( "JAV" )
						JAV->JAV_CODCAN := JA1->JA1_CODINS
						JAV->JAV_CODPRO := JA1->JA1_PROSEL
						JAV->JAV_CODFAS := cFase
						JAV->JAV_CODGAB := iif( Len( aCodGab ) == 1, aCodGab[1], "" )
						JAV->JAV_DTFASE := aDataCand[1][DEF_DATA] 
						If lAgenda
							JAV->JAV_HIFASE := aDataCand[1][DEF_HORADE] 
							JAV->JAV_HFFASE := aDataCand[1][DEF_HORAATE] 
						EndIf
						JAV->JAV_CODCUR := aColsF1[nX][nPosCodCur]
						If JAV->( FieldPos( "JAV_FORMA" )) > 0
							JAV->JAV_FORMA  := "1"
						Endif
						JAV->( MsUnlock() )
					Endif

					If JA1->JA1_CENEM == "1"
						Reclock( "JAV", .T. )
						JAV->JAV_FILIAL := xFilial( "JAV" )
						JAV->JAV_CODCAN := JA1->JA1_CODINS
						JAV->JAV_CODPRO := JA1->JA1_PROSEL
						JAV->JAV_CODFAS := cFase
						JAV->JAV_CODGAB := iif( Len( aCodGab ) == 1, aCodGab[1], "" )
						JAV->JAV_DTFASE := aDataCand[1][DEF_DATA]
						If lAgenda
							JAV->JAV_HIFASE := aDataCand[1][DEF_HORADE] 
							JAV->JAV_HFFASE := aDataCand[1][DEF_HORAATE] 
						EndIf						
						JAV->JAV_CODCUR := aColsF1[nX][nPosCodCur]
						If JAV->( FieldPos( "JAV_FORMA" )) > 0
							JAV->JAV_FORMA  := "2"
						Endif
						JAV->( MsUnlock() )
					Endif

					If JA1->JA1_CHIST == "1"
						Reclock( "JAV", .T. )
						JAV->JAV_FILIAL := xFilial( "JAV" )
						JAV->JAV_CODCAN := JA1->JA1_CODINS
						JAV->JAV_CODPRO := JA1->JA1_PROSEL
						JAV->JAV_CODFAS := cFase
						JAV->JAV_CODGAB := iif( Len( aCodGab ) == 1, aCodGab[1], "" )
						JAV->JAV_DTFASE := aDataCand[1][DEF_DATA]
						If lAgenda
							JAV->JAV_HIFASE := aDataCand[1][DEF_HORADE] 
							JAV->JAV_HFFASE := aDataCand[1][DEF_HORAATE] 
						EndIf						
						JAV->JAV_CODCUR := aColsF1[nX][nPosCodCur]
						If JAV->( FieldPos( "JAV_FORMA" )) > 0
							JAV->JAV_FORMA  := "3"
						Endif
						JAV->( MsUnlock() )
					Endif
					
				Else
					Reclock( "JAV", .T.)
					JAV->JAV_FILIAL := xFilial( "JAV" )
					JAV->JAV_CODCAN := JA1->JA1_CODINS
					JAV->JAV_CODPRO := JA1->JA1_PROSEL
					JAV->JAV_CODFAS := cFase
					JAV->JAV_CODGAB := iif( Len( aCodGab ) == 1, aCodGab[1], "" )
					JAV->JAV_DTFASE := aDataCand[1][DEF_DATA]
					If lAgenda
						JAV->JAV_HIFASE := aDataCand[1][DEF_HORADE] 
						JAV->JAV_HFFASE := aDataCand[1][DEF_HORAATE] 
					EndIf					
					JAV->JAV_CODCUR := aColsF1[nX][nPosCodCur]
					If JAV->( FieldPos( "JAV_FORMA" )) > 0
						JAV->JAV_FORMA  := "1"
					Endif
					JAV->( MsUnlock() )
				Endif
			endif
			
		next
		
	elseif !lInclui .and. JA1->JA1_STATUS <> "10"
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Busca a data de prova selecinada pelo candidato ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		aDataCand := A070DtFase()
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Verifica se existe mais que um gabarito para a data de prova selecionada ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		aCodGab := ACRetGab( JA1->JA1_PROSEL, cFase, aDataCand[1][1], aDataCand )

		aRetFase := ACRetFase( M->JA1_CODINS, M->JA1_PROSEL )
		
		
		dbSelectArea("JAV")
		JAV->(dbSetOrder(1))
		JAV->(dbSeek( xFilial("JAV") + M->JA1_CODINS + M->JA1_PROSEL + aRetFase[DEF_FASE]))
		if lAgenda
		   bSeek:= {||xFilial ("JAV")+M->JA1_CODINS+M->JA1_PROSEL+aRetFase[DEF_FASE]+ aRetFase[DEF_HIFASE] + aRetFase[DEF_HFFASE] == JAV->(JAV_FILIAL+JAV_CODCAN+JAV_CODPRO+JAV_CODFAS+JAV_HIFASE+JAV_HFFASE)	}
		Else 
		   bSeek := {||xFilial("JAV")+M->JA1_CODINS+M->JA1_PROSEL+aRetFase[DEF_FASE] == JAV->(JAV_FILIAL+JAV_CODCAN+JAV_CODPRO+JAV_CODFAS)}
		EndIf 
		
		if nOpc != 4 .And. alltrim(JA1->JA1_STATUS) $ "|03|04|05|06|10|"
			Do While JAV->(!Eof()) .And.  Eval(bSeek)   								   
				RecLock( "JAV", .F. )
				JAV->(dbDelete())
				JAV->(MsUnlock())
				JAV->(dbSkip())
			EndDo
		endif
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Grava tabela de Candidatos x Fase x Opcao de Curso ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		For nX := 1 to Len( aColsF1 ) 
		
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณVerifica se a linha foi deletada e apaga o item na JAVณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				
			if JAV->(dbSeek( xFilial("JAV") + M->JA1_CODINS + M->JA1_PROSEL + aRetFase[DEF_FASE]+ aColsF1[nX][nposcodCur])) .And. alltrim(JA1->JA1_STATUS) $ "|03|04|05|06|10|"
				If aColsF1[nX][Len(aColsF1[nX])]
				  	RecLock( "JAV", .F. )
					JAV->(dbDelete())
					JAV->(MsUnlock())
					JAV->(dbSkip())
		        Endif
			Endif      
			
			If ! aColsF1[nX][Len(aColsF1[nX])] .and. !JAV->(dbSeek( xFilial("JAV") + M->JA1_CODINS + M->JA1_PROSEL + aRetFase[DEF_FASE]+ aColsF1[nX][nposcodCur])) .and. alltrim(JA1->JA1_STATUS) $ "|03|04|05|06|10|"
				If JA1->( FieldPos( "JA1_CVEST" ) > 0 .AND. FieldPos( "JA1_CENEM" ) > 0 .AND. FieldPos( "JA1_CHIST" ) > 0)
					If JA1->JA1_CVEST == "1"
						Reclock( "JAV", .T. )
						JAV->JAV_FILIAL := xFilial( "JAV" )
						JAV->JAV_CODCAN := JA1->JA1_CODINS
						JAV->JAV_CODPRO := JA1->JA1_PROSEL
						JAV->JAV_CODFAS := cFase
						JAV->JAV_CODGAB := iif( Len( aCodGab ) == 1, aCodGab[1], "" )
						JAV->JAV_DTFASE := aRetFase[DEF_DTFASE] //aDataCand[1][DEF_DATA]
						If lAgenda
							JAV->JAV_HIFASE := aRetFase[DEF_HIFASE] 
							JAV->JAV_HFFASE := aRetFase[DEF_HFFASE]
						EndIf 						                      
						JAV->JAV_CODCUR := aColsF1[nX][nPosCodCur]
						If JAV->( FieldPos( "JAV_FORMA" )) > 0
							JAV->JAV_FORMA  := "1"
						Endif
						JAV->( MsUnlock() )
					Endif

					If JA1->JA1_CENEM == "1"
						Reclock( "JAV", .T. )
						JAV->JAV_FILIAL := xFilial( "JAV" )
						JAV->JAV_CODCAN := JA1->JA1_CODINS
						JAV->JAV_CODPRO := JA1->JA1_PROSEL
						JAV->JAV_CODFAS := cFase
						JAV->JAV_CODGAB := iif( Len( aCodGab ) == 1, aCodGab[1], "" )
						JAV->JAV_DTFASE := aRetFase[DEF_DTFASE] //aDataCand[1][DEF_DATA]    
						If lAgenda
							JAV->JAV_HIFASE := aRetFase[DEF_HIFASE] 
							JAV->JAV_HFFASE := aRetFase[DEF_HFFASE]
						EndIf 						
						JAV->JAV_CODCUR := aColsF1[nX][nPosCodCur]
						If JAV->( FieldPos( "JAV_FORMA" )) > 0
							JAV->JAV_FORMA  := "2"
						Endif
						JAV->( MsUnlock() )
					Endif

					If JA1->JA1_CHIST == "1"
						Reclock( "JAV", .T. )
						JAV->JAV_FILIAL := xFilial( "JAV" )
						JAV->JAV_CODCAN := JA1->JA1_CODINS
						JAV->JAV_CODPRO := JA1->JA1_PROSEL
						JAV->JAV_CODFAS := cFase
						JAV->JAV_CODGAB := iif( Len( aCodGab ) == 1, aCodGab[1], "" )
						JAV->JAV_DTFASE := aRetFase[DEF_DTFASE] //aDataCand[1][DEF_DATA]
						If lAgenda
							JAV->JAV_HIFASE := aRetFase[DEF_HIFASE] 
							JAV->JAV_HFFASE := aRetFase[DEF_HFFASE]
						EndIf 						
						JAV->JAV_CODCUR := aColsF1[nX][nPosCodCur]
						If JAV->( FieldPos( "JAV_FORMA" )) > 0
							JAV->JAV_FORMA  := "3"
						Endif
						JAV->( MsUnlock() )
					Endif
					
				Else
			
					Reclock( "JAV", .T. )
					JAV->JAV_FILIAL := xFilial( "JAV" )
					JAV->JAV_CODCAN := JA1->JA1_CODINS
					JAV->JAV_CODPRO := JA1->JA1_PROSEL
					JAV->JAV_CODFAS := cFase
					JAV->JAV_CODGAB := iif( Len( aCodGab ) == 1, aCodGab[1], "" )
					JAV->JAV_DTFASE := aRetFase[DEF_DTFASE] // aDataCand[1][DEF_DATA]
					If lAgenda
						JAV->JAV_HIFASE := aRetFase[DEF_HIFASE] 
						JAV->JAV_HFFASE := aRetFase[DEF_HFFASE]
					EndIf 						
					JAV->JAV_CODLOC := iif( Len(aRetFase) > 0 ,aRetFase[DEF_LOCAL],JA1->JA1_LOCAL)
					JAV->JAV_CODPRE := aRetFase[DEF_CODPRE]
					JAV->JAV_ANDAR  := aRetFase[DEF_ANDAR]
					JAV->JAV_CODSAL := aRetFase[DEF_SALA]
					JAV->JAV_CODCUR := aColsF1[nX][nPosCodCur]
					If JAV->( FieldPos( "JAV_FORMA" )) > 0
						JAV->JAV_FORMA  := "1"
					Endif				
					JAV->( MsUnlock() )
				Endif
			Endif
		Next nX
		
		cLocalAnt  := iif(valtype(aRetFase[DEF_LOCAL])!="U",aRetFase[DEF_LOCAL],JA1->JA1_LOCAL)
		cPredioAnt := aRetFase[DEF_CODPRE]
		cAndarAnt  := aRetFase[DEF_ANDAR]
		cSalaAnt   := aRetFase[DEF_SALA]
		
	endif
	
	If lAltera .And. lConfFree
		RecLock("JA1",.F.)
		JA1->JA1_STATUS := "04"
		MsUnlock()
	Endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se eh para alocar o candidato a uma sala  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If (lAlocar)		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณCaso tenha a melhoria de Sub-Divisao (Tp. Candidato / Religiao / Deficiente)ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
		If JA1->( FieldPos( "JA1_TIPREL" )) > 0
			aLocal := Aca070Lugar( JA1->JA1_CODINS,JA1->JA1_LOCAL,,,,JA1->JA1_TPCAND,,,JA1->JA1_TIPDEF,JA1->JA1_TIPREL)
		Else
			aLocal := Aca070Lugar( JA1->JA1_CODINS, JA1->JA1_LOCAL,,,,JA1->JA1_TPCAND )
		Endif
		
		If !Empty(aLocal)
			MsgInfo(STR0038)	// "Candidato alocado para prova."
		Endif
		
	ElseIf !lInclui .And. (cLocalAnt <> M->JA1_LOCAL .AND. JA1->JA1_STATUS <> "05" .OR. IIF(lAgenda, alltrim(aRetFase[DEF_HIFASE]) != alltrim(aDataCand[1,2]) .OR. alltrim(aRetFase[DEF_HFFASE]) != alltrim(aDataCand[1,3]) .OR. dtos(aRetFase[DEF_DTFASE]) != dtos(aDataCand[1,1]), dtos(aRetFase[DEF_DTFASE]) != dtos(aDataCand[1,1] ) ) )
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณCaso tenha a melhoria de Sub-Divisao (Tp. Candidato / Religiao / Deficiente)ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
		If JA1->( FieldPos( "JA1_TIPREL" )) > 0
			aLocal := Aca070Lugar( JA1->JA1_CODINS,JA1->JA1_LOCAL,,,,JA1->JA1_TPCAND,,,JA1->JA1_TIPDEF,JA1->JA1_TIPREL)
		Else
			aLocal := Aca070Lugar( JA1->JA1_CODINS, JA1->JA1_LOCAL,,,,JA1->JA1_TPCAND )
		Endif
		
		If !Empty(aLocal)		
			MsgInfo(STR0038)	// "Candidato alocado para prova."
		EndIf
	Elseif !A070FPROC(JA1->JA1_PROSEL,JA1->JA1_CODINS) .and. alltrim(JA1->JA1_STATUS) $ "|03|04|05|06|10|"  //Ainda nao processados.
	   //::Posiciona no primeiro Reg JAV do candidato.
	   cAux := alltrim(JAV->JAV_CODCAN)
	   JAV->(dbSeek(xFilial('JAV')+cAux))
	   
	   While alltrim(JAV->JAV_CODCAN) == cAux
			Reclock( "JAV", .F. )
			JAV->JAV_CODGAB := iif( Len( aCodGab ) == 1, aCodGab[1], "" )
			JAV->JAV_DTFASE := aDataCand[1][DEF_DATA]
			If lAgenda
				JAV->JAV_HIFASE := aDataCand[1][DEF_HORADE] 
				JAV->JAV_HFFASE := aDataCand[1][DEF_HORAATE]
			EndIf 						
			JAV->JAV_CODLOC := iif(Len(aRetFase) > 0,aRetFase[DEF_LOCAL],JA1->JA1_LOCAL)
			JAV->( MsUnlock() )
			JAV->(dbSkip())
		EndDo	
	Endif
	
	//Ponto de entrada que permite Alterar dados da alocacao do Candidato.
	//O P.E. sera chamado toda vez que houver alteracao em qualquer dado do candidato
	if ExistBlock("AC070AltLoc") .and. lAltera
		ExecBlock( "AC070AltLoc",.F.,.F., {JAV->JAV_CODCAN,JAV->JAV_CODPRO,JAV->JAV_CODFAS,JAV->JAV_CODGAB,JAV->JAV_DTFASE,JAV->JAV_CODLOC,JAV->JAV_CODPRE,JAV->JAV_ANDAR,JAV->JAV_CODSAL} )
	endif

	aJaxAnt	:= {}
	JAX->( DbSetOrder(1) )
	For nB := 1 To Len(aColsF1)
		If JAX->(dbSeek(xFilial("JAX")+M->JA1_CODINS+aColsF1[nB][nPosItem]))
			Aadd(aJaxAnt,{JAX->JAX_CODCUR, JAX->JAX_STATUS})
			RecLock("JAX",.F.)
	   		JAX->(dbDelete())
	   		JAX->(MsUnlock())
	  	Endif
  	next nB
	
	For nX := 1 To Len(aColsF1)
		If !aColsF1[nX][Len(aColsF1[nX])]
			If JAX->(dbSeek(xFilial("JAX")+M->JA1_CODINS+aColsF1[nX][nPosItem]) )
				RecLock("JAX",.F.)
			Else
				RecLock("JAX",.T.)
			Endif

			nPosN1 := aScan( aJaxAnt, { |x| Alltrim(x[1]) == Alltrim(aColsF1[nX][nPosCodCur]) } ) 
			JAX->JAX_STATUS := iif( nPosN1 > 0, aJaxAnt[nPosN1][2], "03" )
			JAX->JAX_FILIAL := xFilial("JAX")
			JAX->JAX_CODCAN := cCodCand
			For nY := 1 To Len(aColsF1[nX])-1
				If aDadosJAX[nY][2] <> "V" .and. alltrim(aDadosJAX[nY][1]) != "JAX_STATUS"
					FieldPut( FieldPos(aDadosJAX[nY][1]), aColsF1[nX][nY] )
				Endif
			Next nY
			cItem := SomaIt(cItem)
			JAX->JAX_ITEM := cItem
			JAX->(MsUnlock())
		Endif
	Next nX
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณFaz a gravacao do JAQ - Candidato x Formas de Comunicacao ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("JAQ")
	dbSetOrder(3)
	If lAltera
		For nX := 1 to Len(aColsF2)
			If aColsF2[nX][Len(aColsF2[nX])]
				If dbSeek(xFilial("JAQ")+M->JA1_CODINS+aColsF2[nX][nPosJAQItem])
					RecLock("JAQ",.F.)
					dbDelete()
					MsUnlock()
				Endif
			Endif
		Next nX
	Endif
	
	cItem 		:= Repl("0",TamSx3("JAQ_ITEM")[1])
	For nX := 1 to Len(aColsF2)
		If !aColsF2[nX][Len(aColsF2[nX])]
			If dbSeek(xFilial("JAQ")+M->JA1_CODINS+aColsF2[nX][nPosJAQItem])
				RecLock("JAQ",.F.)
			Else
				RecLock("JAQ",.T.)
			Endif
			JAQ->JAQ_FILIAL := xFilial("JAQ")
			JAQ->JAQ_CODCAN := cCodCand
			For nY := 1 to Len(aColsF2[nX])-1
				If aDadosJAQ[nY][2] <> "V"
					FieldPut( FieldPos(aDadosJAQ[nY][1]), aColsF2[nX][nY] )
				Endif
			Next nY
			cItem := SomaIt(cItem)
			JAQ->JAQ_ITEM := cItem
			MsUnlock()
		Endif
	Next nX
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณIncluido por Carlos Queiroz - 25/05/05ณ
	//ณDeleta ENEM.                          ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	If lExistJDP
		If !lInclui
			dbSelectArea("JDP")
			dbSetOrder(1)
			If dbSeek(xFilial("JDP")+M->JA1_CODINS)
				while !eof() .and. xFilial("JDP")+M->JA1_CODINS == JDP->JDP_FILIAL+JDP->JDP_CODINS
					RecLock("JDP",.F.)
					dbDelete()
					MsUnlock()
					dbSelectArea("JDP")
					dbSkip()
				EndDo
			Endif
		EndIf
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณIncluido por Carlos Queiroz - 25/05/05ณ
	//ณGrava ENEM.                           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If JA1->( FieldPos( "JA1_CENEM" )) > 0	
			If M->JA1_CENEM == "1"
				For nX := 1 To Len(aColsF3)
					If !aColsF3[nX][Len(aColsF3[nX])]
						
						RecLock("JDP",.T.)
						
						JDP->JDP_FILIAL := xFilial("JDP")
						JDP->JDP_CODINS := cCodCand         //M->JA1_CODINS
						For nY := 1 To Len(aColsF3[nX])-1
							If aDadosJDP[nY][2] <> "V"
								FieldPut( FieldPos(aDadosJDP[nY][1]), aColsF3[nX][nY] )
							Endif
						Next nY
						
						MsUnlock()
					Endif
				Next nX
			EndIf
		Endif
	Endif
		
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณIncluido por Carlos Queiroz - 25/05/05ณ
	//ณDeleta Historico Escolar.             ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	If lExistJH9
		If !lInclui
			dbSelectArea("JH9")
			dbSetOrder(1)
			If dbSeek(xFilial("JH9")+M->JA1_CODINS)
				while !eof() .and. xFilial("JH9")+M->JA1_CODINS == JH9->JH9_FILIAL+JH9->JH9_CODINS
					RecLock("JH9",.F.)
					dbDelete()
					MsUnlock()
					dbSelectArea("JH9")
					dbSkip()
				EndDo
			Endif
		EndIf
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณIncluido por Carlos Queiroz - 25/05/05ณ
		//ณGrava Historico Escolar.              ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If JA1->( FieldPos( "JA1_CHIST" )) > 0
			If M->JA1_CHIST == "1"
				For nX := 1 To Len(aColsF4)
					If !aColsF4[nX][Len(aColsF4[nX])]
						
						RecLock("JH9",.T.)
						
						JH9->JH9_FILIAL := xFilial("JH9")
						JH9->JH9_CODINS := cCodCand         //M->JA1_CODINS
						For nY := 1 To Len(aColsF4[nX])-1
							If aDadosJH9[nY][2] <> "V"
								FieldPut( FieldPos(aDadosJH9[nY][1]), aColsF4[nX][nY] )
							Endif
						Next nY
						
						MsUnlock()
					Endif
				Next nX
			EndIf
		Endif
	Endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGrava registro no SE1 (Contas a Receber) de acordo com a taxa deณ
	//ณpercentual.                                                     ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	dbSelectArea("JA6")
	dbSetOrder(1)
	dbSeek(xFilial("JA6")+M->JA1_PROSEL)
	
	if lMudaConv
		
		SE1->( dbSetOrder(1) )
		if SE1->( dbSeek( xFilial("SE1")+JA1->( JA1_PRFTIT+JA1_NUMTIT+JA1_PARTIT+JA1_TIPTIT ) ) )
			RecLock("SE1",.F.)
			SE1->( dbDelete() )
			SE1->( msUnlock() )
		endif
		
		
		RecLock("JA1",.F.)
		JA1->JA1_PRFTIT	:= ""
		JA1->JA1_NUMTIT	:= ""
		JA1->JA1_PARTIT	:= ""
		JA1->JA1_TIPTIT := ""
		JA1->( msUnlock() )
	endif
	
	
	If ( lInclui .or. lMudaConv ) .and. ( JA6->JA6_VALOR * ((100 - M->JA1_DESCON) / 100) ) > 0
		
		dbSelectArea("SA1")
		dbSetOrder(1)
		dbSeek(xFilial("SA1")+cCliente)
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณGrava o titulo.ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		//Alteracoes incluidas por carlos queiroz em 25/05/05
		if !empty(aTitPg2)
			cNumBol := aTitPg2[1][1]
			lSe1 := .f.
		endif
		
		If Empty(cNumBol)
			
			cTitulo := GetSxeNum("SE1","E1_NUM")
			
			// Verifica se existe algum titulo com esta numeracao
			SE1->( dbSetOrder( 1 ) )	// Filial + Prefixo + Titulo + Parcela + Tipo
			Do While SE1->( dbSeek( xFilial( "SE1" ) + cPrfPS + cTitulo + cParPS + cTipPS ) )
				cTitulo := GetSxeNum("SE1","E1_NUM")
				ConfirmSx8()
			EndDo
			
		Else
			cTitulo := cNumBol
			cNumBol := ""
		EndIf
		
		dbSelectArea("SE1")
		dbSetOrder(1)
		SE1->( dbSeek( xFilial( "SE1" ) + cPrfPS + cTitulo + cParPS + cTipPS ) )
		RecLock("SE1",lSe1)
		SE1->E1_FILIAL	:= xFilial("SE1")
		SE1->E1_PREFIXO	:= cPrfPS
		SE1->E1_NUM		:= cTitulo
		SE1->E1_TIPO	:= cTipPS
		SE1->E1_CLIENTE	:= SA1->A1_COD
		SE1->E1_NOMCLI	:= SA1->A1_NOME
		SE1->E1_LOJA	:= SA1->A1_LOJA
		SE1->E1_EMISSAO	:= dDataBase
		SE1->E1_VENCTO	:= If(Empty(dVencto),JA6->JA6_VENCIM,dVencto)
		SE1->E1_PARCELA := cParPS
		SE1->E1_VENCREA	:= DataValida(SE1->E1_VENCTO,.T.)
		SE1->E1_VALOR	:= JA6->JA6_VALOR * ((100 - M->JA1_DESCON) / 100)
		SE1->E1_NATUREZ	:= &(GetMv("MV_ACNATPS"))
		SE1->E1_HIST	:= &(GetMv("MV_ACHISPS"))
		SE1->E1_EMIS1	:= dDataBase
		SE1->E1_SALDO	:= SE1->E1_VALOR
		SE1->E1_VENCORI	:= SE1->E1_VENCTO
		SE1->E1_MOEDA 	:= 1
		SE1->E1_VLCRUZ	:= xMoeda(SE1->E1_VALOR,1,1,SE1->E1_EMISSAO)
		SE1->E1_STATUS	:= "A"
		SE1->E1_ORIGEM	:= "ACAA070"
		SE1->E1_FLUXO 	:= "S"
		SE1->E1_FILORIG	:= xFilial("SE1")
		SE1->E1_INSCRIC	:= M->JA1_CODINS
		SE1->E1_PORTADO	:= JA6->JA6_BANCO
		SE1->E1_AGEDEP	:= JA6->JA6_AGENCI
		SE1->E1_CONTA	:= JA6->JA6_NUMCON
		SE1->E1_SITUACA := iif(!Empty(SE1->E1_PORTADO),'1','0')
		SE1->(MsUnlock())
		
		if empty(aTitPg2)
			ConfirmSx8()
		endif
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณGrava as informacoes do titulo no JA1 - Cadastro de Candidatos ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		dbSelectArea("JA1")
		RecLock("JA1",.F.)
		JA1->JA1_PRFTIT	:= SE1->E1_PREFIXO
		JA1->JA1_NUMTIT	:= SE1->E1_NUM
		JA1->JA1_PARTIT	:= SE1->E1_PARCELA
		JA1->JA1_TIPTIT := SE1->E1_TIPO
		JA1->(MsUnlock())
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณPonto de entrada executado apos a geracao do titulo de inscricao do candidato       ณ 
		//|Primeiro parametro carrega .F. para identificar que inscricao foi realizada via ERP ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		if ExistBlock('AC070GrvTit')
			aArea := getArea()
			ExecBlock('AC070GrvTit',.F.,.F.,{.F.,SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,JA1->JA1_CODINS,JA1->JA1_NOME,JA1->JA1_CPF,JA1->JA1_RG}) 
			RestArea(aArea)
		Endif
		
	Endif
Else
	// ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::
	// :::: PROCEDIMENTO WEB ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::
	// ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::
	// ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::
	
	
	
	// DEFINICAO DA REGRA DO CEP - REFERENCIA WEBGALU()
	// -------------------------------------------------------------------------------------------------
	// -------------------------------------------------------------------------------------------------
	
	
	if bCep
		
		nPos1		:= aScan( aDadosJA1, { |x| Alltrim(x[1])=="JA1_CEP" } )
		nPos2		:= aScan( aDadosJA1, { |x| Alltrim(x[1])=="JA1_CEPPRF" } )
		nPosN1		:= aScan( aDadosJA1, { |x| Alltrim(x[1])=="JA1_NUMERO" } )
		nPosN2		:= aScan( aDadosJA1, { |x| Alltrim(x[1])=="JA1_NUMPRF" } )
		
		
		// PRIMEIRA VERIFICACAO DE CEP..
		// VERIFICAR SE EXISTEM RESTRICOES PARA O NUMERO INFORMADO E O CEP DIGITADO
		// PARA VERIFICAR CEP ( <parametro cep>,6,lweb,numero a ser verificado )
		
		
		// numero residencia
		If nPosN1 > 0
			aCep	     	:= Cep(aDadosJa1[nPos1][2],6,.T.,aDadosJa1[nPosN1][2])
			
			if len(aCep) > 0
				
				// retornar para o site
				AADD(aRet,{"ERRO",aCep[1]})
				
				//abortar gravacao e voltar para o apw -- houve erro
				Return aRet
				
			endif
			
		Endif
		
		// numero comercial
		If nPosN2 > 0  .and. !empty(aDadosJA1[nPos2][2]) 
			aCep	     	:= Cep(aDadosJa1[nPos2][2],6,.T.,aDadosJa1[nPosN2][2])
			
			if len(aCep) > 0
				
				// retornar para o site
				AADD(aRet,{"ERRO",aCep[1]})
				
				//abortar gravacao e voltar para o apw -- houve erro
				Return aRet
				
			endif
			
		Endif
		
		If nPos1 > 0
			aCep	     	:= Cep(aDadosJa1[nPos1][2],5)
			If Empty(aCep[3])
				nErro := 1
			ELSE
				cEnderecoTmp	 := if( !Empty(aCEP[1]), aCEP[1], cEnd )
				cBairroTmp   	 := if( !Empty(cBai), cBai, aCEP[2] )
				cCidadeTmp  	 := aCEP[3]
				cEstadoTmp       := aCEP[4]
				
				// verifica se houve erro na digitacao do endereco
				if ( !Empty(aCEP[1]) .AND. Alltrim(cEnd) != alltrim(aCEP[1]) )
					nErro := 3
				endif
			ENDIF
		Endif
		
		If nPos2 > 0
			
			// se tiver cep ::: fazer verificacao
			if !Empty(aDadosJa1[nPos2][2])
				
				aCEPPrf	    := Cep(aDadosJa1[nPos2][2],5)
				If Empty(aCEPprf[3])
					nErro := 2
				Else
					cEndPrfTmp	:= if( !Empty(aCEPprf[1]), aCEPprf[1], cEndPrf )
					cBaiPrfTmp	:= if( !Empty(cBaiPrf), cBaiPrf, aCEPprf[2] )
					cCidPrfTmp	:= aCEPPrf[3]
					cEstPrfTmp	:= aCEPPrf[4]
					// verifica se houve erro na digitacao do endereco
					if ( !Empty(aCEPPrf[1]) .AND. Alltrim(cEndPrf) != alltrim(aCEPPrf[1]) )
						nErro := 3
					endif
				EndIf
				
			Endif
			
		Endif
		
	Endif
	
	
	If nErro >0
		if nErro > 0 .AND. nErro < 4
			cRet := Alltrim(aCep[5])+STR0064
		Else
			cRet := Alltrim(aCep[5])+STR0065
		Endif
		
		// retornar para o site o c๓digo da inscricao e o boleto gerado
		AADD(aRet,{STR0060,cRet})
		
		
		//abortar gravacao e voltar para o apw -- houve erro
		Return aRet
	Endif
	// FIM DA REGRA DO CEP
	
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณFaz a gravacao do JA1 - Cadastro de Candidatos ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	// Primeiro cria o numero da inscricao
	
	nSaveSX8 := GetSX8Len()

	cCodVar := CriaVar("JA1_CODINS")
	if Empty(cCodVar)
 		cCodVar := GetSxeNum("JA1","JA1_CODINS")
	endif
	
	while GetSX8Len() > nSaveSX8
		ConfirmSx8()
	end

	nSaveSX8 := GetSX8Len()
	
	// Depois Cria o numero do titulo no financeiro
	cTitulo := GetSxeNum("SE1","E1_NUM")
	// Verifica se existe algum titulo com esta numeracao
	SE1->( dbSetOrder( 1 ) )	// Filial + Prefixo + Titulo + Parcela + Tipo
	While SE1->( dbSeek( xFilial( "SE1" ) + cPrfPS + cTitulo + cParPS + cTipPS ) )
		cTitulo := GetSxeNum("SE1","E1_NUM")
	End

	while GetSX8Len() > nSaveSX8
		ConfirmSx8()
	end
	
	// POSICIONA PROCESSO SELETIVO
	JA6->(dbSetOrder(1))
	// substituido variavel de memoria por array de pesquisa
	JA6->(dbSeek(xFilial("JA6")+aWeb[1])) //processo seletivo
	
	// verifica se eh um processo free
	cFree := iif(JA6->JA6_VALOR == 0,"S","N")
	
	if cFree == "S"
		
		nPosLoc := aScan( aDadosJA1, {|x| x[1] == "JA1_LOCAL"} )
		
		nPosWFree := aScan(aDadosJA1,{|x| Alltrim(x[1])=="JA1_TPCAND" } )       
		nPosTipDef:= aScan(aDadosJA1,{|x| Alltrim(x[1])=="JA1_TIPDEF" } )
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณCaso tenha a melhoria de Sub-Divisao (Tp. Candidato / Religiao / Deficiente)ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If JA1->( FieldPos( "JA1_TIPREL" )) > 0	
			nPosTipRel := aScan(aDadosJA1,{|x| Alltrim(x[1])=="JA1_TIPREL" } )
		Endif
		
		if nPosWFree > 0
			AADD(aWebFREE,aDadosJA1[nPosWFree][2])
			cTpCand := aDadosJA1[nPosWFree][2] 	// Tipo do Candidato
			cTipDef := aDadosJA1[nPosTipDef][2]	// Tipo Deficiencia 
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณCaso tenha a melhoria de Sub-Divisao (Tp. Candidato / Religiao / Deficiente)ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If JA1->( FieldPos( "JA1_TIPREL" )) > 0	
				cTipRel := aDadosJA1[nPosTipRel][2] // Religiao
			Endif		
		endif
		AADD(aWebFREE,Padr(aWeb[1],TamSx3("JA6_CODIGO")[1])) // Processo Seletivo
		
		nPosWFree := 0
		nPosWFree := aScan(aDadosJA1,{|x| Alltrim(x[1])=="JA1_CPF" } )
		
		if nPosWFree > 0
			AADD(aWebFREE,aDadosJA1[nPosWFree][2])
		endif
		
		if nPosLoc > 0
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณPara Inscricoes Gratuitas nao grava o Boleto, porem o aluno sera alocado na ณ
			//ณsala de sua caracteristica ou geral.										   ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณCaso tenha a melhoria de Sub-Divisao (Tp. Candidato / Religiao / Deficiente)ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If JA1->( FieldPos( "JA1_TIPREL" )) > 0	
				aWebRet := ACA070LUGAR(cCodVar,aDadosJA1[nPosLoc][2],aWebFREE, ,aWeb[1] ,cTpCand ,cDPrvWeb,aDadosJAX, cTipDef, cTipRel) // Inscricao, Codigo Local, Webfree, Data Prova Selecionada
    		Else
				aWebRet := ACA070LUGAR(cCodVar,aDadosJA1[nPosLoc][2],aWebFREE, ,aWeb[1] ,cTpCand ,cDPrvWeb,aDadosJAX) // Inscricao, Codigo Local, Webfree, Data Prova Selecionada
			Endif		
			if len(aWebRet) == 0
				// retornar para o site erro de transacao
				AADD(aRet,{STR0060,STR0061+"<br>"+STR0062})
				Return aRet
				
			endif
			
		endif
		
	endif
	
	// -=-=-=-=-=-=-=-=-=-=-=- inicio do bloco de abertura de transacao -=-=-=-=-=-=-=-=-=-=-
	BEGIN TRANSACTION
	// -=-=-=-=-=-=-=-=-=-=-=- inicio do bloco de abertura de transacao -=-=-=-=-=-=-=-=-=-=-
	
	dbSelectArea("JA1")
	dbSetOrder(1)
	
	RecLock("JA1",.T.) // incluir candidato
	
	// Incluir candidato
	
	JA1->JA1_FILIAL := xFilial("JA1")		// incluir codigo de inscricao do candidato
	JA1->JA1_CODINS := cCodVar			// nao existe no formulario os campos abaixo...fora do loop
	JA1->JA1_TIPCAN := '1'    // SEM VINCULO
	JA1->JA1_TIPO   := '2'    // NORMAL
	JA1->JA1_STCOM  := '05'   // STATUS DE COMUNICACAO
	JA1->JA1_FASATU := '001'  // FASE ATUAL
	
	JA1->JA1_END	 := cEnderecoTmp
	JA1->JA1_BAIRRO	 := cBairroTmp
	JA1->JA1_CIDADE	 := cCidadeTmp
	JA1->JA1_ESTADO  := cEstadoTmp
	
	JA1->JA1_ENDPRF	 := cEndPrfTmp
	JA1->JA1_BAIPRF  := cBaiPrfTmp
	JA1->JA1_CIDPRF  := cCidPrfTmp
	JA1->JA1_ESTPRF	 := cEstPrfTmp
	
	JA1->JA1_LOCINS := GetMv("MV_ACWINSC",,"") // LOCAL DE INSCRICAO
	JA1->JA1_EMISSA := date()
	JA1->JA1_TIPDEF := CriaVar("JA1_TIPDEF")          
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณNovo campo para tratamento da Religiao		  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If JA1->( FieldPos( "JA1_TIPREL" )) > 0
		JA1->JA1_TIPREL := CriaVar("JA1_TIPREL") 	
	Endif
	
	For nX := 1 To Len(aDadosJA1)
		nPosCpo := FieldPos(aDadosJA1[nX][1])
		If nPosCpo > 0
			FieldPut( nPosCpo , aDadosJA1[nX][2] )
		Endif
	Next nX
	
	// site nao eh conf free ( variavel consta para documentacao de codigo )
	lConfFree := .F.
	
	If JA1->JA1_DESCON < 100 .AND. cFree <> "S"
		JA1->JA1_STATUS 	:= "05"
	Else
		//quando for conferencia free = sim e inscri็ใo WEB, nใo eh necessario a confirma็ใo, o mesmo jแ ้ alocado 
		// e deve estar com o status de confirmado
		JA1->JA1_STATUS := "04"
		lAlocar := .T.
	Endif
	
	// verifica se curso eh gratuito, carregar array que sera usado na rotina de alocacao do aluno
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณNovo campo para tratamento da Religiao		  ณ
	//ณCaso seja Adventista tem Horario Diferenciado  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If JA1->( FieldPos( "JA1_TIPREL" )) > 0
		iif (JA1->JA1_TIPREL == '1', JA1->JA1_HORDIF := '1',JA1->JA1_HORDIF := '2')		
	Else
		iif (JA1->JA1_TPCAND == '4', JA1->JA1_HORDIF := '1',JA1->JA1_HORDIF := '2')
	Endif
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณFaz a gravacao do JAX - Candidato x Opcoes de Curso ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("JAX")
	dbSetOrder(1)
	
	For nX := 1 To Len(aDadosJAX)
		
		RecLock("JAX",.T.)
		
		JAX->JAX_FILIAL := xFilial("JAX")
		JAX->JAX_CODCAN := cCodVar
		JAX->JAX_CODCUR := aDadosJAX[nX][2]
		JAX->JAX_STATUS := "03" 
		cItem := SomaIt(cItem)
		JAX->JAX_ITEM := cItem
		
		// carregar retorno para protocolo com opcoes de curso
		AADD(aCursos,{aDadosJAX[nX][2],alltrim(Posicione("JAH",1,xFilial("JAH")+aDadosJAX[nX][2],"JAH_DESC"))})
		
		JAX->( MsUnlock() )
		
	Next nX
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณFaz a gravacao do JAQ - Candidato x Formas de Comunicacao ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("JAQ")
	dbSetOrder(3)
	
	cItem 		:= Repl("0",TamSx3("JAQ_ITEM")[1])
	
	RecLock("JAQ",.T.)
	
	JAQ->JAQ_FILIAL := xFilial("JAQ")
	JAQ->JAQ_CODCAN := cCodVar
	JAQ->JAQ_FORMA  := "001"
	
	cItem := SomaIt(cItem)
	
	JAQ->JAQ_ITEM := cItem
	
	JAQ->( MsUnlock() )
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณgravacao das pesquisas do formulario - JDLณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	dbSelectArea("JDL")
	dbSetOrder(1)
	
	for nJDL := 1 to len(aPesq)
		
		RecLock("JDL",.T.)
		JDL->JDL_FILIAL    := xFilial("JDL")
		JDL->JDL_CODINS    := cCodVar
		JDL->JDL_CODPRO    := JA1->JA1_PROSEL
		JDL->JDL_CODPGT    := aPesq[nJDL][1]
		JDL->JDL_CODRES    := aPesq[nJDL][2]
		JDL->( MsUnlock() )
		
	next nJDL
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGrava registro no SE1 (Contas a Receber) de acordo com a taxa deณ
	//ณpercentual.                                                     ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("SA1")
	dbSetOrder(1)
	dbSeek(xFilial("SA1")+cCliente)
	
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณPosiciona o Cad. de Processo Seletivo. ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("JA6")
	dbSetOrder(1)
	dbSeek(xFilial("JA6")+aWeb[1]) // processo seletivo
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณGrava o titulo.ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	// gravar o titulo somente se o processo for pago
	
	
	if cFree == "N"
		
		dbSelectArea("SE1")
		dbSetOrder(1)
		
		RecLock("SE1",.T.)
		
		cSE1Cli       := Substr(GetMv("MV_CLICAND"),1,(TamSx3("E1_CLIENTE")[1])) // armazenar o cliente padrao
		cSE1Loja      := Substr(GetMv("MV_CLICAND"),(TamSx3("E1_CLIENTE")[1])+1,2) // armazenar a filial do cliente padrao
		
		SE1->E1_FILIAL	:= xFilial("SE1")
		SE1->E1_PREFIXO	:= cPrfPS
		SE1->E1_NUM		:= cTitulo
		SE1->E1_TIPO	:= cTipPS
		SE1->E1_CLIENTE	:= cSE1Cli
		SE1->E1_NOMCLI	:= Posicione("SA1",1,xFilial("SA1")+cSE1Cli+cSE1Loja,"A1_NOME")
		SE1->E1_LOJA	:= cSE1Loja
		SE1->E1_EMISSAO	:= dDataBase
		SE1->E1_VENCTO	:= If(Empty(dVencto),JA6->JA6_VENCIM,dVencto)
		SE1->E1_PARCELA := cParPS
		SE1->E1_VENCREA	:= DataValida(SE1->E1_VENCTO,.T.)
		SE1->E1_VALOR	:= JA6->JA6_VALOR * ((100 - JA1->JA1_DESCON) / 100)
		SE1->E1_NATUREZ	:= &(GetMv("MV_ACNATPS"))
		SE1->E1_HIST	:= &(GetMv("MV_ACHISPS"))
		SE1->E1_EMIS1	:= dDataBase
		SE1->E1_SALDO	:= SE1->E1_VALOR
		SE1->E1_VENCORI	:= SE1->E1_VENCTO
		SE1->E1_MOEDA 	:= 1
		SE1->E1_VLCRUZ	:= xMoeda(SE1->E1_VALOR,1,1,SE1->E1_EMISSAO)
		SE1->E1_STATUS	:= "A"
		SE1->E1_ORIGEM	:= "ACAA070"
		SE1->E1_FLUXO 	:= "S"
		SE1->E1_FILORIG	:= xFilial("SE1")
		SE1->E1_MULTNAT := "2" // MULTIPLAS NATUREZAS = NAO
		SE1->E1_INSCRIC	:= cCodVar
		SE1->E1_PORTADO	:= JA6->JA6_BANCO
		SE1->E1_AGEDEP	:= JA6->JA6_AGENCI
		SE1->E1_CONTA	:= JA6->JA6_NUMCON
		SE1->E1_SITUACA := iif(!Empty(SE1->E1_PORTADO),'1','0')
		SE1->( MsUnlock() )
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณGrava as informacoes do titulo no JA1 - Cadastro de Candidatos ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		
		JA1->JA1_NUMTIT	:= SE1->E1_NUM
		JA1->JA1_PRFTIT	:= SE1->E1_PREFIXO
		JA1->JA1_PARTIT	:= SE1->E1_PARCELA
		JA1->JA1_TIPTIT	:= SE1->E1_TIPO  
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณPonto de entrada executado apos a geracao do titulo de inscricao do candidato       ณ 
		//|Primeiro parametro carrega .T. para identificar que inscricao foi realizada via ERP ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		if ExistBlock('AC070GrvTit')
			aArea := getArea()
			ExecBlock('AC070GrvTit',.F.,.F.,{.T.,SE1->E1_PREFIXO,SE1->E1_NUM,SE1->E1_PARCELA,SE1->E1_TIPO,JA1->JA1_CODINS,JA1->JA1_NOME,JA1->JA1_CPF,JA1->JA1_RG}) 
			RestArea(aArea)
		Endif
		
	endif
	
	if cFree == "S"
		if Len(aWebRet) > 0
			JA1->JA1_LOCAL 	:= aWebRet[1]
			JA1->JA1_CODPRE	:= aWebRet[2]
			JA1->JA1_CODAND	:= aWebRet[3]
			JA1->JA1_CODSAL	:= aWebRet[4]
		endif
	else
		
		nX := 0     
	    
		aDataCand := A070DtFsW(JA1->JA1_PROSEL,Substr(Httppost->dtprova,1,TamSx3("JAI_ITEM")[1]))
		aCodGab := ACRetGab( JA1->JA1_PROSEL, '001', STOD(cDPrvWeb),aDataCand)
		
		For nX := 1 To Len(aDadosJAX)

			If JA1->( FieldPos( "JA1_CVEST" ) > 0 .AND. FieldPos( "JA1_CENEM" ) > 0 .AND. FieldPos( "JA1_CHIST" ) > 0) 
				If JA1->JA1_CVEST == "1"
					Reclock( "JAV", .T. )
					JAV->JAV_FILIAL := xFilial( "JAV" )
					JAV->JAV_CODCAN := cCodVar
					JAV->JAV_CODPRO := JA1->JA1_PROSEL
					JAV->JAV_CODFAS := '001'
					JAV->JAV_CODGAB := iif( Len( aCodGab ) == 1, aCodGab[1], "" )
					JAV->JAV_DTFASE := STOD(cDPrvWeb)
					JAV->JAV_CODCUR := aDadosJAX[nX][2]
					JAV->JAV_CODLOC := ""
					JAV->JAV_CODPRE := ""
					JAV->JAV_ANDAR  := ""
					JAV->JAV_CODSAL := ""
					If JAV->( FieldPos( "JAV_FORMA" )) > 0
						JAV->JAV_FORMA  := "1"
					Endif
					if lAgenda
					 	JAV->JAV_HIFASE := cHoraI
					 	JAV->JAV_HFFASE := cHoraF
					endif
					JAV->( MsUnlock() )
				Endif

				If JA1->JA1_CENEM == "1"
					Reclock( "JAV", .T. )
					JAV->JAV_FILIAL := xFilial( "JAV" )
					JAV->JAV_CODCAN := cCodVar
					JAV->JAV_CODPRO := JA1->JA1_PROSEL
					JAV->JAV_CODFAS := '001'
					JAV->JAV_CODGAB := iif( Len( aCodGab ) == 1, aCodGab[1], "" )
					JAV->JAV_DTFASE := STOD(cDPrvWeb)
					JAV->JAV_CODCUR := aDadosJAX[nX][2]
					JAV->JAV_CODLOC := ""
					JAV->JAV_CODPRE := ""
					JAV->JAV_ANDAR  := ""
					JAV->JAV_CODSAL := ""
					If JAV->( FieldPos( "JAV_FORMA" )) > 0
						JAV->JAV_FORMA  := "2"
					Endif
					if lAgenda
					 	JAV->JAV_HIFASE := cHoraI
					 	JAV->JAV_HFFASE := cHoraF
					endif
					JAV->( MsUnlock() )
				Endif

				If JA1->JA1_CHIST == "1"
					Reclock( "JAV", .T. )
					JAV->JAV_FILIAL := xFilial( "JAV" )
					JAV->JAV_CODCAN := cCodVar
					JAV->JAV_CODPRO := JA1->JA1_PROSEL
					JAV->JAV_CODFAS := '001'
					JAV->JAV_CODGAB := iif( Len( aCodGab ) == 1, aCodGab[1], "" )
					JAV->JAV_DTFASE := STOD(cDPrvWeb)
					JAV->JAV_CODCUR := aDadosJAX[nX][2]
					JAV->JAV_CODLOC := ""
					JAV->JAV_CODPRE := ""
					JAV->JAV_ANDAR  := ""
					JAV->JAV_CODSAL := ""
					If JAV->( FieldPos( "JAV_FORMA" )) > 0
						JAV->JAV_FORMA  := "3"
					Endif
					if lAgenda
					 	JAV->JAV_HIFASE := cHoraI
					 	JAV->JAV_HFFASE := cHoraF
					endif
					
					JAV->( MsUnlock() )
				Endif
	   		Else
				Reclock( "JAV", .T. )
				JAV->JAV_FILIAL := xFilial( "JAV" )
				JAV->JAV_CODCAN := cCodVar
				JAV->JAV_CODPRO := JA1->JA1_PROSEL
				JAV->JAV_CODFAS := '001'
				JAV->JAV_CODGAB := iif( Len( aCodGab ) == 1, aCodGab[1], "" )
				JAV->JAV_DTFASE := STOD(cDPrvWeb)
				JAV->JAV_CODCUR := aDadosJAX[nX][2]
				JAV->JAV_CODLOC := JA1->JA1_LOCAL
				JAV->JAV_CODPRE := ""
				JAV->JAV_ANDAR  := ""
				JAV->JAV_CODSAL := ""
				If JAV->( FieldPos( "JAV_FORMA" )) > 0
					JAV->JAV_FORMA  := "1"
				Endif
				if lAgenda
				 	JAV->JAV_HIFASE := cHoraI
				 	JAV->JAV_HFFASE := cHoraF
				endif			
				JAV->( MsUnlock() )
			Endif
				
		Next nX
		
		
	endif
	
	JA1->( MsUnlock() )

	If ExistBlock("AC070GRV")        // PE criado para tratar a gravacao.
		ExecBlock("AC070GRV",.F.,.F.,{JA1->JA1_CODINS} )
	EndIf
	// fazer a gravacao dos memos - rotina de memo nao permite que se grava transacional
	//   ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//   ณgravacao das pesquisas do formulario - JDL /  MEMOณ
	//   ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	nJDL := 0
	
	for nJDL := 1 to len(aMemo)
		
		if RecLock("JDL",.T.)
			JDL->JDL_FILIAL    := xFilial("JDL")
			JDL->JDL_CODINS    := cCodVar
			JDL->JDL_CODPRO    := JA1->JA1_PROSEL
			JDL->JDL_CODPGT    := aMemo[nJDL][1]
			JDL->JDL_CODRES    := ""
			
			MSMM(,TamSx3("JDL_DISSER")[1],,aMemo[nJDL][2],1,,,"JDL","JDL_MEMO1")
			JDL->(MsUnlock())
			
		endif
		
	next nJDL
	
	// gerar numero criptografado para boleto gerado
	cRet := ACAWCrip(padr(JA1->JA1_PRFTIT,TamSX3("E1_PREFIXO")[1])+padr(JA1->JA1_NUMTIT,TamSx3("E1_NUM")[1])+padr(JA1->JA1_PARTIT,TamSx3("E1_PARCELA")[1])+padr(JA1->JA1_TIPTIT,TamSx3("E1_TIPO")[1]))

	// retornar para o site o c๓digo da inscricao e o boleto gerado
	AADD(aRet,{cCodVar,cRet,aCursos,cFree})
	END TRANSACTION
	// -=-=-=-=-=-=-=-=-=-=-=- final do bloco de fechamento de transacao -=-=-=-=-=-=-=-=-=-=-
	
	
	
	If empty(aRet)
		// Se aRet chegou aki nao alimentado ... opa ....
		// algo horrivel aconteceu... pois o aRet deveria chegar aki alimentado !
		AADD(aRet,{STR0060,STR0063+Procname(0)+" ***"})
	Endif
	
Endif

Return( iif( len(aWeb) > 0, aRet, .T. ) )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAca070LinOkบAutor ณAndre Veiga         บ Data ณ  09/11/01   บฑฑ
ฑฑฬออออออออออุอออออออออออสออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz a validacao da digitacao dos dados do aCols.            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณAca070LinOk ( nExpN1, nExpN2)                               บฑฑ
ฑฑบ          ณ              nExpN1 - Numero do folder onde esta a aCols   บฑฑ
ฑฑบ          ณ              nExpN2 - Numero do novo folder selecionado    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณLogico                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa070                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Aca070LinOk( nFolder, nNewFolder )

Local lRet 				:= .T.
Local nA             := 0
Local nB             := 0
Local nX             := 0
Local nQtdeCur       := 0
Local nPosJAX_CODCUR	:= aScan(aHeaderF1,{|x| Alltrim(x[2])=="JAX_CODCUR" } )
Local nPosJAQ_FORMA 	:= aScan(aHeaderF2,{|x| Alltrim(x[2])=="JAQ_FORMA" } )

If nFolder == 1 .And. nEstou == 1
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica se o elemento atual esta em branco.                  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If Empty( aCols[n][nPosJAX_CODCUR] ) .And. !aCols[n][Len(aHeaderF1)+1]
		Help("",1,"ACAA070_04")	// O campo curso deve ser informado.
		lRet := .F.
	Endif
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Obtem a quantidade de opcoes de cursos.                       ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	For nB := 1 To Len(aCols)
		If !aCols[nB][Len(aHeaderF1)+1]
			nQtdeCur := nQtdeCur + 1
		EndIf
	Next nB
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Posiciona o JA6(Cadastro de Processos Seletivos).             ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("JA6")
	dbSetOrder(1)
	If MsSeek(xFilial("JA6") + M->JA1_PROSEL) .And. lRet
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Verifica se quantidade de opcoes de cursos cadastrada esta    ณ
		//ณdentro do limite.                                              ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If nQtdeCur > JA6->JA6_MAXOPC
			Help(" ", 1, "ACAA070_10")// O numero maximo de opcoes de cursos para esse processo seletivo excedeu.
			lRet := .F.
		EndIf
	EndIf
Endif

If nFolder == 2 .And. nEstou == 2
	If Empty( aCols[n][nPosJAQ_FORMA] ) .And. !aCols[n][Len(aHeaderF2)+1]
		Help("",1,"ACAA070_05")	// A forma de comunicacao deve ser informada.
		lRet := .F.
	Endif
Endif

If nFolder == 1 .And. nNewFolder <> Nil
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Verifica se o elemento atual esta em branco.                  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lRet
		lRet := .F.
		
		For nA := 1 To Len(aCols)
			If !Empty( aCols[nA][nPosJAX_CODCUR] ) .And. !aCols[nA][Len(aHeaderF1)+1]
				lRet := .T.
				Exit
			EndIf
		Next nA
		
		If !lRet
			Help("",1,"ACAA070_04")	// O campo curso deve ser informado.
		EndIf
	EndIf
EndIf

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAca070FreeบAutor  ณCesar A. Bianchi    บ Data ณ  01/10/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณConfirma a inscri็ใo de um usuแrio free.                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณAca070Free(ExpC1, ExpN1, ExpN2)                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1 - Alias                                               บฑฑ
ฑฑบ          ณExpN1 - Numero do registro corrente                         บฑฑ
ฑฑบ          ณExpN2 - Opcao escolhida no menu. (Inclusao, Alteracao ...)  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservacaoณEssa funcao sera executada de um botao na enchoicebar ou    บฑฑ
ฑฑบ          ณdireto da mBrowse                                           บฑฑ
ฑฑบ          |Em 01/10/2008 esta rotina foi re-escrita. SIGA3286          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ 
ฑฑบUso       ณAcaa070                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function Aca070Free(cAlias,nReg,nOpc)
Local aLocal 		:= {}
Default cAlias		:= "JA1"
Default nReg 		:= 0
Default nOpc 		:= 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณControla se a confirmacao esta sendo realizada no momento do cadastroณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if nReg == 0 .and. lInclui
	msgStop(STR0116) //"Impossํvel realizar a confirma็ใo free de um candidato ainda nใo cadastrado."
	Return
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSe o nReg for igual a zero entao a chamada estah sendo feita ณ
//ณdentro da opcao de inclusao / Alteracao.                     ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nReg == 0
	If lAltera
		dbSelectArea("JA6")
		JA6->(dbSetOrder(1))		
		JA6->(dbSeek(xFilial("JA6")+M->JA1_PROSEL))
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณVerifica se eh um candidato que necessita de confirmacao Freeณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู		
		If JA6->JA6_VALOR <> 0  .and. M->JA1_DESCON < 100
			MsgAlert(STR0019) 	//Nao e uma inscricao free
			Return
		ElseIf JA1->JA1_STATUS <> "06"
			MsgInfo(STR0035) 	// "Essa inscri็ใo nใo precisa ser confirmada."
			Return
		Else
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณVerifica se este processo seletivo ja foi processado.ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู		
			if A070FPROC(M->JA1_PROSEL,M->JA1_CODINS)
			   	Aviso(STR0053,STR0114+STR0115,{STR0098})  //"Processo Seletivo ja processado. Impossํvel realizar confirma็ใo de candidato free "
			   	Return
			Elseif MsgYesNo(STR0036 + Alltrim(M->JA1_NOME) + " ?")	//"Confirma a Inscricao do candidato "
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณExecuta a ACA070Lugar para controle de lugaresณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				If JA1->( FieldPos( "JA1_TIPREL" )) > 0	
					aLocal := Aca070Lugar( M->JA1_CODINS, M->JA1_LOCAL, , ,M->JA1_PROSEL, M->JA1_TPCAND,,, M->JA1_TIPDEF, M->JA1_TIPREL)
				Else
					aLocal := Aca070Lugar( M->JA1_CODINS, M->JA1_LOCAL, , ,M->JA1_PROSEL, M->JA1_TPCAND)
				Endif
			Endif
		Endif
	Endif
       

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณFuncao chamada pela mBrowseณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Else
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณVerifica se eh um candidato que necessita de confirmacao Freeณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	If JA1->JA1_STATUS == "04"
		MsgInfo(STR0037)	// "Essa inscri็ใo jแ estแ confirmada."
		Return
	ElseIf JA1->JA1_STATUS <> "06"
		MsgInfo(STR0035) 	// "Essa inscri็ใo nใo precisa ser confirmada."
		Return
	Else
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณVerifica se este processo seletivo ja foi processado.ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		if A070FPROC(JA1->JA1_PROSEL,JA1->JA1_CODINS)
		   	Aviso(STR0053,STR0114+STR0115,{STR0098})  //"Processo Seletivo ja processado. Impossํvel realizar confirma็ใo de candidato free "
		   	Return
		Elseif MsgYesNo(STR0036 + Alltrim(JA1->JA1_NOME) + " ?")	//"Confirma a Inscricao do candidato "
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณExecuta a ACA070Lugar para controle de lugaresณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If JA1->( FieldPos( "JA1_TIPREL" )) > 0	
				aLocal := Aca070Lugar(JA1->JA1_CODINS, JA1->JA1_LOCAL, , ,JA1->JA1_PROSEL, JA1->JA1_TPCAND,,, JA1->JA1_TIPDEF, JA1->JA1_TIPREL)
			Else
				aLocal := Aca070Lugar(JA1->JA1_CODINS, JA1->JA1_LOCAL, , ,JA1->JA1_PROSEL, JA1->JA1_TPCAND)
			endif	
		Endif
	Endif	
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSe tudo ok, exibe as mensagens de alocacao para o usuarioณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If len(aLocal) > 0
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณSubstitui o status do candidato para Inscricao Free Confirmadaณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	RecLock('JA1',.F.)
	JA1->JA1_STATUS := '04'
	JA1->(msUnlock())

	lConfFree := .T.
	MsgInfo(STR0020) //Inscri็ใo free confirmada
else
	MsgInfo(STR0012) //Inscri็ใo free nใo confirmada
	lConfFree := .F.
Endif

Return
 
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA70FSPROC บAutor  ณCesar A. Bianchi    บ Data ณ  27/08/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna True caso o PS/Fase ja tenha sido processado.      บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - SIGAGE - Candidatos                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A070FPROC(cCodPro,cCodCan)
Local aArea   := getArea()
Local cQuery  := ""
Local lRet 	  := .F.
Local lAgenda	 := ACUPD32()  

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se a fase 001 deste PS ja foi rodadaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT JAI.JAI_STATUS FROM " 
cQuery += retsqlname('JAI') + " JAI, " + retsqlname('JAV') + " JAV "
cQuery += " WHERE JAI.JAI_FILIAL = '" + xFilial('JAI') + "' "
cQuery += " 	AND JAV.JAV_FILIAL = '" + xFilial('JAV') + "' "
cQuery += " 	AND JAI.JAI_CODIGO = '" + cCodPro + "' " 
cQuery += " 	AND JAI.JAI_FASE = '001' " 
cQuery += " 	AND JAI.JAI_CODIGO = JAV.JAV_CODPRO "                                                      
if lAgenda
	cQuery += " 	AND JAV.JAV_CODCAN = '" + cCodCan + "' " 
	cQuery += " 	AND JAI.JAI_HRNDE = JAV.JAV_HIFASE " 
	cQuery += " 	AND JAI.JAI_HRNATE = JAV.JAV_HFFASE "
	cQuery += " 	AND JAV.JAV_DTFASE = JAI.JAI_DTNOR " 
endif
cQuery += " 	AND JAI.D_E_L_E_T_ <> '*' " 
cQuery += " 	AND JAV.D_E_L_E_T_ <> '*' " 
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TCQ", .F., .F. )

lRet := iif( alltrim(TCQ->JAI_STATUS) ==  '1', .T. , .F. )

iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)


RestArea(aArea)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAca070Exc บAutor  ณAndre Veiga         บ Data ณ  12/11/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz a exclusao do cadastro do candidato.                    บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa070                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Aca070Exc
Local lRet     := .T.
Local cCliente := GetMv("MV_CLICAND")
Local cArqTrb  := CriaTrab(Nil,.F.)
Local cQuery   := ""  
Local aRetFase := {} 
LOcal cCodgab  := "" 
Local lAgenda	 := ACUPD32()  

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCheca no SE1 se o titulo ja foi baixado. Se afirmativo nao deixa excluir o candidato. ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If JA1->JA1_STATUS == "03"
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณO tํtulo de inscri็ใo deste candidato jแ foi baixado.   ณ
	//ณCancele a baixa do tํtulo para excluir este candidado.  ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Help(" ",1,"ACAA070_14")
	lRet := .F.
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica Candidato x Respostasณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lRet
	cQuery := "Select Count(*) QUANT "
	cQuery += "  From " + RetSqlName("JAP") + " JAP "
	cQuery += " Where JAP_FILIAL  = '" + xFilial("JAP")  + "' "
	cQuery += "   and JAP_CODCAN  = '" + JA1->JA1_CODINS + "' "
	cQuery += "   and D_E_L_E_T_ != '*' "
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
	TCSetField( cArqTrb, "QUANT", "N", 10, 0 )
	lRet := ( cArqTrb )->QUANT == 0
	( cArqTrb )->( dbCloseArea() )
	If !lRet
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณExistem respostas lan็adas para este candidado.                 ณ
		//ณExcluir as respostas do cadastro de Candidatos x Respostas.     ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Help(" ",1,"ACAA070_15")
	Endif
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica Processo Seletivo x Fases x Avalia็ใo Dissertativaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lRet
	cQuery := "Select Count(*) QUANT "
	cQuery += "  From " + RetSqlName("JAA") + " JAA "
	cQuery += " Where JAA_FILIAL  = '" + xFilial("JAA")  + "' "
	cQuery += "   and JAA_CODIGO  = '" + JA1->JA1_PROSEL + "' "
	cQuery += "   and JAA_CODCAN  = '" + JA1->JA1_CODINS + "' "
	cQuery += "   and D_E_L_E_T_ != '*' "
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
	TCSetField( cArqTrb, "QUANT", "N", 10, 0 )
	lRet := ( cArqTrb )->QUANT == 0
	( cArqTrb )->( dbCloseArea() )
	If !lRet
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณExiste Avalia็ใo Dissertativa lan็ใda para este candidato.ณ
		//ณExcluir P.Seletivo x Fase x Aval. Disser.                 ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Help(" ",1,"ACAA070_16")
	Endif
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica Requerimentosณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lRet
	cQuery := "Select Count(*) QUANT "
	cQuery += "  From " + RetSqlName("JBH") + " JBH "
	cQuery += " Where JBH_FILIAL  = '" + xFilial("JBH")  + "' "
	cQuery += "   and JBH_CODIDE  = '" + Padr(JA1->JA1_CODINS,TamSX3("JBH_CODIDE")[1]) + "' "
	cQuery += "   and JBH_TIPSOL  = '3' "
	cQuery += "   and D_E_L_E_T_ != '*' "
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
	TCSetField( cArqTrb, "QUANT", "N", 10, 0 )
	lRet := ( cArqTrb )->QUANT == 0
	( cArqTrb )->( dbCloseArea() )
	If !lRet
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณExistem requerimentos para este candidatoณ
		//ณExcluir requerimentos.                   ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Help(" ",1,"ACAA070_17")
	Endif
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica Candidatos x Notas Processo Seletivoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lRet
	cQuery := "Select Count(*) QUANT "
	cQuery += "  From " + RetSqlName("JB4") + " JB4 "
	cQuery += " Where JB4_FILIAL  = '" + xFilial("JB4")  + "' "
	cQuery += "   and JB4_PROCES  = '" + JA1->JA1_PROSEL + "' "
	cQuery += "   and JB4_CODCAN  = '" + JA1->JA1_CODINS + "' "
	cQuery += "   and D_E_L_E_T_ != '*' "
	
	cQuery := ChangeQuery( cQuery )
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), cArqTrb, .F., .F. )
	TCSetField( cArqTrb, "QUANT", "N", 10, 0 )
	lRet := ( cArqTrb )->QUANT == 0
	( cArqTrb )->( dbCloseArea() )
	If !lRet
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณExistem notas do processo seletivo para este candidato.ณ
		//ณNใo ้ possivel excluir o candidato.                    ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Help(" ",1,"ACAA070_18")
	Endif
Endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSeleciona uma tabela qualquer apos um dbCloseArea()ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea( "JA1" )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณProcessa Exclusใo do Candidatoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lRet
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณIndices Utilizadosณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	SE1->( dbSetOrder(2) )	// E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO
	SE5->( dbSetOrder(7) )	// E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA+E5_SEQ
	SA1->( dbSetOrder(1) )	// A1_FILIAL+A1_COD+A1_LOJA
	JDL->( dbSetOrder(1) )  // JDL_FILIAL+JDL_CODPRO+JDL_CODINS+JDL_CODPGT
	JAQ->( dbSetOrder(1) )	// JAQ_FILIAL+JAQ_CODCAN+JAQ_FORMA
	JAX->( dbSetOrder(1) )	// JAX_FILIAL+JAX_CODCAN+JAX_ITEM+JAX_CODCUR
	JAV->( dbSetOrder(1) )	// JAV_FILIAL+JAV_CODCAN+JAV_CODPRO+JAV_CODFAS+JAV_CODCUR
	JA9->( dbSetOrder(2) )		// JA9_FILIAL+ JA9_CODIGO+ JA9_FASE+ JA9_DTNOR+ JA9_ITEM+ R_E_C_N_O_+ D_E_L_E_T_                                                                                                 
   
	aRetFase  := ACRetFase( JA1->JA1_CODINS, JA1->JA1_PROSEL ) 	
		
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณPosiciona Cadastro de Clientesณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	SA1->( dbSeek(xFilial("SA1")+cCliente) )
	
	BEGIN TRANSACTION
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณExclui Movimenta็ใo Bancแria e Contas a Receberณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	SE1->( dbSeek(xFilial("SE1")+SA1->A1_COD+SA1->A1_LOJA+JA1->JA1_PRFTIT+JA1->JA1_NUMTIT) )
	While SE1->( !Eof() ) .and. SE1->(E1_FILIAL+E1_CLIENTE+E1_LOJA+E1_PREFIXO+E1_NUM) == xFilial("SE1")+SA1->A1_COD+SA1->A1_LOJA+JA1->JA1_PRFTIT+JA1->JA1_NUMTIT
		
		SE5->(dbSeek(xFilial("SE5")+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CLIENTE+E1_LOJA)))
		While SE5->( !Eof() ) .and. SE5->(E5_FILIAL+E5_PREFIXO+E5_NUMERO+E5_PARCELA+E5_TIPO+E5_CLIFOR+E5_LOJA) == xFilial("SE5")+SE1->(E1_PREFIXO+E1_NUM+E1_PARCELA+E1_TIPO+E1_CLIENTE+E1_LOJA)
			SE5->( RecLock("SE5", .F.) )
			SE5->( dbDelete() )
			SE5->( MsUnLock("SE5") )
			SE5->( dbSkip() )
		End
		
		SE1->( RecLock("SE1", .F.) )
		SE1->( dbDelete() )
		SE1->( MsUnLock("SE1") )
		SE1->( dbSkip() )
	End
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณExclui Respotas Pesquisa x Processo Seletivoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	JDL->( dbSeek(xFilial("JDL")+JA1->( JA1_PROSEL + JA1_CODINS )) )
	While JDL->( !Eof() ) .and. JDL->( JDL_FILIAL+JDL_CODPRO+JDL_CODINS ) == xFilial("JDL")+JA1->( JA1_PROSEL + JA1_CODINS )
		JDL->( RecLock("JDL",.F.) )
		JDL->( dbDelete() )
		JDL->( MsUnlock("JDL") )
		JDL->( dbSkip() )
	End
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณExclui Candidatos x Op็๕es de Cursosณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	JAX->( dbSeek(xFilial("JAX")+M->JA1_CODINS) )
	While JAX->( !Eof() ) .And. JAX->( JAX_FILIAL+JAX_CODCAN ) == xFilial("JAX")+M->JA1_CODINS
		JAX->( RecLock("JAX",.F.) )
		JAX->( dbDelete() )
		JAX->( MsUnlock("JAX") )
		JAX->( dbSkip() )
	End
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณExclui Candidatos x Forma de Cominuca็ใoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	JAQ->( dbSeek(xFilial("JAQ")+M->JA1_CODINS) )
	While JAQ->( !Eof() ) .And. JAQ->( JAQ_FILIAL+JAQ_CODCAN ) == xFilial("JAQ")+M->JA1_CODINS
		JAQ->( RecLock("JAQ",.F.) )
		JAQ->( dbDelete() )
		JAQ->( MsUnlock("JAQ") )
		JAQ->( dbSkip() )
	End
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณExclui Candidatos x ENEM ณ 	// Incluido por Carlos Queiroz - 25/05/05
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lExistJDP
		JDP->( dbSeek(xFilial("JDP")+M->JA1_CODINS) )
		While JDP->( !Eof() ) .And. JDP->( JDP_FILIAL+JDP_CODINS ) == xFilial("JDP")+M->JA1_CODINS
			JDP->( RecLock("JDP",.F.) )
			JDP->( dbDelete() )
			JDP->( MsUnlock("JDP") )
			JDP->( dbSkip() )
		End
	Endif
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณExclui Candidatos x Historico Escolar ณ    // Incluido por Carlos Queiroz - 25/05/05
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If lExistJH9
		JH9->( dbSeek(xFilial("JH9")+M->JA1_CODINS) )
		While JH9->( !Eof() ) .And. JH9->( JH9_FILIAL+JH9_CODINS ) == xFilial("JH9")+M->JA1_CODINS
			JH9->( RecLock("JH9",.F.) )
			JH9->( dbDelete() )
			JH9->( MsUnlock("JH9") )
			JH9->( dbSkip() )
		End
	Endif
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณExclui Candidados x Fasesณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	JAV->( dbSeek(xFilial("JAV")+M->JA1_CODINS) ) 
	cCodgab := JAV->JAV_CODGAB
	While JAV->( !Eof() ) .And. JAV->( JAV_FILIAL+JAV_CODCAN ) == xFilial("JAV")+M->JA1_CODINS
		JAV->( RecLock("JAV",.F.) )
		JAV->( dbDelete() )
		JAV->( MsUnlock("JAV") )
		JAV->( dbSkip() )
	End
    If !Empty(cCodgab)
    	JAI->( dbSeek(xFilial("JAI") + JA1_PROSEL + JA1_FASATU + Dtos(aRetFase[DEF_DTFASE])+ cCodgab ) ) 
    Else
		JAI->( dbSeek(xFilial("JAI") + JA1_PROSEL + JA1_FASATU + Dtos(aRetFase[DEF_DTFASE]) ) ) 
	Endif    	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณAtualiza vaga ocupada na sala em ps x fase x local|
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
	if len(aRetFase) > 0  
	
		If lAgenda			                         
			JA9->(dbSetOrder(6)) // JA9_FILIAL+JA9_CODIGO+JA9_FASE+JA9_DTFASE+JA9_HORAI+JA9_HORAF+JA9_CODLOC+JA9_CODPRE+JA9_ANDAR+JA9_CODSAL				
			cFiltro := xFilial("JA9") + JA1->JA1_PROSEL + aRetFase[DEF_FASE] + DtoS(aRetFase[DEF_DTFASE]) + aRetFase[DEF_HIFASE]+ aRetFase[DEF_HFFASE]+ aRetFase[DEF_LOCAL] + aRetFase[DEF_CODPRE] + aRetFase[DEF_ANDAR] + aRetFase[DEF_SALA]
			bWhile := {|| JA9->( JA9_FILIAL+JA9_CODIGO+JA9_FASE+DtoS(JA9_DTNOR)+JA9_HRNDE+JA9_HRNATE+JA9_CODLOC+JA9_CODPRE+JA9_ANDAR+JA9_CODSAL == cFiltro )}		
		Else
			JA9->(dbSetOrder(1)) // JA9_FILIAL+JA9_CODIGO+JA9_FASE+JA9_DTFASE+JA9_CODLOC+JA9_CODPRE+JA9_ANDAR+JA9_CODSAL				
			cFiltro := xFilial("JA9") + JA1->JA1_PROSEL + aRetFase[DEF_FASE] + DtoS(aRetFase[DEF_DTFASE]) + aRetFase[DEF_LOCAL] + aRetFase[DEF_CODPRE] + aRetFase[DEF_ANDAR] + aRetFase[DEF_SALA]
			bWhile := {|| JA9->( JA9_FILIAL+JA9_CODIGO+JA9_FASE+DtoS(JA9_DTNOR)+JA9_CODLOC+JA9_CODPRE+JA9_ANDAR+JA9_CODSAL == cFiltro )}	
		Endif
		If JA9->(DbSeek( cFiltro ) ) 
			While  JA9->(!Eof()) .And. Eval( bWhile )
				JA9->(RecLock("JA9",.F.))
				JA9->JA9_LUGOCU := JA9->JA9_LUGOCU - 1
				JA9->(MsUnlock())
			    JA9->( DbSkip() ) 
				   
			End
		Endif
	   
     endif	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณExclui o Cadastro do Candidatoณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	JA1->( RecLock("JA1",.F.) )
	JA1->( dbDelete() )
	JA1->( MsUnlock("JA1") )


	
	END TRANSACTION
	
Endif

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAca070Fin บAutor  ณAndre Veiga         บ Data ณ  13/11/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz a baixa do titulo se o mesmo estiver aberto.            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณAca070Fin ( ExpA1m ExpO1 )                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณNil                                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณ ExpA1                                                      บฑฑ
ฑฑบ          ณ   ExpA1[1]-Numero                                          บฑฑ
ฑฑบ          ณ   ExpA1[2]-Prefixo                                         บฑฑ
ฑฑบ          ณ   ExpA1[3]-Parcela                                         บฑฑ
ฑฑบ          ณ   ExpA1[4]-Venctimento                                     บฑฑ
ฑฑบ          ณ   ExpA1[5]-Valor                                           บฑฑ
ฑฑบ          ณ   ExpA1[6]-Saldo                                           บฑฑ
ฑฑบ          ณ   ExpA1[7]-Tipo                                            บฑฑ
ฑฑบ          ณ ExpO1 - Objeto ListBox que contem as informacoes do titulo บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa070                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Aca070Fin ( aTitulo, oList )
Local aValTitulo:= {}
Local aBaixa 	:= {}
Local aLocal 	:= {}
Local lDesconto	:= .F.
Local lJuros	:= .F.
Local lLctPad	:= .F.
Local cTitulo	:= ""
Local cPerg		:= "ACA070"
Local nRegJA1	:= JA1->(Recno())
Local aAreaJA1	:= JA1->(GetArea())
Local aAreaJAX	:= JAX->(GetArea())
Local aAreaJAQ	:= JAQ->(GetArea()) 
Local lFin70	:= .T.

If !Empty(aTitulo[1]) .And. !lVisual .And. !lExclui
	If aTitulo[6] = 0
		
		Help(" ",1,"TITBAIXADO")
		
	Else
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Verifica se existe Local associado ao Processo Seletivo. ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		dbSelectArea("JA9")
		dbSetOrder(2)
		MsSeek(xFilial() + JA1->JA1_PROSEL)
		
		If !Found()
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ O titulo somente podera ser baixado quando houver um local associado ao ณ
			//ณ Processo Seletivo.                                                      ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			Help(" ",1,"ACAA070_11")
		Else
			
			If Pergunte(cPerg,.T.)
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณCaso tenha a melhoria de Sub-Divisao (Tp. Candidato / Religiao / Deficiente)ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
				If JA1->( FieldPos( "JA1_TIPREL" )) > 0
					aLocal := Aca070Lugar( JA1->JA1_CODINS,JA1->JA1_LOCAL,,,,JA1->JA1_TPCAND,,,JA1->JA1_TIPDEF,JA1->JA1_TIPREL,lFin70)
				Else
					aLocal := Aca070Lugar( JA1->JA1_CODINS, JA1->JA1_LOCAL,,,,JA1->JA1_TPCAND,,,,,lFin70 )
				Endif

				If !Empty(aLocal)
					MsgInfo(STR0038)	// "Candidato alocado para prova."
				Else
					Return .f.
				endif
				dbSelectArea("SE1")
				dbSetOrder(1)
				If dbSeek(xFilial("SE1")+aTitulo[2]+aTitulo[1]+aTitulo[3]+aTitulo[7])
					
					aValTitulo	:= {0,0,0}
					aBaixa 	:= {"NOR",MV_PAR01,MV_PAR02,MV_PAR03,dDataBase,dDataBase,;
					"BAIXA REF - "+SE1->E1_HIST,0,0,0,0,SE1->E1_SALDO,SE1->E1_NUMBCO}
					
					cTitulo := FaBaixaCR(aValTitulo,aBaixa,lDesconto,lJuros,lLctPad)
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณAcerta o Status do candidato ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					If SE1->E1_SALDO == 0
						aTitulo[6] := SE1->E1_SALDO
						dbSelectArea("JA1")
						dbGoTo(nRegJA1)
						RecLock("JA1",.F.)
						JA1->JA1_STATUS := "03"
						MsUnlock()
						MsgInfo(STR0033)	//"Titulo Baixado."
					Endif
				Endif
			EndIf
		Endif
	Endif
Endif

RestArea(aAreaJA1)
RestArea(aAreaJAX)
RestArea(aAreaJAQ)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAca070FLineบAutor ณAndre Veiga         บ Data ณ  14/11/01   บฑฑ
ฑฑฬออออออออออุอออออออออออสออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAtualiza a linha do ListBox dos Titulos no folder           บฑฑ
ฑฑบ          ณ"Financeiro"                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa070                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Aca070FLine( aTitulo, oList )
Local aRet := {aTitulo[oList:nAt,1],;
aTitulo[oList:nAt,2],;
aTitulo[oList:nAt,3],;
aTitulo[oList:nAt,4],;
TransForm(aTitulo[oList:nAt,5],PesqPict("SE1","E1_VALOR"));
,If(aTitulo[oList:nAt,6]>0,STR0029,Iif(!Empty(aTitulo[oList:nAt,1]),STR0030,"")) }	// "ABERTO"/"BAIXADO"

Return aRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAca070Vld บAutor  ณAndre Veiga         บ Data ณ  22/11/01   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz a validacao da digitacao do curso na aCols da           บฑฑ
ฑฑบ          ณamarracao Candidatos x Cursos e a validacao da digitacao    บฑฑ
ฑฑบ          ณdas formas de comunicacao.                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณExpL1 := Aca070Vld( ExpN1 )                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpL1 - Logico. Eh valido ou nao                            บฑฑ
ฑฑบ          ณExpN1 - Numero do folder a validar                          บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa070                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Aca070Vld()
Local lRet := .T.
Local nPos
Local aArea := GetArea()

nPos := aScan(aCols, { |x| x[2] == &(ReadVar()) .And. !x[Len(aHeader) + 1] })

If nPos > 0 .And. nPos <> n
	Help("",1,"ACAA070_06")  // "Essa forma de comunicacao ja foi informada"
	lRet := .F.
Endif

If lRet
	If Empty(M->JA1_PROSEL)
		lRet := .F.
	Else
		JA6->(dbSetOrder(1))
		JA6->(dbSeek(xFilial("JA6")+M->JA1_PROSEL))
		
		JAO->(dbSetOrder(1))
		lRet := JAO->(dbSeek(xFilial("JAO")+JA6->JA6_FORCOM+&(ReadVar())))
		If !lRet
			Help("",1,"REGNOIS")
		Endif
	EndIf
Endif

RestArea(aArea)
Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAca070LugarบAutor ณAndre Veiga         บ Data ณ  23/11/01   บฑฑ
ฑฑฬออออออออออุอออออออออออสออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz a alocacao dos candidatos pelas salas disponiveis.      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณExpA1 := Aca070Lugar( ExpC1, ExpC2, ExpA3 )                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณExpA1 - Retorno. Array contendo:                            บฑฑ
ฑฑบ          ณ    [1] - Cod.Local                                         บฑฑ
ฑฑบ          ณ    [2] - Cod.Predio                                        บฑฑ
ฑฑบ          ณ    [3] - Andar                                             บฑฑ
ฑฑบ          ณ    [4] - Sala                                              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณExpC1 - Codigo do Candidato                                 บฑฑ
ฑฑบ          ณExpC2 - Codigo do Local                                     บฑฑ
ฑฑบ          ณExpC3 - Dados para Web                                      บฑฑ
ฑฑบ          ณExpL4 - Estah sendo chamada da rotina de Proc. de Chamadas  บฑฑ
ฑฑบ          ณExpC5 - Codigo do processo seletivo                         บฑฑ
ฑฑบ          ณExpC6 - Tipo do candidato                                   บฑฑ
ฑฑบ          ณExpC7 - Dt.Prova selecionada pela web                       บฑฑ
ฑฑบ          ณExpA8 - Cursos selecionados pelo usuario web                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบObservacaoณSe a array de retorno estiver vazio nao foi possivel alocar บฑฑ
ฑฑบ          ณo candidato.                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa070                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Aca070Lugar( cCandidato, cLocal, aWeb, lProCham, cProcSel, cTpCand, cDPrvWeb, aCursos, cTipDef, cTipRel,lFin70 )
Local   aArea		   := GetArea()
Local   aRet 		   := {}
Local   aRetFase       := {}
Local   lReserva 	   := .F.
Local   lLugar 	       := .F.
Local   lEscSala       := .F.
Local   cDescSala      := ""
Local   cTpCandGeral   // Tipo do Candidato Geral
Local   aCodGab        := {}   
Local 	aRetorn		   := {}
Local   i              := 0
Local bWhile			// Variavel utilizada para executar o While para auxiliar a Melhoria (Multi-Fases) 	
Local cSeek		:= ""	// Variavel utilizada para auxiliar a Melhoria (Multi-Fases)	
Local nVoltas	:= 1	// Variavel auxiliar de Voltas ate encontar o Local pra alocacao do Candidato 
Local nPar01 := 0  		//Variavel auxiliar que irแ gravar o valor do mv_par04 antes de abrir o pergunte 
Local nPar02 := 0  		//Variavel auxiliar que irแ gravar o valor do mv_par04 antes de abrir o pergunte 
Local nPar03 := 0  		//Variavel auxiliar que irแ gravar o valor do mv_par04 antes de abrir o pergunte 
Local nPar04 := 0  		//Variavel auxiliar que irแ gravar o valor do mv_par04 antes de abrir o pergunte 
Local cQuery := ""  
Local cChave := "" 
Local cFiltro  := "" 
Local cItem    := ""
Local aDataCand := {}  
Local cHoraI	:= ""
Local cHoraF	:= ""
Local lAviso    := .F.
Local lAgenda   := ACUPD32() 
Local lAloc		:= .T. 
Default aWeb 	 := {}
Default lProCham := .F.
Default	cTipDef		:= "4"	// Variavel auxiliar que identifica o Tipo Deficiencia Padrao
Default	cTipRel  	:= "2"	// Variavel auxiliar que identifica o Tipo Religiao Padrao
Default	lFin70  	:= .F.  // Valida se veio da fun็ใo aca070fin


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAlterado o Tipo do Candidato Geral, pois a estrutura foi alterada e nao teraoณ
//ณmais 5 Tipos e sim somente 2, os demais foram sub-divididos		  			ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู                                                 
If JA1->( FieldPos( "JA1_TIPREL" )) > 0
	cTpCandGeral:= "3"  
Else
	cTpCandGeral:= "6"	
Endif


if len(aWeb) == 0 // -=> procedimento erp
	cProcSel := iif( cProcSel == NIL, M->JA1_PROSEL, cProcSel )
	cTpCand  := iif( cTpCand == NIL, M->JA1_TPCAND, cTpCand  )

	aRetFase  := ACRetFase(cCandidato, cProcSel ) 
	aDataCand := A070DtFase(cCandidato, cProcSel)
    
    if lAgenda 
	    cHoraI := iif(!Empty(alltrim(aDataCand[1,2])),aDataCand[1,2],'')
    	cHoraF := iif(!Empty(alltrim(aDataCand[1,3])),aDataCand[1,3],'')
    endif
        
	If !Empty(aRetFase[DEF_CODPRE])
   		// verifica se candidato ja possui sala, senao deve alocar uma. 
		If !Empty(JA1->JA1_CODAND) .and. !Empty(JA1->JA1_CODSAL) .And. !isInCallStack("FINA110")
		   lLugar := MsgYesNo(STR0039) 	// "Esse candidato jแ estแ alocado em uma sala. Deseja realocแ-lo ?"
		Else
			lLugar := .T.
		EndIf
        
		//Se realocar estornar uma vaga na Quantidade de Lugares Ocupados na sala.
		if lLugar .and. !Empty(JA1->JA1_CODAND) .and. !Empty(JA1->JA1_CODSAL)
			
			If lAgenda			                         
				JA9->(dbSetOrder(6)) // JA9_FILIAL+JA9_CODIGO+JA9_FASE+JA9_DTFASE+JA9_HORAI+JA9_HORAF+JA9_CODLOC+JA9_CODPRE+JA9_ANDAR+JA9_CODSAL				
				cFiltro := xFilial("JA9") + cProcSel + aRetFase[DEF_FASE] + DtoS(aRetFase[DEF_DTFASE]) + aRetFase[DEF_HIFASE]+ aRetFase[DEF_HFFASE]+ aRetFase[DEF_LOCAL] + aRetFase[DEF_CODPRE] + aRetFase[DEF_ANDAR] + aRetFase[DEF_SALA]
				bWhile := {|| JA9->( JA9_FILIAL+JA9_CODIGO+JA9_FASE+DtoS(JA9_DTNOR)+JA9_HRNDE+JA9_HRNATE+JA9_CODLOC+JA9_CODPRE+JA9_ANDAR+JA9_CODSAL == cFiltro )}	
			Else
				JA9->(dbSetOrder(1)) // JA9_FILIAL+JA9_CODIGO+JA9_FASE+JA9_DTFASE+JA9_CODLOC+JA9_CODPRE+JA9_ANDAR+JA9_CODSAL				
				cFiltro := xFilial("JA9") + cProcSel + aRetFase[DEF_FASE] + DtoS(aRetFase[DEF_DTFASE]) + aRetFase[DEF_LOCAL] + aRetFase[DEF_CODPRE] + aRetFase[DEF_ANDAR] + aRetFase[DEF_SALA]
				bWhile := {|| JA9->( JA9_FILIAL+JA9_CODIGO+JA9_FASE+DtoS(JA9_DTNOR)+JA9_CODLOC+JA9_CODPRE+JA9_ANDAR+JA9_CODSAL == cFiltro )}
			Endif
			If JA9->(dbSeek( cFiltro ) )
				While  JA9->(!Eof()) .AND. Eval( bWhile )
					JA9->(RecLock("JA9",.F.))
					JA9->JA9_LUGOCU := JA9->JA9_LUGOCU - 1
					JA9->(MsUnlock())
				    JA9->( DbSkip() ) 
					   
				End 
			Endif
		
		endif


	Endif
	
	If Empty(aRetFase[DEF_CODPRE]) .Or. lLugar
		lEscSala := .F.
		//Se nใo for baixa a receber automแtica, deixa o usuario escolher a sala para alocar o aluno.
		If ! lProCham .And. aRetFase[DEF_DTFASE] = dDataBase .And. Iif(!isInCallStack("FINA110"),MsgYesNo(STR0069),.F.) //"Deseja escolher a sala ?"
			While .T.
				lReserva := .F.         
				
				//armazena os parametros do pergunte que vieram da rotina FINA070
				nPar01:= mv_par01
				nPar02:= mv_par02
				nPar03:= mv_par03
				nPar04:= mv_par04
				
				If Pergunte("ACA071",.T.)
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณ Tenta alocar o candidato na sala escolhida.                 ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					If lAgenda				                         
						JA9->(dbSetOrder(6)) // JA9_FILIAL+JA9_CODIGO+JA9_FASE+JA9_DTFASE+JA9_HORAI+JA9_HORAF+JA9_CODLOC+JA9_CODPRE+JA9_ANDAR+JA9_CODSAL				
						cFiltro := xFilial("JA9") + cProcSel + aRetFase[DEF_FASE] + DtoS(aRetFase[DEF_DTFASE]) + aRetFase[DEF_HIFASE]+ aRetFase[DEF_HFFASE]+ mv_par01 + mv_par02 + mv_par03 + mv_par04
						bWhile := {|| JA9->( JA9_FILIAL+JA9_CODIGO+JA9_FASE+DtoS(JA9_DTNOR)+JA9_HRNDE+JA9_HRNATE+JA9_CODLOC+JA9_CODPRE+JA9_ANDAR+JA9_CODSAL == cFiltro )}		
					Else
						JA9->(dbSetOrder(1)) // JA9_FILIAL+JA9_CODIGO+JA9_FASE+JA9_DTFASE+JA9_CODLOC+JA9_CODPRE+JA9_ANDAR+JA9_CODSAL				
						cFiltro := xFilial("JA9") + cProcSel + aRetFase[DEF_FASE] + DtoS(aRetFase[DEF_DTFASE]) + mv_par01 + mv_par02 + mv_par03 + mv_par04
						bWhile := {|| JA9->( JA9_FILIAL+JA9_CODIGO+JA9_FASE+DtoS(JA9_DTNOR)+JA9_CODLOC+JA9_CODPRE+JA9_ANDAR+JA9_CODSAL == cFiltro )}	
					Endif 
					If JA9->(dbSeek( cFiltro ))
						While JA9->( !Eof() ) .AND. Eval ( bWhile )
							If lLugar .Or. Empty(aRetFase[DEF_CODPRE])
								If JA9->JA9_LUGOCU < JA9->JA9_LUGAR
							   
									RecLock("JA9",.F.)
								   	JA9->JA9_LUGOCU := JA9->JA9_LUGOCU + 1
								   	MsUnlock()
						 
									cDescSala := Posicione("JA5",1,xFilial("JA5")+JA9->JA9_CODLOC+JA9->JA9_CODPRE+JA9->JA9_ANDAR+JA9->JA9_CODSAL,"JA5_DESCSA")
									lReserva  := .T.
									aRet      := { JA9->JA9_CODLOC, JA9->JA9_CODPRE, JA9->JA9_ANDAR, JA9->JA9_CODSAL, cDescSala }
							
						   		Else
							   		MsgAlert(STR0051)  // "Nใo existe vaga disponํvel na sala selecionada."
							
								Endif   
							Else
								cDescSala := Posicione("JA5",1,xFilial("JA5")+JA9->JA9_CODLOC+JA9->JA9_CODPRE+JA9->JA9_ANDAR+JA9->JA9_CODSAL,"JA5_DESCSA")
								aRet      := { JA9->JA9_CODLOC, JA9->JA9_CODPRE, JA9->JA9_ANDAR, JA9->JA9_CODSAL, cDescSala }
								lReserva  := .T.
							Endif
							JA9->( dbSkip() )
						End	
				   	Else
					 	MsgAlert(STR0052)  // "A sala selecionada nใo estแ cadastrada para esse Processo Seletivo."
					
					EndIf                
				Else
					lEscSala := .T.
				EndIf
				//volta o valor para as variveis a serem usadas no FINA070
				mv_par01 := nPar01
				mv_par02 := nPar02
				mv_par03 := nPar03
				mv_par04 := nPar04

				Exit
			End
		Else
			
			dbSelectArea("JA9") // Processo Seletivo X Fase X Local
			dbSetOrder(4)		// Processo Seletivo + Fase + Local + Tipo Candidato + Tipo de Deficiencia + Tipo de Religiao
					
			lAviso := .F.		
			nVoltas := 1
			While !lReserva .and. nVoltas < 4
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณCaso tenha a melhoria de Sub-Divisao (Tp. Candidato / Religiao / Deficiente)ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				If JA1->( FieldPos( "JA1_TIPREL" )) > 0	 
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณBuscar o Local de Caracteristica do Candidato. 							   ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู		
					If nVoltas == 1
						cSeekJA9 := xFilial("JA9")+cProcSel+aRetFase[DEF_FASE]+DtoS(aDataCand[1][DEF_DATA])+cLocal+cTpCand+cTipDef+cTipRel
						bWhile := {|| JA9->( JA9_FILIAL+JA9_CODIGO+JA9_FASE+DtoS(JA9_DTNOR)+JA9_CODLOC+JA9_TPCAND+JA9_TIPDEF+JA9_TIPREL == cSeekJA9)}					        
												
					
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณBuscar Local por Tipo do Candidato Geral+Deficiencia+Religiao.			   ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					ElseIf nVoltas == 2					
							cSeekJA9 := xFilial("JA9")+cProcSel+aRetFase[DEF_FASE]+DtoS(aDataCand[1][DEF_DATA])+cLocal+cTpCandGeral+cTipDef+cTipRel
							bWhile := {|| JA9->( JA9_FILIAL+JA9_CODIGO+JA9_FASE+DtoS(JA9_DTNOR)+JA9_CODLOC+JA9_TPCAND+JA9_TIPDEF+JA9_TIPREL == cSeekJA9)}			
					//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
					//ณBuscar Local por Tipo do Candidato Geral+Deficiencia Nenhum+Religiao Outros.ณ
					//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					Else									
							cSeekJA9 := xFilial("JA9")+cProcSel+aRetFase[DEF_FASE]+DtoS(aDataCand[1][DEF_DATA])+cLocal+cTpCandGeral+"4"+"2"
							bWhile := {|| JA9->( JA9_FILIAL+JA9_CODIGO+JA9_FASE+DtoS(JA9_DTNOR)+JA9_CODLOC+JA9_TPCAND+JA9_TIPDEF+JA9_TIPREL == cSeekJA9)}			
							If cTpCand <> cTpCandGeral .or. cTipDef <> "4" .or. cTipRel <> "2"
								lAviso := .T.
							EndIf	
					Endif		
				Else
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ(Tratamento Antigo)		   												   ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
					If nVoltas == 1
							cSeekJA9 := xFilial("JA9")+cProcSel+aRetFase[DEF_FASE]+DtoS(aDataCand[1][DEF_DATA])+cLocal+cTpCand
							bWhile := {|| JA9->( JA9_FILIAL+JA9_CODIGO+JA9_FASE+DtoS(JA9_DTNOR)+JA9_CODLOC+JA9_TPCAND == cSeekJA9)}					
					Else
							cSeekJA9 := xFilial("JA9")+cProcSel+aRetFase[DEF_FASE]+DtoS(aDataCand[1][DEF_DATA])+cLocal+cTpCandGeral
							bWhile := {|| JA9->( JA9_FILIAL+JA9_CODIGO+JA9_FASE+DtoS(JA9_DTNOR)+JA9_CODLOC+JA9_TPCAND == cSeekJA9)}
   							nVoltas := 4	// Chumbado o valor na variavel para identificar a saida do While, para o tratamento antigo existem somente 2 Voltas.
					Endif
				Endif

				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณTenta alocar o candidato em uma sala de caracteristica generica ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			 	cChave := ""
				If JA9->(dbSeek(cSeekJA9))
					
					While 	JA9->(!Eof()) .And. Eval(bWhile)
					    if lAgenda .and. alltrim(JA9->JA9_HRNDE) != alltrim(cHoraI) .and. alltrim(JA9->JA9_HRNATE) != alltrim(cHoraF)
					    	JA9->(dbSkip())
					    	loop
						endif		                                                                                                                        	
					    If lLugar .Or. Empty(aRetFase[DEF_CODPRE])
							If Empty(cChave)
								If JA9->JA9_LUGOCU < JA9->JA9_LUGAR
									RecLock("JA9",.F.)	
									JA9->JA9_LUGOCU := JA9->JA9_LUGOCU + 1
									MsUnlock()
								
									cDescSala := Posicione("JA5",1,xFilial("JA5")+JA9->JA9_CODLOC+JA9->JA9_CODPRE+JA9->JA9_ANDAR+JA9->JA9_CODSAL,"JA5_DESCSA")
									lReserva  := .T.
									aRet      := { JA9->JA9_CODLOC, JA9->JA9_CODPRE, JA9->JA9_ANDAR, JA9->JA9_CODSAL, cDescSala }
									If lAgenda
										cChave := Alltrim(JA9->JA9_CODLOC + JA9->JA9_CODPRE + JA9->JA9_ANDAR + JA9->JA9_CODSAL + JA9_HRNDE + JA9_HRNATE)
									Else
										cChave := Alltrim(JA9->JA9_CODLOC + JA9->JA9_CODPRE + JA9->JA9_ANDAR + JA9->JA9_CODSAL )
									Endif									
								Endif
							 Else
							    If cChave == Alltrim(JA9->JA9_CODLOC + JA9->JA9_CODPRE + JA9->JA9_ANDAR + JA9->JA9_CODSAL + If(lAgenda, JA9_HRNDE + JA9_HRNATE,""))
							 		If JA9->JA9_LUGOCU < JA9->JA9_LUGAR 
							 			RecLock("JA9",.F.)	
										JA9->JA9_LUGOCU := JA9->JA9_LUGOCU + 1
										MsUnlock()
								
									Endif
								Endif
							Endif    
						Else
							cDescSala := Posicione("JA5",1,xFilial("JA5")+JA9->JA9_CODLOC+JA9->JA9_CODPRE+JA9->JA9_ANDAR+JA9->JA9_CODSAL,"JA5_DESCSA")
							aRet      := { JA9->JA9_CODLOC, JA9->JA9_CODPRE, JA9->JA9_ANDAR, JA9->JA9_CODSAL, cDescSala }
							lReserva  := .T.
						EndIf
						dbSelectArea("JA9") // Processo Seletivo X Fase X Local
						dbSkip()
						
					Enddo
				
				EndIf	
		   
				nVoltas ++
			Enddo
		EndIf   
		
		If !lReserva .And. !lEscSala
			If !lProCham .And. !isInCallStack("FINA110")
				MsgStop(STR0040)	//"Nใo hแ mais salas disponํveis para alocar esse candidato."
			EndIf

		ElseIf lReserva 
			If isInCallStack("ACAA070") .and. !lFin70
				SE1->( dbSetOrder(1) )
			    If SE1->( dbSeek( xFilial("SE1") + JA1->JA1_PRFTIT + JA1->JA1_NUMTIT + JA1->JA1_PARTIT + JA1->JA1_TIPTIT ) )
			    	If SE1->E1_INSCRIC == cCandidato 
			    		If SE1->E1_SALDO <> 0
			    			lAloc := .F.
			    		Endif
			    	Endif
			    Endif 
			 Endif
		    If lAloc
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณAtualiza as variaveis de memoria  ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				M->JA1_CODPRE	:= aRet[2]
				M->JA1_CODAND	:= aRet[3]
				M->JA1_CODSAL	:= aRet[4]
				M->JA1_DSALA	:= aRet[5]
				
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณAtualiza os campos do cadastro do candidatoณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				RecLock("JA1",.F.)
				JA1->JA1_LOCAL 	:= aRet[1]
				JA1->JA1_CODPRE	:= aRet[2]
				JA1->JA1_CODAND	:= aRet[3]
				JA1->JA1_CODSAL	:= aRet[4] 
				JA1->(MsUnlock())
			Endif
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Atualiza campos de aloca็ใo do candidato no processo seletivo, fase, gabarito e dataณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		
			JAV->( dbSetOrder(1) )
			JAV->( dbSeek( xFilial("JAV") + cCandidato + cProcSel + aRetFase[DEF_FASE] ) ) 
			
			do while JAV->( ! EoF() .And. JAV_FILIAL + JAV_CODCAN + JAV_CODPRO + JAV_CODFAS == xFilial("JAV") + cCandidato + cProcSel + aRetFase[DEF_FASE] )
				
				RecLock("JAV",.F.)
				JAV->JAV_DTFASE := aDataCand[1][DEF_DATA]
				JAV->JAV_CODLOC := aRet[1]
				If lAloc
					JAV->JAV_CODPRE := aRet[2]
					JAV->JAV_ANDAR	:= aRet[3]
					JAV->JAV_CODSAL := aRet[4]
				Endif
				If lAgenda
					JAV->JAV_HIFASE := aDataCand[1][DEF_HORADE]
					JAV->JAV_HFFASE := aDataCand[1][DEF_HORAATE]					
				EndIf
				JAV->( MsUnlock() )
				
				JAV->( dbSkip() )
				
			enddo
			If lAviso .And. !isInCallStack("FINA110")
				Aviso(STR0073,STR0101 + JA1->JA1_CODINS + STR0102  , {"OK"}) //Aviso "Nใo foi encontrada sala com todas as particularidades do candidato:XXX o mesmo serแ alocado na sala com caracterํsticas gerais."
			EndIf	
			
		Endif
	Endif
	
Else // :::::: procedimento web ::::::::::::::::::::::::::::::::::::::
	// ::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::::
	
	cFase := AllTrim(Posicione("SX5",1,xFilial("SX5")+"F6","X5_CHAVE"))
	cItem := Substr(Httppost->dtprova,1,TamSx3("JAI_ITEM")[1])
	
	aDataCand := A070DtFsW(aWeb[2],cItem)
    cHoraI := iif(!Empty(alltrim(aDataCand[1,2])),aDataCand[1,2],'')
    cHoraF := iif(!Empty(alltrim(aDataCand[1,3])),aDataCand[1,3],'')
    cDPrvWeb := iif(!Empty(aDataCand[1,1]),aDataCand[1,1],cDPrvWeb)
	
	// -=-=-=-=-=-=-=-=-=-=-=- inicio do bloco de abertura de transacao -=-=-=-=-=-=-=-=-=-=-
	BEGIN TRANSACTION
	// -=-=-=-=-=-=-=-=-=-=-=- inicio do bloco de abertura de transacao -=-=-=-=-=-=-=-=-=-=-
	
	dbSelectArea("JA9") // Processo Seletivo X Fase X Local
	dbSetOrder(4)		// Processo Seletivo + Fase + Local + Tipo Candidato
	
	nVoltas := 1
	While !lReserva .and. nVoltas < 4
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณCaso tenha a melhoria de Sub-Divisao (Tp. Candidato / Religiao / Deficiente)ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		If JA1->( FieldPos( "JA1_TIPREL" )) > 0	   
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณBuscar o Local de Caracteristica do Candidato. 							   ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู		
			If nVoltas == 1
				cSeekJA9 := xFilial("JA9")+aWeb[2]+cFase+cDPrvWeb+cLocal+cTpCand+cTipDef+cTipRel
				bWhile := {|| JA9->( JA9_FILIAL+JA9_CODIGO+JA9_FASE+DtoS(JA9_DTNOR)+JA9_CODLOC+JA9_TPCAND+JA9_TIPDEF+JA9_TIPREL == cSeekJA9)}					        
			
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณBuscar Local por Tipo do Candidato Geral+Deficiencia+Religiao.			   ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			ElseIf nVoltas == 2	
				cSeekJA9 := xFilial("JA9")+aWeb[2]+cFase+cDPrvWeb+cLocal+cTpCandGeral+cTipDef+cTipRel
				bWhile := {|| JA9->( JA9_FILIAL+JA9_CODIGO+JA9_FASE+DtoS(JA9_DTNOR)+JA9_CODLOC+JA9_TPCAND+JA9_TIPDEF+JA9_TIPREL == cSeekJA9)}			
								
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณBuscar Local por Tipo do Candidato Geral+Deficiencia Nenhum+Religiao Outros.ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			Else									
				cSeekJA9 := xFilial("JA9")+aWeb[2]+cFase+cDPrvWeb+cLocal+cTpCandGeral+"4"+"2"
				bWhile := {|| JA9->( JA9_FILIAL+JA9_CODIGO+JA9_FASE+DtoS(JA9_DTNOR)+JA9_CODLOC+JA9_TPCAND+JA9_TIPDEF+JA9_TIPREL == cSeekJA9)}			
			
			Endif
		Else
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ(Tratamento Antigo)		   												   ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			If nVoltas == 1
				cSeekJA9 := xFilial("JA9")+aWeb[2]+cFase+cDPrvWeb+cLocal+cTpCand		                                 
				bWhile := {|| JA9->( JA9_FILIAL+JA9_CODIGO+JA9_FASE+DtoS(JA9_DTNOR)+JA9_CODLOC+JA9_TPCAND == cSeekJA9)}
							
			Else	
				cSeekJA9 := xFilial("JA9")+aWeb[2]+cFase+cDPrvWeb+cLocal+cTpCandGeral
				bWhile := {|| JA9->( JA9_FILIAL+JA9_CODIGO+JA9_FASE+DtoS(JA9_DTNOR)+JA9_CODLOC+JA9_TPCAND == cSeekJA9)}
								
				nVoltas := 4	// Chumbado o valor na variavel para identificar a saida do While, para o tratamento antigo existem somente 2 Voltas.
			Endif
		Endif

		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณTenta alocar o candidato em uma sala de caracteristica generica ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		cChave := ""
		If JA9->(dbSeek(cSeekJA9))       
			While 	JA9->(!Eof()) .And. Eval(bWhile) 
				if lAgenda .and. alltrim(JA9->JA9_HRNDE) != alltrim(cHoraI) .and. alltrim(JA9->JA9_HRNATE) != alltrim(cHoraF)
				   	JA9->(dbSkip())
				   	loop
				endif		                                                                                                                        	
				
				If Empty(cChave)
					If JA9->JA9_LUGOCU < JA9->JA9_LUGAR
						RecLock("JA9",.F.)	
						JA9->JA9_LUGOCU := JA9->JA9_LUGOCU + 1
						MsUnlock()
							
						cDescSala := Posicione("JA5",1,xFilial("JA5")+JA9->JA9_CODLOC+JA9->JA9_CODPRE+JA9->JA9_ANDAR+JA9->JA9_CODSAL,"JA5_DESCSA")
						lReserva  := .T.
						aRet      := { JA9->JA9_CODLOC, JA9->JA9_CODPRE, JA9->JA9_ANDAR, JA9->JA9_CODSAL, cDescSala }
						If lAgenda
							cChave := Alltrim(JA9->JA9_CODLOC + JA9->JA9_CODPRE + JA9->JA9_ANDAR + JA9->JA9_CODSAL + JA9_HRNDE + JA9_HRNATE)
							cHoraI    := JA9->JA9_HRNDE
							cHoraF    := JA9->JA9_HRNATE						
						Else
							cChave := Alltrim(JA9->JA9_CODLOC + JA9->JA9_CODPRE + JA9->JA9_ANDAR + JA9->JA9_CODSAL )
						Endif
					Endif
				 Else
				    If cChave == Alltrim(JA9->JA9_CODLOC + JA9->JA9_CODPRE + JA9->JA9_ANDAR + JA9->JA9_CODSAL + If(lAgenda, JA9_HRNDE + JA9_HRNATE,""))
				 		If JA9->JA9_LUGOCU < JA9->JA9_LUGAR 
				 			RecLock("JA9",.F.)	
							JA9->JA9_LUGOCU := JA9->JA9_LUGOCU + 1
							MsUnlock()
					
						Endif
					Endif
				Endif
				dbSelectArea("JA9") // Processo Seletivo X Fase X Local
				dbSkip()
						
			Enddo
		
		EndIf	
		nVoltas ++
	Enddo
	
	if lreserva
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Atualiza campos de aloca็ใo do candidato no processo seletivo, fase, gabarito e dataณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Verifica se existe mais que um gabarito para a data de prova selecionada ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู       
		
		aCodGab := ACRetGab( aWeb[2], cFase, STOD(cDPrvWeb), aDataCand )
		
		for i := 1 to len(aCursos)
			If JA1->( FieldPos( "JA1_CVEST" ) > 0 .AND. FieldPos( "JA1_CENEM" ) > 0 .AND. FieldPos( "JA1_CHIST" ) > 0) .and. alltrim(JA1->JA1_STATUS) $ "|03|04|05|06|10|"  //Ainda nao processados.
				If JA1->JA1_CVEST == "1"
					Reclock( "JAV", .T. )
					JAV->JAV_FILIAL := xFilial( "JAV" )
					JAV->JAV_CODCAN := cCandidato
					JAV->JAV_CODPRO := aWeb[2]
					JAV->JAV_CODFAS := cFase
					JAV->JAV_CODGAB := iif( Len( aCodGab ) == 1, aCodGab[1], "" )
					JAV->JAV_DTFASE := STOD(cDPrvWeb)
					JAV->JAV_CODCUR := aCursos[i][2]
					JAV->JAV_CODLOC := aRet[1]
					JAV->JAV_CODPRE := aRet[2]
					JAV->JAV_ANDAR  := aRet[3]
					JAV->JAV_CODSAL := aRet[4]
					If JAV->( FieldPos( "JAV_FORMA" )) > 0
						JAV->JAV_FORMA  := "1"
					Endif
					JAV->( MsUnlock() )
				Endif

				If JA1->JA1_CENEM == "1"
					Reclock( "JAV", .T. )
					JAV->JAV_FILIAL := xFilial( "JAV" )
					JAV->JAV_CODCAN := cCandidato
					JAV->JAV_CODPRO := aWeb[2]
					JAV->JAV_CODFAS := cFase
					JAV->JAV_CODGAB := iif( Len( aCodGab ) == 1, aCodGab[1], "" )
					JAV->JAV_DTFASE := STOD(cDPrvWeb)
					JAV->JAV_CODCUR := aCursos[i][2]
					JAV->JAV_CODLOC := aRet[1]
					JAV->JAV_CODPRE := aRet[2]
					JAV->JAV_ANDAR  := aRet[3]
					JAV->JAV_CODSAL := aRet[4]
					If JAV->( FieldPos( "JAV_FORMA" )) > 0
						JAV->JAV_FORMA  := "2"
					Endif
					JAV->( MsUnlock() )
				Endif

				If JA1->JA1_CHIST == "1"
					Reclock( "JAV", .T. )
					JAV->JAV_FILIAL := xFilial( "JAV" )
					JAV->JAV_CODCAN := cCandidato
					JAV->JAV_CODPRO := aWeb[2]
					JAV->JAV_CODFAS := cFase
					JAV->JAV_CODGAB := iif( Len( aCodGab ) == 1, aCodGab[1], "" )
					JAV->JAV_DTFASE := STOD(cDPrvWeb)
					JAV->JAV_CODCUR := aCursos[i][2]
					JAV->JAV_CODLOC := aRet[1]
					JAV->JAV_CODPRE := aRet[2]
					JAV->JAV_ANDAR  := aRet[3]
					JAV->JAV_CODSAL := aRet[4]
					If JAV->( FieldPos( "JAV_FORMA" )) > 0
						JAV->JAV_FORMA  := "3"
					Endif
					JAV->( MsUnlock() )
				Endif
	   		Else
				Reclock( "JAV", .T. )
				JAV->JAV_FILIAL := xFilial( "JAV" )
				JAV->JAV_CODCAN := cCandidato
				JAV->JAV_CODPRO := aWeb[2]
				JAV->JAV_CODFAS := cFase
				JAV->JAV_CODGAB := iif( Len( aCodGab ) == 1, aCodGab[1], "" )
				JAV->JAV_DTFASE := STOD(cDPrvWeb)
				JAV->JAV_CODCUR := aCursos[i][2]
				JAV->JAV_CODLOC := aRet[1]
				JAV->JAV_CODPRE := aRet[2]
				JAV->JAV_ANDAR  := aRet[3]
				JAV->JAV_CODSAL := aRet[4]
				If JAV->( FieldPos( "JAV_FORMA" )) > 0
					JAV->JAV_FORMA  := "1"
				Endif
				If lAgenda
					JAV->JAV_HIFASE := cHoraI
					JAV->JAV_HFFASE := cHoraF					
				EndIf
			
				JAV->( MsUnlock() )
			Endif
		Next i
		
	endif
	
	// -=-=-=-=-=-=-=-=-=-=-=- inicio do bloco de fechamento de transacao -=-=-=-=-=-=-=-=-=-=-
	END TRANSACTION
	// -=-=-=-=-=-=-=-=-=-=-=- final do bloco de fechamento de transacao -=-=-=-=-=-=-=-=-=-=-
Endif

if ExistBlock("AC070Loc")
	ExecBlock( "AC070Loc",.F.,.F.,{ cCandidato, cProcSel, Empty(aWeb), aRet } )
endif
     
If Len(aRet) == 0 .and. !lLugar .and. len(aWeb) == 0 .and. !Empty(aRetFase[DEF_LOCAL])
	//candidato nao alocado, volta para alocacao anterior
	RecLock("JA1",.F.)
	JA1->JA1_LOCAL 	:= aRetFase[DEF_LOCAL]
	JA1->JA1_CODPRE	:= aRetFase[DEF_CODPRE]
	JA1->JA1_CODAND	:= aRetFase[DEF_ANDAR]
	JA1->JA1_CODSAL	:= aRetFase[DEF_SALA]
	JA1->(MsUnlock())
EndIf

If len(aWeb) > 0 .and.  !lReserva  .Or. !lAloc // nao conseguiu alocar
	aRet := {}
Endif

RestArea(aArea)
Return aRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA070VerDataบAutor ณMarco Aurelio       บ Data ณ  18/12/01   บฑฑ
ฑฑฬออออออออออุอออออออออออสออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao para validacao da data de inscricao				  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณExpL1 := A070VerData()                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณX3_VALID do campo JA1_EMISSA					              บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function A070VerData()
Local aArea := GetArea()
Local lRet  := .T.
Local dData := &(ReadVar())

dbSelectArea("JAI")
dbSetOrder(1)

dbSeek(xFilial("JAI")+M->JA1_PROSEL)

If dData > JAI->JAI_DTNOR
	
	Help("",1,"ACAA070_07")  // "Data da inscricao nao pode ser maior que a data da prova do P.S."
	
	lRet := .f.
	
EndIf

RestArea(aArea)

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA070VerLoc บAutor ณMarco Aurelio       บ Data ณ  26/12/01   บฑฑ
ฑฑฬออออออออออุอออออออออออสออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณVerifica se existe Local cadastrado para o processo seletivoบฑฑ
ฑฑบ          ณe se nao foi feito processamento de gabarito para o P.S.    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณA070VerLoc( )                                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณLogico                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa070 - Chamada pelo VALID do campo JA1_PROCEL            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function A070VerLoc()
Local lRet  := .t.

dbSelectArea("JA6")
dbSetOrder(1)

dbSeek(xFilial("JA6")+M->JA1_PROSEL)

If !Empty(JA6->JA6_STATUS)
	
	Help(" ",1,"ACAA070_09")	// "Gabarito ja processado para este candidato"
	
	lRet := .f.
	
Else
	
	dbSelectArea("JA9") // Processo seletivo X Fase X Locais
	dbSetOrder(1)
	
	If !dbSeek(xFilial("JA9")+M->JA1_PROSEL)
		
		Help("",1,"ACAA070_08")	// Nao existe locais definidos para este processo seletivo
		// Solucao: Informe os locais atraves da opcao "Processo Seletivo X Fase X Locais" no menu
		lRet := .f.
		
	EndIf
	
EndIf

Return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA070VerCPF บAutor ณMarco Aurelio       บ Data ณ  03042/02   บฑฑ
ฑฑฬออออออออออุอออออออออออสออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณPesquisa CPF no cadastro de funcionario para saber se o     บฑฑ
ฑฑบ          ณcandidato se trata de um funcionario                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณA070VerCPF( )                                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณLogico                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa070 - Chamada pelo VALID do campo JA1_CPF               บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function A070VerCPF()

dbSelectArea("SRA")
dbSetOrder(5)

If MsSeek(xFilial("SRA")+M->JA1_CPF)
	M->JA1_TIPCAN := "2"
EndIf

Return(.t.)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA070VerPro บAutor ณMarcos Cesar        บ Data ณ  19/04/02   บฑฑ
ฑฑฬออออออออออุอออออออออออสออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณVerifica se o Gabarito ja foi processado para a primeira fa-บฑฑ
ฑฑบ          ณse do Processo Seletivo.                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณA070VerPro()                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณLogico                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa070 - Chamada pelo VALID do campo JA1_PROSEL            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function A070VerPro()

Local cStatus  := Posicione("JAI",1,xFilial("JAI") + &(ReadVar()),"JAI_STATUS")
Local lRet     := .T.

If cStatus == "1"
	lRet := .F.
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ O candidato nao pode ser cadastrado nesse processo seletivo, pois o gabarito ณ
	//ณ ja foi processado.                                                           ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	Help(" ",1,"ACAA070_12")
EndIf

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Gera os dados para o TRB com as datas de provas do processo seletivo escolhido ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lRet
	TRB->(dbGoTop())
	do while TRB->( ! EoF() )
		RecLock( "TRB", .F. )
		TRB->( dbDelete() )
		TRB->( MsUnlock() )
		TRB->( dbSkip() )
	enddo
	A070GerData()
endif

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA070HorDif บAutor ณMarco Aurelio       บ Data ณ  12/06/02   บฑฑ
ฑฑฬออออออออออุอออออออออออสออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณVerifica se o campo JA1_HORDIF pode ser informado como "Sim"บฑฑ
ฑฑบ          ณconfrontando com o Processo Seletivo selecionado            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณA070HorDif()                                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณLogico                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณX3_VALID do campo JA1_HORDIF                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function A070HorDif()
Local lRet    := .t.
Local cAlias  := Alias()
Local nOrdAnt := IndexOrd()
Local nRegAnt := Recno()

If  M->JA1_HORDIF == "1"
	
	dbSelectArea("JA6")
	dbSetOrder(1)
	
	dbSeek(xFilial("JA6")+M->JA1_PROSEL)
	
	If Empty(JAI->JAI_DTESP) .or. Empty(JAI->JAI_HREDE) .or. Empty(JAI->JAI_HREATE)
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Nao foi definida nenhuma data ou horario especial para este processo seletivo ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		Help(" ",1,"ACAA070_13")
		
		lRet := .f.
		
	EndIf
	
EndIf

dbSelectArea(cAlias)
dbSetOrder(nOrdAnt)
dbGoto(nRegAnt)

Return(lRet)



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA070ValCInsบAutor ณGustavo Henrique    บ Data ณ  08/11/02   บฑฑ
ฑฑฬออออออออออุอออออออออออสออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณVerifica se o codigo de candidato informado pertence a      บฑฑ
ฑฑบ          ณalguma faixa de inscricao do cadastro de locais.            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณA070ValCIns()                                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณEXPC1 - Codigo de inscricao do candidato.                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณLogico                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณX3_VALID do campo JA1_CODINS                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function A070ValCIns( cCodIns )

Local lRet		:= .T.
Local cLocal	:= ""
Local cNumAnt	:= ""
Local cPrefixo	:= &(GetMV( "MV_ACPRFPS" ))
Local cTipo		:= GetMV( "MV_ACTPTPS" )
Local cParcela	:= GetMV( "MV_1DUP" )

JDI->( dbSetOrder( 2 ) )
JDI->( dbSeek( xFilial( "JDI" ) + cCodIns, .T. ) )

lRet := ! (Val(cCodIns) >= Val(JDI->JDI_INSINI) .and. Val(cCodIns) <= Val(JDI->JDI_INSFIM))

If ! lRet
	
	cLocal := RTrim( Posicione( "JA3", 1, xFilial( "JA3" ) + JDI->JDI_CODLOC, "JA3_DESLOC" ) )
	
	// Esta numera็ใo estแ reservada para o local: XXXX. Confirma ?
	lRet := MsgNoYes( STR0045 + cLocal + STR0046 )
	
	If lRet
		
		// Preenche o local de inscricao com o identificado na faixa.
		M->JA1_LOCINS	:= JDI->JDI_CODLOC
		M->JA1_DLOCIN := Posicione("JA3",1,xFilial("JA3")+M->JA1_LOCINS,"JA3_DESLOC")
		lLocRes 		:= .T.
		
		If ! Empty( JDI->JDI_BOLFIM )
			
			cNumBol := StrZero( Val( JDI->JDI_BOLINI ) + ( Val( cCodIns ) - Val( JDI->JDI_INSINI ) ), TamSX3( "E1_NUM" )[1] )
			
			SE1->( dbSetOrder( 1 ) )
			
			If SE1->( dbSeek( xFilial( "SE1" ) + cPrefixo + cNumBol + cParcela + cTipo ) )
				
				cNumAnt	:= cNumBol
				cNumBol	:= GetSxeNum( "SE1", "E1_NUM" )
				
				// Verifica se existe algum titulo com esta numeracao
				SE1->( dbSetOrder( 1 ) )	// Filial + Prefixo + Titulo + Parcela + Tipo
				Do While SE1->( dbSeek( xFilial( "SE1" ) + cPrefixo + cNumBol + cParcela + cTipo ) )
					cNumBol := GetSxeNum("SE1","E1_NUM")
				EndDo
				
				MsgInfo( STR0047 + cNumAnt + STR0048 + cNumBol )
				
			EndIf
			
		EndIf
		
	EndIf
	
EndIf

Return( lRet )

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA070ValLInsบAutor ณEdney Souza         บ Data ณ  08/11/02   บฑฑ
ฑฑฬออออออออออุอออออออออออสออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณVerifica se o codigo do local  informado pertence a         บฑฑ
ฑฑบ          ณalguma faixa de inscricao do cadastro de locais.            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบSintaxe   ณA070ValLIns()                                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบParametrosณEXPC1 - Local de inscricao do candidato.                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณLogico                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณX3_VALID do campo JA1_LOCINS                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function A070ValLIns( cLocIns )

Default cLocIns := &(ReadVar())

JDI->( dbSetOrder( 1 ) )
If JDI->( dbSeek( xFilial( "JDI" ) + cLocIns ) )
	MsgStop(STR0049)
	Return .F.
EndIf

Return .T.


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC070TudOk บAutor ณRafael Rodrigues    บ Data ณ  15/Jul/03  บฑฑ
ฑฑฬออออออออออุอออออออออออสออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFaz a validacao da tela                                     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบRetorno   ณLogico                                                      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณAcaa070                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC070TudOk( )
Local cCursoDup := ""
Local aOpc		:= {}
Local nB
Local lRet		:= .T.
Local aColsAnt	:= aClone(aCols)

aCols := aClone(aColsF1)

For nB := 1 To Len(aCols)
	If !aCols[nB][Len(aHeaderF1)+1]
		if aScan( aOpc, GDFieldGet("JAX_CODCUR",nB) ) == 0
			aAdd( aOpc, GDFieldGet("JAX_CODCUR",nB) )
		else
			cCursoDup := GDFieldGet("JAX_CODCUR",nB)
			exit
		endif
	EndIf
Next nB

if !Empty( cCursoDup )
	Aviso( STR0053, STR0054+Alltrim(cCursoDup)+STR0055, {"Ok"} )	//"Problema"###"A op็ใo de curso "###" foi informada em duplicidade. Por favor, informe apenas uma vez cada op็ใo de curso."
	lRet := .F.
endif

aCols := aClone( aColsAnt )

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ ACA070Data บ Autor ณ Gustavo Henrique บ Data ณ  24/11/03   บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Monta tela para selecao da data de realizacao de prova do  บฑฑ
ฑฑบ          ณ candidato.                                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ Uso      ณ Gestao Educacional - Cadastro de Candidatos                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function Aca070Data()

local oMarkData
local oDlg                     		// Janela de dados
local nOpca		:= 0  				// Recebe o valor de saida da DIALOG - Quando "1"
local cFaseCand //:= iif( lInclui, cFase, ACRetFase( M->JA1_CODINS, M->JA1_PROSEL )[DEF_FASE] )
local lRet      := .T.
local lInicio   := .T.				// Indica se estah abrindo a tela, para nao apagar a marca
local aCpoBrw	:= {}
local aSize	    := MsAdvSize(.T.,.T.,250)
local aObjects  := {}
local aPosObj   := {}
local dDataFase := CtoD( "  /  /  " )  
local cDataFase 
Local cFoco     := getFocus()

Private aTela[0][0],aGets[0]


//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se existe Cod. Processo Seletivo definido antes da abertura da telaณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if empty(alltrim(M->JA1_PROSEL))
	Aviso(STR0079,STR0100,{STR0098})	//"E necessแrio a defini็ใo do c๓d do. processo seletivo antes de realizar a defini็ใo da data de prova."
	setFocus(cFoco)   
	oDlgCandidato:Refresh()
	Return .F.
endif


if lAltera .and. JA1->JA1_STATUS == "10"
	lInclui := .t.
endif

cFaseCand := iif( lInclui, cFase, ACRetFase( M->JA1_CODINS, M->JA1_PROSEL )[DEF_FASE] )

TRB->( dbGoTop() )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Calcula as dimensoes dos objetos.                                         ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
AAdd( aObjects, { 100, 70, .T., .F. } )
aInfo   := { aSize[1],aSize[2],aSize[3],aSize[4], 3, 3 }
aPosObj := MsObjSize( aInfo, aObjects )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define os campos que serao mostrados na MsSelect dos horarios do         ณ
//ณ professor.                                                               ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lAgenda
	aCpoBrw := {{ "TRB_OK"    ,, " "    , " "  },;
				{ "TRB_DTFASE",, STR0058, "@D" },;
				{ "TRB_HRDE"  ,, STR0094, "@C" },; 
				{ "TRB_HRATE" ,, STR0095, "@C" }}
else
	aCpoBrw := {{ "TRB_OK"    ,, " "    , " "  },;   	
				{ "TRB_DTFASE",, STR0058, "@D" }}
endif
	 
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSe nao possuir UPDGE32, entao exibe a janela com dimensoes ณ
//ณmenores ja que nao exibe os campos "Hora De" e "Hora Ate"  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lAgenda
	DEFINE MSDIALOG oDlg TITLE STR0056 FROM aSize[7],00 TO aSize[6]-90,aSize[5] PIXEL
else
	DEFINE MSDIALOG oDlg TITLE STR0056 FROM aSize[7],00 TO aSize[6]-90,aSize[5]-200 PIXEL
endif                                                                                

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ MarkBrowse com os horarios do professor.                                 ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lAgenda
	oMarkData := MsSelect():New("TRB","TRB_OK",,aCpoBrw,,cMarca,{ aPosObj[1,1], aPosObj[1,2], aPosObj[1,3], aPosObj[1,4] },,,)
else
	oMarkData := MsSelect():New("TRB","TRB_OK",,aCpoBrw,,cMarca,{ aPosObj[1,1], aPosObj[1,2], aPosObj[1,3], aPosObj[1,4]-100 },,,)
endif
oMarkData:oBrowse:Refresh()
oMarkData:bAval               := { || Ac070Marca(cMarca,oMarkData,@lInicio) }
oMarkData:oBrowse:lhasMark    := .T.
oMarkData:oBrowse:lCanAllmark := .F.
oMarkData:oBrowse:nFreeze     := 1

b400Refresh := { || oMarkData:oBrowse:Refresh() }

ACTIVATE MSDIALOG oDlg CENTERED ON INIT EnchoiceBar( oDlg, { || iif( Obrigatorio( aGets, aTela ), (nOpcA:=1,oDlg:End()), nOpcA:=0 ) }, { || oDlg:End() } )

b400Refresh := { || .T. }

lRet := ( nOpca == 1 )

if lRet 
		
	aDataFase := A070DtFase()  
	If !Empty(aDataFase) 
   		JA9->( dbSetOrder( 2 ) )
   		JA9->( dbSeek( xFilial( "JA9" ) + M->JA1_PROSEL + cFaseCand + DtoS(aDataFase[1][1]) + aDataFase[1][4] ) )
 	
	
   		aLugar:= JA9->( { JA9_CODLOC, JA9_CODPRE, JA9_ANDAR, JA9_CODSAL } )
		If aLugar[1] <> M->JA1_LOCAL
	   		M->JA1_LOCAL := CriaVar("JA1_LOCAL") 
   		Endif 
  	Endif
endif

Return( lRet )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณ Ac070Marca     ณ Autor ณGustavo Henrique ณData  ณ 10/11/03 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Efetua a marca no Arquivo de Trabalho do MsSelect.         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ Ac070Marca(ExpC1)                                          ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณParametrosณ ExpC1 : Marca da MsSelect                                  ณฑฑ
ฑฑณ          ณ ExpO1 : Objeto da MsSelect                                 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณUso       ณ Acaa070                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Static Function Ac070Marca(cMarca,oMarkData,lInicio)

local lMarca := Iif( TRB->TRB_OK <> cMarca, .T., .F.)
local nRecno := TRB->( Recno() )

if TRB->( ! EoF() )
	
	if lMarca
		TRB->( dbGoTop() )
		do while TRB->( ! EoF() )
			if TRB->TRB_OK == cMarca
				RecLock("TRB",.F.)
				TRB->TRB_OK := "  "
				TRB->( MsUnlock() )
			endif
			TRB->( dbSkip() )
		enddo
	endif
	
	TRB->( dbGoTo(nRecno) )
	
	RecLock( "TRB", .F. )
	TRB->TRB_OK := iif( lMarca, cMarca, "  " )
	TRB->( MsUnlock() )
	oMarkData:oBrowse:Refresh(.T.)
endif

lMarcado := lMarca

Return( .T. )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออออหอออออออัออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณ Aca070VldLug บ Autor ณ Gustavo Henrique บ Data ณ 12/11/03  บฑฑ
ฑฑฬออออออออออุออออออออออออออสอออออออฯออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDescricao ณ Valida o local de prova informado.                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional - Cadastro do Candidato                 บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Aca070VldLug()

local lRet      := .T.
local aDataFase := A070DtFase()
local cFaseCand := iif( lInclui .or. lAltera, cFase, ACRetFase( M->JA1_CODINS, M->JA1_PROSEL )[DEF_FASE] )
Local aAreaAnt	:= JA9->( GetArea() )

if Empty( aDataFase)
	// Pro0blema ## A data de prova deve ser informada antes de escolher o local.
	Aviso( STR0053, STR0059, { "Ok" } )
	lRet := .F.
else
	JA9->( dbSetOrder( 1 ) )
	if ! JA9->( dbSeek( xFilial( "JA9" ) + M->JA1_PROSEL + cFaseCand + DtoS(aDataFase[1][DEF_DATA]) + M->JA1_LOCAL ) )
		Help("",1,"REGNOIS")
		lRet := .F.
	endif
endif

if lRet
	aLugar := JA9->( { JA9_CODLOC, JA9_CODPRE, JA9_ANDAR, JA9_CODSAL } )
endif
     
JA9->( RestArea( aAreaAnt ) )
Return( lRet )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณ A070DtFase บ Autor ณ Gustavo Henrique   บ Data ณ  13/11/03 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDescricao ณ Retorna a data da prova escolhida pelo candidato na opcao  บฑฑ
ฑฑบ          ณ data de prova.                                             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional - Cadastro de Candidatos                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function A070DtFase(cCodCand, cProSel)

local aDataCand:= {}
local aret := {}     
local cQuery  := ""
local aArea   := GetArea()  
Local lAgenda	 := ACUPD32()  
                                
Default cCodCand   := ""
Default cProSel := ""

// colocado valida็ใo se estแ sendo chamado pelo fina200 pois esta rotina utiliza area de trabalho de mesmo nome TRB causando conflito com acaa070
If Select("TRB") > 0 .and. !isInCallStack("FINA200") 

	TRB->( dbGoTop() )
	if TRB->( LastRec() ) == 1 .And. ! Empty(TRB->TRB_OK)
		  AAdd(aDataCand, {TRB->TRB_DTFASE, TRB->TRB_HRDE, TRB->TRB_HRATE, TRB->TRB_ITEM} )
	else
		TRB->( dbGoTop() )
		do while TRB->( ! EoF() )
			if ! Empty(TRB->TRB_OK)
				AAdd(aDataCand, {TRB->TRB_DTFASE, TRB->TRB_HRDE, TRB->TRB_HRATE, TRB->TRB_ITEM} )
				exit
			endif
			TRB->( dbSkip() )
		enddo
	endif
	aRet:= aClone(aDataCand)
Else
                
	If lAgenda
  		cQuery := "SELECT MAX( JAV.JAV_CODFAS ) CODFAS, JAV_HIFASE, JAV_HFFASE, JAV_DTFASE, JAV_CODLOC   "
	Else
  		cQuery := "SELECT MAX( JAV.JAV_CODFAS ) CODFAS, JAV_DTFASE, JAV_CODLOC "
	end  
	cQuery += "FROM " + RetSqlName("JAV") + " JAV "
	cQuery += "WHERE "
	cQuery += "JAV.JAV_FILIAL = '"+xFilial("JAV")+"' AND "
	cQuery += "JAV.JAV_CODCAN = '" + cCodCand + "' AND "
	cQuery += "JAV.JAV_CODPRO = '" + cProSel + "' AND "
	cQuery += "JAV.D_E_L_E_T_ <> '*' "
	If lAgenda
		cQuery += "GROUP BY JAV_HIFASE, JAV_HFFASE, JAV_DTFASE, JAV_CODLOC "
	else
		cQuery += "GROUP BY JAV_CODFAS, JAV_DTFASE, JAV_CODLOC " 
	EndIf	

	cQuery := ChangeQuery(cQuery)
    If Select("SQL") > 0
		SQL->(DBCloseArea())    
    EndIf
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)

	SQL->( dbGoTop() )

	if SQL->( ! EoF() )
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณCaso tenha a melhoria de Multi-Fases (Varios Horarios para o mesmo Dia)     ณ
		//ณretornar Data e Horario DE/ATE da Prova seleciona pelo Candidato   	       ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	                      
		JA1->(DBSetOrder(1)) //	JA1_FILIAL, JA1_CODINS, R_E_C_N_O_, D_E_L_E_T_
        JA1->(DBSeek(xFilial("JA1") + cCodCand ))
        
		If lAgenda
			JA9->( dbSetOrder( 6 ) ) //JA9_FILIAL, JA9_CODIGO, JA9_FASE, JA9_DTNOR, JA9_HRNDE, JA9_HRNATE, JA9_CODLOC, JA9_CODPRE, JA9_ANDAR, JA9_CODSAL, R_E_C_N_O_, D_E_L_E_T_
            If JA9->( dbSeek( xFilial( "JAI" ) + cProSel + SQL->CODFAS + SQL->JAV_DTFASE + SQL->JAV_HIFASE + SQL->JAV_HFFASE + Iif(!empty(SQL->JAV_CODLOC), SQL->JAV_CODLOC,JA1->JA1_LOCAL )) )   
				AAdd(aDataCand, {JA9->JA9_DTNOR, JA9->JA9_HRNDE, JA9->JA9_HRNATE, JA9->JA9_ITEM} )
			EndIf
		Else
			JA9->( dbSetOrder( 1 ) ) //JA9_FILIAL, JA9_CODIGO, JA9_FASE, JA9_DTNOR, JA9_CODLOC, JA9_CODPRE, JA9_ANDAR, JA9_CODSAL, JA9_ITEM, R_E_C_N_O_, D_E_L_E_T_
			If JA9->( dbSeek( xFilial( "JAI" ) + cProSel + SQL->CODFAS + SQL->JAV_DTFASE + Iif(!empty(SQL->JAV_CODLOC), SQL->JAV_CODLOC,JA1->JA1_LOCAL )) )   
				  AAdd(aDataCand, {JA9->JA9_DTNOR, ''            ,''              , JA9->JA9_ITEM} )
			EndIf
		EndIf
		
		If Len(aDataCand) == 0 
			if lAgenda
				cQuery := " SELECT JAI_DTNOR, JAI_HRNDE, JAI_HRNATE, JAI_ITEM "
			else
				cQuery := " SELECT JAI_DTNOR, JAI_ITEM "
			endif	
			cQuery += " FROM " + RetSqlName("JAI")
			cQuery += " WHERE JAI_FILIAL = '"+xFilial("JAI")+"' AND "
			cQuery += " JAI_CODIGO = '"+ cProSel+"' AND "			
			cQuery += " JAI_FASE  = '"+ SQL->CODFAS+"' AND "						
			cQuery += " JAI_DTNOR = '"+ SQL->JAV_DTFASE+"' AND "	
			If lAgenda
				cQuery += " JAI_HRNDE = '"+ SQL->JAV_HIFASE+"' AND "			
				cQuery += " JAI_HRNATE = '"+ SQL->JAV_HFFASE+"' AND "						
    		EndIf
    		cQuery += " D_E_L_E_T_ <> '*' " 
			cQuery := ChangeQuery(cQuery)
		    If Select("SQLJAI") > 0
				SQLJAI->(DBCloseArea())    
		    EndIf
			dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQLJAI", .F., .T.)
    		
    		If SQLJAI->(!Eof()) 
				AAdd(aDataCand, {stod(SQLJAI->JAI_DTNOR), SQLJAI->JAI_HRNDE, SQLJAI->JAI_HRNATE, SQLJAI->JAI_ITEM} )	
			EndIf	
			SQLJAI->(DBCloseArea()) 
		EndIf
		
	endif
	SQL->( dbCloseArea() )
    
	aRet:= aClone(aDataCand)
EndIf	
RestArea( aArea )

Return(aret)

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณ A070GerData บAutor  ณ Gustavo Henrique   บ Data ณ  13/11/03 บฑฑ
ฑฑฬออออออออออุอออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDescricao ณ Busca as datas de prova para selecao quando for inclusao,   บฑฑ
ฑฑบ          ณ ou traz a data de prova jah selecionada pelo candidato qdo. บฑฑ
ฑฑบ          ณ for alteracao.                                              บฑฑ
ฑฑฬออออออออออุอออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional - Cadastro de Candidatos                 บฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณProgramador ณ Data   ณ BOPS ณ  Motivo da Alteracao                      ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤลฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณCesarBianchiณAgo/2008ณ151907ณRotina desmembrada do PORTAL WEB   		   ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function A070GerData(aRetorn)
Local cItem		:= ''
Local aArea     := GetArea()
local lTemFase  := .T.
local lVerGab   := GetNewPar("MV_ACDTGAB",.T.)
local aRetFase	:= {}                              
local cQuery	:= ""
Local lWeb      := IsBlind()
Local cFase     := AllTrim(Posicione("SX5",1,xFilial("SX5") + "F6","X5_CHAVE"))
Local aRet      := {} // retorno que serแ utilizado para web [wilker]
Local lMarca	:= .F.
Local nCont     := 0				// Contador de linhas do select
Local lUnico 	:= GetNewPar("MV_ACLOCUN",.F.)  
Local lAgenda	 := ACUPD32()  
Default aRetorn := {}

aRetFase := ACRetFase( M->JA1_CODINS, M->JA1_PROSEL )
lTemFase := ( Len( aRetFase ) # 0 )

if lVerGab
	if lAgenda
		cQuery := " SELECT DISTINCT MIN( JAI.JAI_DTNOR ) DTFASE, JAI.JAI_HRNDE HRNDE, JAI.JAI_HRNATE HRNATE, JAI.JAI_ITEM ITEM, JAI.JAI_CODGAB GAB"	
	else
	 	cQuery := " SELECT DISTINCT MIN( JAI.JAI_DTNOR ) DTFASE, JAI.JAI_ITEM ITEM, JAI.JAI_CODGAB GAB"	
	endif
Else
	if lAgenda
		cQuery := " SELECT DISTINCT JAI.JAI_DTNOR DTFASE, JAI.JAI_HRNDE HRNDE, JAI.JAI_HRNATE HRNATE, JAI.JAI_ITEM ITEM "
	else
		cQuery := " SELECT DISTINCT JAI.JAI_DTNOR DTFASE, JAI.JAI_ITEM ITEM "
	endif
EndIf
cQuery += " FROM "+RetSqlName("JAI")+" JAI "
cQuery += " WHERE "
cQuery += " JAI.JAI_FILIAL = '" + xFilial("JAI") + "' AND "
cQuery += " JAI.JAI_CODIGO = '" + RTrim( M->JA1_PROSEL ) + "' AND "
cQuery += " JAI.JAI_FASE = '" + iif( lInclui .Or. ! lTemFase, cFase, aRetFase[DEF_FASE] ) + "' AND "
cQuery += " JAI.D_E_L_E_T_ <> '*' "
if lVerGab
	if lAgenda
		cQuery += " GROUP BY JAI.JAI_FASE, JAI.JAI_CODGAB, JAI.JAI_HRNDE , JAI.JAI_HRNATE , JAI.JAI_ITEM "	
	else
		cQuery += " GROUP BY JAI.JAI_FASE, JAI.JAI_CODGAB, JAI.JAI_ITEM "	
	endif
Else
	if lAgenda
		cQuery += " GROUP BY JAI.JAI_DTNOR , JAI.JAI_HRNDE, JAI.JAI_HRNATE, JAI.JAI_ITEM  "	
	else
		cQuery += " GROUP BY JAI.JAI_DTNOR , JAI.JAI_ITEM  "		
	endif
EndIf
cQuery := ChangeQuery(cQuery)
iif(Select('SQL')>0,SQL->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"SQL", .F., .T.)


TcSetField( "SQL", "DTFASE"   , "D", 8, 0 ) 
if lAgenda
	TcSetField( "SQL", "HRNDE"    , "C", TamSx3("JAI_HRNDE")[1], 0 )
	TcSetField( "SQL", "HRNATE"	  , "C", TamSx3("JAI_HRNATE")[1], 0 )  
endif
TcSetField( "SQL", "ITEM"     , "C", TamSx3("JAI_ITEM")[1], 0 )  
SQL->( dbGoTop() )
SQL->( dbEval( { || nCont++ } ) )
SQL->( dbGoTop() )	
nLoc:= 0
Do while SQL->( ! EoF() )
	If !lVerGab 
		if lAgenda
			If SQL->HRNDE == TRB->TRB_HRDE .AND. SQL->HRNATE == TRB->TRB_HRATE .AND. SQL->DTFASE == TRB->TRB_DTFASE     
				SQL->( dbSkip() ) 
				Loop
			Endif  
		else
		   	If SQL->DTFASE == TRB->TRB_DTFASE     
				SQL->( dbSkip() ) 
				Loop
			Endif  
		endif
	Endif
	lMarca := .F.
	dbSelectArea("JAI")
	If lVerGab
		JAI->(dbSetOrder(1))
		JAI->(dbSeek(xFilial("JAI")+M->JA1_PROSEL+cFase+dtos(SQL->DTFASE)+ SQL->GAB )) 
		cItem := JAI->JAI_ITEM
	Else                                                                                 
		JAI->(dbSetOrder(2))
		JAI->(dbSeek(xFilial("JAI")+ M->JA1_PROSEL + SQL->ITEM))
		cItem := JAI->JAI_ITEM
	Endif	
	
	RecLock( "TRB", .T. )
	TRB->TRB_DTFASE:= SQL->DTFASE
	if lAgenda
		TRB->TRB_HRDE  := SQL->HRNDE                                                                     	
		TRB->TRB_HRATE := SQL->HRNATE
	endif
	TRB->TRB_ITEM  := cItem
	TRB->TRB_OK	   := iif( nCont == 1, cMarca, Space(02) )
	TRB->( MsUnlock() )
	nLoc++						
	SQL->( dbSkip() )
enddo
            
If Len(aRetFase) > 0  
    //verifica qual data estแ marcada
	TRB->( DBGoTop() )
	If lAgenda
		JA9->(dbSetOrder(6))
		JA9->(dbSeek(xFilial('JA9')+M->JA1_PROSEL+cFase+DTOS(aRetFase[DEF_DTFASE])+aRetFase[DEF_HIFASE]+aRetFase[DEF_HFFASE]+ aRetFase[DEF_LOCAL] + aRetFase[DEF_CODPRE] + aRetFase[DEF_ANDAR] +aRetFase[DEF_SALA]))
	else
		JA9->(DBSetOrder(1)) //JA9_FILIAL, JA9_CODIGO, JA9_FASE, JA9_DTNOR, JA9_CODLOC, JA9_CODPRE, JA9_ANDAR, JA9_CODSAL, JA9_ITEM, R_E_C_N_O_, D_E_L_E_T_
		JA9->(dbSeek(xFilial("JA9")+M->JA1_PROSEL+cFase+DTOS(aRetFase[DEF_DTFASE])+ aRetFase[DEF_LOCAL] ))
	endif
	
	If !lverGab
		JAI->(dbSetOrder(2))
		JAI->(dbSeek(xFilial("JAI")+ M->JA1_PROSEL + JA9->JA9_ITEM))
		
    EndIf
	
	TRB->(DBSetOrder(1))  //DTFASE+ITEM
	If TRB->( DBSeek( DTOS(aRetFase[DEF_DTFASE]) + JA9->JA9_ITEM) )
		Reclock("TRB", .F. )
		TRB->TRB_OK	   := cMarca
		TRB->( MsUnlock() )
	Else
		TRB->( DBGoTop() )
		While TRB->( !Eof() )
			If lAgenda
				If Dtos(TRB->TRB_DTFASE) + TRB->TRB_HRDE + TRB->TRB_HRATE == DtoS(aRetFase[DEF_DTFASE])+aRetFase[DEF_HIFASE]+aRetFase[DEF_HFFASE]
					Reclock("TRB", .F. )
					TRB->TRB_OK	   := cMarca
					TRB->( MsUnlock() ) 
					Exit
	            EndIf
	        ElseIf Dtos(TRB->TRB_DTFASE) == Dtos(JAI->JAI_DTNOR)
					Reclock("TRB", .F. )
					TRB->TRB_OK	   := cMarca
					TRB->( MsUnlock() )    
					Exit
	     	EndIf
			TRB->( DBSkip() )
		EndDo
	EndIf
EndIf
SQL->( dbCloseArea() )
RestArea(aArea)

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC070DtWebบAutor  ณCesar A. Bianchi    บ Data ณ  02/09/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera as datas para o processo seletivo, para inscricoes rea-บฑฑ
ฑฑบ          ณlizadas via WEB.                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Portal SIGAGE - Processo Seletivo                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/ 
Function Ac070DtWeb(cCodPro,cFase)
Local aArea   := getArea()
Local aAreaJAI:= JAI->(getArea())
Local nI	  := 1
Local cAux    := ""
Local cQuery  := ""
Local aRet    := {}
Local lAgenda := .F.               
Local lUnico  := GetNewPar("MV_ACLOCUN",.F.)  
Default cFase := "001"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se possui a melhoria de PS Agendadoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea('JAI')
JAI->(dbSetOrder(1))
lAgenda := Iif(JAI->(FieldPos('JAI_HRNDE'))>0,.T.,.F.)
                                                     
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณMonta a query com os campos necessแrios para a combo da webณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
cQuery := "SELECT DISTINCT JAI.JAI_DTNOR DTNOR "
if lAgenda
   	cQuery += ", JAI.JAI_HRNDE HRNDE, JAI.JAI_HRNATE HRNATE "
endif
cQuery += " FROM " + retsqlname('JAI') + " JAI "
cQuery += " WHERE JAI.JAI_FILIAL = '" + xFilial('JAI') + "' "
cQuery += " 	AND JAI.JAI_CODIGO = '" + cCodPro + "' " 
cQuery += " 	AND JAI.JAI_FASE = '" + cFase + "' "
cQuery += " 	AND JAI.JAI_ITEM IN ( "
cQuery += " 		SELECT JA9.JA9_ITEM FROM " + RetSqlName("JA9")+" JA9 "
cQuery += " 		WHERE JA9.JA9_FILIAL = '"  + xFilial("JA9") + "' " 
cQuery += " 		 	AND JA9.JA9_CODIGO = '" + cCodPro + "' "
cQuery += " 			AND JA9.JA9_FASE = '"   + cFase   + "' " 
If !lUnico
	cQuery += " 		AND JA9.JA9_CODLOC = '" + HttpSession->ves_local + "' "
EndIf
cQuery += " 			AND JA9.D_E_L_E_T_ = ' ' ) "
cQuery += " 	AND JAI.D_E_L_E_T_ <> '*' "  
cQuery += " 	ORDER BY JAI.JAI_DTNOR " 
if lAgenda
   	cQuery += ", JAI.JAI_HRNDE, JAI.JAI_HRNATE "
endif
cQuery := ChangeQuery(cQuery)
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)
dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"TCQ", .F.,.F.)

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณPara cada Data/Hora adiciona no array a ser exibido no portalณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
While TCQ->(!Eof())
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณColeta o JAI_ITEMณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู	
	cQuery := "SELECT JAI.JAI_ITEM ITEM FROM " + retsqlname('JAI') + " JAI "
	cQuery += " WHERE JAI.JAI_FILIAL = '" + xFilial('JAI') + "' " 
	cQuery += " 	AND JAI.JAI_CODIGO = '" + cCodPro + "' " 
	cQuery += " 	AND JAI.JAI_FASE = '" + cFase + "' "	
	cQuery += " 	AND JAI.JAI_DTNOR = '" + TCQ->DTNOR + "' " 
	if lAgenda
		cQuery += " AND JAI.JAI_HRNDE = '"  + TCQ->HRNDE  + "' " 
		cQuery += " AND JAI.JAI_HRNATE = '" + TCQ->HRNATE + "' " 
	endif
	cQuery += " 	AND JAI.D_E_L_E_T_ <> '*' "  
	cQuery := ChangeQuery(cQuery)
	iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
	dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QRY", .F.,.F.)
	cAux := QRY->ITEM
	iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)	
	
	if lAgenda
		AADD(aRet,cAux+' - '+ DTOC(STOD(TCQ->DTNOR))+" - "+ STR0094 +' '+TCQ->HRNDE+' / '+STR0095+' '+TCQ->HRNATE)	
	else
		AADD(aRet,cAux+' - '+ DTOC(STOD(TCQ->DTNOR)))	
	endif
	TCQ->(dbSkip())
	nI++
EndDo
iif(Select('TCQ')>0,TCQ->(dbCloseArea()),Nil)

RestArea(aAreaJAI)
RestArea(aArea)
Return aRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณ A070FilLoc บ Autor ณ Gustavo Henrique   บ Data ณ  14/11/03 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDescricao ณ Retorna expressao de filtro para a consulta J19 usada na   บฑฑ
ฑฑบ          ณ selecao do local de prova.                                 บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional - Filtro SXB - J19                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function A070FilLoc()

local cRetorno  := ""
local cFaseCand := ""
local aDataFase := A070DtFase()
local aRetFase  := {}

if lAltera .and. JA1->JA1_STATUS == "10"
	lInclui := .t.
endif

if lInclui //.OR. (lAltera .and. JA1->JA1_STATUS == "10")
	cFaseCand := cFase
else
	aRetFase  := ACRetFase( M->JA1_CODINS, M->JA1_PROSEL )                      
	cFaseCand := aRetFase[DEF_FASE]
endif
ja9->( dbsetorder(2) )
if Empty( aDataFase)
	cRetorno := xFilial("JA9") + M->JA1_PROSEL + cFaseCand 
else
	cRetorno := xFilial("JA9") + M->JA1_PROSEL + cFaseCand + DtoS(aDataFase[1][DEF_DATA])+ aDataFase[1][DEF_ITEM]
endif



Return( cRetorno )



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณ A070ValDPr บ Autor ณ Gustavo Henrique   บ Data ณ  25/11/03 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDescricao ณ Verifica se a data de prova foi informada. Caso nao tenha  บฑฑ
ฑฑบ          ณ sido informada forca a abertura do dialogo ate a selecao   บฑฑ
ฑฑบ          ณ da data.                                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional - Candidatos                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function A070ValDPr()

local lRet := .T.

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica se a data de prova foi informada ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if lRet
	while Empty( A070DtFase() )
		lRet := Aca070Data()
		if ! lRet
			exit
		endif
	enddo
endif

Return( lRet )

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออปฑฑ
ฑฑบPrograma  ณ A070ProSel บ Autor ณ Cesar Valadao      บ Data ณ  05/02/03 บฑฑ
ฑฑฬออออออออออุออออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออนฑฑ
ฑฑบDescricao ณ Realiza a validacao do Processo Seletivo - JA1_PROSEL      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestao Educacional - Candidatos                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function A070ProSel()
Local lRet                     
            
lRet := A070VerPro()
Return( lRet )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC070VlIndบAutor  ณRafael Rodrigues    บ Data ณ 04/Dez/2004 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณValida o campo JA1_INDICA.                                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณACAA070                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC070VlInd()
Local lRet := .T.
Local nDesc1, nDesc2

if lAltera
	nDesc1 := Posicione( "JAB", 1, xFilial("JAB")+M->JA1_INDICA, "JAB_DESCON" )
	nDesc2 := Posicione( "JA1", 1, xFilial("JA1")+M->JA1_CODINS, "JA1_DESCON" )
	lRet := Empty( nDesc1 ) .or. Empty( nDesc2 ) .or. nDesc1 == nDesc2
	
	if !lRet
		SE1->( dbSetOrder(1) )
		if SE1->( dbSeek( xFilial("SE1")+JA1->( JA1_PRFTIT+JA1_NUMTIT+JA1_PARTIT+JA1_TIPTIT ) ) .and. E1_VALOR <> E1_SALDO )
			Aviso( STR0053, STR0070, {"Ok"} )	//"Problema"###"O tํtulo de inscri็ใo jแ encontra-se baixado, portanto s๓ serแ permitida altera็ใo para conv๊nios de mesmo percentual."
		else
			lRet := .T.
		endif
	endif
endif

Return lRet


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAca070ProtบAutor  ณDenis Dias          บ Data ณ  06/10/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGera Segunda via do protocolo de inscri็ใo ao aluno         บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Gestใo Educacional                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Aca070Prot()
Local cHTMPage := ""

JA1->( dbSetOrder(1) )
JA1->( dbSeek(xFilial("JA1")+M->JA1_CODINS) )

cHTMPage := GetMV("MV_ACLHOST")+"/w_ves_inok.apw?cType=1&cCodIns="+alltrim(JA1->JA1_CODINS)+"&cps="+alltrim(JA1->JA1_PROSEL)
ShellExecute("open", cHTMPage, "", "", 1)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ac070ves บAutor  ณ  Carlos Queiroz    บ Data ณ 25/Mai/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Habilita o campo JA1_CVEST para alteracao caso esteja habi-บฑฑ
ฑฑบ          ณ litado no Processo Seletivo.                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณACAA070                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ac070ves()
Local lRet := .T.

if JA6->( FieldPos("JA6_CVEST") ) > 0
	dbselectarea("JA6")
	dbsetorder(1)
	If dbseek(xFilial("JA6")+M->JA1_PROSEL)
		if JA6->JA6_CVEST <> "1"
			lRet := .F.
		endif
	EndIf
Endif

return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ac070EnemบAutor  ณ  Carlos Queiroz    บ Data ณ 25/Mai/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Habilita o campo JA1_CENEM para alteracao caso esteja habi-บฑฑ
ฑฑบ          ณ litado no Processo Seletivo.                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณACAA070                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ac070Enem()
Local lRet := .T.

if JA6->( FieldPos("JA6_CENEM") ) > 0

	dbselectarea("JA6")
	dbsetorder(1)
	If dbseek(xFilial("JA6")+M->JA1_PROSEL)
		
		if JA6->JA6_CENEM <> "1"
			lRet := .F.
		endif
		
	EndIf
Endif
	
return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ ac070His บAutor  ณ  Carlos Queiroz    บ Data ณ 25/Mai/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Habilita o campo JA1_CHIST para alteracao caso esteja habi-บฑฑ
ฑฑบ          ณ litado no Processo Seletivo.                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณACAA070                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function ac070His()
Local lRet := .T.

if JA6->( FieldPos("JA6_CHIST") ) > 0

	dbselectarea("JA6")
	dbsetorder(1)
	If dbseek(xFilial("JA6")+M->JA1_PROSEL)
		if JA6->JA6_CHIST <> "1"
			lRet := .F.
		endif
	EndIf
Endif

return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AC070NJDPบAutor  ณ  Carlos Queiroz    บ Data ณ 25/Mai/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica a permissao para o campo Nota. Caso o criterio se-บฑฑ
ฑฑบ          ณ por Conceito, o campo eh desabilitado no Enem.             บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณACAA070                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC070NJDP()
Local lRet := .T.

If lExistJDM
	dbselectarea("JDM")
	dbsetorder(1)
	
	If dbseek(xFilial("JDM")+M->JA1_PROSEL+"1"+alltrim(aColsF3[n][aScan(aHeaderF3,{|x| AllTrim(x[2])=="JDP_DISCIP"})]))
		if JDM->JDM_CRIAVA <> "1" .and. JDM->JDM_CRIAVA <> "3"
			MSGALERT(STR0078,STR0079) //"Esta disciplina tem por crit้rio Conceito. Este campo poderแ ser somente editado caso o crit้rio de avalia็ใo seje por Nota ou por Conceito+Nota."###"Aviso"
			lRet := .F.
		endif
	EndIf
Endif	
return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AC070NOT บAutor  ณ  Carlos Queiroz    บ Data ณ 25/Mai/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica a permissao para o campo Nota. Caso o criterio se-บฑฑ
ฑฑบ          ณ por Conceito, o campo eh desabilitado no Historico Escolar.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณACAA070                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC070NOT()
Local lRet := .T.

If lExistJDM
	dbselectarea("JDM")
	dbsetorder(1)
	
	If dbseek(xFilial("JDM")+M->JA1_PROSEL+"2"+alltrim(aColsF4[n][aScan(aHeaderF4,{|x| AllTrim(x[2])=="JH9_DISCIP"})]))
		if JDM->JDM_CRIAVA <> "1" .and. JDM->JDM_CRIAVA <> "3"
			MSGALERT(STR0078,STR0079) //"Esta disciplina tem por crit้rio Conceito. Este campo poderแ ser somente editado caso o crit้rio de avalia็ใo seje por Nota ou por Conceito+Nota."###"Aviso"
			lRet := .F.
		endif
	EndIf
Endif	
return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ AC070VJDPบAutor  ณ  Carlos Queiroz    บ Data ณ 25/Mai/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica a permissao para o campo de Conceito. Caso o cri- บฑฑ
ฑฑบ          ณ terio seje por nota, o campo eh desabilitado no Enem.      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณACAA070                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC070VJDP()
Local lRet := .T.
If lExistJDM
	dbselectarea("JDM")
	dbsetorder(1)
	
	If dbseek(xFilial("JDM")+M->JA1_PROSEL+"1"+alltrim(aColsF3[n][aScan(aHeaderF3,{|x| AllTrim(x[2])=="JDP_DISCIP"})]))
		if JDM->JDM_CRIAVA == "1"
			MSGALERT(STR0080,STR0079) //"Esta disciplina tem por crit้rio somente por Nota. Nใo pode ser incluํdo conceito para a mesma."###"Aviso"
			lRet := .F.
		endif
	EndIf
Endif	
return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC070NJH9 บAutor  ณ  Carlos Queiroz    บ Data ณ 25/Mai/2005 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica a permissao para o campo de Conceito. Caso o cri- บฑฑ
ฑฑบ          ณ terio seje por nota, o campo eh desabilitado no Hist.Esc.  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณACAA070                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC070NJH9()
Local lRet := .T.

If lExistJDM
	dbselectarea("JDM")
	dbsetorder(1)
	
	If dbseek(xFilial("JDM")+M->JA1_PROSEL+"2"+alltrim(aColsF4[n][aScan(aHeaderF4,{|x| AllTrim(x[2])=="JH9_DISCIP"})]))
		if JDM->JDM_CRIAVA == "1"
			MSGALERT(STR0080,STR0079) //"Esta disciplina tem por crit้rio somente por Nota. Nใo pode ser incluํdo conceito para a mesma."###"Aviso"
			lRet := .F.
		endif
	EndIf
Endif	
return(lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC070NTCONบAutor  ณ  Carlos Queiroz    บ Data ณ 25/05/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Funcao que valida conceito e nota. Nao permite que seje in-บฑฑ
ฑฑบ          ณ cluido nota e conceito para o mesmo ano.                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณACAA070                                                     บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC070NTCON()
Local lRet := .T.
Local nX   :=  0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณNota 1 - Conceito 1ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

if readvar() == "M->JH9_CONCE1"
	For nX := 1 to Len(aHeaderF4)
		If Alltrim(aHeaderF4[nX][2]) == "JH9_NOTA1"
			If aCols[n][nX] > 0
				MSGALERT(STR0081,STR0082) //"No caso de crit้rio de avalia็ใo por Nota+Conceito, nใo pode ser incluํdo Nota1 e Conceito1 para o mesmo ano."###"Observa็ใo!!!"
				lRet := .F.
			endif
		EndIf
	next nX
endif

if readvar() == "M->JH9_NOTA1"
	For nX := 1 to Len(aHeaderF4)
		If Alltrim(aHeaderF4[nX][2]) == "JH9_CONCE1"
			If !empty(aCols[n][nX])
				MSGALERT(STR0081,STR0082) //"No caso de crit้rio de avalia็ใo por Nota+Conceito, nใo pode ser incluํdo Nota1 e Conceito1 para o mesmo ano."###"Observa็ใo!!!"
				lRet := .F.
			endif
		EndIf
	next nX
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณNota 2 - Conceito 2ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

if readvar() == "M->JH9_CONCE2"
	For nX := 1 to Len(aHeaderF4)
		If Alltrim(aHeaderF4[nX][2]) == "JH9_NOTA2"
			If aCols[n][nX] > 0
				MSGALERT( STR0083,STR0082) //"No caso de crit้rio de avalia็ใo por Nota+Conceito, nใo pode ser incluํdo Nota2 e Conceito2 para o mesmo ano."###"Observa็ใo!!!"
				lRet := .F.
			endif
		EndIf
	next nX
endif

if readvar() == "M->JH9_NOTA2"
	For nX := 1 to Len(aHeaderF4)
		If Alltrim(aHeaderF4[nX][2]) == "JH9_CONCE2"
			If !empty(aCols[n][nX])
				MSGALERT(STR0083,STR0082) //"No caso de crit้rio de avalia็ใo por Nota+Conceito, nใo pode ser incluํdo Nota2 e Conceito2 para o mesmo ano."###"Observa็ใo!!!"
				lRet := .F.
			endif
		EndIf
	next nX
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณNota 3 - Conceito 3ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

if readvar() == "M->JH9_CONCE3"
	For nX := 1 to Len(aHeaderF4)
		If Alltrim(aHeaderF4[nX][2]) == "JH9_NOTA3"
			If aCols[n][nX] > 0
				MSGALERT(STR0084,STR0082) //"No caso de crit้rio de avalia็ใo por Nota+Conceito, nใo pode ser incluํdo Nota3 e Conceito3 para o mesmo ano."###"Observa็ใo!!!"
				lRet := .F.
			endif
		EndIf
	next nX
endif

if readvar() == "M->JH9_NOTA3"
	For nX := 1 to Len(aHeaderF4)
		If Alltrim(aHeaderF4[nX][2]) == "JH9_CONCE3"
			If !empty(aCols[n][nX])
				MSGALERT(STR0084,STR0082) //"No caso de crit้rio de avalia็ใo por Nota+Conceito, nใo pode ser incluํdo Nota3 e Conceito3 para o mesmo ano."###"Observa็ใo!!!"
				lRet := .F.
			endif
		EndIf
	next nX
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณNota 1 - Conceito 1ณ
//ณ       ENEM        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู

if readvar() == "M->JDP_NOTA"
	For nX := 1 to Len(aHeaderF3)
		If Alltrim(aHeaderF3[nX][2]) == "JDP_CONCEI"
			If !empty(aCols[n][nX])
				MSGALERT(STR0081,STR0082) //"No caso de crit้rio de avalia็ใo por Nota+Conceito, nใo pode ser incluํdo Nota1 e Conceito1 para o mesmo ano."###"Observa็ใo!!!"
				lRet := .F.
			endif
		EndIf
	next nX
endif

if readvar() == "M->JDP_CONCEI"
	For nX := 1 to Len(aHeaderF3)
		If Alltrim(aHeaderF3[nX][2]) == "JDP_NOTA"
			If aCols[n][nX] > 0
				MSGALERT(STR0081,STR0082) //"No caso de crit้rio de avalia็ใo por Nota+Conceito, nใo pode ser incluํdo Nota1 e Conceito1 para o mesmo ano."###"Observa็ใo!!!"
				lRet := .F.
			endif
		EndIf
	next nX
endif

return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณAc070WPER ณ Autor ณ Alessandro Eric       ณ Data ณ 07/10/05 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณ Retorna o When do campo JA1_PERIND.                        ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ ACAA070                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function Ac070WPer()
Local aArea := GetArea()
Local lRet := .T.
	If Posicione("JC4",1,xFilial("JC4")+M->JA1_TIPIND + M->JA1_VERBOL,"JC4_ALTPER") == "1" //pode alterar
		lRet := .T.
	Else
		lRet := .F.
	Endif

RestArea(aArea)
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณAC070VLPERณ Autor ณ Fabiana Leal           ณ Data ณ29/08/05 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณValidacao do campo: JA1_PERIND ( % Maximo)                  ณฑฑ
ฑฑณ		     ณO percentual informado nao podera ser maior que o percentualณฑฑ
ฑฑณ		     ณmaximo da bolsa  				                              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Gestao Educacional                                         ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 

Function AC070VLPER() 

Local lRet := .T.  // Conteudo de retorno

If(M->JA1_PERIND <= Posicione("JC4", 1, xFilial("JC4") + M->JA1_TIPIND + M->JA1_VERBOL, "JC4_PERMAX"))
	lRet := .T.
Else
	MsgInfo(STR0087)//"O percentual informado nใo poderแ ser maior que o percentual mแximo da bolsa"
	lRet := .F.
EndIf      

Return(lRet)   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFuno    ณAC070VOBRIณ Autor ณ Fabiana Leal           ณ Data ณ29/08/05 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescrio ณValidacao do campo: JA1_PERIND e JA1_TIPIND                 ณฑฑ
ฑฑณ		     ณse um deles estiver preenchido obriga que o outro   tambem  ณฑฑ
ฑฑณ		     ณesteja  						                              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Gestao Educacional                                         ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/ 

Function AC070VOBRI()

Local lRet := .T. // Retorno

If (Empty(M->JA1_PERIND) .AND. !Empty(M->JA1_TIPIND)) .OR. (!Empty(M->JA1_PERIND) .AND. Empty(M->JA1_TIPIND))
	lRet = .F.
	MsgAlert(STR0088)//"ษ necessแrio que o campoo % Mแximo seja preenchido!"
EndIf			

Return (lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC070INDICบAutor  ณAlessandro Eric     บ Data ณ  09/12/05   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao para validar se o campo JA1_INDICA podera ser        บฑฑ
ฑฑบ          ณalterado                                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGE                                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC070INDIC()
Local lRet := .T.
Local aArea := GetArea()
Local cQuery := ""

if Empty( aPrefixo )
	aPrefixo := ACPrefixo()
endif

//******************************************************************************************************************
// Verifica se o Aluno Beneficiario possui algum Titulo Financeiro gerado com Prefixo MES para o 
// Curso e Periodo Letivo que o Aluno encontra-se Matriculado e Ativo.                                                                 
//******************************************************************************************************************
cQuery := "select SE1.E1_NUMRA "
cQuery += "from " + RetSqlName("JBE") + " JBE "
cQuery += "join " + RetSqlName("SE1") + " SE1 on SE1.E1_NUMRA = JBE.JBE_NUMRA and SE1.E1_NRDOC = JBE.JBE_CODCUR || JBE.JBE_PERLET "
cQuery += "where SE1.E1_FILIAL = '" + xFilial("SE1") + "' "
cQuery += "      and JBE.JBE_FILIAL = '" + xFilial("JBE") + "' "                          
cQuery += "      and JBE.JBE_NUMRA  = '" + M->JA1_ALUIND + "' "
cQuery += "      and JBE.JBE_ATIVO = '1' and JBE.JBE_SITUAC = '2'"
cQuery += "      and SE1.D_E_L_E_T_ = ' ' and JBE.D_E_L_E_T_ = ' '"
cQuery += " 	 and SE1.E1_PREFIXO  = '" + aPrefixo[__MES] + "' "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TOPCONN", TCGENQRY(,,cQuery),"QUERY", .F., .T.)
dbSelectArea("QUERY")

If QUERY->(EOF())
	lRet := .T.
Else
	lRet := .F.
Endif
QUERY->(dbCloseArea())

if !lRet   
	// O Aluno ###### ja possui Titulos Financeiro Gerados.
	MsgAlert(STR0089 + M->JA1_ALUIND + STR0090, STR0079)
Endif

RestArea( aArea )

Return lRet 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC070WLoc บAutor  ณCesar A. Bianchi    บ Data ณ  19/09/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncao de uso no X3_WHEN do campo JA1_LOCAL                 บฑฑ
ฑฑบ          ณSo libera para edicao o campo JA1_LOCAL caso tenha sido escoบฑฑ
ฑฑบ          ณlhida a data da prova na ACAA070 ou so exista uma data.     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - Gestao Educacional - ACAA070                       บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function AC070WLoc()
Local aAreaTRB := TRB->(getArea())
Local lRet   := .F.
Local lUnDt	 := .F.    //Controla se o PS possui apenas uma UNICA DATA
Local nI := 0

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSe nao preencheu o Cod. PS, Retorna Falsoณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if empty(M->JA1_PROSEL)             
	Return .F.
Endif
             
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se possui mais de uma data para o PSณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea('TRB')
TRB->(dbGoTo(1))
While TRB->(!Eof())
	nI++
	TRB->(dbSkip())
EndDo
RestArea(aAreaTRB)
lUnDt := iif(nI > 1,.F.,.T.)                                                   
                                             
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSe houver apenas uma unica data, retorna TRUEณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If lUnDt
	lRet := .T.
else
	lRet := lMarcado
endif

Return lRet

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC070SXB  บAutor  ณDenis D. Almeida    บ Data ณ  19/11/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณMontagem de Consulta tipo RE relativa a sele็ใo de Locais   บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional   	                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function AC070SXB()

Local oDlgSel, oCbxInd , oGetCur
Local cCbxInd	:= ""
Local cCodDis	:= ""
Local cDesc		:= ""
Local cNumRec	:= ""
Local nNumRec	:= ""
Local lRet		:= .t.
Local aCpos		:= {}
Local aTamanho	:= {}
Local cGetCur	:= Space(15)
Local cGetVer	:= Space(6)
Local cGetSeek  := Space(200)
Local aDataFase := A070DtFase()
Local cQuery    := "" 
Local cFaseCand := ""
Local aRetFase  := {}
Local lVerGab   := GetNewPar("MV_ACDTGAB",.T.)
Private aLocal	:= {}
Private aDataSXB:= {}
Private oGrid

SX3->( dbSetOrder(2))
SX3->( dbSeek("JA3_DESLOC") )
aAdd( aCpos, Alltrim(SX3->X3_TITULO) )
aAdd( aTamanho, Max( SX3->X3_TAMANHO , Len(Alltrim(SX3->X3_TITULO)) * 3 ) )

SX3->( dbSeek("JA9_CODLOC" ) )
aAdd( aCpos, Alltrim(SX3->X3_TITULO) )
aAdd( aTamanho, 8+Max( SX3->X3_TAMANHO * 4, Len(Alltrim(SX3->X3_TITULO)) * 3 ) )

SX3->( dbSeek("JA9_CODPRE" ) )
aAdd( aCpos, Alltrim(SX3->X3_TITULO) )
aAdd( aTamanho, 8+Max( SX3->X3_TAMANHO * 4, Len(Alltrim(SX3->X3_TITULO)) * 3 ) )  

SX3->( dbSeek("JA9_ANDAR" ) )
aAdd( aCpos, Alltrim(SX3->X3_TITULO) )
aAdd( aTamanho, 8+Max( SX3->X3_TAMANHO * 4, Len(Alltrim(SX3->X3_TITULO)) * 3 ) )

SX3->( dbSeek("JA9_CODSAL" ) )
aAdd( aCpos, Alltrim(SX3->X3_TITULO) )
aAdd( aTamanho, 8+Max( SX3->X3_TAMANHO * 4, Len(Alltrim(SX3->X3_TITULO)) * 3 ) )

if lInclui .or. (lAltera .and. JA1->JA1_STATUS == "10")
	cFaseCand := cFase
else
	aRetFase  := ACRetFase( M->JA1_CODINS, M->JA1_PROSEL )                      
	cFaseCand := aRetFase[DEF_FASE]
endif
if Len(aDataFase) == 0 
	MsgAlert(STR0059) 
	return(.F.)
Endif	
cQuery := " select  ja3.ja3_desloc,ja9.ja9_codloc,ja9.ja9_codpre,ja9.ja9_andar,ja9.ja9_codsal,ja9.r_e_c_n_o_ recnoja9 "
cQuery += "    from "+retsqlname("JA9")+" ja9, "+retsqlname("JA3")+" ja3 "
cQuery += "   where ja9.ja9_filial='"+xfilial("JA9")+"' "
cQuery += "     and ja3.ja3_filial='"+xfilial("JA3")+"' "
cQuery += "     and ja9.ja9_codigo='"+M->JA1_PROSEL+"' "
cQuery += "     and ja9.ja9_fase  ='"+cFaseCand+"' "
if len(aDataFase) > 0
	cQuery += "     and ja9.ja9_dtnor ='"+DtoS(aDataFase[1][DEF_DATA])+"' "  
	If lVerGab
		cQuery += "     and ja9.ja9_item ='"+aDataFase[1][4]+"' " 
	Else                                  
		//quando lVerGAB = .F., trazer todos os locais de mesma data, horario e local
		cQuery += "     and ja9.ja9_item IN (SELECT JAI.JAI_ITEM FROM " + RetSqlName("JAI")+" JAI "
		cQuery += "     WHERE JAI.JAI_FILIAL = '" + xFilial("JAI") + "' AND " 			
		cQuery += " 	JAI.JAI_CODIGO = '"+M->JA1_PROSEL+"' AND "
		cQuery += " 	JAI.JAI_FASE = '"+cFaseCand+"' AND "
		cQuery += "		JAI.JAI_DTNOR = '"+DtoS(aDataFase[1][DEF_DATA])+"' AND "
		if lAgenda
			cQuery += "		JAI.JAI_HRNDE = '"+aDataFase[1][DEF_HORADE]+"' AND "  
			cQuery += "		JAI.JAI_HRNATE = '"+aDataFase[1][DEF_HORAATE]+"' AND "		
		endif
		cQuery += "     JAI.D_E_L_E_T_=' ' ) "
	Endif 
endif
cQuery += "     and ja9.ja9_codloc = ja3.ja3_codloc "
cQuery += "     and ja9.d_e_l_e_t_=' ' "
cQuery += "     and ja3.d_e_l_e_t_=' ' "
cQuery += " group by ja3.ja3_desloc,ja9.ja9_codloc,ja9.ja9_codpre,ja9.ja9_andar,ja9.ja9_codsal,ja9.r_e_c_n_o_ "
cQuery := ChangeQuery( cQuery )
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "TRLOC", .F., .F. )

while TRLOC->( !eof() )
	aAdd(aDataSXB,{ trloc->ja3_desloc,trloc->ja9_codloc,trloc->ja9_codpre,trloc->ja9_andar,trloc->ja9_codsal,trloc->recnoja9 })
	TRLOC->( dbSkip() )
end
aLocal := aClone( aDataSXB )

if len(aLocal) == 0
	aAdd( aLocal,{Space(tamsx3("ja3_desloc")[1]),;
				  Space(tamsx3("ja9_codloc")[1]),;
				  Space(tamsx3("ja9_codpre")[1]),;
				  Space(tamsx3("ja9_andar")[1]),;
				  Space(tamsx3("ja9_codsal")[1]),;
				  0} )
endif

oDlgSXB	:= MSDIALOG():Create()
oDlgSXB:cName := "oDlgSXB"
oDlgSXB:cCaption := STR0096 //"Selecione o Local da Prova"
oDlgSXB:nLeft := 0
oDlgSXB:nTop := 0
oDlgSXB:nWidth := 500
oDlgSXB:nHeight := 300
oDlgSXB:lShowHint := .F.
oDlgSXB:lCentered := .F.

TSay():New( 03/*<nRow>*/, 06/*<nCol>*/, {|| STR0097 }	/*<{cText}>*/, oDlgSXB/*[<oWnd>]*/, /*[<cPict>]*/, /*<oFont>*/, /*<.lCenter.>*/, /*<.lRight.>*/, /*<.lBorder.>*/, .T./*<.lPixel.>*/, /*<nClrText>*/, /*<nClrBack>*/, 100/*<nWidth>*/, 08/*<nHeight>*/, /*<.design.>*/, /*<.update.>*/, /*<.lShaded.>*/, /*<.lBox.>*/, /*<.lRaised.>*/, /*<.lHtml.>*/ ) //"Codigo da Sala"

oGrp1 := TGROUP():Create(oDlgSXB)
oGrp1:cName := "oGrp1"
oGrp1:nLeft := 4
oGrp1:nTop := 0
oGrp1:nWidth  := oDlgSXB:nClientWidth - 10
oGrp1:nHeight := 45
oGrp1:lShowHint := .F.
oGrp1:lReadOnly := .F.
oGrp1:Align := 0
oGrp1:lVisibleControl := .T.

oGetSeek := TGET():Create(oDlgSXB)
oGetSeek:cName := "oGetSeek"
oGetSeek:nLeft := 12
oGetSeek:nTop := 20
oGetSeek:nWidth := 220
oGetSeek:nHeight := 21
oGetSeek:lShowHint := .F.
oGetSeek:lReadOnly := .F.
oGetSeek:Align := 0
oGetSeek:cVariable := "cGetSeek"
oGetSeek:bSetGet := {|u| If(PCount()>0,cGetSeek:=u,cGetSeek) }
oGetSeek:lVisibleControl := .T.
oGetSeek:lPassword := .F.
oGetSeek:lHasButton := .F. 

oBtnSeek := TButton():Create(oDlgSXB)
oBtnSeek:cName := "oBtnSeek"
oBtnSeek:cCaption := "Pesquisar" 
oBtnSeek:nLeft := 250
oBtnSeek:nTop  := 20
oBtnSeek:nHeight := 20
oBtnSeek:nWidth := 70
oBtnSeek:lShowHint := .F.
oBtnSeek:lReadOnly := .F.
oBtnSeek:Align := 0
oBtnSeek:bAction := {|| AC070SxbP(cGetSeek), oGridSel:Refresh() } 

oGridSel := TWBrowse():New( 25/*<nRow>*/, 2/*<nCol>*/, (oDlgSXB:nClientWidth/2)-6/*<nWidth>*/, (oDlgSXB:nClientHeight/2)-50/*<nHeight>*/, /*[\{|| \{<Flds> \} \}]*/, aCpos/*[\{<aHeaders>\}]*/, aTamanho/*[\{<aColSizes>\}]*/, oDlgSXB/*<oDlg>*/, /*<(cField)>*/, /*<uValue1>*/, /*<uValue2>*/, /*[<{uChange}>]*/, /*[\{|nRow,nCol,nFlags|<uLDblClick>\}]*/, /*[\{|nRow,nCol,nFlags|<uRClick>\}]*/, /*<oFont>*/, /*<oCursor>*/, /*<nClrFore>*/, /*<nClrBack>*/, /*<cMsg>*/, /*<.update.>*/, /*<cAlias>*/, .T./*<.pixel.>*/, /*<{uWhen}>*/, /*<.design.>*/, /*<{uValid}>*/, /*<{uLClick}>*/, /*[\{<{uAction}>\}]*/ )
oGridSel:SetArray(aLocal)
oGridSel:bLine 		:= {|| {aLocal[oGridSel:nAt,1],aLocal[oGridSel:nAt,2],aLocal[oGridSel:nAt,3],aLocal[oGridSel:nAt,4],aLocal[oGridSel:nAt,5]} }
oGridSel:blDblClick := { || JA9->( dbGoto(aLocal[oGridSel:nAt,Len(aCpos)+1]) ), oDlgSXB:End() }
oGridSel:Refresh()

oBtnOk := TButton():Create(oDlgSXB)
oBtnOk:cName := "oBtnOk"
oBtnOk:cCaption := STR0098  //"Ok"
oBtnOk:nLeft := 50
oBtnOk:nTop  := 255
oBtnOk:nHeight := 20
oBtnOk:nWidth := 90
oBtnOk:lShowHint := .F.
oBtnOk:lReadOnly := .F.
oBtnOk:Align := 0
oBtnOk:bAction := {|| lRet := .t., ja9->( dbGoto(aLocal[oGridSel:nAt,Len(aCpos)+1])), oDlgSXB:End() } 
oBtnOk:bWhen := {|| Len(oGridSel:aArray) > 0}	

oBtnCancel := TButton():Create(oDlgSXB)
oBtnCancel:cName := "oBtnCancel"
oBtnCancel:cCaption := STR0099  //"Cancelar"
oBtnCancel:nLeft := 150
oBtnCancel:nTop  := 255
oBtnCancel:nHeight := 20
oBtnCancel:nWidth := 90
oBtnCancel:lShowHint := .F.
oBtnCancel:lReadOnly := .F.
oBtnCancel:Align := 0
oBtnCancel:bAction := {|| lRet := .f., oDlgSXB:End() } 

oDlgSXB:lCentered := .T.
oDlgSXB:Activate()

TRLOC->( dbCloseArea() )

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC070SxbP บAutor  ณDenis D. Almeida    บ Data ณ  19/11/07   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFiltragem dos dados relativos a consulta SXB                บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function AC070SxbP(cGetSeek)
Local i := 0
Local nRet := 0
aLocal := {}
cGetSeek := Alltrim(cGetSeek)

for i:= 1 to Len(aDataSXB)
	nRet := At( cGetSeek, aDataSXB[i,5] )
	if nRet > 0
		aAdd( aLocal, aClone( aDataSXB[i] ) )
	endif		
next i 
if len(aLocal) == 0
	aAdd( aLocal,{Space(tamsx3("ja3_desloc")[1]),;
				  Space(tamsx3("ja9_codloc")[1]),;
				  Space(tamsx3("ja9_codpre")[1]),;
				  Space(tamsx3("ja9_andar")[1]),;
				  Space(tamsx3("ja9_codsal")[1]),;
				  0} )
endif
oGridSel:SetArray(aLocal)
oGridSel:bLine := {|| {aLocal[oGridSel:nAt,1],aLocal[oGridSel:nAt,2],aLocal[oGridSel:nAt,3],aLocal[oGridSel:nAt,4],aLocal[oGridSel:nAt,5]}}
oGridSel:Refresh()	

Return  

 

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC070GTANOบAutor  ณCesar A. Bianchi    บ Data ณ  29/05/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณGatilho que alimenta o "Ano Letivo" /  campo JAX_ANOLET     บฑฑ
ฑฑบ          ณna getDados 'Opcoes de Curso' durante a inscricao do Candi. บฑฑ 
ฑฑบ          ณrealiza o tratamento para cursos nao-ciclicos.              บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - GESTAO EDUCACIONAL - Processo Seletivo             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/

Function AC070GTANO(cCodCur,cCodPs)
Local aArea  := GetArea()
Local cAnoPs := Posicione('JA6',1,xFilial('JA6')+cCodPs,'JA6_ANOLET')
Local cRet   := ''

dbSelectArea('JAH') 
if JAH->(FieldPos('JAH_MANCIC')) > 0 .and. alltrim(Posicione('JAH',1,xFilial('JAH')+cCodCur,'JAH_MANCIC')) == '1'
	cRet := cAnoPs
else
	dbSelectArea('JAR')
	cRet := JAH->(Posicione("JAR",1,xFilial("JAR")+cCodCur,"JAR_ANOLET"))
endif	

restArea(aArea)
Return(cRet)   
       
/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA070DtFsW บAutor  ณCesar A. Bianchi    บ Data ณ  19/06/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณRetorna a data de prova conforme item escolhido pelo cand.  บฑฑ
ฑฑบ          ณSOMENTE PARA USO WEB                                        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ MP811 - Portal Processo Seletivo - SIGAGE                  บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function A070DtFsW(cProc,cItem)
Local aRet := {}
Local cQuery := ""
Local lAgenda	 := ACUPD32()

//chaveII JAI = FILIAL+CODIGO+ITEM
If lAgenda
	cQuery := "SELECT JAI.JAI_DTNOR DTA, JAI.JAI_HRNDE HRNDE, JAI.JAI_HRNATE HRNATE FROM " + retsqlname('JAI') + " JAI " 
else
	cQuery := "SELECT JAI.JAI_DTNOR DTA FROM " + retsqlname('JAI') + " JAI " 
endif
cQuery += " WHERE JAI.JAI_FILIAL = '" + xFilial('JAI') + "' "
cQuery += " AND JAI.JAI_CODIGO = '" + cProc + "' " 
cQuery += " AND JAI.JAI_ITEM = '" + cItem + "' " 
cQuery += " AND JAI.D_E_L_E_T_ <> '*' " 
cQuery := ChangeQuery(cQuery)

//Abre Area
iif(Select('QRYJAI')>0,QRYJAI->(dbCloseArea()),Nil)
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRYJAI", .F., .F. )
if !Empty(alltrim(QRYJAI->DTA))
	If lAgenda
		aADD(aRet,{QRYJAI->DTA,QRYJAI->HRNDE,QRYJAI->HRNATE,cItem})	
	else
	 	aADD(aRet,{QRYJAI->DTA,,,cItem})	                                                               		
	endif
endif
iif(Select('QRYJAI')>0,QRYJAI->(dbCloseArea()),Nil)
                          
Return(aRet)
         
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAc070BxPs บAutor  ณ  Marcio Menon      บ Data ณ  30/07/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo utilizada para valida็ใo de aloca็ใo de candidato   บฑฑ
ฑฑบ          ณ quando utiliza a rotina de baixa a receber automแtica      บฑฑ
ฑฑบ          ณ (FINA110) e gera um arquivo de log para os tํtulos que nใo บฑฑ
ฑฑบ          ณ foram baixados por causa de problemas de aloca็ใo de salas.บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณGestao Educacional - FINA110                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function Ac070BxPs(cPrefPs,cNumTit,lVerLog)

Local aRetPs	:= {.F.,.F.}
Local cPath		:= __RelDir
Local cNomeArq	:= "AcBxPsLog"
Local cExtArq	:= ".##R"
Local cArqLog	:= cPath + cNomeArq + cExtArq

DEFAULT cPrefPs    := ""
DEFAULT cNumTit    := ""
DEFAULT lVerLog    := .F.

If !lVerLog
	JA1->(dbSetOrder(8))
	If JA1->(MsSeek(xFilial("JA1")+cPrefPs+cNumTit))
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Verifica se existe Local associado ao Processo Seletivo. ณ
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		JA9->(dbSetOrder(1))
		JA9->(MsSeek(xFilial("JA9")+JA1->JA1_PROSEL))	// Processo Seletivo X Fase X Local
		If JA9->(!Found())
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ O titulo somente podera ser baixado quando houver um local associado ao ณ
			//ณ Processo Seletivo.                                                      ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			AcaLog(cArqLog, STR0023+": "+JA1->JA1_NUMTIT+" | "+STR0024+": "+JA1->JA1_PRFTIT+" | "+STR0103+": "+JA1->JA1_CODINS+;
							" | "+STR0104+": "+STR0106)	//"O titulo somente podera ser baixado quando houver um local associado ao Processo Seletivo."
	        aRetPs[1] := .T.
		EndIf  
	
		If !aRetPs[1]
			If JA1->( FieldPos( "JA1_TIPREL" )) > 0
				aLocal := Aca070Lugar( JA1->JA1_CODINS,JA1->JA1_LOCAL,,,JA1->JA1_PROSEL,JA1->JA1_TPCAND,,,JA1->JA1_TIPDEF,JA1->JA1_TIPREL)
			Else
				aLocal := Aca070Lugar( JA1->JA1_CODINS,JA1->JA1_LOCAL,,,JA1->JA1_PROSEL,JA1->JA1_TPCAND)			
			Endif   
			If Empty(aLocal) //Se o candidato nใo for alocado em nenhuma sala, ้ gerado um log.
				AcaLog(cArqLog, STR0023+": "+JA1->JA1_NUMTIT+" | "+STR0024+": "+JA1->JA1_PRFTIT+" | "+STR0103+": "+JA1->JA1_CODINS+;
								" | "+STR0104+": "+STR0040)	//"Nใo hแ mais salas disponํveis para alocar esse candidato."
				aRetPs[1] := .T.
			Else
				If JA1->( FieldPos( "JA1_TIPREL" )) > 0
					If JA1->JA1_TPCAND <> "3" .Or. JA1->JA1_TIPDEF <> "4" .Or. JA1->JA1_TIPREL <> "2"
						dbSelectArea("JA9") //Processo Seletivo X Fase X Local
						dbSetOrder(3)		//Codigo Local + Cod. Predio + Andar + Codigo Sala
						dbSeek(xFilial("JA9")+aLocal[1]+aLocal[2]+aLocal[3]+aLocal[4])
	                    //Verifico se o canditado portador de necessidade especial foi alocado para um outro tipo de sala
	                    //para poder gerar o arquivo de log informando a mudan็a.
	                    If JA9->JA9_TIPDEF <> JA1->JA1_TIPDEF
							AcaLog(cArqLog, STR0023+": "+JA1->JA1_NUMTIT+" | "+STR0104+": "+STR0101+JA1->JA1_CODINS+","+STR0102) //Aviso "Nใo foi encontrada sala com todas as particularidades do candidato:XXX o mesmo serแ alocado na sala com caracterํsticas gerais."
							aRetPs[2] := .T.
						EndIf
					EndIf
				Else
					If JA1->JA1_TPCAND <> "6"
						AcaLog(cArqLog, STR0023+": "+JA1->JA1_NUMTIT+" | "+STR0104+": "+STR0101+JA1->JA1_CODINS+","+STR0102) //Aviso "Nใo foi encontrada sala com todas as particularidades do candidato:XXX o mesmo serแ alocado na sala com caracterํsticas gerais."
						aRetPs[2] := .T.
                    EndIf
				Endif				
			EndIf
		EndIf
	EndIf
Else
	If MsgYesNo(STR0105)  //"Deseja visualizar o arquivo de Log ?"
		OurSpool(cNomeArq)
		Ferase(cArqLog)
	Endif
EndIf

Return aRetPs     

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAC070FLoc บAutor  ณCesar A. Bianchi    บ Data ณ  19/09/08   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFiltro da consulta padrao SXB JA3002, que exibe os locais deบฑฑ
ฑฑบ          ณde Prova do vestibular iguais a Data escolhida pelo usuario บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAGE - Cadastro de Candidatos - ACAA070                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function AC070FLoc(dData,cCodPro)
Local lRet      := .F.
Local cQuery    := ""
Default cCodPro := ""
Default dData   := ""

If empty(cCodPro) .or. Empty(dData)
	Return .F.
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณVerifica se o local JA3_CODLOC esta contido na query que realiza o filtroณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea('JA3')
cQuery := "SELECT COUNT(*) TOTAL FROM " + retsqlname('JA9') + " JA9 " 
cQuery += " WHERE JA9.JA9_FILIAL = '" + xFilial('JA9') + "'"
cQuery += " 	AND JA9.JA9_CODLOC = '" + JA3->JA3_CODLOC + "'"
cQuery += " 	AND JA9.JA9_CODIGO = '" + cCodPro + "'" 
cQuery += " 	AND JA9.JA9_FASE = '001' "  //SOMENTE PRIMEIRA FASE POIS EH INSCRICAO
cQuery += " 	AND JA9.JA9_DTNOR = '" + DTOS(dData) + "'" 
cQuery += " 	AND JA9.D_E_L_E_T_ <> '*' "
cQuery := ChangeQuery(cQuery)
iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)
dbUseArea( .T., "TopConn", TCGenQry(,,cQuery), "QRY", .F., .F. )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSe encontrado ao menos um registro, retorna TRUEณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
lRet := iif(QRY->TOTAL > 0,.T.,.F.)
iif(Select('QRY')>0,QRY->(dbCloseArea()),Nil)

dbSelectArea('JA3')
Return lRet


/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAjustaSX  บAutor  ณRafael Rodrigues    บ Data ณ 04/Dez/2004 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณAjuste do dicionario de dados				                  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณSIGAGE - Cadastro de Candidatos - ACAA070                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function AjustaSX()
Local aArea   := GetArea()  
Local aHelpEsp := {}
Local aHelpPor := {}
Local aHelpEng := {}
Local cOrdem   := "00"
Local cReserv  := Posicione("SX3",2,"JA1_PROSEL","X3_RESERV")
Local cReservx := '’ภ'  
Local aEstrut  := {}
Local aGravaSX := {} 
Local i,j      

Local lParCPF	:= GetNewPar("MV_ACVLCPF",.T.) //PARAMETRO QUE INDICA SE SERA REALIZADO VALIDAวรO NO CAMPO JA1_CPF


SX3->( dbSetOrder(2) )

IF SX3->(dbSeek("JA1_PROFIS"))                       
		RECLOCK( "SX3", .F.)
	    
	    IF Alltrim(SX3->X3_RESERV)  !=  cReservx
			SX3->X3_RESERV  := cReservx
	    ENDIF
	                          
	    
	    SX3->( MsUnlock() )
	    
	ENDIF


if SX3->( dbSeek( "JA1_CODINS" ) .and. X3_CONTEXT <> "R" )
	RecLock("SX3",.F.)
	SX3->X3_RELACAO := 'GetSXENum("JA1","JA1_CODINS")'
	SX3->X3_CONTEXT := 'R'
	SX3->( msUnlock() )

	//
	// Demais ajustes
	//	
	
	if SX3->( dbSeek( "JA1_DESCPR" ) )
		if SX3->X3_INIBRW <> 'if(Inclui, "", Posicione("JA6",1,xFilial("JA6")+JA1->JA1_PROSEL,"JA6_DESC"))'
			RecLock("SX3",.F.)
			SX3->X3_INIBRW := 'if(Inclui, "", Posicione("JA6",1,xFilial("JA6")+JA1->JA1_PROSEL,"JA6_DESC"))'
			SX3->( msUnlock() )
		endif
	endif
	
	
	if SX3->( dbSeek( "JA1_INDICA" ) )
		if Upper(Alltrim(SX3->X3_WHEN)) == "LINCLUI"
			RecLock("SX3",.F.)
			SX3->X3_WHEN := " "
			SX3->( msUnlock() )
		endif
		if !"AC070VLIND"$Upper(SX3->X3_VALID)
			RecLock("SX3",.F.)
			SX3->X3_VALID := "("+Alltrim(SX3->X3_VALID)+").and.AC070VlInd()"
			SX3->( msUnlock() )
		endif
	endif
	
	if SX3->( dbSeek( "JA1_CPF" ) )
		if Empty(SX3->X3_VALID)
			RecLock("SX3",.F.)
			SX3->X3_VALID := 'ExistChav("JA1",M->JA1_CPF+M->JA1_PROSEL,2)'
			SX3->( msUnlock() )
		else
			if ! ( 'ExistChav("JA1",M->JA1_CPF+M->JA1_PROSEL,2)' $ SX3->X3_VALID )
				RecLock("SX3",.F.)
				SX3->X3_VALID := ALLTRIM(SX3->X3_VALID) + ' .and. ExistChav("JA1",M->JA1_CPF+M->JA1_PROSEL,2)'
				SX3->( msUnlock() )
			endif
			
		endif
	endif
	
	// altera o X3_RESERV para permitir que o usuario escolha a obrigatoriedade ou nao dos campos abaixo
	if SX3->( dbSeek("JA1_DTRG") )
		if SX3->X3_RESERV == cReserv
			RecLock("SX3",.F.)
			SX3->X3_RESERV	:= "โว"
			SX3->( msUnlock() )
		endif
	endif
	
	if SX3->( dbSeek("JA1_PAI") )
		if SX3->X3_RESERV == cReserv
			RecLock("SX3",.F.)
			SX3->X3_RESERV	:= "โว"
			SX3->( msUnlock() )
		endif
	endif
	
	if SX3->( dbSeek("JA1_MAE") )
		if SX3->X3_RESERV == cReserv
			RecLock("SX3",.F.)
			SX3->X3_RESERV	:= "โว"
			SX3->( msUnlock() )
		endif
	endif
	
	if SX3->( dbSeek("JA1_ENTIDA") )         
		if SX3->X3_RESERV == cReserv
			RecLock("SX3",.F.)
			SX3->X3_RESERV	:= "โว"
			SX3->( msUnlock() )
		endif
	endif          
endif          

if SX3->( dbSeek( "JA1_TIPDEF" ) ) 
	if !AllTrim(SX3->X3_VALID) == 'Pertence("1234")'
		RecLock( "SX3", .F. )
		Replace SX3->X3_VALID With 'Pertence("1234")'
		MsUnlock()
	endif
	
	if !AllTrim(SX3->X3_CBOX) == '1=Visual;2=Auditiva;3=Fisico;4=Nenhum'
		RecLock( "SX3", .F. )
		Replace SX3->X3_CBOX With '1=Visual;2=Auditiva;3=Fisico;4=Nenhum'
		MsUnlock()
	endif
	
	if !AllTrim(SX3->X3_RELACAO) == '"4"'
		RecLock( "SX3", .F. )
		Replace SX3->X3_RELACAO With '"4"'
		MsUnlock()
	endif 
	
	If ! Empty(AllTrim(SX3->X3_WHEN))
		RecLock( "SX3", .F. )
		SX3->X3_WHEN := " "
		SX3->(MsUnlock())
	endIf                

	If ! Empty(AllTrim(SX3->X3_CONDSQL))
		RecLock( "SX3", .F. )
		SX3->X3_CONDSQL := " "
		SX3->(MsUnlock())
	endIf                
	
	
endif

if SX3->( dbSeek( "JA1_DESCPR" ) .and. X3_CONTEXT <> "V" )
	RecLock("SX3",.F.)
	SX3->X3_CONTEXT := 'V'                   
	SX3->( msUnlock() )
endif 

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณEsta Consulta padrao foi substituida pela consulta JA3003ณ
//|SIGA3286 - 19/09/2008 - BOPS 151907                      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectarea("SXB")
dbSetOrder(1)
if !dbseek("JA9001")
	RecLock("SXB", .T.)
	SXB->XB_ALIAS   := "JA9001"
	SXB->XB_TIPO    := "1"
	SXB->XB_SEQ     := "01"
	SXB->XB_COLUNA  := "RE"
	SXB->XB_DESCRI  := "Proc. Fase Local"
	SXB->XB_DESCSPA := "Proc. Fase Local"
	SXB->XB_DESCENG := "Proc. Fase Local"
	SXB->XB_CONTEM  := "SX5"
	SXB->XB_WCONTEM := ""
	SXB->( MsUnlock() )
	
	RecLock("SXB", .T.)
	SXB->XB_ALIAS   := "JA9001"
	SXB->XB_TIPO    := "2"
	SXB->XB_SEQ     := "01"
	SXB->XB_COLUNA  := "01"
	SXB->XB_DESCRI  := ""
	SXB->XB_DESCSPA := ""
	SXB->XB_DESCENG := ""
	SXB->XB_CONTEM  := "AC070SXB()"
	SXB->XB_WCONTEM := ""
	SXB->( MsUnlock() )
	
	RecLock("SXB", .T.)
	SXB->XB_ALIAS   := "JA9001"
	SXB->XB_TIPO    := "5"
	SXB->XB_SEQ     := "01"
	SXB->XB_COLUNA  := ""
	SXB->XB_DESCRI  := ""
	SXB->XB_DESCSPA := ""
	SXB->XB_DESCENG := ""
	SXB->XB_CONTEM  := "JA9->JA9_CODLOC"
	SXB->XB_WCONTEM := ""
	SXB->( MsUnlock() )
endif
/*if SX3->( dbSeek( "JA1_LOCAL" ) .and. SX3->X3_F3 <> "JA9001" )
	RecLock("SX3",.F.)
	SX3->X3_F3 := 'JA9001'                   
	SX3->( msUnlock() )
endif*/

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria a Consulta Padrao JA3003ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("SXB")
SXB->( dbSetOrder(1))
if SXB->( !dbSeek("JA3003") )
	aEstrut  := {}
   	aGravaSx := {}
	aEstrut  := {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}
 	aADD(aGravaSX,{"JA3003","1","01","DB","Locais PS"            ,"Locais PS"            ,"Locais PS  "          ,"JA3"                        				  ,""})
	aADD(aGravaSX,{"JA3003","2","01","01","Codigo Local" 		 ,"Codigo Local" 		 ,"Place Code"  		 ,""                           				  ,""})
    aADD(aGravaSX,{"JA3003","2","02","02","Desc. Local"          ,"Desc. Local"          ,"Place Desc"           ,""                   						  ,""})
    aADD(aGravaSX,{"JA3003","4","01","01","Codigo Local"         ,"Codigo Local"         ,"Place Code"           ,"JA3_CODLOC"                 				  ,""})   
    aADD(aGravaSX,{"JA3003","4","01","02","Desc. Local"          ,"Desc. Local"          ,"Place Desc"           ,"JA3_DESLOC"                 				  ,""})   
    aADD(aGravaSX,{"JA3003","4","02","01","Codigo Local"         ,"Codigo Local"         ,"Place Code"           ,"JA3_CODLOC"                 				  ,""})   
    aADD(aGravaSX,{"JA3003","4","02","02","Desc. Local"          ,"Desc. Local"          ,"Place Desc"           ,"JA3_DESLOC"                 				  ,""})   
    aADD(aGravaSX,{"JA3003","5","01",""  ,""                     ,""                     ,""                     ,"JA3->JA3_CODLOC"              			  ,""})
    aADD(aGravaSX,{"JA3003","6","01",""  ,""                     ,""                     ,""                     ,"AC070FLoc(TRB->TRB_DTFASE,M->JA1_PROSEL)" ,""})
    
    For i:=1 to Len(aGravaSx)
		RecLock('SXB',.T.)
		For j:=1 To Len(aGravaSx[i])
			If FieldPos(aEstrut[j])>0
				FieldPut(FieldPos(aEstrut[j]),aGravaSx[i,j])
			EndIf
		Next j
		SXB->(MsUnLock())
	Next i
endif
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณSubstitui a consulta padrao do campo JA1_LOCALณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea('SX3')
SX3->(dbSetOrder(2))
if SX3->(dbSeek("JA1_LOCAL")) .and. alltrim(SX3->X3_F3) != "JA3003"
	RecLock("SX3",.F.)
	SX3->X3_F3 := 'JA3003'                   
	SX3->(msUnlock())
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณAdiciona a funcao AC070WLoc() no X3_WHEN do campo JA1_LOCALณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea('SX3')
SX3->(dbSetOrder(2))
if SX3->(dbSeek("JA1_LOCAL")) .and. alltrim(SX3->X3_WHEN) != "AC070WLoc()"
	RecLock("SX3",.F.)
	SX3->X3_WHEN := "AC070WLoc()"
	SX3->(msUnlock())
endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณInserir a validacao no campo JA1_PROSELณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if SX3->(dbSeek("JA1_PROSEL")) .and. alltrim(SX3->X3_VALID) != 'ExistCpo("JA6",M->JA1_PROSEL) .And. A070ProSel()'
	RecLock('SX3',.F.)
	SX3->X3_VALID := 'ExistCpo("JA6",M->JA1_PROSEL) .And. A070ProSel()'
	SX3->(msUnlock())
endif

//ฺฤฤฤฤฤฤฟ
//ณHELP'Sณ
//ภฤฤฤฤฤฤู
// Espanhol
Aadd(aHelpEsp,"Observaciones")
// Portugues
Aadd(aHelpPor,"Campo meramente informativo.")
Aadd(aHelpPor,"Descreva uma Observa็ใo para o candidato")
// Ingles    
Aadd(aHelpEng,"Observations")
PutHelp("P"+"JA1_OBSERV",aHelpPor,aHelpEng,aHelpEsp,.T.)	     

//Ajusta o gatilho JAX_CODCUR SEQUENCIA 002
dbSelectArea('SX7')
SX7->(dbSetOrder(1))
if SX7->(dbSeek('JAX_CODCUR002')) .and. alltrim(SX7->X7_REGRA) != 'AC070GTANO(M->JAX_CODCUR,M->JA1_PROSEL)'
	RecLock('SX7',.F.)
	SX7->X7_REGRA := 'AC070GTANO(M->JAX_CODCUR,M->JA1_PROSEL)'
	SX7->(msUnlock())
endif

dbSelectArea('SX3')
dbSetOrder(2)
SX3->(dbSeek("JA1_CPF"))

SX3->(RecLock("SX3"))

If lParCPF  // COM O PARAMETRO TRUE REALIZA A VALIDAวรO ExistChav("JA1",M->JA1_CPF+M->JA1_PROSEL,2)
	SX3->X3_VALID := 'CGC() .AND. Left(M->JA1_CPF,11)#Replicate(Left(M->JA1_CPF,1),11) .and. ExistChav("JA1",M->JA1_CPF+M->JA1_PROSEL,2)'

Else // COM O PARAMETRO FALSE NรO REALIZA A VALIDAวรO ExistChav("JA1",M->JA1_CPF+M->JA1_PROSEL,2)
	SX3->X3_VALID := 'CGC() .AND. Left(M->JA1_CPF,11)#Replicate(Left(M->JA1_CPF,1),11)'
Endif
SX3->(MSUNLOCK()) 

If SX7->(DBSeek("JA1_LOCAL 002") ) 
	RecLock('SX7',.F.)
	SX7->(dbDelete())
	SX7->(MsUnlock())
endif                

If SX7->(DBSeek("JA1_LOCAL 003")) 
	RecLock('SX7',.F.)
	SX7->(dbDelete())
	SX7->(MsUnlock())
endif                              

If SX7->(DBSeek("JA1_LOCAL 004") )
	RecLock('SX7',.F.)
	SX7->(dbDelete())
	SX7->(MsUnlock())
endif                

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCorrige a ordem dos campos JAX, para considerar JAX_SITFLAG sempre como 02ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea('SX3')
SX3->(dbSetOrder(1))
If SX3->(dbSeek("JAX02")) .and. alltrim(SX3->X3_CAMPO) != "JAX_FLGSIT"
   	cOrdem := "03"
   	While alltrim(SX3->X3_ARQUIVO) == 'JAX' .and. SX3->(!Eof())
		RecLock('SX3',.F.)
		SX3->X3_ORDEM := cOrdem
		SX3->(msUnlock())             
		cOrdem := alltrim(str(val(cOrdem) + 1))
		cOrdem := Replicate('0',2-len(cOrdem)) + cOrdem
		SX3->(dbSkip())
   	EndDo
endif
     
//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณCria o campo JAX_STIFLAG    ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea('SX3')
SX3->(dbSetOrder(2))
If SX3->(!dbSeek("JAX_FLGSIT"))
	RecLock('SX3',.T.)
	SX3->X3_ARQUIVO	 := "JAX"
	SX3->X3_ORDEM    := "02"
	SX3->X3_CAMPO    := "JAX_FLGSIT"
	SX3->X3_TIPO     := "C"
	SX3->X3_TAMANHO  := 02
	SX3->X3_DECIMAL  := 0
	SX3->X3_TITULO   := "Sit"
	SX3->X3_TITSPA	 := "Sit"
	SX3->X3_TITENG	 := "Sit"
	SX3->X3_DESCRIC  := "Flag Situacao"
	SX3->X3_DESCSPA  := "Flag Situacao"
	SX3->X3_DESCENG  := "Flag Situacao"
	SX3->X3_PICTURE  := "@BMP"
	SX3->X3_VALID    := ""
	SX3->X3_USADO    := "€€€€€€€€€€€€€€ฐ"
	SX3->X3_RELACAO  := ""
	SX3->X3_F3       := ""
	SX3->X3_NIVEL    := 1
	SX3->X3_RESERV   := "“€"
	SX3->X3_CHECK    := ""
	SX3->X3_BROWSE   := "S"
	SX3->X3_VISUAL   := "V"
	SX3->X3_FOLDER   := "1"
	SX3->X3_CONTEXT  := "V"
	SX3->X3_OBRIGAT  := ""
	
	SX3->(msUnlock())
endif  

dbSelectArea('SX3')
SX3->(dbSetOrder(2))
SX3->(dbSeek("JA1_ENTIDA"))

IF SX3->X3_RESERV <> '’€'
	RECLOCK("SX3",.F.)
		SX3->X3_RESERV := '’€' 	
	SX3->(MSUNLOCK())
Endif




RestArea(aArea)	
Return    



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณA070VCur  บAutor  ณFernando Amorim     บ Data ณ  01/29/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Nใo permite excluir todas as op็๕es de curso do candidato  บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function A070VCur(aColsF1)
Local lRet	 	:= .F.
Local nX		:= 0

For nX := 1 to Len( aColsF1 )
	If !aColsF1[nX][Len(aColsF1[nX])]
		lRet := .T.
	Endif	
	
Next
If !lRet
	msgalert(STR0117)	 		
Endif		

Return lRet
                                                      
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ MenuDEF  บ Autor ณKaren Honda         บ Data ณ05/05/2009   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ Implementa menu funcional                                  บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Menus                                                      บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MenuDef()
Local aArea := getArea()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define Array contendo as Rotinas a executar do programa               ณ
//ณ ----------- Elementos contidos por dimensao ------------              ณ
//ณ 1. Nome a aparecer no cabecalho                                       ณ
//ณ 2. Nome da Rotina associada                                           ณ
//ณ 3. Usado pela rotina                                                  ณ
//ณ 4. Tipo de Transao a ser efetuada                                   ณ
//ณ    1 - Pesquisa e Posiciona em um Banco de Dados                      ณ
//ณ    2 - Simplesmente Mostra os Campos                                  ณ
//ณ    3 - Inclui registros no Bancos de Dados                            ณ
//ณ    4 - Altera o registro corrente                                     ณ
//ณ    5 - Remove o registro corrente do Banco de Dados                   ณ
//ณ    6 - Legenda                                                        ณ
//ณ    7 - Confirma็ใo candidato free                                                        ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Local  aRotina  	:= {{ STR0001,"AxPesqui", 	 0 , 1	  },;	   	//"Pesquisar"
						{ STR0002,"Aca070Inc",	 0 , 2	  },;	   	//"Visualizar"
						{ STR0003,"Aca070Inc",	 0 , 3, 81},;	    //"Incluir"
						{ STR0004,"Aca070Inc", 	 0 , 4, 82},;	    //"Alterar"
						{ STR0005,"Aca070Inc", 	 0 , 5, 3 },;		//"Excluir"
						{ STR0034,"Aca070Free",  0 , 7    },;		//"Conf.Cand.Free"
						{ STR0006,"Aca070Leg",   0 , 6    }}		//"Legenda"
						
if ExistBlock('Ac070Men')
	aRotina := ExecBlock("Ac070Men",.F.,.F.,{aRotina})
endif

RestArea(aArea)
Return aRotina
                                                 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAc070PrGabบAutor  ณKaren Honda         บ Data ณ  27/05/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica se o gabario ja foi processado para este candidatoบฑฑ
ฑฑบ          ณ Retorna .F. se processou                                   บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
                                                                          
Function Ac070PrGab()
Local lRet := .T.   
Local cQuery := ""
Local aArea := GetArea()
      
DbSelectArea("JA1")
DbSelectArea("JB4")  
If !lInclui                          
	cQuery := "Select Count(*) QUANT "
	cQuery += "  From " + RetSqlName("JB4") + " JB4 "
	cQuery += " Where JB4_FILIAL  = '" + xFilial("JB4")  + "' "
	cQuery += "   and JB4_PROCES  = '" + JA1->JA1_PROSEL + "' "
	cQuery += "   and JB4_CODCAN  = '" + JA1->JA1_CODINS + "' "
	cQuery += "   and D_E_L_E_T_ != '*' "
	
	cQuery := ChangeQuery( cQuery )
	If Select("TRBGAB") > 0
		TRBGAB->( DBCloseArea() )
	EndIf	
	dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), "TRBGAB", .F., .F. )

	lRet := TRBGAB->QUANT == 0

	TRBGAB->( DBCloseArea() )
EndIf                     

RestArea(aArea)                
Return lRet
