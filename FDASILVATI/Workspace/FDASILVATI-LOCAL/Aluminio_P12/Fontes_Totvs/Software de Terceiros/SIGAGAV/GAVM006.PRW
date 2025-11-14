#include "PROTHEUS.CH"
#include "GAVM006.CH"

#define _LIDLG		aSize[ 7 ]
#define _CIDLG		0
#define _LFDLG		aSize[ 6 ]
#define _CFDLG		aSize[ 5 ]

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณGAVM006   บAutor  ณFernando Salvatori  บ Data ณ 17/03/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Manuten็ใo de Apontamentos de Horas                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Generico                                                   บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/
Function GAVM006                     

Local aCores 	:= {	{"EMPTY(FSL_IDPFAT)" ,"BR_VERDE" }   ,;
				 		{"!EMPTY(FSL_IDPFAT) .AND. FSL_FFATU == '2'" ,"BR_AZUL"},;
				 		{"FSL_FFATU == '1'","BR_VERMELHO" }}

Private cTitulo		:= STR0001 	//"Manuten็ใo de Apontamentos de Horas"
Private cCadastro	:= STR0002 	//"Apontamento de Horas"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define o tamanho dos DIALOG's padr๕es para todas as op็๕es   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Private aSize := MsAdvSize( .T., SetMDIChild() )  // Define e utiliza็ใo de janela padrใo Microsiga

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Define Array contendo as Rotinas a executar do programa      ณ
//ณ ----------- Elementos contidos por dimensao ------------     ณ
//ณ 1. Nome a aparecer no cabecalho                              ณ
//ณ 2. Nome da Rotina associada                                  ณ
//ณ 3. Usado pela rotina                                         ณ
//ณ 4. Tipo de Transao a ser efetuada                          ณ
//ณ    1 - Pesquisa e Posiciona em um Banco de Dados             ณ
//ณ    2 - Simplesmente Mostra os Campos                         ณ
//ณ    3 - Inclui registros no Bancos de Dados                   ณ
//ณ    4 - Altera o registro corrente                            ณ
//ณ    5 - Remove o registro corrente do Banco de Dados          ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Private aRotina := 	MenuDef()

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Definicao de campos memos VIRTUAIS                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
Private aMemosGAV := {{"FSL_CODRAT","FSL_NARRAT","FTZ"},{"FSL_CODRLI","FSL_NARRLI","FTZ"}}

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica se o programa esta sendo executado p/modulo SIGAGAV ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
if ! AmIIn(65)
	Return .F.
endif

mBrowse(,,,,"FSL",,,,,,aCores)

Return NIL


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGVM006Man บAutor  ณFernando Salvatori  บ Data ณ 30/03/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Rotina de Manutencao dos dados.                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVM006                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GVM006Man( cAlias, nReg, nOpc )

Local lRet 		:= .T.
Local aAreaFSL 	:= BMKArea("FSL")
Local cIDPai	:= ""
Local oDlgFSL 					//Objeto do Dialogo Principal.
Local oEncFSL					//Objeto da Enchoice.
Local nOpcA   	:= 0			//Opcao escolhida no sistema.
Local cMensagem	:= ""
Local lGVM006MT	:= ExistBlock("GVM006MT") // Ponto de entrada para permitir ou nao a manutencao
Local lRetPE	:= .T. // Variavel auxiliar de retorno do P.E.

Private aGets[0], aTela[0][0]	//Variaveis utilizadas na Enchoice

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Verifica se ja possui fatura ,pre-fatura ou retificacao      ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
FS8->(DbOrderNickName("FS8_IDPAI"))

If nOpc == 4 .or. nOpc == 5
	
	If FSL->FSL_STATUS == "2" // ษ apontamento rateado
		
		cMensagem := STR0024 // "O apontamento nใo pode ser alterado/excluํdo, pois foi gerado por rateio."
		lRet := .F.
		
	ElseIf FSL->FSL_STATUS == "3"
		
		cMensagem := STR0025 // "O apontamento nใo pode ser alterado/excluํdo, pois foi gerado por adiamento."
		lRet := .F.
		
	ElseIf FSL->FSL_STATUS == "4"
		
		cMensagem := STR0026 // "O apontamento nใo pode ser alterado/excluํdo, pois foi gerado por divisใo."
		lRet := .F.
		
	ElseIf FSL->FSL_FFATU != "2" // Tem fatura
		
		cMensagem := STR0008//"O apontamento nใo pode ser alterado/excluํdo, pois possui fatura."
		lRet := .F.
		
	ElseIf !Empty(FSL->FSL_IDPFAT) // Tem pre-fatura
		
		cMensagem := STR0009//"O apontamento nใo pode ser alterado/excluํdo, pois possui pr้-fatura."
		lRet := .F.
		
	Else          
	
		cIDPai	:= FSL->FSL_MSIDEN
		
		FSL->(DbOrderNickName("FSL_IDPAI"))
		
		If FSL->(DbSeek(xFilial("FSL")+cIDPai))
		
			If nOpc == 4
			
				cMensagem := STR0027 // "O apontamento nใo pode ser alterado, pois foi rateado, adiado ou dividido."
				lRet := .F.
				
			Else
			
				If GavAPxPref("FSL") // Algum apontamento filho possui pre-fatura
				
					cMensagem := STR0040 // "O apontamento nใo pode ser excuํdo, pois foi rateado, adiado ou dividido, e um ou mais descendentes jแ faz parte de pr้-fatura."
					lRet := .F.
					
				Else
				
					lRet := MsgYesNo(STR0041,STR0029) // "O apontamento possui rateios,adiamentos ou divis๕es, que tamb้m serแ(ใo) excluํdo(s)."##"Confirma exclusใo ?"
				
				EndIf

			EndIf
			
		Else

			BMKArea(aAreaFSL)

			FS8->(DbSeek(xFilial("FS8")+"FSL"+FSL->FSL_MSIDEN))
			
			FS8->(DbEval( 	{ || lRet := .F. },;
							{ || Empty(FS8->FS8_ORIGEM) },;
							{ || FS8->FS8_FILIAL+FS8->FS8_ALIAS+FS8->FS8_IDPAI == xFilial("FS8")+"FSL"+FSL->FSL_MSIDEN },;
							Nil, Nil, .T. ))
			
			If !lRet
			
				If nOpc == 4
					
					cMensagem := STR0021 // "O apontamento nใo pode ser alterado, pois possui retifica็ใo manual."
					lRet := .F.
					
				Else
					
					lRet := MsgYesNo(STR0032,STR0029) // "O apontamento possui retifica็ใo(๕es), que tamb้m serแ(ใo) excluํda(s)."##"Confirma exclusใo ?"
					
				EndIf

			EndIf
			
		EndIf
		
	EndIf
	
EndIf

BMKArea(aAreaFSL)

If lRet .And. lGVM006MT .And. ValType((lRetPE := ExecBlock("GVM006MT",.F.,.F.,{nOpc}))) == "L"

	lRet := lRetPE

EndIf

If !lRet .and. !Empty(cMensagem)

	MsgStop(cMensagem)
	
EndIf

If lRet
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Retorna variaveis de memoria.                                ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	
	RegToMemory( cAlias, (nOpc == 3) )
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Abertura dos Objetos                                         ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	dbSelectArea("FSL")
	DEFINE MSDIALOG oDlgFSL TITLE cTitulo FROM _LIDLG, _CIDLG TO _LFDLG, _CFDLG of oMainWnd PIXEL
	
	oEncFSL := Msmget():New( "FSL" , nReg, nOpc, NIL, NIL, NIL, NIL , NIL, NIL,,,, oDlgFSL,,,.T. )
	
	AlignObject( oDlgFSL, { oEncFSL:oBox }, 1, 1, {100} )

	ACTIVATE MSDIALOG oDlgFSL ON INIT EnchoiceBar( oDlgFSL, { || nOpcA := 1, If(GVM006Vld( nOpc ), oDlgFSL:End(), nOpcA := 0 ) },;
															{ || nOpcA := 0,oDlgFSL:End() })
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Grava as informacoes digitadas.                              ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	If nOpcA == 1 .And. nOpc != 2

		Begin Transaction

			GVM006Grv( cAlias, nOpc )

		End Transaction
        
		If ExistBlock("GVM006GR")
			ExecBlock("GVM006GR",.F.,.F.,nOpc)
		Endif

	EndIf
	
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณGVM006Vld บAutor  ณAlexandre B. Silva  บ Data ณ 15/12/2004  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Programa que valida alteracao e exclusao dos dados         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GVM006Vld()                                                บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GVM006Vld( nOpc )

Local lRet		 := .T.								//Retorno da Funcao
Local nTotHora   := 0.00							//Total de horas
Local aArea		 := BMKArea("FSL,FS5,FT5,FSB,FSC")	//Area do sistema
Local nQtMinima  := GetMv("MV_GAVQMIN",.F.,0)		//Carrega Qtde. Mํnima de minutos, ou 0 se o parโmetro nใo existir
Local nQtMinuto  := M->FSL_HRCENT * 60         		//Quantidade de minutos
Local lTop 		 := .F.
Local cAlias	 := Alias()
Local nRecnoFSL	 := 0
Local aRetRateio := {} // Array de retorno da fun็ใo de valida็ใo dos rateios

#IFDEF TOP // Verifica se ้ Top Connect
	lTop := AllTrim(TCSrvType()) != "AS/400" 			// Nใo seta query para AS/400
#ENDIF

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Valida as informacoes digitadas                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If nOpc == 3 .Or. nOpc == 4
	
	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Guardo o registro atual do FSL para contagem do total de horas trabalhadas ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	if nOpc == 4
		nRecnoFSL := FSL->( Recno() )
	endif
	
	If GavPermApt(M->FSL_TIMEK, M->FSL_CONTRA, M->FSL_ASSUNT,M->FSL_DATA)
		
		If lRet := Obrigatorio(aGets,aTela)
			
			// Se for inclusใo e houver erros com o rateio ou o apontamento
			If nOpc == 3 .and. !Empty(	aRetRateio := GavVerApon(M->FSL_CONTRA,M->FSL_ASSUNT,M->FSL_DATA,M->FSL_TIMEK))
			
				Do Case
				
					Case aRetRateio[3] == 1 .or. aRetRateio[3] == 2
					
						MsgStop(STR0019+aRetRateio[2]+CRLF+STR0022) // "Assunto : "#####" O Assunto nใo aceita apontamentos na data. "
						lRet := .F.
						
					Case aRetRateio[3] == 3
					
						MsgStop(STR0019+aRetRateio[2]+CRLF+STR0010)//"Nใo foi encontrado nenhum assunto cadastrado"//"Assunto: "
						lRet := .F.
						
					Case aRetRateio[3] == 4
					
						MsgStop(STR0019+aRetRateio[2]+CRLF+STR0042) // "Assunto : "#####"Existem problemas com a valoriza็ใo."
						lRet := .F.
						
					Case aRetRateio[3] == 5

						MsgStop(STR0020+aRetRateio[1]+CRLF+STR0011)//"Nใo foi encontrado nenhum contrato cadastrado ou estแ fora de vigencia na data."
						lRet := .F.
						
					Case aRetRateio[3] == 6

						MsgStop(STR0020+aRetRateio[1]+CRLF+STR0012)//"Cota็ใo da Moeda nใo cadastrada para esta data"
						lRet := .F.
						
					Case aRetRateio[3] == 7
						
						MsgStop(STR0020+aRetRateio[1]+CRLF+STR0013)//"Cota็ใo da Moeda estแ nula para esta data"
						lRet := .F.
						
				EndCase
				
			EndIf
				
			//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
			//ณ Verifica se a quantidade de minutos apontada ้ vแlida            ณ
			//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
			
			If nQtMinuto < nQtMinima
				
				MsgStop(STR0014)//"Quantidade em minutos menor que a minima permitida"
				lRet := .F.
				
			Else
			
				//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
				//ณ Verifica se os apontamentos do dia ultrapassaram 24 horas        ณ
				//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
				
				nTotHora := GavHorTmk(FSA->FSA_CODIGO,M->FSL_DATA,If(nOpc==4,nRecnoFSL,0))
				
				If (nTotHora + M->FSL_HRCENT) > 24.00
					
					MsgStop(STR0015)//"Apontamentos do dia ultrapassaram 24 horas"
					lRet := .F.
					
				EndIf
				
			EndIf
				
		EndIf
		
	Else

		lRet := .F.

	EndIf

EndIf
	
BMKArea(aArea)

If lTop
	DbSelectArea(cAlias)
EndIf
	
Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณGVM006Grv บAutor  ณ Fernando Salvatori บ Data ณ 30/03/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Gravacao dos dados.                                        บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVM006                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GVM006Grv( cAlias, nOpc )

Local aAreaFSL	:= BMKArea("FSL")
Local bGrava	:= { || 	FSL->FSL_VLUREA := GVM006VlrH(M->FSL_ASSUNT,3),;
									FSL->FSL_APPRIM := "2",;
									FSL->FSL_DTREVA := FSL->FSL_DATA }
	
If nOpc == 5 // Exclusใo

	// Chama a fun็ใo de exclusใo recursiva para eliminar todas as retifica็๕es e apontamentos filhos
	GavDelApo("FSL",FSL->(Recno()),.T.)
	
Else

	//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
	//ณ Efetua a gravacao do apontamento.                            ณ
	//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
	GavGrvEnc( cAlias, nOpc, bGrava )
		
	If nOpc == 3 // Se for inclusใo, chama a fun็ใo de rateio.
	
		GavRatApon( FSL->(Recno()))
		
		BMKArea(aAreaFSL)

	EndIf
	
EndIf

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณGVM006Val บAutor  ณAlexandre B. Silva  บ Data ณ 19/03/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Amarra a digita็ใo das horas เ obrigatoriedade dos campos  บฑฑ
ฑฑบ          ณ que serใo utilizados na valoriza็ใo do apontamento         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ Valid do campo FSL_QTDHOR (SX3)                            บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function GVM006Val

Local lRet 		:= .T. 
Local nQtHor 	:= 0.00 
Local cTipApo 	:= SuperGetMV("MV_GAVTPAP",.F.,"H")

If cTipApo == "H"

	M->FSL_QTDHOR := Padr(AllTrim(M->FSL_QTDHOR),4,'0')
	
	If Val(Right(M->FSL_QTDHOR,2)) > 59
	
		MsgStop(STR0018) // "Quantidade de horas/minutos do apontamento invแlida."
		lRet	:= .F.
		
	EndIf
	                          
EndIf   

If lRet       

	nQtHor := Val(M->FSL_QTDHOR)
	
	if empty(M->FSL_TIMEK) .or. empty(M->FSL_ASSUNT) .or. empty(M->FSL_LOCALI) .or. empty(M->FSL_AREAPR)
		
		MsgStop(STR0016)//"Os campos Assunto, Timekeeper, Localidade e มrea de Prแtica devem estar preenchidos antes de se apontar as horas."
			
	elseif nQtHor > if(ctipApo=="H",2400,1440)
		
		MsgStop(STR0017)//"Nใo se pode apontar mais que 24 horas em um ๚nico apontamento"
		
		lRet := .F.
		
	elseif nQtHor <= 0.00 
		
		MsgStop(STR0018)//"Quantidade de horas/minutos do apontamento invแlida."
		lRet := .F.
		
	endif
	
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณGVM006VlrHบAutor  ณAlexandre B. Silva  บ Data ณ 19/03/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valoriza o apontamento atraves da tabela de honorแrios     บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVM006 (Gatilho 3 do campo FSL_QTDHOR) e interno p/v.real บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GVM006VlrH(cAssunto,nTipoVlr)

Local nValor 	:= 0.00
Local aArea	 	:= BMKArea("FSB,FSA")
Local aValor 	:= {0.00,""}
Local nRecnoFSB	:= 0

DEFAULT cAssunto := ""
DEFAULT nTipoVlr := 1 // Retorna valor unitario

If (nRecnoFSB := GavRecAssu(cAssunto,M->FSL_DATA)[1]) > 0

	FSB->(DbGoTo(nRecnoFSB))

	FSA->(DbOrderNickName("FSA_CODIGO"))
	If FSA->(DbSeek(xFilial("FSA")+M->FSL_TIMEK))
	
		aValor := GavCTabHon(cAssunto, M->FSL_DATA, M->FSL_TIMEK, FSA->FSA_LOCAL, M->FSL_AREAPR, FSA->FSA_CLASSE,, M->FSL_DATA)
		
	EndIf
	
EndIf

If !Empty(aValor[2])
	
	GavDescErr( aValor[2] )
	
Else
	
	nValor := aValor[nTipoVlr]
	
EndIf

BMKArea(aArea)

Return nValor

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณGVM006PictบAutor  ณAlexandre B. Silva  บ Data ณ 19/03/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Retorna a picture do campo de lan็amento de horas de acordoบฑฑ
ฑฑบ          ณ com parametro cadastrado (horas ou minutos)                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ PictVar do campo FSL_QTDHOR (SX3)                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Function GVM006Pict
Local cTipApo := SuperGetMV("MV_GAVTPAP",.F.,"H")

Return if(cTipApo=="H","@R 99:99","9999")+"%C"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuncao    ณGVM006VTmkบAutor  ณAlexandre B. Silva  บ Data ณ 29/12/2005  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida็ใo do campo de Timekeeper                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ X3_VALID do campo FSL_TIMEK (SX3)                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GVM006VTmk(cTimek)

Local lRet := .T.

If lRet := GavTemChav("FSA",cTimek,"FSA_CODIGO",.F.,.T.)

	lRet := GavPermApt(M->FSL_TIMEK, M->FSL_CONTRA, M->FSL_ASSUNT,M->FSL_DATA)
	
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ GVM006LEG  | Autor ณ Alexandre B. Silva  ณ Data ณ30/03/2006ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Exibe uma legenda contendo as descricoes das cores dos     ณฑฑ
ฑฑณ          ณ status dos apontamentos de honorแrios.                     ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณSintaxe   ณ GVM006LEG()                                                ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ GAVM006                                                    ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function GVM006LEG()

Local aLegenda := { 	{"BR_VERDE", 	STR0037	},; // "Em Aberto"
						{"BR_AZUL",		STR0038	} ,; //"Em Pr้-Fatura"
						{"BR_VERMELHO", STR0039 } } // "Faturado"

BrwLegenda( STR0036, STR0035, aLegenda )	 //"Status de Apontamentos"###"Legenda"

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMenuDef   บAutor  ณCleiton A Souza     บ Data ณ 31/10/2006  บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Fun็ใo utilizada para que seja possํvel                    บฑฑ
ฑฑบ          ณ identificar o menu funcional                               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GAVM006                                                    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/    

Static Function MenuDef()

Local aRotina := {	{STR0003	,"AxPesqui",	0,	1,	0} ,; //"Pesquisar"
						{STR0004	,"GVM006Man",	0,	2,	0} ,; //"Visualizar"
						{STR0005	,"GVM006Man",	0,	3,	0} ,; //"Incluir"
						{STR0006	,"GVM006Man",	0,	4,	0} ,; //"Alterar"
						{STR0007	,"GVM006Man",	0,	5,	0} ,; //"Excluir"
						{STR0035	,"GVM006Leg",	0, 8,   0}	}// "Legenda"
	
Return aRotina						
