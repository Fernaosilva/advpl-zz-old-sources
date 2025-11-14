#INCLUDE "PROTHEUS.CH"
#INCLUDE "GAVM002.CH"

#define _LIDLG		aSize[ 7 ]
#define _CIDLG		0
#define _LFDLG		aSize[ 6 ]
#define _CFDLG		aSize[ 5 ]
#define _cTpCodFis	"3"
#define _CONALTDEL	nOpc == 2 .Or. nOpc == 4 .Or. nOpc == 5

// Definicoes dos arrays do painel de informacoes adicionais do apontamento

#DEFINE _ARRAYDISP	8 // Tamanho do array

#DEFINE _CONTRADSP	 1 // Contrato
#DEFINE _ASSUNTDSP	 2 // Assunto
#DEFINE _TIPODDSP	 3 // Tipo de despesa
#DEFINE _CLIENTEDSP	 4 // Cliente
#DEFINE _IDIOMADSP	 5 // Idioma
#DEFINE _MOEDADSP	 6 // Moeda
#DEFINE _VLRRATDSP	 7 // Valor rateado
#DEFINE _PERRATDSP	 8 // Percentual rateado

// Variável para controle de inclusões
Static lGVM002Inc

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ GAVM002  ³ Autor ³ Ricardo C Mattos      ³ Data ³ 24/02/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Apontamento de Despesas                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GAVM002()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GAVM002(xAutoCab,xAutoItens,nOpcAuto,lMostra,lOnline)
                              
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis para filtro de usuário                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local cFiltro 	:= ""
Local aIndFTI	:= {}

Local aUser		:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define condições para a legenda                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCores := {	{ "FTI_STATUS == '1'", "BR_AMARELO_OCEAN" }, ;
					{ "FTI_STATUS == '2'", "BR_AZUL_OCEAN" }, ;
					{ "FTI_STATUS == '3'", "BR_VERDE_OCEAN"}, ;
					{ "FTI_STATUS == '4'", "BR_VERMELHO_OCEAN"}, ;
					{ "FTI_STATUS == '5'", "BR_PRETO_OCEAN"} }

// Gestor de Despesas ? 
Private lGestor		:= VerSenha(134)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
Private aRotina := 	MenuDef()
						
// Blocl de código para filtragem de usuário
Private bFiltro	:= {|| }                

// Variaveis com campos memos Virtuais
Private aMemosGGAV	:= {	{"FSI_CODRAT","FSI_NARRAT","FTZ"} }
									
// Variavel de controle de rotina automatica
Private lM002Auto	:= (ValType(xAutoCab) != 'U') .And. (ValType(xAutoItens) != 'U')
Private aAutoCab	:= {}
Private aAutoItens	:= {}

// Parametros de lancamento padrao
Private lMostraLan := lMostra
Private lOnlineLan := lOnline

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o cabecalho da tela de atualizacoes                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE cCadastro 	:= STR0001   //"Grupos de Apontamentos de Despesas"
PRIVATE cTitulo 	:= STR0024  //"Manutenção de Apontamento de Despesas"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o tamanho dos DIALOG's padrões para todas as opções   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aSize := MsAdvSize( .T. , SetMDIChild() )  // Define e utilização de janela padrão Microsiga

Private lDesab := .T.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o programa esta sendo executado pelo             ³
//³ modulo SIGAGAV(65) ou pelo modulo SIGAFIN(06)                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
if !AmIIn(65) .and. !AmIIn(06) 
// if !AmIIn(65)
	Return .F.
endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a filtragem por usuario                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                           

PswOrder(2)
PswSeek(cUserName,.T.) // Retorna informações do usuário
aUser:= PswRet()

cUser  := aUser[1][1]   // ID do Usuário

If !lGestor // Filtra se não for gestor

	cFiltro := "(FTI_FILIAL == '" + xFilial("FTI") + "') .and. "
	
	cFiltro += "FTI_CODUSU == '" + cUser + "'"
	
	bFiltro := { || FilBrowse( "FTI", @aIndFTI, @cFiltro ) }

	MsAguarde( { || Eval(bFiltro) } ,STR0043) // "Aguarde. Filtrando registros."

EndIf

// Verifica execauto
If lM002Auto

	DEFAULT nOpcAuto := 3

	If nOpcAuto != 3 .And. nOpcAuto != 5
	
		AutoGRLog(" ")
		AutoGRLog(STR0080) // "Rotina automática disponível apenas para inclusão e exclusão."
		AutoGRLog(Replicate("-",80))
	Else
		aAutoCab := aClone(xAutoCab)
		aAutoItens := aClone(xAutoItens)
		
		mBrowseAuto(nOpcAuto,aClone(aAutoCab),'FTJ') // Quando for rotina automatica, utiliza o FTJ
	EndIf
	
Else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Endereca a funcao de BROWSE                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	mBrowse(,,,,"FTI",,,,,,aCores)
	
EndIf

If !lGestor

	EndFilBrw("FTI",aIndFTI)
	
EndIf

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM002Ence³ Autor ³ Alexandre B. Silva    ³ Data ³ 01/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa para encerramento de grupo de despesas            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVM002Ence()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION GVM002Ence(cAlias,nReg,nOpc)

Local lOpcao		:= MsgYesNo(STR0033) // "Confirma encerramento do grupo ?"
Local lLibFat		:= SuperGetMV("MV_GAVLIFA",.F.,.F.) // Empresa libera faturamento automaticamente?
Local lLibUsu		:= VerSenha(135) // Usuário tem permissão para liberar faturamento automaticamente?
Local cStatus		:= If(lLibFat .or. lLibUsu,"3","2") // define status (encerramento ou liberado para faturamento)
Local cStatusEnvio 	:=""
Local cGRUPO 		:= ""

If lOpcao          

	Begin Transaction
	
		FTI->(RecLock("FTI",.F.))
		
		FTI->FTI_DTENCE := dDataBase
        cStatusEnvio :=FTI->FTI_STATUS
		FTI->FTI_STATUS := cStatus
		
		FTI->(MsUnlock()) 
		
	End Transaction

//  Adilson Soeiro - Integracao de dados entre os sistemas Protheus e Sisjuri/BCS
//  Quando o Status = "3" - "Lib. para faturamento" são encaminhados os dados para o sitema Sisjuri/BCS

    If FTI->FTI_STATUS = "3" .and. ( cStatusEnvio ="1" .or. cStatusEnvio ="2")
		cGRUPO := FTI->FTI_CODIGO
		GAVD1BCS( cGRUPO )
	Endif
	
EndIf

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM002Reab³ Autor ³ Alexandre B. Silva    ³ Data ³ 01/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa para reabrir grupo de desepesas                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVM002Reab()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION GVM002Reab(cAlias,nReg,nOpc)

If FTI->FTI_STATUS == "3"

	MsgStop(STR0038) // "Não é possível reabrir o grupo, pois já está liberado para faturamento."
	
ElseIf FTI->FTI_STATUS == "4"

	MsgStop(STR0056) // "Não é possível reabrir o grupo, pois está parcialmente faturado."

ElseIf FTI->FTI_STATUS == "5"

	MsgStop(STR0039) // "Não é possível reabrir o grupo, pois já está faturado."
		
ElseIf MsgYesNo(STR0036) // "Confirma reabertura do grupo ?"
		
	Begin Transaction
	
		FTI->(RecLock("FTI",.F.))
		
		FTI->FTI_DTENCE := ctod("  /  /  ")
		FTI->FTI_STATUS := "1"
					
		FTI->(MsUnlock())
		
	End Transaction
			
EndIf

Return NIL 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM002Fatu³ Autor ³ Alexandre B. Silva    ³ Data ³ 01/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa para liberacao de faturamento do grupo de desp.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVM002Fatu()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION GVM002Fatu(cAlias,nReg,nOpc)

Local lTemPFilho	:= .F.
Local aRecsFSI		:= {}
Local cGrupo		:= ""

Do Case

	Case FTI->FTI_STATUS == "1"

		MsgStop(STR0044) // "Não é possível liberar para faturamento grupo de despesas em aberto."
	
	Case FTI->FTI_STATUS == "4"

		MsgStop(STR0057) // "Não é possível liberar para faturamento grupo de despesas parcialmente faturado."

	Case FTI->FTI_STATUS == "5"

		MsgStop(STR0045) // "Não é possível liberar para faturamento grupo de despesas já faturado."
	
	OtherWise
	
		If MsgYesNo(If(FTI->FTI_STATUS == "2", ; // Grupo encerrado ? 
							 	STR0046, ;  // "Confirma liberação para faturamento ?"
							 	STR0064+chr(10)+chr(13)+STR0047)) // "Atenção. Se houverem apontamentos com retificações, estas serão excluídas."
		                                                     // Confirma o cancelamento da liberação de faturamento ?"
			If FTI->FTI_STATUS == "3"

				FSI->(DbOrderNickName("FSI_REFER"))
					
				FSI->(DbSeek(xFilial("FSI")+FTI->FTI_CODIGO))			
	
				FSI->(DbEval( 	{ || If(GavApxPref("FSI"),lTemPFilho := .T.,Nil) ,;
											aAdd(aRecsFSI,{FSI->(Recno()),FSI->FSI_MSIDEN})  }, ;
									Nil, ;
									{ || xFilial("FSI")+FTI->FTI_CODIGO == FSI->FSI_FILIAL+FSI->FSI_REFER}, ;
									Nil, Nil, .T. ) )
									
				If !lTemPFilho

					Begin Transaction
					
						aEval(aRecsFSI, { | _aRec | 	GavDelApo("FSI",_aRec[1], .F.,'3'), ;
																GavDelReti("FSI",_aRec[2],Nil,{'014'},Nil,.T.) } )
		
						FTI->(RecLock("FTI",.F.))
						
						FTI->FTI_STATUS := "2"
						
						FTI->(MsUnlock())
						
					End Transaction          
					
				Else
				
					MsgStop(STR0065+chr(10)+chr(13)+STR0066) // "Este grupo possue adiamento(s) pertencente(s) à pré-fatura(s)."
					                                          // "Não é possível cancelar a liberação para faturamento."
				EndIf
				
			Else
			
				Begin Transaction
				
					FTI->(RecLock("FTI",.F.))
					FTI->FTI_STATUS := "3"
					FTI->(MsUnlock())
					
				End Transaction
				
			EndIf
			
		EndIf

		// Adilson Soeiro - Insere os registros no Sisjuri/BCS
		cGRUP0 := FTI->FTI_CODIGO
		GAVD1BCS(cGRUPO)
EndCase



Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM002FatL³ Autor ³ Alexandre B. Silva    ³ Data ³ 20/02/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa para lib. faturamento em lote de grupos de desp.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVM002FatL()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM002FatL(cAlias,nReg,nOpc)

Local cPerg		:= "GVM02A"
Local cQuery 	:= ""
Local aArea		:= GetArea()
/*
Parâmetros para liberação de faturamento:
mv_par01: Grupo De ?
mv_par02: Grupo Ate ?
mv_par03: Status ? (1=Aberto,2=Encerrado,3=Ambos)
mv_par04: Abertura de ?
mv_par05: Abertura Ate ?
mv_par06: Usuario De ?
mv_par07: Usuario Ate ?
*/
If Pergunte(cPerg)

	If MsgYesNo(STR0068) // "Confirma Liberação para Faturamento?"
	
		cQuery := "Select FTI.R_E_C_N_O_ RECNOS "
		cQuery += "  From " + RetSqlName("FTI") + " FTI "
		cQuery += " Where FTI.FTI_FILIAL = '" + xFilial("FTI") + "' "
		cQuery += "   And FTI.FTI_CODIGO Between '" + mv_par01 + "' And '" + mv_par02 + "' "
		If mv_par03 == 3 // Abertos e Encerrados
			cQuery += "   And FTI.FTI_STATUS In ('1','2') "
		Else
			cQuery += "   And FTI.FTI_STATUS = '" + Str(mv_par03,1) + "' " // Abertos ou encerrados
		EndIf
		cQuery += "   And FTI.FTI_DTABER Between '" + DtoS(mv_par04) + "' And '" + DtoS(mv_par05) + "' "
		cQuery += "   And FTI.FTI_CODUSU Between '" + mv_par06 + "' And '" + mv_par07 + "' "
		cQuery += "   And FTI.D_E_L_E_T_ = ' ' "
		
		cQuery := ChangeQuery(cQuery)
		
		If Select("TMPFTI") > 0
		
			TMPFTI->(DbCloseArea())
			
		EndIf

		dbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'TMPFTI', .F., .T.)

		TcSetField("TMPFTI","RECNOS","N",8,0)
		
		TMPFTI->(DbGoTop())
		
		If TMPFTI->(Eof())
		
			MsgStop(STR0069) // "Não existem registros para os parâmetros informados."
			
		Else
		
			While !TMPFTI->(Eof())
			
				Begin Transaction
	
					FTI->(DbGoTo(TMPFTI->RECNOS))
					FTI->(RecLock("FTI",.F.))
					FTI->FTI_STATUS := "3"
					FTI->(MsUnlock())
					
                    // Adilson Soeiro - Inclusao no SISJURI/BCS
				    cGRUPO  := FTI->FTI_CODIGO
					GAVD1BCS( cGRUPO )

				End Transaction
	
				TMPFTI->(DbSkip())
				
			EndDo
			
			MsgAlert(STR0070) // "Operação finalizada."
			
		EndIf
		
		TMPFTI->(DbCloseArea())
		
	EndIf

EndIf

RestArea(aArea)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM002Man ³ Autor ³ Alexandre B. Silva    ³ Data ³ 16/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa para manutenção de apontamento de despesas        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM002Man()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM002Man(cAlias,nReg,nOpc)

// Variáveis auxiliares
Local aTemp 	:= {}
Local nSaveSx8 	:= GetSx8Len()

// Definição das variáveis da Tela de Seleção de Despesas
Local oDlgManu
Local oGetManu
Local aColsFTJ		:= {}
Local aHeaderFTJ	:= {}
Local aRecnosFTJ 	:= {}
Local aButtons 		:= {}

// Variáveis utilizadas para inclusão
Local cCodGrp 		:= "" 
Local dUltDat		:= dDataBase
Local cPerg 		:= "GVM002"

Local oVerde    	:= LoadBitmap( GetResources(),"PMSTASK4" ) 
Local oVermelho 	:= LoadBitmap( GetResources(),"PMSTASK1"  )

Local nPosCodGrp	:= 0 // Posicao do codigo no array de execauto
Local nPosTipDoc	:= 0 // Posicao do tipo de documento
Local nPosCodDoc	:= 0 // Posicao do codigo do documento
Local lAchouGrp		:= .F. // Flag de localizacao do FTI
Local lAchouDoc		:= .F. // Flag de localizacao do FTJ

Private cSISJURI := GetNewPar('MV_GAVBCSX','2')

DEFINE FONT oFont1 NAME "Arial" BOLD SIZE 15,0

// posicionamento da FTI para execauto
If lM002Auto

	If (nPosTipDoc := aScan(aAutoCab,{ | _aCpo | _aCpo[1] == 'FTJ_TIPDOC' } ) ) > 0 .And. ;
		!aAutoCab[nPosTipDoc][2] $ '1|2'
		
		AutoGRLog(" ")
		AutoGRLog(STR0081) // "Tipo de Documento deve ser Requisição (1) ou Voucher (2)."
		AutoGRLog(Replicate("-",80))
		
		Return Nil

	EndIf

	If (nPosCodGrp := aScan(aAutoCab,{ | _aCpo | _aCpo[1] == 'FTJ_REFER' } ) ) > 0

		FTI->(DbOrderNickName('FTI_CODIGO'))
		If !(lAchouGrp := FTI->(DbSeek(xFilial('FTI')+aAutoCab[nPosCodGrp][2])))
		
			If nOpc != 3
			
				AutoGRLog(" ")
				AutoGRLog(STR0082) // "Grupo informado não está cadastrado (FTJ_REFER)."
				AutoGRLog(Replicate("-",80))
				
				Return Nil

			EndIf
			
		EndIf
		
	ElseIf nOpc != 3 // Alteracao/Exclusao
	
		AutoGRLog(" ")
		AutoGRLog(STR0083) // "É obrigatório informar o grupo ao qual a despesa pertence (FTJ_REFER)."
		AutoGRLog(Replicate("-",80))

		Return Nil
	
	EndIf
	
	If (nPosCodDoc := aScan(aAutoCab,{ | _aCpo | _aCpo[1] == 'FTJ_CODIGO' } ) ) > 0
	
		FTJ->(DbOrderNickName('FTJ_CODIGO'))

		If !(lAchouDoc := FTJ->(DbSeek(xFilial('FTJ')+aAutoCab[nPosCodDoc][2]))) .And. nOpc != 3
			
			AutoGRLog(" ")
			AutoGRLog(STR0084) // "Documento informado não está cadastrado (FTJ_CODIGO)."
			AutoGRLog(Replicate("-",80))
			
			Return Nil

		EndIf
	
	EndIf
	
EndIf

// Adilson Soeiro
// Esta 1o opcao do IF desabilita a funcao do Gestor para alterar ou excluir um documento,
//  no qual o grupo nao estah aberto
// Verifica Opcao 3-Incl, 4-Alte, 5-Excl desabilitando quando o FTI_STATUS $ "3|4|5" (Lib.Fatur, Parc.Fat, Fatur.)
//
// opcao 1
// If FTI->FTI_STATUS $ "3|4|5" .and. nOpc > 2 .and. nOpc < 6
//   MsgStop("Não é possível efetuar manutenção em grupos que estão Liberados para Faturamento.")
//
// opcao 2
// Verifica se o grupo está em aberto, e não permite manutenção
// elseif !lGestor .and. FTI->FTI_STATUS != "1" .and. nOpc != 2 .and. nOpc != 3 // Não é grupo em aberto e não é visualização nem inclusão


// Verifica se o grupo está em aberto, e não permite manutenção
If !lGestor .and. FTI->FTI_STATUS != "1" .and. nOpc != 2 .and. nOpc != 3 // Não é grupo em aberto e não é visualização nem inclusão

	If lM002Auto // execauto
	
		AutoGRLog(" ")
		AutoGRLog(STR0034) // "Só é possível efetuar manutenção em grupos que estão abertos."
		AutoGRLog(Replicate("-",80))

	Else                    
	
		MsgStop(STR0034) // "Só é possível efetuar manutenção em grupos que estão abertos."
		
	EndIf

ElseIf nOpc != 3 // Não é inclusão, mostra tela de seleção de despesas

	If !AtIsRotina("GAVA030") .And. !lM002Auto

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Montando aHeader e aCols - FTJ                               ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		FillGetDados( 2, 'FTJ', 2, xFilial("FTJ") + FTI->FTI_CODIGO, ;
							{ || FTJ->FTJ_FILIAL + FTJ->FTJ_REFER },;
							 Nil, {"FTJ_COMPL", "FTJ_STATCP","FTJ_CODCOM"},;
							 Nil, Nil, Nil, Nil, .F.,aHeaderFTJ,aColsFTJ )
		
		aEval(aColsFTJ, { | _aCol | aAdd(aRecnosFTJ,_aCol[Len(_aCol)-1] ) } )

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se não houver apontamentos, aborta a operação                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If Len(aRecnosFTJ) == 0
		
			MsgStop(STR0058) // "Não existem despesas neste grupo."
			
		Else
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Array com o botão de pesquisa da GetDados                    ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			AAdd(aButtons,{"PESQUISA" ,{|| GdSeek(oGetManu) },STR0002} ) // "Pesquisar"
			AAdd(aButtons,{"PMSCOLOR",{|| LegenFSI() }, STR0013 } ) // "Legenda"
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Abertura dos Objetos                                         ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			DEFINE MSDIALOG oDlgManu TITLE cTitulo FROM _LIDLG, _CIDLG TO _LFDLG, _CFDLG of oMainWnd PIXEL
			
			BMKMarkCol(aHeaderFTJ,aColsFTJ,oVerde,1) // Função para incluir elemento de mark no início do acols
			
			aEval(aColsFTJ,{ | _aCol,  _nLin | ;
									If(RatDespFat(_aCol[GDFieldPos("FTJ_CODIGO",aHeaderFTJ)])>0,;
										aColsFTJ[_nLin][1] := oVermelho,Nil) } )

			oGetManu := MsNewGetDados():New( 1, 1, 1, 316, 0, "AllWaysTrue", "AllWaysTrue", , , ,9999 ;
																, , , ,oDlgManu,aHeaderFTJ,aColsFTJ)          
			
			AlignObject( oDlgManu, { oGetManu:oBrowse }, 1, 1, { 100 } )
			
			ACTIVATE MSDIALOG oDlgManu ON INIT EnchoiceBar( oDlgManu, ;
																{ || GVM002Apo(nOpc,;
																	aRecnosFTJ[ oGetManu:oBrowse:nAt ],;
																	cCodGrp,dUltDat,Len(aRecnosFTJ),;
																	oGetManu,aRecnosFTJ,nSaveSX8),;
																	If(Len(aRecnosFTJ)==0,oDlgManu:End(),Nil) },;
						   										{ || oDlgManu:End() },,aButtons )
		
		EndIf // Len(aCols)==0
		
	Else
	
		GVM002Apo(nOpc,FTJ->(Recno()),Nil,Nil,;
						If(lAchouGrp .And. nOpc != 3,GAVQtdCpo('FTJ','FTJ_REFER',aAutoCab[nPosCodGrp][2]),Nil))
		
	EndIf
		
Else // Inclusão
	
	If ValType(lGVM002Inc) == "U" .Or. lM002Auto // Primeira chamada da rotina, apresenta tela de seleção 
	
		If !FTI->(Eof())
	
			If lM002Auto // Execauto
			
				mv_par01 := If(lAchouGrp,1,2)
			
			Else

				If !Pergunte(cPerg,.T.)
				
					Return NIL
					
				EndIf
				
			EndIf
			
		Else
		
			mv_par01 := 2
			
		EndIf
	
		If mv_par01 == 2 // Novo Grupo
		
			cCodGrp := GetSx8Num("FTI","FTI_CODIGO")
			
			lGVM002Inc := .T.
		
		Else          
		
			If FTI->(Eof())
			
				MsgStop(STR0048) // "Não existem grupos para inclusão de apontamentos. Deve-se gerar um novo grupo."
				
				Return NIL
				
			// Verifica se o grupo está em aberto, e não permite manutenção
			ElseIf FTI->FTI_STATUS != "1" // Não é grupo em aberto 
	
				If lM002Auto
				
					AutoGRLog(" ")
					AutoGRLog(STR0034) // "Só é possível efetuar manutenção em grupos que estão abertos."
					AutoGRLog(Replicate("-",80))
							
				Else

					MsgStop(STR0034) // "Só é possível efetuar manutenção em grupos que estão abertos."
					
				EndIf
				
				Return NIL
		
			EndIf
	
			cCodGrp := FTI->FTI_CODIGO
			
			dUltDat := If(!Empty(FTI->FTI_ULTDAT),FTI->FTI_ULTDAT,dDataBase)
			
			lGVM002Inc := .F.
		
		EndIf
		
	Else
	
		cCodGrp 	:= FTI->FTI_CODIGO
		
		dUltDat := If(!Empty(FTI->FTI_ULTDAT),FTI->FTI_ULTDAT,dDataBase)	
			
		lGVM002Inc := .F.
		
	EndIf
	
	GVM002Apo(nOpc,0,cCodGrp,dUltDat,,,,nSaveSX8)

EndIf // nOpc!=3

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM002Apo ³ Autor ³ Alexandre B. Silva    ³ Data ³ 18/08/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa para manutenção de apontamento de despesas        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM002Apo(nOpc,nRecno,cCodGrp,dUltDat,nQtdFTJ)             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GVM002Apo(nOpc,nRecno,cCodGrp,dUltDat,nQtdFTJ,oGetManu,aRecManu,nSaveSX8)

Local oDlgFTJ

Local oFolderFSI 
Local aRecnosFSI  := {}

Local oFolderTot
Local aObjDisp	:= Array(_ARRAYDISP) // Array de objetos do painel
Local aVlrDisp	:= Array(_ARRAYDISP) // Array de valores do painel

Local nDspAnt		:= 0.00

Local lContinua	:= .T.
Local nTipoGD	:= If(nOpc==3 .or. nOpc==4,GD_INSERT+GD_UPDATE+GD_DELETE,0) // Tipo de GetDados da FSI 
Local nConfirma	:= 0
Local aTemp		:= {}

Local lGVM002GR := ExistBlock("GVM002GR")    
Local oVerde    := LoadBitmap( GetResources(),"PMSTASK4" ) 
Local oVermelho := LoadBitmap( GetResources(),"PMSTASK1" ) 
Local aButtons	:= {}
Local aParCPag	:= {'',ctod(' '),''}

Local aDadosComp	:= {} // Dados complementares para execauto fina050

Local nTotRat		:= 0 // Total das linhas do FSI, para validacao em execauto
Local nPosVlrOri	:= 0 // Posicao do campo FSI_VLRORI no aAutoItens, quando execauto

// Condicao na criacao do vetor
Local aNoFields	:= iif (cSISJURI="1",;
					{	"FSI_REFER","FSI_CODDOC","FSI_DATA",;
						"FSI_DESCRI","FSI_NOMCLI","FSI_DATDIG","FSI_TIMEK","FSI_SALDO",	;
						"FSI_NOMTMK","FSI_DSCLOC","FSI_CONTRA","FSI_IDIORI","FSI_VLMCON",;
			 			"FSI_NOMCLI","FSI_MSIDEN", "FSI_DESASS",;
			 			"FSI_IDITRD","FSI_NARRLI","FSI_IDIOMA","FSI_IDPFAT",;
			 			"FSI_FFATU","FSI_MSIDEN","FSI_IDPAI","FSI_ORIGEM","FSI_STATUS",	;
			 			"FSI_CODRAT","FSI_CODRLI","FSI_MOEDA","FSI_ASSUNT","FSI_CODCLI" },;
					{	"FSI_REFER","FSI_CODDOC","FSI_DATA",;
						"FSI_DESCRI","FSI_NOMCLI","FSI_DATDIG","FSI_TIMEK","FSI_SALDO",	;
						"FSI_NOMTMK","FSI_DSCLOC","FSI_CONTRA","FSI_IDIORI","FSI_VLMCON",;
			 			"FSI_NOMCLI","FSI_MSIDEN", "FSI_DESASS",;
			 			"FSI_IDITRD","FSI_NARRLI","FSI_IDIOMA","FSI_IDPFAT",;
			 			"FSI_FFATU","FSI_MSIDEN","FSI_IDPAI","FSI_ORIGEM","FSI_STATUS",	;
			 			"FSI_CODRAT","FSI_CODRLI","FSI_MOEDA","FSI_SJCASO","FSI_SJCLI" }	)

// Variáveis de integracao no sistemas PROTHEUS X SISJURI/BCS

Private cBCS_TCASO	:= ""
Private cBCS_CASO	:= ""
Private cBCS_TCLIE	:= ""
// Private cBCS_CLIE	:= ""  - usado somente no caixinha
Private cBCS_LOJA	:= ""

// Private cSISJURI := GetNewPar('MV_GAVBCSX','2') - definida na chamadada anterior GVM002MAN.prw

Private aHeader		:= {} // Para MsGetDAuto
Private aCols		:= {} // Para MsGetDAuto

// Variáveis Privates
Private oEncFTJ
Private oGetFSI
Private aColsFSI	:= {}
Private aHeaderFSI  := {}
Private aVlRealFSI	:= {} // Array para conter o valor unitario real dos apontamentos
Private aMoedaFSI	:= {} // Array para conter a moeda dos apontamentos

Private cCliDesp  := "" // Variável para filtro da SXB de assuntos
Private cLojaDesp := "" // Variável para filtro da SXB de assuntos

// Privates para controle de contabilização on-line
Private lOnLineLC	:= .F.
Private lAglutLC	:= .F.
Private lMostraLC	:= .F.

// Variáveis para validar campos obrigatórios da Enchoice
Private aTela[0][0]
Private aGets[0]  

DEFAULT nRecno 		:= 0
DEFAULT cCodGrp 	:= ""
DEFAULT dUltDat 	:= dDataBase
DEFAULT nQtdFTJ 	:= 0
DEFAULT nSaveSX8	:= 0

aEval(aVlrDisp, { | _It, _Ind | aVlrDisp[_Ind] := "" } )
aVlrDisp[_VLRRATDSP] := 0.00
aVlrDisp[_PERRATDSP] := 0.00
	
If lM002Auto

	// Parametriza lancamentos padronizados
	Pergunte('GVM02B',.F.)
	ValidaF12()
	
	If ValType(lMostraLan) == 'L'
		lMostraLC := lMostraLan
	EndIf
	If ValType(lOnlineLan) == 'L'
		lOnlineLC := lOnlineLan
	EndIf

Else	
	
	If nOpc != 3 // Não é inclusão
	
		FTJ->(DbGoTo(nRecno))
				
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria Variaveis de Memoria da Enchoice                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RegToMemory("FTJ",.F.)  
	
		nDspAnt	:= FTJ->FTJ_VLCPAG
	
	Else // Inclusão, vai alimentar variáveis de memória
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Cria Variaveis de Memoria da Enchoice                ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		RegToMemory("FTJ",.T.)  
	
		M->FTJ_REFER 	:= cCodGrp // Código do grupo                           
		M->FTJ_DATA		:= dUltDat // Data do último apontamento
	
		Pergunte("GVM02B",.F.)
		ValidaF12()

		SetKey( VK_F12, { || Pergunte("GVM02B",.T.),ValidaF12() } )
		
	EndIf
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta o aHeader para GetDados - FSI                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	FillGetDados( nOpc, 'FSI', 11, xFilial("FSI") + FTJ->FTJ_CODIGO, ;
						{ || FSI->FSI_FILIAL + FSI->FSI_CODDOC },;
						 Nil, aNoFields,;
						 Nil, Nil, Nil, Nil, nOpc==3,aHeaderFSI,aColsFSI )

	If nOpc != 3
	
		aEval(aColsFSI, { | _aCol | aAdd(aRecnosFSI,_aCol[Len(_aCol)-1] ) } )
		
	EndIf

	// Se nao for inclusao, faz a carga inicial do array de valores reais e valida pre-faturas para exclusao
	If nOpc != 3 .And. Len(aRecnosFSI) > 0
	
		aEval(aRecnosFSI, { | _nRec | ;
									FSI->(DbGoTo(_nRec)),;
									aAdd(aVlRealFSI,FSI->FSI_VLUREA),;
									aAdd(aMoedaFSI,FSI->FSI_MOEDA) } )
									
	EndIf
						
	If nOpc == 4 .or. nOpc == 5// Alteração ou Exclusão
	
		lContinua := GVM002Vali(nOpc,aRecnosFSI) // Verifica se pode ou não efetuar alteração/exclusão
	
	EndIf
	
If lContinua

	If !lM002Auto // nao e execauto

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Envia para processamento dos Gets          ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		
		DEFINE MSDIALOG oDlgFTJ TITLE cTitulo FROM _LIDLG, _CIDLG TO _LFDLG, _CFDLG of oMainWnd PIXEL
			
		oDlgFTJ:lMaximized := .T.
		
		If SetMdiChild() //Tema MDIP10 montar a tela com os valores 13,1,120,250
			oEncFTJ := MsMget():New( "FTJ" , nRecno, nOpc,,,,,{13,1,120,250},,,,, oDlgFTJ )
		Else
			oEncFTJ := MsMget():New( "FTJ" , nRecno, nOpc,,,,,,,,,, oDlgFTJ )
		EndIf
						
		oFolderFSI := TFolder():New(,,{STR0059},{"HEADER"},oDlgFTJ,,,, .T., .F.,1,316,)  // "Distribuição da despesa"
		
		If _CONALTDEL
	
			BMKMarkCol(aHeaderFSI,aColsFSI,oVerde,1) // Função para incluir elemento de mark no início do acols
	
			aEval(aRecnosFSI, { | _nRec, _nInd | ;
										FSI->(DbGoTo(_nRec)),;
										aColsFSI[_nInd][1] := If(FSI->FSI_APPRIM == '1',oVermelho,oVerde) } )
			
		EndIf

		// Alterado a regra do Cliente - o Timekeeper poderá ser incluido apos a cobrança do cliente
		// oGetFSI := MsNewGetDados():New( 1, 1, 1, 316, nTipoGD, "GVM002LOk","AllWaysTrue", , , ,9999 ;
		//														,"GVM002FOk",,,oFolderFSI:aDialogs[1],;
		//														aHeaderFSI,aColsFSI)

		oGetFSI := MsNewGetDados():New( 1, 1, 1, 316, nTipoGD, "GVM002LOk","GVM002TTOk", , , ,9999 ;
																,"GVM002FOk",,,oFolderFSI:aDialogs[1],;
																aHeaderFSI,aColsFSI)
									
		oGetFSI:oBrowse:bSetGet	:= { || GVM002TAtu( aObjDisp, aVlrDisp) } 
		oGetFSI:oBrowse:bChange	:= { || GVM002TAtu( aObjDisp, aVlrDisp) } 
	
		If nOpc == 4
			oGetFSI:bDelOk := { || GVM002LDel(aRecnosFSI) }
		EndIf
		
		oFolderTot := TFolder():New(,,{STR0060},{"HEADER"},oDlgFTJ,,,, .T., .F.,1,316,) // "Dados Adicionais"
	
		@ 05,05 SAY STR0085 COLOR CLR_BLUE FONT oFont1 SIZE 30, 10 OF oFolderTot:aDialogs[1] PIXEL // "Contrato: "
		@ 05,45 SAY aObjDisp[_CONTRADSP] VAR aVlrDisp[_CONTRADSP] FONT oFont1 SIZE 200, 7 OF oFolderTot:aDialogs[1] PIXEL
	
		@ 15,05 SAY STR0086 COLOR CLR_BLUE FONT oFont1 SIZE 30, 10 OF oFolderTot:aDialogs[1] PIXEL // "Assunto : "
		@ 15,45 SAY aObjDisp[_ASSUNTDSP] VAR aVlrDisp[_ASSUNTDSP] FONT oFont1 SIZE 200, 7 OF oFolderTot:aDialogs[1] PIXEL
	
		@ 25,05 SAY STR0087 COLOR CLR_BLUE FONT oFont1 SIZE 30, 10 OF oFolderTot:aDialogs[1] PIXEL // "Cliente : "
		@ 25,45 SAY aObjDisp[_CLIENTEDSP] VAR aVlrDisp[_CLIENTEDSP] FONT oFont1 SIZE 200, 7 OF oFolderTot:aDialogs[1] PIXEL
	                                                                                                  
		@ 35,05 SAY STR0088 COLOR CLR_BLUE FONT oFont1 SIZE 30, 10 OF oFolderTot:aDialogs[1] PIXEL // "Idioma : "
		@ 35,45 SAY aObjDisp[_IDIOMADSP] VAR aVlrDisp[_IDIOMADSP] FONT oFont1 SIZE 200, 7 OF oFolderTot:aDialogs[1] PIXEL
		
		@ 05,250 SAY STR0089 COLOR CLR_BLUE FONT oFont1 SIZE 50, 10 OF oFolderTot:aDialogs[1] PIXEL // "T. Despesa :"
		@ 05,300 SAY aObjDisp[_TIPODDSP] VAR aVlrDisp[_TIPODDSP] FONT oFont1 SIZE 100, 10 OF oFolderTot:aDialogs[1] PIXEL
	
		@ 15,250 SAY STR0015 COLOR CLR_BLUE FONT oFont1 SIZE 50, 10 OF oFolderTot:aDialogs[1] PIXEL // "Moeda :"
		@ 15,300 SAY aObjDisp[_MOEDADSP] VAR aVlrDisp[_MOEDADSP] FONT oFont1 SIZE 100, 10 OF oFolderTot:aDialogs[1] PIXEL
	
		@ 25,250 SAY STR0090 COLOR CLR_BLUE FONT oFont1 SIZE 50, 10 OF oFolderTot:aDialogs[1] PIXEL // "Vlr.Rateado:"
		@ 25,300 SAY aObjDisp[_VLRRATDSP] VAR aVlrDisp[_VLRRATDSP] PICTURE PesqPict("FTJ","FTJ_VLCPAG") FONT oFont1 SIZE 100, 10 OF oFolderTot:aDialogs[1] PIXEL
	
		// Verificar STR0016
		@ 35,250 SAY STR0091 COLOR CLR_BLUE FONT oFont1 SIZE 50, 10 OF oFolderTot:aDialogs[1] PIXEL // "Perc.Rateado: "
		@ 35,300 SAY aObjDisp[_PERRATDSP] VAR aVlrDisp[_PERRATDSP] PICTURE PesqPict("FTJ","FTJ_VLCPAG") FONT oFont1 SIZE 100, 10 OF oFolderTot:aDialogs[1] PIXEL
	
		AlignObject( oDlgFTJ, { oEncFTJ:oBox, oFolderFSI, oFolderTot }, 1, 2, {160, 110, 140} )
			
		AlignObject( oFolderFSI:aDialogs[1]:oWnd, { oGetFSI:oBrowse }, 1, 1, { 100} )	
		
		If _CONALTDEL
	
			aAdd(aButtons,{"PMSCOLOR",{|| LegenRat() }, STR0013 } ) // "Legenda"
			aAdd(aButtons,{"bmpord1",{ || VerRateio( oGetFSI, aRecnosFSI ) }, STR0092 } ) // "Rateios"
			
		EndIf
	
		ACTIVATE MSDIALOG oDlgFTJ ON INIT EnchoiceBar( oDlgFTJ,	{ || If( oGetFSI:TudoOk() .and. GVM002TOk(aVlrDisp[_VLRRATDSP]) .And.;
																		PergCPag(nOpc,aParCPag,aDadosComp), ;
																		(nConfirma := 1, oDlgFTJ:End()), Nil )},;
																{ || oDlgFTJ:End() },,aButtons )
											   											
	Else
	
		RegToMemory('FTJ',nOpc==3)
		
		If nOpc == 3 
			M->FTJ_REFER 	:= cCodGrp // Código do grupo
		Else

		EndIf

		aHeader := aClone(ApBuildHeader('FSI',{	"FSI_REFER","FSI_CODDOC","FSI_DATA", ;
												"FSI_DESCRI","FSI_NOMCLI","FSI_DATDIG","FSI_TIMEK","FSI_SALDO", ;
												"FSI_NOMTMK","FSI_DSCLOC","FSI_CONTRA","FSI_IDIORI","FSI_VLMCON", ;
								 				"FSI_NOMCLI","FSI_MSIDEN", "FSI_DESASS", ;
								 				"FSI_IDITRD","FSI_NARRLI","FSI_IDIOMA","FSI_IDPFAT", ;
								 				"FSI_FFATU","FSI_MSIDEN","FSI_IDPAI","FSI_ORIGEM","FSI_STATUS", ;
								 				"FSI_CODRAT","FSI_CODRLI","FSI_MOEDA"} ) )

		If (nPosVlrOri := aScan(aAutoItens[1],{ | _aItens | _aItens[1] == 'FSI_VLRORI' } ) ) > 0 

			aEval(aAutoItens,{ | _aItens | nTotRat += _aItens[nPosVlrOri][2] } )
			
		EndIf

		If EnchAuto('FTJ',aAutoCab,{|| Obrigatorio(aGets,aTela)},nOpc) .and. ;
			MsGetDAuto(aAutoItens,"GVM002LOK",{|| GVM002TOK(nTotRat) },aAutoCab,nOpc)

			// Faz a valorizacao dos apontamentos
			GVM002RecPer(aCols[1,GDFieldPos('FSI_ASSUNT',aHeader)],;
								aCols[1,GDFieldPos('FSI_TIPOD',aHeader)],;
								aCols[1,GDFieldPos('FSI_VLRORI',aHeader)],1)

			nConfirma := 1

		EndIf

	EndIf

	If nConfirma == 1 .and. nOpc != 2  // Confirmou a operaçao e não é visualização
			
		Begin Transaction         
		
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Verifica o Ponto de Entrada de Exclusao                      ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If Existblock("GVM002EX")
				ExecBlock("GVM002EX",.F.,.F.,nOpc)
			EndIf
			
			If (nOpc == 3) .and. lGVM002Inc
			
				FTI->(RecLock("FTI",.T.))
					
				FTI->FTI_FILIAL := xFilial("FTI")
				FTI->FTI_CODIGO := cCodGrp
				FTI->FTI_DTABER := dDataBase
				FTI->FTI_CODUSU := GAVIDUsu()
				FTI->FTI_STATUS := "1"
				FTI->FTI_ULTDAT := M->FTJ_DATA
					
				lGVM002Inc := .F.
						
			Else
			
				FTI->(RecLock("FTI",.F.))
							
				FTI->FTI_ULTDAT := M->FTJ_DATA
				
			EndIf
					
			FTI->( MsUnlock() )	
				
			FTI->( FKCommit() )
				
			dUltDat := M->FTJ_DATA
			                            
			// Tratamento dos apontamentos referentes ao documento
			If nOpc == 5 // Exclusão, tem que tratar primeiro os filhos
			
				lContinua := .T.

				// Exclui o título do contas a pagar, se houver
				If FTJ->FTJ_STATCP == "2" // Contas a Pagar em aberto

					lContinua := GVM002BxCp(FTJ->(Recno()),nOpc)

				EndIf
				
				If lContinua

		         GVM002LP(FTJ->(Recno()),nOpc)

					GVM002Grv( nOpc, aRecnosFSI )
					GavGrvEnc( "FTJ", nOpc )
					
				EndIf
				
				SetKey(VK_F12,  Nil  )

			Else // Inclusão ou alteração, grava primeiro o pai
			
				GavGrvEnc( "FTJ",nOpc,{|| FTJ->FTJ_STATCP := "1" })
				aTemp := GVM002Grv( nOpc, aRecnosFSI ) // Grava e guarda os recnos para chamar o ponto de entrada
				
				aEval(aTemp, { | _nRec | GavRatApon(_nRec,,.T.,,'FSI') } )
				
				If lGVM002GR // Ponto de entrada
				
					aEval( aTemp, { | _nRec | ;
												FSI->(DbGoTo(_nRec)),;
												ExecBlock("GVM002GR",.F.,.F.) } )
												
				EndIf
									
				If nOpc == 3 // Inclusao, chama lancamento padrao

		         GVM002LP(FTJ->(Recno()),nOpc)
		         
				EndIf

				SetKey(VK_F12,  Nil  )

				If nOpc == 3 .And. FTJ->FTJ_TIPDOC == _cTpCodFis

					GVM002CTP( FTJ->( Recno() ), aParCPag,Nil ,aDadosComp ) // Contas a Pagar
					
				EndIf
				                                
			EndIf
					
			While (GetSx8Len() > nSaveSx8 )
				ConfirmSX8()               
			EndDo
				
			If nOpc == 5 
				
				If nQtdFTJ == 1 // Exclusão do último documento do grupo, exclui o grupo junto
				
					FTI->(RecLock("FTI",.F.))
					FTI->(DbDelete())
					FTI->(MsUnlock())
					
				EndIf
				
				If !lM002Auto

					// Atualiza GetDados de Despesas
					aDel(aRecManu,oGetManu:oBrowse:nAt)
					aSize(aRecManu,Len(aRecManu)-1)
	
					aTemp := aClone(oGetManu:aCols)
					aDel(aTemp,oGetManu:oBrowse:nAt)
					aSize(aTemp,Len(aTemp)-1)
	
					oGetManu:SetArray(aTemp)
					oGetManu:Refresh()
					
				EndIf
					
			EndIf	
									
		End Transaction
			
	ElseIf nOpc != 2
	
		While (GetSx8Len() > nSaveSx8 )
		
			RollBackSX8()
			
		EndDo           
		
		If nOpc == 3 // Inclusão
		
			lGVM002Inc := Nil
			
		EndIf
	
	EndIf // nConfirma == 1		

	MsUnLockAll()   
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o Ponto de Entrada                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If Existblock("GVM002INC")
		ExecBlock("GVM002INC",.F.,.F.,nOpc)
	EndIf	

EndIf // lContinua		

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM002Vali³ Autor ³ Alexandre B. Silva    ³ Data ³ 17/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Verifica se a despesa pode ser alterada/excluída            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GVM002Vali(nOpc)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM002Vali(nOpc,aRecnosFSI)

Local lRet		:= .T.
Local cMensagem	:= ""
Local nLoop		:= 0

If FTJ->FTJ_ROTCHV == "2" // Caixinha

	cMensagem := STR0023 // "Não é permitido efetuar manutenção em documento criado através do Caixinha"

ElseIf FTJ->FTJ_ROTCHV == "3" // Importação

	cMensagem := STR0063 // "Não é permitido efetuar manutenção em documento criado através de Importação"

Else // Despesa digitada no GAV

	Do Case
	
		Case FTJ->FTJ_STATCP == "2" .and. nOpc == 4 // Contas a Pagar sem baixa (não permite alteração)
			
			cMensagem := STR0020 // //"Não é possível efetuar manutenção em documento com título em aberto no contas a pagar."
						
		Case FTJ->FTJ_STATCP $ "3|4" // Com baixa parcial ou total
			
			cMensagem := STR0021 // "Não é possível efetuar manutenção em documento com título baixado no contas a pagar."
			
		Case FTJ->FTJ_STATCP == "2" .and. nOpc == 5 .and. FTJ->FTJ_TIPDOC == "2"
		
			cMensagem := STR0073 // "Não é possível efetuar manutenção em VOUCHER com título no Contas a Pagar."
			
		Case (nOpc == 4 .or. nOpc == 5) .and. RatDespFat(FTJ->FTJ_CODIGO) > 0
		
				cMensagem := STR0074 // "Não é possível efetuar manutenção em Despesa total ou parcialmente faturada."
				
		OtherWise
		
			If nOpc == 5

				For nLoop := 1 To Len(aRecnosFSI)
				
					FSI->(DbgoTo(aRecnosFSI[nLoop]))
	
					If GavApxPref("FSI")
					
						cMensagem := STR0093
						Exit
						
					EndIf
					
				Next nLoop
				
			EndIf
			
	EndCase
		
EndIf

If !(lRet := empty(cMensagem))
	
	If lM002Auto
	
		AutoGRLog(" ")
		AutoGRLog(cMensagem) 
		AutoGRLog(Replicate("-",80))
		
	Else

		MsgStop(cMensagem)
		
	EndIf
		
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |ValidaF12 ºAutor  ³Alexandre B. Silva  º Data ³ 19/10/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida dados quando teclado F12                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAVM002                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ValidaF12

If mv_par01 == 1 

	If  __TTSInUse .And. !lM002Auto

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Nao e' permitido utilizar Lancamento On-Line com TTS ativado ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		HELP(" ",1,"460TTSLANC")

		lOnLineLC	:= .F.
		lAglutLC		:= .F.
		lMostraLC	:= .F.
		
	Else
	
		lOnLineLC	:= .T.
		lAglutLC	:= mv_par02 == 1
		lMostraLC	:= mv_par03 == 1
		
	EndIf
	
Else

	lOnLineLC		:= .F.
	lAglutLC		:= .F.
	lMostraLC		:= .F.
	
Endif


Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  |RatDespFatºAutor  ³Alexandre B. Silva  º Data ³ 17/08/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Verifica quantidade de rateios de despesas do docuemnto    º±±
±±º          ³ estão em pre-faturas e/ou faturadas
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAVM002                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function RatDespFat(cCodDoc)

Local nRet 		:= 0
Local aArea 	:= GetArea()
Local cQuery 	:= ""

cQuery := "Select Count(*) QUANT "
cQuery += "  From " + RetSqlName("FSI") + " FSI "
cQuery += " Where FSI.FSI_FILIAL = '" + xFilial("FSI") + "' "
cQuery += "   And FSI.FSI_CODDOC = '" + cCodDoc + "' "
cQuery += "   And FSI.FSI_IDPFAT != ' ' "
cQuery += "   And FSI.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)

If Select("FSIFAT") > 0

	FSIFAT->(DbCloseArea())
	
EndIf

DbUseArea( .T., "TOPCONN", TCGenQry(,,cQuery), 'FSIFAT', .F., .T.)

TcSetField('FSIFAT','QUANT','N',12,0)

FSIFAT->(DbGoTop())

nRet := FSIFAT->QUANT

FSIFAT->(DbCloseArea())

RestArea(aArea)

Return nRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM002TATU | Autor ³ Alexandre B. Silva  ³ Data ³20/06/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para atualizar os valores totalizadores             ³±±
±±³          ³ do rateio                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM002TATU(oTotRat, oPercRat)                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM002                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                      
Function GVM002TAtu(aObjDisp, aVlrDisp )

Local aArea 	 := BMKArea("FSB,FSC,SA1,FSG,FSE,FS2")
Local nPosPerc	 := GDFieldPos("FSI_PERCEN",aHeaderFSI)
Local nPosTot	 := GDFieldPos("FSI_VLRORI",aHeaderFSI)
Local nPosLoja	 := GDFieldPos("FSI_LOJA",aHeaderFSI)
Local nPosTipoD  := GDFieldPos("FSI_TIPOD",aHeaderFSI)
Local nLin		 := If(oGetFSI:oBrowse:nAt>Len(oGetFSI:aCols),Len(oGetFSI:aCols),oGetFSI:oBrowse:nAt)
Local nRecFSB	 := 0
Local nRecFSC	 := 0
Local cBCS_TASSU := " "

//Local nPosAss	 := GDFieldPos("FSI_ASSUNT",aHeaderFSI)
//Local nPosAss	 := GDFieldPos("FSI_SJCASO",aHeaderFSI) // Nova posicao do assunto - campo de integracao
Local nPosAss	 := iif( cSISJURI="1",;
						GDFieldPos("FSI_SJCASO",aHeaderFSI),;
						GDFieldPos("FSI_ASSUNT",aHeaderFSI) )

//Local nPosCli	:= GDFieldPos("FSI_CODCLI",aHeaderFSI)
//Local nPosCli	:= GDFieldPos("FSI_SJCLIE",aHeaderFSI) // Nova posicao do codigo cliente - campo de integracao
Local nPosCli	:= iif( cSISJURI="1",;
						GDFieldPos("FSI_SJCLIE",aHeaderFSI),;
						GDFieldPos("FSI_CODCLI" ,aHeaderFSI) )

cBCS_TCLIE := strzero( val(oGetFSI:aCols[nLin][nPosCli]), TamSX3("FSI_CODCLI")[1] )

// Atualizacao de variavel de cliente, para filtro no F3 de assunto
If nPosCli > 0

	cCliDesp	:= oGetFSI:aCols[nLin][nPosCli]
	cLojaDesp	:= oGetFSI:aCols[nLin][nPosLoja]

Else
	cCliDesp	:= ""
	cLojaDesp	:= ""
EndIf

// Atualizacao dos objetos do painel de informacoes

If cSISJURI = "1"

    cKey = xFilial("SXB")+ cBCS_TCLIE + oGetFSI:aCols[nLin][nPosAss]
	FSB->(DbOrderNickName("CASOBCS"))
    FSB->(dbseek( cKey ))
    cBCS_TASSU := FSB->FSB_CODIGO 
    FSB->(dbsetorder(1))

    nRecFSB	:= GavRecAssu(FSB->FSB_CODIGO, M->FTJ_DATA)[1]
Else
	nRecFSB	:= GavRecAssu(oGetFSI:aCols[nLin][nPosAss],M->FTJ_DATA)[1]
Endif


If nRecFSB != 0

	FSB->(DbGoTo(nRecFSB))

	nRecFSC := GavContrato(FSB->FSB_CONTRA,M->FTJ_DATA)
	FSC->(DbGoTo(nRecFSC))
	
	SA1->(DbSetOrder(1))
    If cSISJURI = "1"
	 	SA1->(DbSeek(xFilial("SA1")+cBCS_TCLIE + cBCS_LOJA ))
	Else
	 	SA1->(DbSeek(xFilial("SA1")+oGetFSI:aCols[nLin][nPosCli]+oGetFSI:aCols[nLin][nPosLoja]))
	Endif
	   
	FS2->(DbOrderNickName("FS2_CODIGO")) 
	FS2->(DbSeek(xFilial("FS2")+FSB->FSB_LINGUA))
	
	FSG->(DbOrderNickName("FSG_CODIGO"))
	FSG->(DbSeek(xFilial("FSG")+oGetFSI:aCols[nLin][nPosTipoD]))
	
	aVlrDisp[_CONTRADSP] := FSC->FSC_CODIGO + " - " + FSC->FSC_DESCRI
	aVlrDisp[_ASSUNTDSP] := FSB->FSB_DESCRI
	aVlrDisp[_CLIENTEDSP]:= SA1->A1_NOME
	aVlrDisp[_IDIOMADSP] := FS2->FS2_CODIGO + " - " + FS2->FS2_DESCRI
	aVlrDisp[_TIPODDSP]  := GavIdioma("FSG",oGetFSI:aCols[nLin][nPosTipoD],Nil,FSB->FSB_CODIGO)
	aVlrDisp[_MOEDADSP]  := FSC->FSC_MOEDA + " - " + GetNewPar("MV_MOEDA"+AllTrim(FSC->FSC_MOEDA),"")

Else

	aEval(aVlrDisp, { | _It, _Ind | aVlrDisp[_Ind] := "" } )

EndIf

aVlrDisp[_VLRRATDSP] := 0.00
aVlrDisp[_PERRATDSP] := 0.00

aEval ( oGetFSI:aCols, { | _aLinCol, _nLinCol | If(!aTail(_aLinCol), ;
						(aVlrDisp[_PERRATDSP] += _aLinCol[nPosPerc], ;
						 aVlrDisp[_VLRRATDSP] += _aLinCol[nPosTot]), ;
						 Nil) } )

aEval(aObjDisp, { | _It, _Ind | aObjDisp[_Ind]:Refresh() } )

BMKArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GV0002FOk ºAutor  ³Fernando Salvatori  º Data ³ 22/06/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validacao do campo digitado no GetDados (FieldOk)          º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAVM002                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM002FOk()

Local nPosPerc		:= GDFieldPos("FSI_PERCEN",aHeaderFSI)	//Posicao do campo de percentual
Local nPosVlr		:= GDFieldPos("FSI_VLRORI",aHeaderFSI)	//Posicao do valor da venda
Local nPosTipoD		:= GDFieldPos("FSI_TIPOD",aHeaderFSI) // Posicao do tipo de despesa
Local nValMaxDes	:= 0.00
Local cReadCpo		:= AllTrim(Upper(ReadVar()))
Local lRet			:= .T.
Local cContrato		:= ""
Local cMensagem		:= ""
Local nRecnoFSC		:= 0
Local aArea			:= BMKArea("FSG,FSB,FSC,SM2")
Local nPosLoja		:= GDFieldPos("FSI_LOJA"   ,aHeaderFSI) // Posicao do codigo da loja
Local nPosLocali	:= GDFieldPos("FSI_LOCALI" ,aHeaderFSI) // Posicao da localidade
Local nTotAux		:= 0.00 // Para auxiliar na validação de valor ou percentual
Local nLinha		:= oGetFSI:oBrowse:nAt
Local cStatus		:= Getmv("MV_GAVAPDE",,"13")
Local cBCS_TASSU	:= " "
Local cAche			:= "ache-chave"

// integracao Sisjuri - Salto do campo loja 

//Local nPosAssunto	:= GDFieldPos("FSI_ASSUNT",aHeaderFSI) // Posicao do codigo do assunto
//Local nPosAssunto	:= GDFieldPos("FSI_SJCASO",aHeaderFSI) // Nova Posicao do codigo do assunto - integracao
Local nPosAssunto	:= iif( cSISJURI="1",;
                        GDFieldPos("FSI_SJCASO",aHeaderFSI),;
						GDFieldPos("FSI_ASSUNT",aHeaderFSI) )

//Local nPosCli		:= GDFieldPos("FSI_CODCLI" ,aHeaderFSI) // Posicao do codigo do cliente
//Local nPosCli		:= GDFieldPos("FSI_SJCLIE" ,aHeaderFSI) // Nova Posicao do codigo do cliente - integracao
Local nPosCli		:= iif( cSISJURI="1",;
						GDFieldPos("FSI_SJCLIE" ,aHeaderFSI),;
						GDFieldPos("FSI_CODCLI" ,aHeaderFSI) )

cBCS_TCLIE := strzero( val(oGetFSI:aCols[nLinha][nPosCli]), TamSX3("FSI_CODCLI")[1] )

//Parametro criado devido a solicitacao de melhoria da Demarest, para permitir que aponte 
//despesas conforme status dos Assuntos informados no Parametro MV_GAVAPDE. (Default = 1-Normal/3-Despesa)

// Posiciona indices
SM2->(dbSetOrder(1))

If ValType(oGetFSI:aCols[nLinha][1]) == 'O' .And. oGetFSI:aCols[nLinha][1]:cName == "PMSTASK1"

	cMensagem := STR0094 // "Este apontamento possui rateios ou adiamentos e não pode ser alterado."
	
Else

    // variavel utilizada na integracao
	If cSISJURI = "1"
	    cKey = xFilial("SXB")+ cBCS_TCLIE + oGetFSI:aCols[nLinha,nPosAssunto]
		FSB->(DbOrderNickName("CASOBCS"))
	    FSB->(dbseek( cKey ))
	    cBCS_TASSU := FSB->FSB_CODIGO 
	    FSB->(dbsetorder(1))
	Endif

	Do Case
	
		Case cReadCpo == "M->FSI_TIPOD" // Validacao do Tipo de despesa
		
			// Funcao GVM003CHG altera os dados com o tratamento  - inserido na validacao do dicionario
			oGetFSI:aCols[nLinha,nPosTipoD] := &(cReadCpo)

			FSG->(DbSetOrder(1))
			FSG->(DbSeek(xFilial("FSG")+&(cReadCpo)))
			nValMaxDes := FSG->FSG_VLMAXD
			
			If nValMaxDes > 0 .and. oGetFSI:aCols[nLinha,nPosVlr] > nValMaxDes
				cMensagem := STR0022 // "Valor acima do permitido para este tipo de despesa"
			Else
				If cSISJURI = "1"
					GVM002RecPer(cBCS_TASSU,                       &cReadCpo,oGetFSI:aCols[nLinha,nPosVlr],oGetFSI:oBrowse:nAt)
				Else
					GVM002RecPer(oGetFSI:aCols[nLinha,nPosAssunto],&cReadCpo,oGetFSI:aCols[nLinha,nPosVlr],oGetFSI:oBrowse:nAt)
				Endif
			EndIf
	
 		Case cReadCpo == "M->FSI_VLRORI"

			FSG->(DbSetOrder(1))
			FSG->(DbSeek(xFilial("FSG")+GDFieldGet("FSI_TIPOD",nLinha,,oGetFSI:aHeader,oGetFSI:aCols)))
			nValMaxDes := FSG->FSG_VLMAXD
			
			If nValMaxDes > 0 .and. &(cReadCpo) > nValMaxDes
			
				cMensagem := STR0022 // "Valor acima do permitido para este tipo de despesa"
	
			Else
			
				nTotAux := 0.00
				aEval(oGetFSI:aCols, { | _aCol, _nInd | ;
												If(!aTail(_aCol),;
													nTotAux += If(_nInd != nLinha,_aCol[nPosVlr],0.00),;
													Nil) } )
				nTotAux += &(cReadCpo)
				
				If nTotAux > M->FTJ_VLCPAG
				
					cMensagem := STR0095 // "O Valor Rateado não pode superar o Valor da Despesa."
					
				Else
	
					oGetFSI:aCols[nLinha,nPosPerc] := NoRound( &(cReadCpo) / M->FTJ_VLCPAG * 100, 2)
					oGetFSI:aCols[nLinha,nPosVlr]  := &(cReadCpo)
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Funcao que recalcula o percentual                            ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	

//					GVM002RecPer(oGetFSI:aCols[nLinha,nPosAssunto],oGetFSI:aCols[nLinha,nPosTipoD],&cReadCpo,oGetFSI:oBrowse:nAt)
	                if cSISJURI="1"
	 					GVM002RecPer(cBCS_TASSU                       ,oGetFSI:aCols[nLinha,nPosTipoD],&cReadCpo,oGetFSI:oBrowse:nAt)
					else
						GVM002RecPer(oGetFSI:aCols[nLinha,nPosAssunto],oGetFSI:aCols[nLinha,nPosTipoD],&cReadCpo,oGetFSI:oBrowse:nAt)
    				endif
					
				EndIf
				
			EndIf
	
		Case cReadCpo == "M->FSI_PERCEN"
	
			FSG->(DbSetOrder(1))
			FSG->(DbSeek(xFilial("FSG")+GDFieldGet("FSI_TIPOD",nLinha,,oGetFSI:aHeader,oGetFSI:aCols)))
			nValMaxDes := FSG->FSG_VLMAXD
	
			If nValMaxDes > 0 .and. NoRound((M->FTJ_VLCPAG * &(cReadCpo)) / 100 , 2) > nValMaxDes
			
				cMensagem := STR0022 // "Valor acima do permitido para este tipo de despesa"
				
			Else
			
				nTotAux := 0.00
				aEval(oGetFSI:aCols, { | _aCol, _nInd | ;
												If(!aTail(_aCol),;
													nTotAux += If(_nInd != nLinha,_aCol[nPosPerc],0.00),;
													Nil) } )
				nTotAux += &(cReadCpo)
	
				If nTotAux > 100.00
				
					cMensagem := STR0096 // "O Valor Rateado não pode superar 100,00%."
					
				Else
	
					oGetFSI:aCols[nLinha,nPosVlr]  := NoRound((M->FTJ_VLCPAG * &(cReadCpo)) / 100 , 2)
					oGetFSI:aCols[nLinha,nPosPerc] := &(cReadCpo)
					
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Funcao que recalcula os valores                              ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
					GVM002RecVal()
					
				EndIf
				 
			EndIf

		Case cReadCpo == "M->FSI_ASSUNT" 

			cContrato := GavRecAssu(&(cReadCpo),M->FTJ_DATA,"FSB_CONTRA")[2]

			If ! ( GavStatAss(cContrato,&(cReadCpo),M->FTJ_DATA)[1] $ cStatus) //Verifica se o assunto permite o apontamento de despesas
	
				cMensagem := STR0019 // "Assunto nao aceita apontamento de despesas nesta data."
				
			Else
	
				//Retorna o contrato valido na vigencia
				nRecnoFSC := GavContrato( cContrato , M->FTJ_DATA )
				
				If nRecnoFSC == 0
			
					cMensagem := STR0054 // "Data do apontamento fora da vigência do contrato."
			
				Else                   
				
					FSC->( dbGoto( nRecnoFSC ) )
				
				EndIf
			
				If Empty(cMensagem) .And. FSC->FSC_MOEDA != "1"
			
					If !SM2->(dbSeek(M->FTJ_DATA))
			
						cMensagem := STR0050 // "Cotacao da Moeda não cadastrada para esta data"
			
					ElseIf SM2->&("M2_MOEDA"+FSC->FSC_MOEDA) == 0 // Moeda com valor nulo
			
						cMensagem := STR0051 // "Cotacao da Moeda está nula para esta data"
			
					EndIf
			
				EndIf
			
			EndIf
			
			If Empty(cMensagem)
	
				If (lRet := GavPermApt(M->FTJ_TIMEK,cContrato,&(cReadCpo),M->FTJ_DATA,"2"))
				
					//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
					//³ Funcao que recalcula o percentual                            ³
					//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
					GVM002RecPer(&cReadCpo,oGetFSI:aCols[nLinha,nPosTipoD],oGetFSI:aCols[nLinha,nPosVlr],oGetFSI:oBrowse:nAt)
					
				EndIf
			EndIf

		Case cReadCpo == "M->FSI_CODCLI" // Validacao do codigo do cliente

            M->FSI_CODCLI := strzero( val(M->FSI_CODCLI), TamSX3("FSI_CODCLI")[1] )		
			oGetFSI:aCols[nLinha,nPosCli] := &(cReadCpo)
			lRet := GavTemChav("SA1",&(cReadCpo),1,.F.,.T.,.F.)
			
		Case cReadCpo == "M->FSI_LOJA" .And. nPosCli > 0 // Validacao da Loja

			// variaveis cBCS_TCLIE e cBCS_TCASO sao codigo de tratamento do SigaGAV
            M->FSI_LOJA := strzero( val(M->FSI_LOJA), TamSX3("FSI_LOJA")[1] )		
			oGetFSI:aCols[nLinha,nPosLoja] := &(cReadCpo)
			lRet := GavTemChav("SA1",cBCS_TCLIE + &(cReadCpo),1,.F.,.T.,,.T.)
			cBCS_LOJA  := SA1->A1_LOJA

		Case cReadCpo == "M->FSI_SJCLIE" // Validacao do codigo do cliente - Integracao

			// variaveis cBCS_TCLIE e cBCS_TCASO sao codigo de tratamento do SigaGAV
            cBCS_TCLIE := strzero( val( M->FSI_SJCLIE ), TamSX3("FSI_CODCLI")[1] )		
			oGetFSI:aCols[nLinha,nPosCli] := &(cReadCpo)

            // nova condicao na ordem de campos CLIENTE,LOJA,CASO

			// Condicao de validade se o registro SA1 esta posicionado

			If  SA1->A1_COD == cBCS_TCLIE .and. SA1->(!Eof())
               lRet = .T.
			Else 
               lRet :=  GavTemChav("SA1",cBCS_TCLIE,1,.F.,.T.,,.T.)
            Endif

			cBCS_LOJA  := SA1->A1_LOJA
			oGetFSI:aCols[nLinha,nPosLoja] := cBCS_LOJA
            
			If lRet
				//	integracao Sisjuri - Salto do campo loja - O campo loja nao serah digitado
				oGetFSI:oBrowse:ColPos:=oGetFSI:oBrowse:ColPos + 1
				oGetFSI:aCols[nLinha,nPosAssunto] := space(9)
			Endif

		Case cReadCpo == "M->FSI_SJCASO"

			oGetFSI:aCols[nLinha,nPosAssunto] := &(cReadCpo)
            cBCS_CASO := oGetFSI:aCols[nLinha,nPosAssunto]

//          As variaveis deverão ter os mesmos valores da tabela de Casos (FSB)
//			cBCS_TCASO := FSB->FSB_CODIGO   //  definido abaixo 
//			cBCS_TCLIE := FSB->FSB_CODCLI	//  definido no campo anterior
//			cBCS_LOJA  := FSB->FSB_LOJA    //  definido no campo anterior

			// Condicao de validade para uso do recurso consulta padrao F3
//			if FSB->FSB_SJCASO <> cBCS_TCASO
//				lRet := GavTemChav("FSB",cBCS_TCASO ,"FSB_CODIGO",.F.,.F.,,.T.)
				cKEY = xFilial("FSB") + cBCS_TCLIE + cBCS_CASO
				FSB->(DbOrderNickName("CASOBCS"))
				lRet := FSB->(dbseek(cKEY))
				FSB->(DbSetOrder(1))
//			endif
            
			cBCS_TCASO := FSB->FSB_CODIGO

            If !lRet
				MessageDlg( STR0110 ) // "Codigo do caso do cliente inexistente."
			Else
//				cContrato := GavRecAssu(&(cReadCpo),M->FTJ_DATA,"FSB_CONTRA")[2]
				cContrato := GavRecAssu(cBCS_TCASO,M->FTJ_DATA,"FSB_CONTRA")[2]
	
//				If ! ( GavStatAss(cContrato,&(cReadCpo),M->FTJ_DATA)[1] $ cStatus) //Verifica se o assunto permite o apontamento de despesas
				If ! ( GavStatAss(cContrato,cBCS_TCASO,M->FTJ_DATA)[1] $ cStatus) //Verifica se o assunto permite o apontamento de despesas
						cMensagem := STR0019 // "Assunto nao aceita apontamento de despesas nesta data."
				Else
					//Retorna o contrato valido na vigencia
					nRecnoFSC := GavContrato( cContrato , M->FTJ_DATA )
				
					If nRecnoFSC == 0
						cMensagem := STR0054 // "Data do apontamento fora da vigência do contrato."
					Else                   
						FSC->( dbGoto( nRecnoFSC ) )
					EndIf
			
					If Empty(cMensagem) .And. FSC->FSC_MOEDA != "1"
			
						If !SM2->(dbSeek(M->FTJ_DATA))
							cMensagem := STR0050 // "Cotacao da Moeda não cadastrada para esta data"
						ElseIf SM2->&("M2_MOEDA"+FSC->FSC_MOEDA) == 0 // Moeda com valor nulo
							cMensagem := STR0051 // "Cotacao da Moeda está nula para esta data"
						EndIf
					EndIf
				EndIf
			
				If Empty(cMensagem)
//	If (lRet := GavPermApt(M->FTJ_TIMEK,cContrato,&(cReadCpo), M->FTJ_DATA,"2"))
//	If (lRet := GavPermApt(M->FTJ_TIMEK,cContrato,cBCS_TCASO,  M->FTJ_DATA,"2")) - Mudança de regra
					If  !empty(M->FTJ_TIMEK)  // Regra alterada, aceitando o campo timekeeper em branco
						lRet := GavPermApt(M->FTJ_TIMEK,cContrato,cBCS_TCASO,  M->FTJ_DATA,"2")					
				    Endif
				    
						//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
						//³ Funcao que recalcula o percentual                            ³
						//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
//						GVM002RecPer(&cReadCpo ,oGetFSI:aCols[nLinha,nPosTipoD], oGetFSI:aCols[nLinha,nPosVlr],oGetFSI:oBrowse:nAt)
						GVM002RecPer(cBCS_TCASO,oGetFSI:aCols[nLinha,nPosTipoD],oGetFSI:aCols[nLinha,nPosVlr],oGetFSI:oBrowse:nAt)

						// integracao Sisjuri - Salto do campo loja - Alterado a ordem do campo, nao eh necessario o salto
						// oGetFSI:oBrowse:ColPos:=oGetFSI:oBrowse:ColPos + 1
						// oGetFSI:oBrowse:ColPos:SetFocus() - nao eh necessario usar como FOCUS - integracao
//	EndIf - Regra alterada 
				EndIf
            Endif

	EndCase

EndIf

If lRet .and. !Empty(cMensagem)

	MsgStop(cMensagem)                                    
	lRet := .F.

EndIf

BmkArea(aArea)

oGetFSI:Refresh()


Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GVM002LDelºAutor  ³Alexandre B. Silva  º Data ³ 20/06/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validacao da exclusao da linha                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAVM002                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GVM002LDel(aRecnosFSI)

Local lRet 		:= .T.
Local nLinha 	:= oGetFSI:oBrowse:nAt

If !aTail(oGetFSI:aCols[nLinha]) .And. nLinha <= Len(aRecnosFSI)

	FSI->(DbGoTo(aRecnosFSI[nLinha]))
	If !(lRet := !GavApxPref("FSI"))

		MsgStop("Não é possível excluir esta linha, pois existem rateios em de Pré-Fatura.")

	EndIf
	
EndIf

Return lRet
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GVM002LOK ºAutor  ³Fernando Salvatori  º Data ³ 20/06/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Validacao da linha                                         º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAVM002                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM002LOk()

Local lRet       := .T.                 
Local aColsLoc	 := aClone(If(lM002Auto,aCols,oGetFSI:aCols))
Local aHeadLoc	 := aClone(If(lM002Auto,aHeader,oGetFSI:aHeader))
Local nLinCol	 := If(lM002Auto,N,oGetFSI:oBrowse:nAt)
Local cLocali	 := GDFieldGet("FSI_LOCALI",nLinCol,,aHeadLoc,aColsLoc)
Local cTipoD	 := GDFieldGet("FSI_TIPOD",nLinCol,,aHeadLoc,aColsLoc)
Local nPosLocal	 := GDFieldPos("FSI_LOCALI",aHeadLoc)
Local nPosTipoD	 := GDFieldPos("FSI_TIPOD",aHeadLoc)
Local nQtdAss	 := 0.00
Local cMensagem	 := ""
Local lRepeteAss := (GetNewPar("MV_GAVRPAS","1") == "1")


//Local cAssunt	:= GDFieldGet("FSI_ASSUNT",nLinCol,,aHeadLoc,aColsLoc)
//Local cAssunt	:= GDFieldGet("FSI_SJCASO",nLinCol,,aHeadLoc,aColsLoc) // Nova posicao do assunto - integracao
Local cAssunt	:= iif( cSISJURI="1",;
						GDFieldGet("FSI_SJCASO",nLinCol,,aHeadLoc,aColsLoc),;
						GDFieldGet("FSI_ASSUNT",nLinCol,,aHeadLoc,aColsLoc) )

//Local nPosAss	:= GDFieldPos("FSI_ASSUNT",aHeadLoc)
//Local nPosAss	:= GDFieldPos("FSI_SJCASO",aHeadLoc) // Nova posicao do assunto - integracao
Local nPosAss	:= iif( cSISJURI="1",;
						GDFieldPos("FSI_SJCASO",aHeadLoc),;
						GDFieldPos("FSI_ASSUNT",aHeadLoc) )


aEval(aColsLoc, { | _aCol, _nLin | ;
						If (!aTail(_aCol) .and. ;
							_aCol[nPosAss] == cAssunt .and. ;
							_aCol[nPosLocal] == cLocali .and. ;
							_aCol[nPosTipoD] == cTipoD ,nQtdAss++,Nil) } )
							
If !lRepeteAss .and. nQtdAss > 1

	cMensagem := STR0017 // "O Assunto já consta desta distribuição de despesas."

EndIf

If !Empty(cMensagem)

	If lM002Auto

		AutoGRLog(" ")
		AutoGRLog(cMensagem)
		AutoGRLog(Replicate("-",80))
	
	Else
	
		MsgStop(cMensagem)
		
	EndIf	
	
	lRet	:= .F.
	
Else // Valida tipo de despesa x fornecedor e usuario

	lRet	:= GVM002TDoc(GDFieldGet("FSI_TIPOD",nLinCol,,aHeadLoc,aColsLoc),M->FTJ_TIPDOC)
	
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM002TOK ³ Autor ³ Alexandre B. Silva    ³ Data ³ 14/02/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validação do Apontamento de Despesas                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GVM002TOK()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM002TOK(nTotRat)

Local lRet		 := .T.
Local nLoop		 := 0.00
Local lGVM002OK	 := ExistBlock("GVM002Ok") // Verifica ponto de entrada de validação
Local lRetPE	 := .T.
Local cMensagem	 := ""

// Verifica se todos os gets obrigatórios foram preenchidos
If lRet := Obrigatorio(aGets,aTela)

	If lRet
	
		// Verifica se o fornecedor é obrigatório
		If Empty( M->FTJ_FORNEC ) .And. M->FTJ_TIPDOC != "1"
		
			cMensagem := STR0007  // "É obrigatório informar o fornecedor para este tipo de documento."
			lRet := .F.
			
		ElseIf Empty(M->FTJ_NFISC) .And. M->FTJ_TIPDOC != "1"
		
			cMensagem := STR0077  // "É obrigatório informar a Nota Fiscal para este tipo de documento."
			lRet := .F.
			
		ElseIf nTotRat != M->FTJ_VLCPAG
		
			cMensagem := STR0062 // "O Total Rateado deve ser igual ao Valor do Documento."
			lRet := .F.
	
		EndIf  
		
	EndIf
		
EndIf


If lRet .And. !lM002Auto

	For nLoop := 1 to Len(oGetFSI:aCols)
	
		oGetFSI:oBrowse:nAt	:= nLoop
		If !(lRet := oGetFSI:LinhaOk())
		
			oGetFSI:oBrowse:SetFocus()
			Exit
			
		EndIf
		
	Next nLoop

ElseIf !Empty(cMensagem)

	If lM002Auto
	
		AutoGRLog(" ")
		AutoGRLog(cMensagem)
		AutoGRLog(Replicate("-",80))

	Else
	
		MsgStop(cMensagem)
		
	EndIf

EndIf

// Ponto de entrada de validacao
If lRet .and. lGVM002OK

	lRetPE := ExecBlock("GVM002OK",.F.,.F.)
	
	If ValType(lRetPE) == "L"
	
		lRet := lRetPE
		
	EndIf
	
EndIf

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM002TTOK³ Autor ³ Alexandre B. Silva    ³ Data ³ 14/02/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Validacao do Apontamento de Despesas - Codigo Timekeper     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GVM002TMOK()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM002TTOK()

Local cBCS_TCASO
Local cBCS_CONTRAT
Local cKey
Local lRet := .T.
Local nPosAss := iif( cSISJURI="1",;
			 		GDFieldPos("FSI_SJCASO",aHeaderFSI),;
					GDFieldPos("FSI_ASSUNT",aHeaderFSI) )
Local nPosCli := iif( cSISJURI="1",;
					GDFieldPos("FSI_SJCLIE",aHeaderFSI),;
					GDFieldPos("FSI_CODCLI",aHeaderFSI) )

// Regra alterada - podendo cadastrar o Timekeeper posterior
// Haverah a necessidade de consistir se o TimeKeeper poderah trabalhar em cada assunto

If cSISJURI="1" .and. !empty(M->FTJ_TIMEK)

	aEval ( oGetFSI:aCols, { | _aLinCol, _nLinCol | If(!aTail(_aLinCol),;
		(cBCS_TCLIE:= strzero( val(_aLinCol[nPosCli]), TamSX3("FSI_CODCLI")[1]),;
		cKey:= xFilial("SXB")+ cBCS_TCLIE + _aLinCol[nPosAss],;
		FSB->(DbOrderNickName("CASOBCS")),;
		FSB->(dbseek(cKey)),;
		cBCS_TCASO:= FSB->FSB_CODIGO,; 
		cBCS_CONTRAT:= FSB->FSB_CONTRA,;
		FSB->(dbsetorder(1)),;
		lRet:= (lRet.and.GavPermApt(M->FTJ_TIMEK,cBCS_CONTRAT,cBCS_TCASO,M->FTJ_DATA,"2")); 
		),  Nil)  })
Endif

// aHeaderFSI,aColsFSI
//Endif

Return lRet

// alterado para o uso de "GVM002TTOK"
// oGetFSI := MsNewGetDados():New( 1, 1, 1, 316, nTipoGD, "GVM002LOk", "GVM002TTOK", , , ,9999 ;
//														,"GVM002FOk",,,oFolderFSI:aDialogs[1],;
//														aHeaderFSI,aColsFSI)
//
// anteriormente ...
// oGetFSI := MsNewGetDados():New( 1, 1, 1, 316, nTipoGD, "GVM002LOk", "AllWaysTrue", , , ,9999 ;
//														,"GVM002FOk",,,oFolderFSI:aDialogs[1],;
//														aHeaderFSI,aColsFSI)
//																
//
// aEval ( oGetFSI:aCols, { | _aLinCol, _nLinCol | If(!aTail(_aLinCol), ;
//						(aVlrDisp[_PERRATDSP] += _aLinCol[nPosPerc], ;
//						 aVlrDisp[_VLRRATDSP] += _aLinCol[nPosTot]), ;
//						 Nil) } )
															

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM002GRV ³ Autor ³ Alexandre B. Silva                ³ Data ³ 20/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Gravação dos Apontamentos de Despesas (FSI)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GVM002GRV( nOpc, aRecnosFSI )                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM002Grv( nOpc, aRecnosFSI )

//Define acols e aheader locais em caso de execauto ou nao
Local aColsLoc	 := aClone(If(lM002Auto,aCols,oGetFSI:aCols)) 
Local aHeadLoc	 := aClone(If(lM002Auto,aHeader,oGetFSI:aHeader)) 

Local nLenAcols  := Len( aColsLoc )
Local nLenAhead  := Len( aHeadLoc )
Local nLenRecno  := If(lM002Auto,0,Len( aRecnosFSI ))
Local lIncAlt	 := .T.
Local nPosField  := 0
Local nLoop1	 := 0
Local cCodMemo	 := Nil
Local nLoop2	 := 0
Local aDespVal	 := {} // Array de retorno da rotina de valorização de despesas
Local aRecsRet	 := {} // Array de retorno com os recnos de inclusao/alteracao
Local aIntRecs	 := {} // Array de retorno com os recnos de inclus/alter/Excl para manut.no sist Sisjuri/BCS

Local nIntloop		:= 0
Local nIntX			:= 0
Local cIntInAlEx	:= ""
Local nIntRec		:= 0
Local lIntUpdateBCS := .F.
Local aIntArea              
Local cIntGrupo
Local cIntSeq
Local cIntIden
Local cIntCodDesp
Local nIntCodDesp
Local cIntTIMEK
Local cIntMOEDA
Local nIntVALOR
Local dIntDtApont
Local cIntDtApont
Local cIntCodCLI
Local nIntCodCLI
Local cIntCodCASO
Local nIntCodCASO
Local nIntQTDE
Local cIntIDIOMA
Local cIntdescri

#define _X3CAMPO		2
#define _X3CONTEXTO		10
#define _LINEDELETE 	nLenAhead + 1
#define _NROREC			nLenAhead

// Integracao dos sistemas Protheus e Sisjuri/BCS
// Eh necessario saber se o STATUS  DO GRUPO FTI = "3" (Registro PAI)
// Para o STATUS="3" ha dados no Sisjuri/BCS    

if len( aRecnosFSI ) = 0   // Quando for Zero, nao ha registros incluidos anteriormente no grupo
        lIntUpdateBCS := .F.
   ELSE
		aIntArea := GetArea()
		dbselectArea("FSI")
        nIntRec := aRecnosFSI[1]  
		FSI->(DbGoTo(nIntRec))    
		cIntGrupo := FSI->FSI_REFER

		dbselectArea("FTI")
		FTI->(dbseek(xFilial("FTI")+cIntGrupo)) 
		lIntUpdateBCS := (FTI->FTI_STATUS <> "1" .and. FTI->FTI_STATUS <> "2" .and.!eof() ) 
		RestArea(aIntArea)
endif

If ! nOpc == 5 //Exclusao
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Percorre o array ACOLS linha a linha                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	For nLoop1 := 1 To nLenACols                                        
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ -Seta o flag de reclock para INCLUSAO                        ³
		//³ -Se for ALTERACAO posiciona  no reg. e muda o flag           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		lIncAlt := .T.    
		
		If nOpc==4 //Alteracao

			If nLoop1 <= nLenRecno

				FSI->( DbGoto( aRecnosFSI[nLoop1] ) )
				lIncAlt := .F.

			EndIf

		EndIf
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Verifica se a linha foi deletetada (INCLUSAO e ALTERACAO)    ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If ! aColsLoc[nLoop1][_LINEDELETE]

		   FSI->( Reclock("FSI", lIncAlt) )
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Percorre o array AHEADER campo a campo                       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aEval( aHeadLoc, { | _cCpo, _nPosCpo |, ;
										If(!_cCpo[_X3CONTEXTO] == "V" .and. ;  
											( (nPosField := FSI->(FieldPos(AllTrim(_cCpo[_X3CAMPO]) ) ) ) != 0 ), ;
												FSI->(FieldPut(nPosField, aColsLoc[nLoop1][_nPosCpo]) ), ;
												Nil) } )

			// Grava valor unitario real
			FSI->FSI_VLUREA := aVlRealFSI[nLoop1]
			FSI->FSI_MOEDA  := aMoedaFSI[nLoop1]

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Grava os campos CHAVE da tabela (ALTERACAO e INCLUSAO)       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				

			If cSISJURI = "1"
				cKey = xFilial("SXB")+  strzero( val(FSI->FSI_SJCLIE), TamSX3("FSI_CODCLI")[1] ) + FSI->FSI_SJCASO
				FSB->(DbOrderNickName("CASOBCS"))
				FSB->(dbseek( cKey ))
				cBCS_TASSU := FSB->FSB_CODIGO 
				FSB->(dbsetorder(1))

	            // Campos de integracao BCS - ASSUNTO e CLIENTE (abaixo)
				FSI->FSI_ASSUNT	:= FSB->FSB_CODIGO

				// FSB->(DbGoTo(GavRecAssu(cBCS_TASSU, M->FTJ_DATA)[1])) - Registro encontrado pela novo indice
			Else
				FSB->(DbGoTo(GavRecAssu(FSI->FSI_ASSUNT,M->FTJ_DATA)[1]))
			Endif

			FSI->FSI_FILIAL	:= xFilial("FSI")     
			FSI->FSI_REFER	:= M->FTJ_REFER
			FSI->FSI_CODDOC	:= M->FTJ_CODIGO
			FSI->FSI_CONTRA	:= FSB->FSB_CONTRA
			FSI->FSI_CODCLI	:= FSB->FSB_CODCLI
			FSI->FSI_LOJA	:= FSB->FSB_LOJA
			FSI->FSI_DATA	:= M->FTJ_DATA
			FSI->FSI_DATDIG	:= M->FTJ_DATDIG
			FSI->FSI_TIMEK	:= M->FTJ_TIMEK
			FSI->FSI_STATUS	:= "1"
			FSI->FSI_SALDO	:= FSI->FSI_QUANT
			FSI->FSI_FFATU	:= "2"
			FSI->FSI_IDIORI	:= FSB->FSB_LINGUA
			FSI->FSI_APPRIM	:= "2"

			// Trata campos MEMO virtuais   

			aEval( aMemosGGav, { | _aCpos | ;
					       			cCodMemo := _aCpos[1], ;
					       			cCodMemo := If(!empty(&("FSI->"+cCodMemo)),cCodMemo,Nil), ;
										MSMM( IIf( nOpc != 3 .And. cCodMemo != NIL, &("FSI->"+cCodMemo) , Nil ), ;
												TamSx3( _aCpos[2])[1] ,, ;
												aColsLoc[nLoop1][GdFieldPos(_aCpos[2],aHeadLoc)], ;
												1,,,"FSI",_aCpos[1],_aCpos[3]) } )
			
		Else

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Deleta o regitro individual (linha). Apenas ALTERACAO        ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ				
			If ! lIncALt

                nIntRec := Recno()  // Integracao no sistems Sisjuri
				GavDelApo('FSI',FSI->(Recno()),.T.)

			EndIf
			
		EndIf

		FSI->( Msunlock() )

        nIntRec := FSI->(Recno())
		
		If !aColsLoc[nLoop1][_LINEDELETE] // Linha não deletada, armazena recno para retorno
		
			aAdd(aRecsRet,FSI->(Recno()))
			
            If aColsLoc[nLoop1][_NROREC] = 0
				cIntInAlEx = "In"  // incluir no Sisjuri/BCS
            else
				cIntInAlEx = "Al"  // alterar no Sisjuri/BCS            
            Endif
		else
				cIntInAlEx = "Ex"  // excluir no Sisjuri/BCS            
        Endif

		aAdd(aIntRecs, { nIntRec, cIntInAlEx } )

	Next nLoop1
	
Else

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Deleta os registros                                          ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	aEval(aRecnosFSI, { | _aRec | GavDelApo("FSI",_aRec, .T.) } )

EndIf

// ---- Inicio de comandos na Integracao Protheus X Sisjuri/BCS
//
//		Adilson Soeiro 23/11/2008
//		Inclusão Integracao Web - atualização na integração no sistema Sisjuri/BCS
//		Condicao - nOpc=5 - Exclusao  do Grupo - aRecnosFSI - Todos os registros
//      		 - nOpc=4 - Alteracao do Grupo - aIntAllRec (Inclusao/Alteracao/Excluir)
//

		If lIntUpdateBCS

			If ! nOpc == 5 //Exclusao
				nIntX := len( aIntRecs )
				For nIntloop := 1 to nIntX
                    nIntRec    := aIntRecs[nIntloop][1]
                    cIntInAlEx := aIntRecs[nIntloop][2]
                    FSI->(DbGoTo(nIntRec))
                        
					cIntGrupo := FSI->FSI_REFER
					cIntSeq	  := FSI->FSI_CODDOC
					cIntIden  := FSI->FSI_MSIDEN

					cIntCodDesp	:= FSI->FSI_TIPOD	// Codigo de despesa (3X)
					nIntCodDesp := val(cIntCodDesp)
					cIntTIMEK	:= trim(FSI->FSI_TIMEK)
					cIntMOEDA	:= FSI->FSI_MOEDA	// Moeda da despesa
					nIntVALOR	:= FSI->FSI_SALDO * FSI->FSI_VLRUNIT  
					dIntDtApont	:= FSI->FSI_DATA
					cIntDtApont	:= subs( DTOS(FSI->FSI_DATA),1,4) + "-" + subs( DTOS(FSI->FSI_DATA),5,2)+ "-" + subs( DTOS(FSI->FSI_DATA),7,2)
					cIntCodCLI	:= FSI->FSI_CODCLI
					nIntCodCLI	:= val(cIntCodCLI)
					cIntCodCASO	:= FSI->FSI_ASSUNT
					nIntCodCASO	:= val(cIntCodCASO)
					nIntQTDE	:= FSI->FSI_SALDO
					cIntIDIOMA	:= FSI->FSI_IDIORI

//					dbSelectArea("FT2")
//					dbSetOrder(2)
//					dbseek( xFILIAL("FT2") + "FSG" + cIntCodDESP + " " + cIntIDIOMA )  // Filial + Entidade + Codigo

					cIntdescri	:= AllTrim(MSMM( FSI->FSI_CODRAT,,,,,,,,,"FTZ"))
                    dbselectArea("FSI")

                    Do case
                       case cIntInAlEx = "In" // Incluir
GAVWS1DESP( cIntdescri,cIntTIMEK,cIntGRUPO,cIntSeq,cIntIden,nIntCodDESP,cIntMoeda,nIntValor,cIntDtApont,nIntCodCLI,nIntCodCaso,nIntQTDE )
                            // executar BCS
                       case cIntInAlEx = "Al" // Alterar serao usados 2 methodos: Exluir e Inserir
GAVWS2DESP( cIntGRUPO,cIntSeq,cIntIden )
GAVWS1DESP( cIntdescri,cIntTIMEK,cIntGRUPO,cIntSeq,cIntIden,nIntCodDESP,cIntMoeda,nIntValor,cIntDtApont,nIntCodCLI,nIntCodCaso,nIntQTDE )
                            // executar BCS
                       case cIntInAlEx = "Ex" // Excluir
GAVWS2DESP( cIntGRUPO,cIntSeq,cIntIden )
                            // executar BCS
                    Endcase 
				Next nIntloop

    		Else
				nIntX := len(aRecnosFSI)
				For nIntloop := 1 to nIntX
                    nIntRec := aRecnosFSI[nIntloop]
					FSI->(DbGoTo(nIntRec))    
					cIntGrupo := FSI->FSI_REFER
					cIntSeq	  := FSI->FSI_CODDOC
					cIntIden  := FSI->FSI_MSIDEN

					GAVWS2DESP( cIntGRUPO,cIntSeq,cIntIden )
				Next nIntloop
    
			Endif
		Endif

// ---- Termino de comandos na Integracao Protheus X Sisjuri/BCS

FSI->(FkCommit())

Return aRecsRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM002Pesq³ Autor ³ Alexandre B. Silva    ³ Data ³ 03/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Pesquisa na tela de browse - necessário por causa do filtro ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³GVM002Pesq()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM002                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function GVM002Pesq(cAlias,nReg,nOpc)

Local nOrder := FTI->(IndexOrd())
Local nRecno

AxPesqui(cAlias,nReg,nOpc)     

if !lGestor

	nRecno := FTI->(Recno())
	FTI->(DbSetOrder(nOrder))
	Eval(bFiltro)
	FTI->(DbGoto(nRecno))
	
endif

Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM002LEG  | Autor ³ Alexandre B. Silva  ³ Data ³14/02/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibe uma legenda contendo as descricoes das cores dos     ³±±
±±³          ³ status dos apontamentos de despesas.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM002LEG()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM002                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM002LEG()

Local aLegenda := { 	{"BR_AMARELO_OCEAN", 	STR0025 },; //"Grupo em aberto."
						{"BR_AZUL_OCEAN", 	STR0026 },; //"Grupo encerrado."                        
						{"BR_VERDE_OCEAN", STR0040 },; // "Grupo Liberado para Faturamento"
						{"BR_VERMELHO_OCEAN", STR0055 },; // "Grupo Parcialmente Faturado"
						{"BR_PRETO_OCEAN",STR0041 } } // "Grupo Faturado"
								
BrwLegenda( STR0014, STR0013, aLegenda )	 //"Status de Apontamentos"###"Legenda"

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ LegenFSI   | Autor ³ Alexandre B. Silva  ³ Data ³17/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibe uma legenda contendo as descricoes das cores dos     ³±±
±±³          ³ status dos apontamentos de despesas.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LegenFSI()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM002                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LegenFSI

Local aLegenda := { 	{"PMSTASK4", 	STR0075 },; // "Liberado"
						{"PMSTASK1", 	STR0076 } } // "Em Pré-Fatura"
								
BrwLegenda( STR0014, STR0013, aLegenda )	 //"Status de Apontamentos"###"Legenda"

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM002TDoc | Autor ³ Alexandre B. Silva  ³ Data ³23/06/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Valida o tipo de documento informado pelo usuário          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM002TDoc(cTipoDesp,cTipoDoc)                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ X3_VALID do campo FTJ_TIPDOC                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM002TDoc(cTipoDesp,cTipoDoc)

Local lRet			:= .T.
Local cAlias		:= Alias()
Local aArea			:= BMKArea("FT8,FTU")
Local cCodUsu 		:= GAVIDUsu()
Local cCampo		:= If(cTipoDoc == "1",;
								"FTU_REQUIS", ;
								If(cTipoDoc == "2",;
									"FTU_VOUCHE",;
									If(cTipoDoc == "3",;
										"FTU_DOCFIS",;
										"")))
Local cMensagem	:= ""

FT8->(DbOrderNickName("FT8_TIPDES"))

If !(lRet := FT8->(DbSeek(xFilial("FT8")+cTipoDesp+cTipoDoc)))

	cMensagem := STR0018 // "O Tipo de Despesa especificado não aceita lançamentos deste Tipo de Documento"
		
Else

	FTU->(DbOrderNickName("FTU_DSPUSU"))
	If FTU->(DbSeek(xFilial("FTU")+cTipoDesp+cCodUsu))
	
		If !Empty(cCampo) .and. FTU->&cCampo == "2"
	
			cMensagem := STR0049 // "Usuário sem permissão para fazer apontamentos deste tipo de despesa/documento."
			lRet := .F.
			
		EndIf
		
	EndIf

EndIf

If !Empty(cMensagem)

	If lM002Auto
	
		AutoGRLog(" ")
		AutoGRLog(cMensagem)
		AutoGRLog(Replicate("-",80))

	Else
	
		MsgStop(cMensagem)
	
	EndIf

EndIf

BMKArea(aArea)
DbSelectArea(cAlias)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GVM002RecVºAutor  ³Fernando Salvatori  º Data ³ 27/06/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que recalcula os valores do sistema.                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GVM002                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM002RecVal

Local lRet 		:= .T.  									//Retorno da Funcao
Local nPosPerc 	:= GDFieldPos("FSI_PERCEN",aHeaderFSI)		//Posicao de percentual
Local nPosVlr 	:= GDFieldPos("FSI_VLRORI",aHeaderFSI)		//Posicao dos valores
Local nPosTipoD	:= GDFieldPos("FSI_TIPOD",aHeaderFSI)
Local nPosQuant	:= GDFieldPos("FSI_QUANT",aHeaderFSI)
Local nPosVUni	:= GDFieldPos("FSI_VLRUNI",aHeaderFSI)
Local nPosVTot	:= GDFieldPos("FSI_VLRTOT",aHeaderFSI)
Local nLoop    	:= 0										//Var Auxiliar
Local nLenCols 	:= Len( oGetFSI:aCols )						//Len do aCols
Local nDifValor	:= 0										//Var que acumula a diferenca dos valores
Local aDespVal	:= {}

//Local nPosAss	:= GDFieldPos("FSI_ASSUNT",aHeaderFSI)		//Posicao do assunto
//Local nPosAss	:= GDFieldPos("FSI_SJCASO",aHeaderFSI)		//Nova Posicao do assunto - campo integracao
Local nPosAss	:= iif( cSISJURI="1",;
                        GDFieldPos("FSI_SJCASO",aHeaderFSI),;
						GDFieldPos("FSI_ASSUNT",aHeaderFSI) )

//Local nPosCli	:= GDFieldPos("FSI_CODCLI",aHeaderFSI)
//Local nPosCli	:= GDFieldPos("FSI_SJCLIE",aHeaderFSI) // Nova posicao do codigo cliente - campo de integracao
Local nPosCli		:= iif( cSISJURI="1",;
						GDFieldPos("FSI_SJCLIE",aHeaderFSI),;
						GDFieldPos("FSI_CODCLI" ,aHeaderFSI) )
Local cBCS_TASSU:= ""


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Percorre todos os itens do sistema.                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
For nLoop := 1 to nLenCols

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe registro deletado.                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If !aTail( oGetFSI:aCols[nLoop] )

		oGetFSI:aCols[nLoop,nPosVlr] := NoRound(M->FTJ_VLCPAG * oGetFSI:aCols[nLoop,nPosPerc] / 100 , 2, @nDifValor)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso a diferenca seja maior que 1 centavo, arredonda         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		If nDifValor >= 0.01

			oGetFSI:aCols[nLoop,nPosVlr] += 0.01
			nDifValor -= 0.01

		EndIf
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Intergracao Protehus x Sisjuri 27/01/2009                    ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	//	alteracao na integracao PROTHEUS x SISJURI (27/01/2009)
	//	aDespVal	:= GavVluDesp(	oGetFSI:aCols[nLoop][nPosAss],oGetFSI:aCols[nLoop][nPosTipoD],;
	//								oGetFSI:aCols[nLoop][nPosVlr],M->FTJ_DATA,,M->FTJ_MOEDA,,M->FTJ_TIPDOC)

		If cSISJURI = "1"
		    cBCS_TCLIE := strzero( val(oGetFSI:aCols[nLoop][nPosCli]), TamSX3("FSI_CODCLI")[1] )
		    cKey = xFilial("SXB")+ cBCS_TCLIE + oGetFSI:aCols[nLoop,nPosAss]
			FSB->(DbOrderNickName("CASOBCS"))
		    FSB->(dbseek( cKey ))
		    cBCS_TASSU := FSB->FSB_CODIGO 
		    FSB->(dbsetorder(1))

			aDespVal	:= GavVluDesp(	cBCS_TASSU                    ,oGetFSI:aCols[nLoop][nPosTipoD],;
										oGetFSI:aCols[nLoop][nPosVlr],M->FTJ_DATA,,M->FTJ_MOEDA,,M->FTJ_TIPDOC)
		Else
			aDespVal	:= GavVluDesp(	oGetFSI:aCols[nLoop][nPosAss],oGetFSI:aCols[nLoop][nPosTipoD],;
										oGetFSI:aCols[nLoop][nPosVlr],M->FTJ_DATA,,M->FTJ_MOEDA,,M->FTJ_TIPDOC)
		Endif

		oGetFSI:aCols[nLoop][nPosVUni]	:= aDespVal[2]
		oGetFSI:aCols[nLoop][nPosQuant]	:= aDespVal[1]
		oGetFSI:aCols[nLoop][nPosVTot]	:= aDespVal[1] * aDespVal[2]

		// Atualiza valor unitario real
		If nLoop > Len(aVlRealFSI) // Linha nova
		
			aAdd(aVlRealFSI,aDespVal[3])
			aAdd(aMoedaFSI,aDespVal[4])
			
		Else
		
			aVlRealFSI[nLoop] := aDespVal[3]
			aMoedaFSI[nLoop]  := aDespVal[4]
			
		EndIf

	EndIf
	
Next nLoop

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GVM002RecPºAutor  ³Fernando Salvatori  º Data ³ 27/06/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Funcao que recalcula os percentuais do sistema.            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GVM002                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM002RecPer(cAssunto,cTipoD,nVlrOri,nLinhaAtu)

Local lRet 		:= .T.  //Retorno da Funcao

// Variaveis de controle de acols e aheader, para atender a execauto
Local aColsLoc	 := aClone(If(lM002Auto,aCols,oGetFSI:aCols))
Local aHeadLoc	 := aClone(If(lM002Auto,aHeader,oGetFSI:aHeader))

Local nPosPerc	 := GDFieldPos("FSI_PERCEN",aHeadLoc) // Posicao do percentual
Local nPosVlr 	 := GDFieldPos("FSI_VLRORI",aHeadLoc) // Posicao do valor original
Local nPosLoja	 := GDFieldPos("FSI_LOJA"  ,aHeadLoc) // Posicao da loja
Local nPosTipoD	 := GDFieldPos("FSI_TIPOD" ,aHeadLoc) // Posicao do tipo de despesa
Local nPosQuant	 := GDFieldPos("FSI_QUANT" ,aHeadLoc) // Posicao da quantidade
Local nPosVUni	 := GDFieldPos("FSI_VLRUNI",aHeadLoc) // Posicao do valor unitario
Local nPosVTot	 := GDFieldPos("FSI_VLRTOT",aHeadLoc) // Posicao do valor total
Local nLoop		 := 0
Local nLenCols	 := Len( aColsLoc )
Local nDifPerc	 := 0
Local aDespVal	 := {}
Local cBCS_TASSU := " "

//Local nPosAss	:= GDFieldPos("FSI_ASSUNT",aHeadLoc) // Posicao do assunto
//Local nPosAss	:= GDFieldPos("FSI_SJCASO",aHeadLoc) // Nova Posicao do assunto - campo de integracao  
Local nPosAss	:= iif( cSISJURI="1",;
                        GDFieldPos("FSI_SJCASO",aHeadLoc),;
						GDFieldPos("FSI_ASSUNT",aHeadLoc) )

//Local nPosCli	:= GDFieldPos("FSI_CODCLI",aHeadLoc) // Posicao do cliente
//Local nPosCli	:= GDFieldPos("FSI_SJCLIE",aHeadLoc) // Nova Posicao do cliente - campo de integracao
Local nPosCli	:= iif( cSISJURI="1",;
						GDFieldPos("FSI_SJCLIE",aHeadLoc),;
						GDFieldPos("FSI_CODCLI",aHeadLoc) )

DEFAULT cAssunto:= ' '
DEFAULT cTipoD	:= ' '
DEFAULT nVlrOri	:= 0.00
DEFAULT nLinhaAtu  := 0

For nLoop := 1 to nLenCols

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se existe registro deletado.                        ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
	If ! aTail( aColsLoc[nLoop] )

		aColsLoc[nLoop,nPosPerc] := NoRound( aColsLoc[nLoop,nPosVlr] / M->FTJ_VLCPAG * 100, 2, @nDifPerc)
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Caso a diferenca seja maior que 1 centavo, arredonda         ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		If nDifPerc >= 0.01
			aColsLoc[nLoop,nPosPerc] += 0.01
			nDifPerc -= 0.01
		EndIf

		If cSISJURI = "1"
		    cBCS_TCLIE := strzero( val(oGetFSI:aCols[nLoop][nPosCli]), TamSX3("FSI_CODCLI")[1] )
            cBCS_CASO  := oGetFSI:aCols[nLoop,nPosAss]
		    cKey = xFilial("SXB")+ cBCS_TCLIE + cBCS_CASO
			FSB->(DbOrderNickName("CASOBCS"))
		    FSB->(dbseek( cKey ))
		    cBCS_TASSU := FSB->FSB_CODIGO 
		    FSB->(dbsetorder(1))
		Endif

		If nLoop == nLinhaAtu

			aDespVal	:= GavVluDesp(	cAssunto,cTipoD,nVlrOri,M->FTJ_DATA,,M->FTJ_MOEDA,,M->FTJ_TIPDOC)
			
			If cSISJURI = "1"
				aColsLoc[nLoop][nPosAss]	:= cBCS_CASO
				aColsLoc[nLoop][nPosTipoD]	:= cTipoD
				aColsLoc[nLoop][nPosVlr]	:= nVlrOri

				If nPosCli > 0
					aColsLoc[nLoop][nPosCli]:= GavRecAssu(cAssunto,M->FTJ_DATA,'FSB_SJCLIE')[2]
				EndIf

				If nPosLoja > 0
					aColsLoc[nLoop][nPosLoja]:= GavRecAssu(cAssunto,M->FTJ_DATA,'FSB_LOJA')[2]
				EndIf

			Else
				aColsLoc[nLoop][nPosAss]	:= cAssunto
				aColsLoc[nLoop][nPosTipoD]	:= cTipoD
				aColsLoc[nLoop][nPosVlr]	:= nVlrOri

				If nPosCli > 0
					aColsLoc[nLoop][nPosCli]:= GavRecAssu(cAssunto,M->FTJ_DATA,'FSB_CODCLI')[2]
				EndIf

				If nPosLoja > 0
					aColsLoc[nLoop][nPosLoja]:= GavRecAssu(cAssunto,M->FTJ_DATA,'FSB_LOJA')[2]
				EndIf

			Endif			

		Else

//			aDespVal	:= GavVluDesp(	aColsLoc[nLoop][nPosAss],aColsLoc[nLoop][nPosTipoD],;
//											aColsLoc[nLoop][nPosVlr],M->FTJ_DATA,,M->FTJ_MOEDA,,M->FTJ_TIPDOC)

			aDespVal	:= GavVluDesp(	cBCS_TASSU,aColsLoc[nLoop][nPosTipoD],;
											aColsLoc[nLoop][nPosVlr],M->FTJ_DATA,,M->FTJ_MOEDA,,M->FTJ_TIPDOC)
		EndIf

									
		aColsLoc[nLoop][nPosVUni] := aDespVal[2]
		aColsLoc[nLoop][nPosQuant]:= aDespVal[1]
		aColsLoc[nLoop][nPosVTot] := aDespVal[1] * aDespVal[2]
		
		// Atualiza valor unitario real
		If nLoop > Len(aVlRealFSI) // Linha nova
			aAdd(aVlRealFSI,aDespVal[3])
			aAdd(aMoedaFSI,aDespVal[4])
		Else
			aVlRealFSI[nLoop] := aDespVal[3]
			aMoedaFSI[nLoop]  := aDespVal[4]
		EndIf
	EndIf

Next nLoop

// Atualiza valores do acols
If lM002Auto

	aCols := aClone(aColsLoc)
	
Else

	oGetFSI:aCols := aClone(aColsLoc)
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³quando utilizado a funcao aClone para atualizar o acols do objetoget(MSNEWETDADOS),³
	//³se faz necessarios replicar a atualizacao para o acols, pois o                     ³
	//³refresh nao ira atualizar.                                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If oGetFSI:cClassName == "MSNEWGETDADOS"
		aCols 		  := oGetFSI:aCols
	EndIf	
	
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM002Filt | Autor ³ Alexandre B. Silva  ³ Data ³04/10/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Monta filtro de tipos de documentos de despesa             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM002Filt(cTipoDesp)                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Filtro da consulta padrão FTO                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM002Filt(cTipoDesp)

Local cRet := ""

FT8->(DbOrderNickName("FT8_TIPDES"))

FT8->(DbSeek(xFilial("FT8")+cTipoDesp))

FT8->(DbEval( 	{ || cRet += FT8->FT8_TIPDOC }, Nil, ;
					{ || FT8->FT8_FILIAL +FT8->FT8_TIPDES == xFilial("FT8") + cTipoDesp }, Nil, Nil, .T. ) )

	
Return cRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM002CTP  | Autor ³ Adilson Gomes       ³ Data ³11/11/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para chamada da tela de inclusão do contas a pagar  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM002CTP(nRecFTJ)                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM002                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM002CTP(nRecFTJ, aParCPag, cRotOrig, aDadosComp)

Local aGetArea	:= GetArea()
Local aGetFTJ	:= FTJ->( GetArea() )
Local aDadSE2	:= {}
Local aParcelas := {}
Local cParcela	:= chr(asc(GetMV("MV_1DUP"))-1)
Local nTamParc	:= TamSX3("E1_PARCELA")[1]
Local nLoop		:= 0
Local cPrefixo 	:= GetNewPar('MV_GAVPRCP',' ')
Local cTipo		:= GetNewPar('MV_GAVTPCP',' ')

Private lMsErroAuto := .F.

DEFAULT cRotOrig 	:= "GAVM002"
DEFAULT aDadosComp 	:= {}
   
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o paramentro com o recno foi informada e posiciona no registro ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nRecFTJ != Nil .and. Type("nRecFTJ") == "N"
	FTJ->( dbGoto(nRecFTJ) )
EndIf

If !Empty(aParCPag[1]) // Tem condicao de pagamento

	aParcelas := Condicao(FTJ->FTJ_VLCPAG,aParCPag[1],,FTJ->FTJ_DATA)
	
Else

	aParcelas := { {aParCPag[2], FTJ->FTJ_VLCPAG} }
	
EndIf

For nLoop := 1 To Len(aParcelas)

	If Len(aParcelas) > 1
	
		cParcela := GavNumParc( cParcela )
		
	Else 
	
		cParcela := Space(nTamParc)
		
	EndIf

	aDadSE2 :=	{	{"E2_FILIAL"	,xFilial("SE2")	, NIL},;
			 			{"E2_PREFIXO"	,cPrefixo	, NIL},;
						{"E2_NUM"		,Left(FTJ->FTJ_NFISC,6)	, NIL},;
						{"E2_PARCELA"	,cParcela   , NIL},;
						{"E2_TIPO"		,cTipo      , NIL},;
						{"E2_NATUREZ"	,aParCPag[3]	, NIL},;
						{"E2_FORNECE"	,FTJ->FTJ_FORNEC	, NIL},;
						{"E2_LOJA"		,FTJ->FTJ_LOJA	, NIL},;
						{"E2_EMISSAO"	,FTJ->FTJ_DATA	, NIL},;
						{"E2_VENCTO"	,aParcelas[nLoop][1]		, NIL},;
						{"E2_VENCREA"	,DataValida(aParcelas[nLoop][1]), NIL },;
						{"E2_MOEDA"		,Val(FTJ->FTJ_MOEDA), NIL},;
						{"E2_VALOR"		,aParcelas[nLoop][2]	, NIL},;
						{"E2_ORIGEM"	,'GAVM002', NIL } }
	
	// Inclui dados complementares
	aEval(aDadosComp, { | _aDad | aAdd(aDadSE2,_aDad) } )

	lMsErroAuto := .F.
	
	MSExecAuto(	{ |a,b,c| FINA050(a,b,c) },aDadSE2,,3)
	
	If lMsErroAuto
	
		MostraErro()
		
	EndIf

Next nLoop

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualizacao da chave de busca na FTJ ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RecLock("FTJ", .F.)

FTJ->FTJ_CHAVE 	:= xFilial("SE2")+SE2->(E2_PREFIXO+E2_NUM+E2_TIPO+E2_FORNECE+E2_LOJA)
FTJ->FTJ_STATCP := "2" // Titulo no CP sem baixa
FTJ->FTJ_ROTCHV := '1' // Contas a pagar

FTJ->(MsUnLock())

RestArea( aGetFTJ )
RestArea( aGetArea )

Return Nil


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM002BxCP | Autor ³ Alexandre B. Silva  ³ Data ³21/03/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Efetua baixa do(s) títulos da despesa no Contas a Pagar    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM002BxCP()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM002                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GVM002BxCP(nRecnoFTJ,nOpcFTJ)

Local lRet			:= .T.
Local aArea			:= GetArea()
Local cQuery		:= ""
Local aTributos		:= {}
Local aStruSE2		:= SE2->(DbStruct())
Local nPosicao		:= 1
Local nTamanho		:= 0

Private lMsHelpAuto := .T. 
Private lMsErroAuto := .F. 
Private lc050Auto   := .T. // Indica que eh uma rotina automatica.

// Verifica se a área temporária já está aberta
If Select("TMPSE2") > 0

	TMPSE2->(DbCloseArea())
	
EndIf

cQuery := "Select E2_FILIAL, E2_PREFIXO, E2_NUM, E2_PARCELA, E2_TIPO, "
cQuery += "       E2_NATUREZ, E2_FORNECE, E2_LOJA, E2_EMISSAO, E2_VENCTO, E2_VALOR, E2_VLCRUZ "
cQuery += "  From " + RetSqlName("SE2") + " SE2 "
nTamanho := TamSX3("E2_FILIAL")[1]
cQuery += " Where SE2.E2_FILIAL = '" +SubStr(FTJ->FTJ_CHAVE,nPosicao,nTamanho) + "' "
nPosicao += nTamanho
nTamanho := TamSX3("E2_PREFIXO")[1]
cQuery += "   And SE2.E2_PREFIXO = '" + SubStr(FTJ->FTJ_CHAVE,nPosicao,nTamanho)+ "' "
nPosicao += nTamanho
nTamanho := TamSX3("E2_NUM")[1]
cQuery += "   And SE2.E2_NUM = '" + SubStr(FTJ->FTJ_CHAVE,nPosicao,nTamanho) + "' "
nPosicao += nTamanho
nTamanho := TamSX3("E2_TIPO")[1]
cQuery += "   And SE2.E2_TIPO = '" + SubStr(FTJ->FTJ_CHAVE,nPosicao,nTamanho) + "' "
cQuery += "   And SE2.E2_FORNECE = '" + FTJ->FTJ_FORNEC + "' "
cQuery += "   And SE2.E2_LOJA = '" + FTJ->FTJ_LOJA + "' "
cQuery += "   And SE2.D_E_L_E_T_ = ' ' "

cQuery := ChangeQuery(cQuery)

dbUseArea( .T., "TopConn", TCGenQry(,,cQuery),"TRBSE2", .F., .F. )

aEval(aStruSE2,{ | _Stru | If(_Stru[2] != "C",TcSetField("TRBSE2",_Stru[1],_Stru[2],_Stru[3],_Stru[4]),Nil) } )

TRBSE2->(DbGoTop())

While !TRBSE2->(Eof())

	// Cria o array para excluir o título do contas a pagar quando houver a exclusão da despesa
	aTitulos := {}
	
	//Baixa Titulos a Receber
	AADD(aTitulos , {"E2_PREFIXO"		,TRBSE2->E2_PREFIXO	,NIL})
	AADD(aTitulos , {"E2_NUM"			,TRBSE2->E2_NUM		,NIL})
	AADD(aTitulos , {"E2_TIPO"			,TRBSE2->E2_TIPO	,NIL})
	AADD(aTitulos , {"E2_NATUREZ"		,TRBSE2->E2_NATUREZ	,NIL})	
	AADD(aTitulos , {"E2_PARCELA"		,TRBSE2->E2_PARCELA	,NIL})
	AADD(aTitulos , {"E2_FORNECE"		,TRBSE2->E2_FORNECE	,NIL})
	AADD(aTitulos , {"E2_LOJA"			,TRBSE2->E2_LOJA	,NIL})
	AADD(aTitulos , {"E2_EMISSAO"		,TRBSE2->E2_EMISSAO	,Nil})
	AADD(aTitulos , {"E2_VENCTO"		,TRBSE2->E2_VENCTO	,Nil})
	AADD(aTitulos , {"E2_VALOR"			,TRBSE2->E2_VALOR	,Nil})
	AADD(aTitulos , {"E2_VLCRUZ"		,TRBSE2->E2_VLCRUZ	,Nil})
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Executa a Baixa do Titulo                                         ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	MSExecAuto({|x, y, z| FINA050(x, y, z)}, aTitulos, ,5)
	
	If  lMsErroAuto

		MostraErro()
	                 
	 	lRet := .F.
	 	
	EndIf

	TRBSE2->(DbSkip())

EndDo

TRBSE2->(DbCloseArea())

RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM002Calc | Autor ³ Alexandre B. Silva  ³ Data ³01/06/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Função para ações de gatilho dos campos:                   ³±±
±±³          ³ FTJ_MOEDA, FTJ_VLCPAG                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM002Calc()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM002                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM002Calc

Local cCampo 	:= ReadVar()
Local nValAux	:= 0.00

If !lM002Auto // Nao pode ser utilizada com execauto

	If cCampo == "M->FTJ_VLCPAG" .or. cCampo == "M->FTJ_MOEDA" // Tipo de despesa ou moeda
			
		// Recalcula GetDados
		GVM002RecVal()
	
	EndIf

	// Refresh dos objetos de tela
	oEncFTJ:Refresh()
	oGetFSI:Refresh()

EndIf

Return &(cCampo)  

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GVM002VTot ºAutor  ³Jose Lucas da Silva  º Data ³ 11/07/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Inicializa campo FSI_VLRTOT para as rotinas de visualizaçãoº±±
±±º          ³ do GAVM002 e GAVA030.º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAVM002                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM002VTot()
Local aArea 	:= GetArea()
Local nVlrTot 	:= 0

If !AtIsRotina("GAVA030")
     nVlrTot := IF(!INCLUI,FSI->FSI_SALDO * FSI->FSI_VLRUNI,0.00)
Else
		FTJ->(DbSetOrder(1))
		If FTJ->(DbSeek(xFilial("FTJ")+FSI->FSI_CODDOC)) 
			While FTJ->(!Eof()) .and. FTJ->FTJ_FILIAL == xFilial("FTJ") .and. FTJ->FTJ_CODIGO == FSI->FSI_CODDOC   			
				nVlrTot += FTJ->FTJ_VLCPAG
				FTJ->(DbSkip())
			End	
		Else
	     nVlrTot := IF(!INCLUI,FSI->FSI_SALDO * FSI->FSI_VLRUNI,0.00)	
		EndIf	
EndIf

RestArea(aArea)
Return(nVlrTot)	

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM002LP   | Autor ³ Alexandre B. Silva  ³ Data ³17/10/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para Lancamentos contabeis.						        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM002LP(nRecFTJ,nOpc)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM002                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function GVM002LP(nRecFTJ,nOpcFTJ)

Local nHdlPrv		:= 0
Local cLoteFat		:= ""
Local cArqFat		:= ""
Local nTotalCTB		:= 0.00
Local aFlagCTB		:= {}
Local lUsaFlag 		:= GetNewPar("MV_CTBFLAG",.F.) .And. CtbInUse() // Utiliza flag contabil
// Controle de lancamentos contabeis
Local lLancPad80	:= VerPadrao("980") // Inclusao por total
Local lLancPad81	:= VerPadrao("981") // Inclusao por itens
Local lLancPad84	:= VerPadrao("984") // Estorno por total
Local lLancPad85	:= VerPadrao("985") // Estorno por itens

Local cTpDocLP	:= GetNewPar("MV_GAVTDLP","")
// Variaveis para setagem em caso de rotina automatica
Local lSetAuto := .F.
Local lSetHelp := .F.

FTJ->(DbGoTo(nRecFTJ))

// Gera lancamentos contabeis online
If lOnLineLC .And. (lLancPad80 .Or. lLancPad81 .Or. lLancPad84 .Or. lLancPad85) .And. ;
	FTJ->FTJ_TIPDOC $ cTpDocLP

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³  Posiciona numero do lote para lancamentos do fatur. ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cLoteFat  := "008820" //If(SX5->(DbSeek(cFilial+"09FAT")),Trim(X5Descri()),"FAT ")

	If (nHdlPrv := HeadProva(cLoteFat,"GAVM002",Subs(cUsuario,7,6),@cArqFat)) <= 0

		HELP(" ",1,"HDLNAOGERA")

	ElseIf (nTotalCTB := GVM002LC( nRecFTJ, nOpcFTJ, nHdlPrv, cLoteFat,"GAVM002",lUsaFlag,aFlagCTB)) > 0
		
		// Setagem para rotina automatica - mesmo procedimento utilizado pelo FINA050
		If lM002Auto
		
			lSetAuto := _SetAutoMode(.F.)
			lSetHelp := HelpInDark(.F.)
			If Type('lMSHelpAuto') == 'L'
				lMSHelpAuto := !lMSHelpAuto
			EndIf						

		EndIf

		RodaProva(nHdlPrv,nTotalCTB)
		cA100Incl(cArqFat,nHdlPrv,3,cLoteFat,lMostraLC,lAglutLC,,,,aFlagCTB)

		// Setagem para rotina automatica - mesmo procedimento utilizado pelo FINA050
		If lM002Auto
		
			HelpInDark(lSetHelp)
			_SetAutoMode(lSetAuto)

			If Type('lMSHelpAuto') == 'L'
				lMSHelpAuto := !lMSHelpAuto
			EndIf						

		EndIf


	EndIf
	
EndIf

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM002LC   | Autor ³ Alexandre B. Silva  ³ Data ³18/09/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para Lancamentos contabeis.						        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM002LC(nRecFTJ,nOpc)                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM002                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM002LC(nRecFTJ, nOpcFTJ, nHdlPrv, cLoteFat,cRotina, lUsaFlag, aFlagCTB, dDtLanc)

Local aArea := BMKArea("FTJ","FSI")

// Controle de lancamentos contabeis
Local lLancPad80	:= VerPadrao("980") // Inclusao por total
Local lLancPad81	:= VerPadrao("981") // Inclusao por itens
Local lLancPad84	:= VerPadrao("984") // Estorno por total
Local lLancPad85	:= VerPadrao("985") // Estorno por itens

Local nTotalLC		:= 0.00
Local aRecsFSI		:= {}

DEFAULT lUsaFlag	:= .F.
DEFAULT aFlagCTB	:= {}
DEFAULT dDtLanc		:= dDataBase

FTJ->(DbGoTo(nRecFTJ))

FSI->(DbOrderNickName("FSI_CODDOC"))
FSI->(DbSeek(xFilial("FSI")+FTJ->FTJ_CODIGO))
FSI->(DbEval( { || aAdd(aRecsFSI, FSI->(Recno())) },;
					 Nil,;
					{ || FSI->FSI_FILIAL == xFilial("FSI") .And. FSI->FSI_CODDOC == FTJ->FTJ_CODIGO }, Nil, Nil, .T. ))

If nOpcFTJ != 5 // Inclusao ou alteração

	If lLancPad80
	
		nTotalLC += DetProva(nHdlPrv,"980",cRotina,cLoteFat)
		
	EndIf
	
	If lLancPad81
	
		aEval(aRecsFSI, { | _nRec | ;
								FSI->(DbGoTo(_nRec)),;
								nTotalLC += DetProva(nHdlPrv,"981",cRotina,cLoteFat) } )

	EndIf
	
	If lUsaFlag

		If lLancPad80

			aAdd(aFlagCTB,{"FTJ_DTLANC",dDtLanc,"FTJ",FTJ->(Recno()),0,0,0})
			
		EndIf

		If lLancPad81

			aEval(aRecsFSI, { | _nRec | aAdd(aFlagCTB,{"FSI_DTLANC",dDtLanc,"FSI",_nRec,0,0,0}) } )
			
		EndIf

	Else

		If lLancPad80

			FTJ->(RecLock("FTJ",.F.))
			FTJ->FTJ_DTLANC := dDtLanc
			FTJ->(MsUnlock())
			
		EndIf
		
		If lLancPad81

			aEval(aRecsFSI, { | _nRec | ;
									FSI->(DbGoTo(_nRec)),;
									FSI->(RecLock("FSI",.F.)),;
									FSI->FSI_DTLANC := dDtLanc,;
									FSI->(MsUnlock()) } )
									
		EndIf

	EndIf

Else // nOpcFTJ != 5

	If lLancPad84
	
		nTotalLC += DetProva(nHdlPrv,"984",cRotina,cLoteFat)

	EndIf
	
	If lLancPad85
	
		FSI->(DbOrderNickName("FSI_CODDOC"))
		FSI->(DbSeek(xFilial("FSI")+FTJ->FTJ_CODIGO))
		FSI->(DbEval( { || nTotalLC += DetProva(nHdlPrv,"985",cRotina,cLoteFat) }, Nil,;
							{ || FSI->FSI_FILIAL == xFilial("FSI") .And. FSI->FSI_CODDOC == FTJ->FTJ_CODIGO }, Nil, Nil, .T. ))
	
	EndIf
	
	If lUsaFlag

		If lLancPad84

			aAdd(aFlagCTB,{"FTJ_DTLANC",ctod(" "),"FTJ",FTJ->(Recno()),0,0,0})
			
		EndIf

		If lLancPad85

			aEval(aRecsFSI, { | _nRec | aAdd(aFlagCTB,{"FSI_DTLANC",ctod(" "),"FSI",_nRec,0,0,0}) } )
			
		EndIf

	Else

		If lLancPad84

			FTJ->(RecLock("FTJ",.F.))
			FTJ->FTJ_DTLANC := ctod(" ")
			FTJ->(MsUnlock())
			
		EndIf
		
		If lLancPad85

			aEval(aRecsFSI, { | _nRec | ;
									FSI->(DbGoTo(_nRec)),;
									FSI->(RecLock("FSI",.F.)),;
									FSI->FSI_DTLANC := ctod(" "),;
									FSI->(MsUnlock()) } )
									
		EndIf
		
	EndIf // lUsaFlag
	
EndIf //nOpcFTJ == 3

BMKArea(aArea)

Return nTotalLC

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM002F3A  | Autor ³ Alexandre B. Silva  ³ Data ³17/10/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Filtro para consulta padrao FSBFSI						        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM002F3A()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SXB                                                        ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM002F3A()

Local cRet := '@#"1"=="1"@#'

If !Empty(cCliDesp)

	cRet := '@#FSB->FSB_CODCLI == "' + cCliDesp + '" .And. FSB->FSB_LOJA == "' + cLojaDesp + '"@#'
	
EndIf

Return cRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ LegenRat   | Autor ³ Alexandre B. Silva  ³ Data ³17/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibe uma legenda contendo as descricoes das cores dos     ³±±
±±³          ³ status dos apontamentos de despesas.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ LegenFSI()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM002                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function LegenRat

Local aLegenda := { 	{"PMSTASK4", STR0097	 },; // "Original"
						{"PMSTASK1", STR0098 } } // "Rateado"
								
BrwLegenda( STR0099, STR0013, aLegenda )	 // "Status de Rateio"

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ VerRateio  | Autor ³ Alexandre B. Silva  ³ Data ³17/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Apresenta os rateios de um apontamentos                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ VerRateio(oGet)                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM002                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static function VerRateio(oGet,aRecnos)

Local oPanel
Local oGetRat
Local aHeadRat 	:= aClone(ApBuildHeader("FSI"))
Local aColsRat 	:= {}
Local aArea		:= GetArea()
Local cChave 	:= ''

FSI->(DbGoTo(aRecnos[oGet:nAt]))
cChave := xFilial('FSI')+FSI->FSI_MSIDEN

aColsRat := GAVMACOLS("FSI",aHeadRat,2,'FSI_IDPAI',cChave,{ || xFilial('FSI')+FSI->FSI_IDPAI == cChave } )[1]

If Len(aColsRat) > 0

	DEFINE MSDIALOG oPanel TITLE STR0100 FROM 400,10 TO 600,800 of oMainWnd PIXEL // "Rateio da Despesa"
	
	oGetRat := MsNewGetDados():New( 1, 1, 1, 316, 0, "AllWaysTrue", "AllWaysTrue", , , ,9999 ;
																	, , , ,oPanel,aHeadRat,aColsRat)
																	
	AlignObject(oPanel,{oGetRat:oBrowse},1,1,{100})
	
	ACTIVATE MSDIALOG oPanel ON INIT EnchoiceBar(oPanel,{ || oPanel:End()},{ || oPanel:End()}) CENTERED
	
Else

	MsgStop(STR0101) // "Este apontamento não possui rateios."
	
EndIf

RestArea(aArea)

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ PergCPag   | Autor ³ Alexandre B. Silva  ³ Data ³17/08/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Entrada dos parametros para o Contas a Pagar               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ PergCPag(nOpc,aParCPag)                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM002                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PergCPag(nOpc,aParCPag,aDadosComp)

Local lRet 		:= .T.
Local cPerg 	:= 'GVM02C'
Local cMensagem := ''
Local cTipoTit	:= GetMV('MV_GAVTPCP',,'NF')
Local cPrefTit	:= GetMV('MV_GAVPRCP',,' ')
Local aDadosPe 	:= {}
Local lGVM002CP := ExistBlock("GVM002CP")

DEFAULT aDadosComp := {}

If nOpc == 3 .And. M->FTJ_TIPDOC == _cTpCodFis

	If (lRet := Pergunte(cPerg,.T.))
	
		aParCPag[1] := mv_par01
		aParCPag[2] := mv_par02
		aParCPag[3] := mv_par03

	EndIf
	
	If lRet

		Do Case

			Case Empty(aParCPag[1]) .And. Empty(aParCPag[2])
			
				cMensagem := STR0102 // "Informe a condição de pagamento ou a data de vencimento do título."
				
			Case Empty(aParCPag[3])
			
				cMensagem := STR0103 // "Informe a natureza do título."
				
			Case !Empty(aParCPag[2]) .And. aParCPag[2] < M->FTJ_DATA
			
				cMensagem := STR0104 // "A Data de Vencimento não pode ser inferior à Data da Despesa."
			
			Case !SX5->(DbSeek(cFilial+"05"+cTipoTit))
				
				cMensagem := STR0105 // "O Tipo de Titulo cadastrado no parâmetro MV_GAVTPCP não é válido."
				
			OtherWise
			
				If GavQtdCpo(	'SE2',;
									'E2_PREFIXO+E2_NUM+E2_FORNECE+E2_LOJA+E2_TIPO',;
									cPrefTit+Left(M->FTJ_NFISC,6)+M->FTJ_FORNEC+M->FTJ_LOJA+cTipoTit ) > 0
									
					cMensagem := STR0106 // "Já existe Título com esta numeração no Contas a Pagar."
					
				EndIf

		EndCase
		
		If Empty(cMensagem) .And. lGVM002CP .And. ValType(aDadosPE := ExecBlock("GVM002CP",.F.,.F.)) == "A"
		
			aDadosComp := aClone(aDadosPE)
		
		EndIf

	EndIf
	
EndIf

If lRet .And. !Empty(cMensagem)

	MsgStop(cMensagem)
	lRet := .F.
	
EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MenuDef   ºAutor  ³Cleiton A Souza     º Data ³ 31/10/2006  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Função utilizada para que seja possível                    º±±
±±º          ³ identificar o menu funcional                               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAVM002                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/   
Static Function MenuDef()

Local lGestor := VerSenha(134)
Local aRotina := 	{ 	{ STR0002, "GVM002Pesq",  0, 1, 0 },; // "Pesquisar"
								{ STR0003, "GVM002Man",   0, 2, 0 },; // "Visualizar"
								{ STR0004, "GVM002Man",   0, 3, 0 },; // "Incluir"
								{ STR0005, "GVM002Man",   0, 4, 0 },; // "Alterar"
								{ STR0006, "GVM002Man",   0, 5, 0 },; // "Excluir"                                             
								{ STR0032, "GVM002Ence",  0, 8, 0 },; // "E&ncerrar"
								{ STR0035, "GVM002Reab",  0, 8, 0 }}  // "Reabrir"       
							
// Se o usuário for gestor de despesas, libera botão de faturamento
If lGestor

	aAdd(aRotina,{STR0042, "GVM002Fatu", 0, 8, 0 }) // "Faturamento"
	aAdd(aRotina,{STR0067, "GVM002FatL", 0, 8, 0, .F. }) // "Fa&tur. em lote"
	
EndIf
						
// Acrescenta botão de legenda
aAdd(aRotina,{ STR0013, "GVM002Leg",   0 ,   8, 0, .F. })  	// "Legenda"						

Return aRotina						


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GavDesab   | Autor ³ Adriano da Silva    ³ Data ³10/12/2008³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica a data limite do campo FTJ_DATA   		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GAVDesab()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SIGAGAV                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function GAVDesab()

Local aArea		:= GetArea()
Local aAreaFSB	:= FSB->(GetArea())
Local nX 		:= 0
Local lRet		:= .T.

If Len(oGetFSI:aCols) > 0
	
	For nX := 1 To Len(oGetFSI:aCols)
				
		FSB->(DbOrderNickName('FSB_CODIGO'))
		If FSB->(DbSeek(xFilial('FSB')+oGetFSI:aCols[nX][1]))
		
			If M->FTJ_DATA < FSB->FSB_DLIMAP 	
	        	MsgStop(STR0019)
	        	lRet := .F.
	         EndiF	
	         
		Endif
		    
    Next

Endif

RestArea( aAreaFSB )
RestArea( aArea )

Return( lRet )


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GVM002CHG ³ Autor ³ Adilson Soeiro        ³ Data ³ 23/01/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa para Tipo de Tratamento da variavel de memoria    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³ GVM002CHG (Change - Altere com o devido tratamento         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
FUNCTION GVM002CHG(cVARMem,ntam,nCodTratam)
//Local aArea			:= GetArea()
DEFAULT nCodTratam	:= 1
DEFAULT ntam		:= 3

// Tratamento 1 - Definido para ter a formatacao de um nro - tipo "char" acrescentando zeros a esquerda.
// Tratamento 2
// Tratamento n

Do Case
	Case nCodTratam  = 1
        cVARMem := strzero( val(cVARMem), ntam ) 
Endcase

//restArea( aArea )
return .T.


// Cliente Cliente Cliente Cliente Cliente Cliente Cliente Cliente Cliente -inicio
// Cliente Cliente Cliente Cliente Cliente Cliente Cliente Cliente Cliente

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PesqClieBCS³ Autor ³ Adilson Soeiro       ³ Data ³ 23/01/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Programa para uso de pesquisa/Consulta Padrao               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³PESQClieBCS                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PesqClieBCS()
Local oDlg
Local oTopPanel
Local oMainPanel
Local oBtnPanel1
Local oOrdem
Local oBtn1
Local oBtn2
Local oBrowse
Local cOrd    := ""
Local cSeek   := Space(30)
Local aOrdem  := { "Cod. Cliente","Nome do Cliente"}  //"Cod. Cliente","Nome Cliente"
Local aBrowse := {}
Local aBrowBkp:= {}
Local nSeek := 0
Local ni
Local nPos 
Local nTam
Local nOrdem := 1
Local lExport := .F.
Local aArea	:= GetArea()
Local cRet := space(06)
Local lRet := .F.
Local cKeySA1

/*
DEFAULT nInit := 1
nSeek  := nInit
For ni := 1 To Len(aEmpr[1]) 
	If aScan( aBrowse, {|x| x[1] == Subs(aEmpr[2][ni],1,At("/",aEmpr[2][ni])-1) } ) == 0
		Aadd(aBrowse,{Subs(aEmpr[2][ni],1,At("/",aEmpr[2][ni])-1), Subs(aEmpr[1][ni],1,At(" / ",aEmpr[1][ni]))})
	EndIf
Next
*/


//Fazer While de toda a tabela SA1 carregando o vetor aBrowse

dbselectArea("SA1")
dbsetorder(1)  
dbSeek(xFilial("SA1"))
cFil := xFILIAL("SA1")

While cFil == SA1->A1_FILIAL .and. SA1->(!eof())
	Aadd(aBrowse,{ SA1->A1_COD, SA1->A1_LOJA, SUBSTR(SA1->A1_NOME,1,40)} )
    dbskip()
enddo
         
aBrowBkp := aClone( aBrowse )

if len(aBrowse) > 1

	DEFINE MSDIALOG oDlg FROM 00,00 TO 390,515 TITLE "CLIENTES" PIXEL              //"Empresa/Filial"

	oDlg:SetMinimumSize(515,390)

	@00,00 MSPANEL oTopPanel SIZE 250,33

	oTopPanel:Align := CONTROL_ALIGN_TOP

	@00,00 MSPANEL oMainPanel SIZE 250,39

	oMainPanel:Align := CONTROL_ALIGN_ALLCLIENT

	@00,00 MSPANEL oBtnPanel1 SIZE 250,15

	oBtnPanel1:Align := CONTROL_ALIGN_BOTTOM

	@03,03 COMBOBOX oOrdem VAR cOrd ITEMS aOrdem SIZE 210,36 PIXEL OF oTopPanel ;
ON CHANGE (nOrdem := oOrdem:nAt,Iif(nOrdem == 1, aBrowse := Asort(aBrowse,,,{|x,y| x[1]+x[2] < y[1]+y[2]}), ( aBrowse := Asort(aBrowse,,,{|x,y| AllTrim(x[3]) < AllTrim(y[3])})  )),;
oBrowse:Refresh(),cSeek := Space(30),oSeek:Refresh())

// <Tail->  < AllTrim(y[2])}) , nOrdem++ ) ),;

@17,03 MSGET oSeek VAR cSeek SIZE 210,10 PIXEL OF oTopPanel

//  comandos sem uso ...
//  oSeek:bLostFocus := {|| If(!Empty(cSeek),(nPos := Ascan(aBrowse,{|x| x[nOrdem]+x[nOrdem+1] = Trim(cSeek) } ),;
//  If(nPos > 0,oBrowse:nAt := nPos,),oBrowse:Refresh()),)}

	@03,215 BUTTON "Pesquisar" SIZE 40,11 PIXEL OF oTopPanel ;			//"Pesquisar"
ACTION aSeekClieLike(cSeek,@nOrdem,@nPos,@oBrowse,aBrowse,aBrowBkp,@oOrdem)

	@00,00 LISTBOX oBrowse FIELDS HEADER "Cod. Cliente","Loja","Nome Cliente" PIXEL SIZE 200,200  //"Empresa"###"Nome Empresa"

	oBrowse:SetArray(aBrowse)

	oBrowse:bLine := {|| {aBrowse[oBrowse:nAt][1],aBrowse[oBrowse:nAt][2],aBrowse[oBrowse:nAt][3]}}

	oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

	oBrowse:bLDblClick := {|| lExport := .T.,nSeek := oBrowse:nAt,oDlg:End()}

//	oBrowse:nAt := 1//Ascan(aBrowse,{|x| x[1]+x[2] == aEmpr[2][nInit]})

	If oBrowse:nAt == 0
	   oBrowse:nAt := 1
	EndIf

	DEFINE SBUTTON oBtn1 FROM 02,02 TYPE 1 ENABLE OF oBtnPanel1 ONSTOP "Ok - <Ctrl-O>" ;                //"Ok - <Ctrl-O>"
ACTION (lExport := .T.,nSeek := oBrowse:nAt,oDlg:End())

	oBtn1:lAutDisable := .F.

	DEFINE SBUTTON oBtn2 FROM 02,32 TYPE 2 ENABLE OF oBtnPanel1 ONSTOP "Cancelar - <Ctrl-X>" ;     //"Cancelar - <Ctrl-X>"
ACTION oDlg:End()

	ACTIVATE MSDIALOG oDlg CENTER ON INIT (SetKey(15,oBtn1:bAction),SetKey(24,oBtn2:bAction),;
oDlg:bSet15 := oBtn1:bAction,oDlg:bSet24 := oBtn2:bAction)

Endif

// o retorno deverah ser sempre logico, retirado as linhas abaixo ...
// If nSeek > 0
// 	  Return aBrowse[nSeek][1]
// EndIf

If  nSeek > 0
	nTam := TamSX3("A1_COD")[1]
	cKEY := aBrowse[nSeek][1]+aBrowse[nSeek][2]
	cRet := cKEY
	cKEY := xFilial("SA1") + cKEY

	//Posiciono o SA1 somente para garantir a existencia do registro...
	DbselectArea("SA1")
	Dbsetorder(1)
	If dbseek(cKEY)
	    lRet := .T.
    Endif
endif


// Return .T.
//RestArea(aArea)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ Ä ÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³aSeekClieLike³ Autor ³ Adilson Soeiro       ³ Data ³ 23/01/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ  ÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Programa para uso de pesquisa/Consulta Padrao                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³aSeekClieLike                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function aSeekClieLike(cSeek,nOrdem,nPos,oBrowse,aBrowse,aBrowBkp,oOrdem)
Local   nI   := 0 
Local   aAux := ''                                                 

// esta opcao esta abaixo, quando o cSeek for vazio. Se estiver desligado havera multiplas pesquisas seletivas
If .T.
	aBrowse := aClone( aBrowBkp )
	oBrowse:nAt := 1
	nPos        := 1
Endif

If	!Empty(cSeek)
	if	nOrdem == 1 

		nPos := Ascan(aBrowse,{|x|  Upper(Trim(cSeek)) $ Upper(x[nOrdem])})
		If nPos > 0
			oBrowse:nAt := nPos
		Endif	

	Else
		nOrdem := 2  
		aAux   := aClone( aBrowse )
		
        Asort( aAux,,,{|x,y| iif( Upper(Trim(cSeek)) $ Upper(x[3]),"1"+x[3],"2"+x[3]) < iif( Upper(Trim(cSeek)) $ Upper(y[3]),"1"+y[3],"2"+y[3]) } )

		aBrowse := {}

		For nI := 1 To Len( aAux )
	        If Upper(Trim(cSeek)) $ Upper( aAux[nI][3] )
	           aAdd( aBrowse, aAux[nI] )
	        Else                  
	           Exit
            EndIf
		Next
	
		oBrowse:nAt := 1
		nPos        := 1

	Endif	               	

//	nPos := Ascan(aBrowse,{|x|  Upper(Trim(cSeek)) $ Upper(x[nOrdem])})
//	If nPos > 0
//		oBrowse:nAt := nPos
//	Endif	

Else

	aBrowse := aClone( aBrowBkp )
	oBrowse:nAt := 1
	nPos        := 1
    oOrdem:nAt  := 1

Endif		

// Necessario redefinir estes dois comandos abaixo, antes do reflesh
oBrowse:SetArray(aBrowse)
oBrowse:bLine := {|| {aBrowse[oBrowse:nAt][1],aBrowse[oBrowse:nAt][2],aBrowse[oBrowse:nAt][3] }}

oBrowse:Refresh()

Return Nil

// Cliente Cliente Cliente Cliente Cliente Cliente Cliente Cliente Cliente -final
// Cliente Cliente Cliente Cliente Cliente Cliente Cliente Cliente Cliente


// Caso Caso Caso Caso Caso Caso Caso Caso Caso Caso Caso Caso Caso Caso -inicio
// Caso Caso Caso Caso Caso Caso Caso Caso Caso Caso Caso Caso Caso Caso 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PesqCasoBCS³ Autor ³ Adilson Soeiro       ³ Data ³ 23/01/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Programa para uso de pesquisa/Consulta Padrao               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³PESQCasoBCS                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PesqCasoBCS(cCodClie)
Local oDlg
Local oTopPanel
Local oMainPanel
Local oBtnPanel1
Local oOrdem
Local oBtn1
Local oBtn2
Local oBrowse
Local cOrd	:= ""
Local cSeek	:= Space(30)
Local aOrdem:= {"Caso","Descricao"}  // "Caso","Descricao"
// Local aOrdem := {"Caso","Descricao","Cod. Cliente","Nome Cliente"}  // "Caso","Descricao","Cliente","Razao Social"
Local aBrowse := {}
Local aBrowBkp:= {}
Local nSeek := 0
Local ni
Local nPos 
Local nTam
Local nOrdem:= 1
Local lExport:= .F.
Local aArea	:= GetArea()
Local cRet	:= space(06)
Local lRet	:= .F.
Local cKeySA1
Default cCodClie:= "F3SemDados"

/*
DEFAULT nInit := 1
nSeek  := nInit
For ni := 1 To Len(aEmpr[1]) 
	If aScan( aBrowse, {|x| x[1] == Subs(aEmpr[2][ni],1,At("/",aEmpr[2][ni])-1) } ) == 0
		Aadd(aBrowse,{Subs(aEmpr[2][ni],1,At("/",aEmpr[2][ni])-1), Subs(aEmpr[1][ni],1,At(" / ",aEmpr[1][ni]))})
	EndIf
Next
*/

//Fazer While de toda a tabela SA1 carregando o vetor aBrowse
dbselectArea("SA1")
dbsetorder(1)

dbselectArea("FSB")
FSB->(DbOrderNickName("CASOBCS"))
cKeyFSB := xFILIAL("FSB") + cCodClie
dbSeek( cKeyFSB )

//  permanece a ideia de haver a pesquisa de varias colunas da Gride
//	While FSB->FSB_FILIAL+FSB->FSB_CODCLI==cKeyFSB .and. FSB->(!eof())                                   		
//		cKeySA1 := FSB->FSB_CODCLI + FSB->FSB_LOJA 
//		dbselectArea("SA1")
//		dbseek( xFILIAL("SA1") + cKeySA1 )
//		Aadd(aBrowse, { FSB->FSB_SJCLIE, FSB->FSB_LOJA, subs(SA1->A1_NOME,1,30),FSB->FSB_SJCASO, SUBS(FSB->FSB_DESCRI,1,30) } )
//		dbSelectArea("FSB")
//		dbskip()
//	enddo

While FSB->FSB_FILIAL+FSB->FSB_CODCLI==cKeyFSB .and. FSB->(!eof())                                   		
	Aadd(aBrowse, { FSB->FSB_SJCASO, SUBS(FSB->FSB_DESCRI,1,45), FSB->FSB_CODCLI, FSB->FSB_LOJA } )
	dbskip()
enddo
         
aBrowBkp := aClone( aBrowse )

if len(aBrowse) > 1

	DEFINE MSDIALOG oDlg FROM 00,00 TO 390,515 TITLE "CASO" PIXEL  //"Empresa/Filial"

	oDlg:SetMinimumSize(515,390)

	@00,00 MSPANEL oTopPanel SIZE 250,33

	oTopPanel:Align := CONTROL_ALIGN_TOP

	@00,00 MSPANEL oMainPanel SIZE 250,39

	oMainPanel:Align := CONTROL_ALIGN_ALLCLIENT

	@00,00 MSPANEL oBtnPanel1 SIZE 250,15

	oBtnPanel1:Align := CONTROL_ALIGN_BOTTOM

	@03,03 COMBOBOX oOrdem VAR cOrd ITEMS aOrdem SIZE 210,36 PIXEL OF oTopPanel ON CHANGE (nOrdem := oOrdem:nAt, aOrdemCaso(@oSeek,@oBrowse,@aBrowse,nOrdem))

	@17,03 MSGET oSeek VAR cSeek SIZE 210,10 PIXEL OF oTopPanel

//  comandos sem uso ...
//  oSeek:bLostFocus := {|| If(!Empty(cSeek),(nPos := Ascan(aBrowse,{|x| x[nOrdem]+x[nOrdem+1] = Trim(cSeek) } ),;
//  If(nPos > 0,oBrowse:nAt := nPos,),oBrowse:Refresh()),)}

	@03,215 BUTTON "Pesquisar" SIZE 40,11 PIXEL OF oTopPanel ;                //"Pesquisar"
ACTION aSeekCasoLike(cSeek,@nOrdem,@nPos,@oBrowse,aBrowse,aBrowBkp,@oOrdem)

	@00,00 LISTBOX oBrowse FIELDS HEADER "Caso","Descricao","Cliente","Loja" PIXEL SIZE 200,200  //"Empresa"###"Nome Empresa"

	oBrowse:SetArray(aBrowse)

	oBrowse:bLine := {|| {aBrowse[oBrowse:nAt][1],aBrowse[oBrowse:nAt][2],aBrowse[oBrowse:nAt][3],aBrowse[oBrowse:nAt][4] }}

	oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

	oBrowse:bLDblClick := {|| lExport := .T.,nSeek := oBrowse:nAt,oDlg:End()}

//	oBrowse:nAt := 1//Ascan(aBrowse,{|x| x[1]+x[2] == aEmpr[2][nInit]})

	If oBrowse:nAt == 0
	   oBrowse:nAt := 1
	EndIf

	DEFINE SBUTTON oBtn1 FROM 02,02 TYPE 1 ENABLE OF oBtnPanel1 ONSTOP "Ok - <Ctrl-O>" ;       //"Ok - <Ctrl-O>"
ACTION (lExport := .T.,nSeek := oBrowse:nAt,oDlg:End())

	oBtn1:lAutDisable := .F.

	DEFINE SBUTTON oBtn2 FROM 02,32 TYPE 2 ENABLE OF oBtnPanel1 ONSTOP "Cancelar - <Ctrl-X>" ; //"Cancelar - <Ctrl-X>"
ACTION oDlg:End()

	ACTIVATE MSDIALOG oDlg CENTER ON INIT (SetKey(15,oBtn1:bAction),SetKey(24,oBtn2:bAction),;
oDlg:bSet15 := oBtn1:bAction,oDlg:bSet24 := oBtn2:bAction)

Endif

// o retorno deverah ser sempre logico, retirado as linhas abaixo ...
// If nSeek > 0
// 	  Return aBrowse[nSeek][1]
// EndIf

If  nSeek > 0
	cKEY := cCodClie + aBrowse[nSeek][1]
	cKEY := xFilial("FSB") + cKEY

	//Posiciono o registro na tabela FSB para garantir a existencia do registro...
	dbSelectArea("FSB")
    FSB->(dbOrderNickName("CASOBCS"))
	If dbseek(cKEY)
	    lRet := .T.
    Endif
endif


// Return .T.
//RestArea(aArea)

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ Ä ÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³aOrdemCaso   ³ Autor ³ Adilson Soeiro       ³ Data ³ 23/01/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ  ÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Programa para uso de pesquisa/Consulta Padrao                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³SchedPesqSM0                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function aOrdemCaso(oSeek,oBrowse,aBrowse,nOrdem)

if nOrdem ==1  // Codigo Caso - Localize pelo scan
//	aBrowse := Asort(aBrowse,,,{|x,y| AllTrim(x[1]) < AllTrim(y[1])})  
	cSeek   := space( tamSX3("FSI_SJCASO")[1])
Elseif nOrdem ==2  // Descricao do Caso - filtro
	aBrowse := Asort(aBrowse,,,{|x,y| AllTrim(x[2]) < AllTrim(y[2]) })  
	cSeek   := space(30)
Endif

oBrowse:Refresh()
oSeek:Refresh()
return Nil

//	comentario apenas da ideia inicial
//	Elseif	nOrdem ==3    // Cliente+Loja  - filtro
//		aBrowse := Asort(aBrowse,,,{|x,y| x[3]+x[4] < y[3]+y[4]})
//		cSeek   := space( tamSX3("FSI_SJCLIE")[1])
//	Elseif nOrdem ==4  // Nome do Cliente - filtro
//		aBrowse := Asort(aBrowse,,,{|x,y| AllTrim(x[5]) < AllTrim(y[5])})  
//		cSeek   := space(30)
//


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ Ä ÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³aSeekCasoLike³ Autor ³ Adilson Soeiro       ³ Data ³ 23/01/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ  ÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Programa para uso de pesquisa/Consulta Padrao                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³SchedPesqSM0                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function aSeekCasoLike(cSeek,nOrdem,nPos,oBrowse,aBrowse,aBrowBkp,oOrdem)
Local   nI   := 0 
Local   aAux := ''                                                 


// esta opcao esta abaixo, quando o cSeek for vazio. Se estiver desligado havera multiplas pesquisas seletivas
If .T.
	aBrowse := aClone( aBrowBkp )
	oBrowse:nAt := 1
	nPos        := 1
Endif


If	!Empty(cSeek)
	if	nOrdem == 1  // Por Caso
		nOrdem := 1 

		nPos := Ascan(aBrowse,{|x|  Upper(Trim(cSeek)) $ Upper(x[1])})
		If nPos > 0
			oBrowse:nAt := nPos
		Endif	

	Elseif nOrdem = 2   // Por Descricao do Caso
		nOrdem   := 2  
		aAux     := aClone( aBrowse )
		
        Asort( aAux,,,{|x,y| iif( Upper(Trim(cSeek)) $ Upper(x[2]),"1"+x[2],"2"+x[2]) < iif( Upper(Trim(cSeek)) $ Upper(y[2]),"1"+y[2],"2"+y[2]) } )

		aBrowse := {}

		For nI := 1 To Len( aAux )
	        If Upper(Trim(cSeek)) $ Upper( aAux[nI][2] )
	           aAdd( aBrowse, aAux[nI] )
	        Else                  
	           Exit
            EndIf
		Next
	
		oBrowse:nAt := 1
		nPos        := 1

/*/
    // apenas o comentario ficou para existir a ideia:
    // Na gride a pesquisa podera ocorrer pela informacao de cada coluna: Cliente, Loja, Nome do cliente, Caso, Descricao
    
	Elseif nOrdem = 3   // Por Cliente - perdeu a utilidade (a selecao ocorre pelo codigo da empresa)
		nOrdem   := 3  
		aAux     := aClone( aBrowse )
		
        Asort( aAux,,,{|x,y| iif( Upper(Trim(cSeek)) $ Upper(x[1]),"1"+x[1],"2"+x[1]) < iif( Upper(Trim(cSeek)) $ Upper(y[1]),"1"+y[1],"2"+y[1]) } )

		aBrowse := {}

		For nI := 1 To Len( aAux )
	        If Upper(Trim(cSeek)) $ Upper( aAux[nI][1] )
	           aAdd( aBrowse, aAux[nI] )
	        Else                  
	           Exit
            EndIf
		Next
	
		oBrowse:nAt := 1
		nPos        := 1

	Elseif nOrdem = 4  // Por Nome do Cliente - perdeu a utilidade (a selecao ocorre pelo codigo da empresa)
		nOrdem   := 4  
		aAux     := aClone( aBrowse )
		
        Asort( aAux,,,{|x,y| iif( Upper(Trim(cSeek)) $ Upper(x[3]),"1"+x[3],"2"+x[3]) < iif( Upper(Trim(cSeek)) $ Upper(y[3]),"1"+y[3],"2"+y[3]) } )

		aBrowse := {}

		For nI := 1 To Len( aAux )
	        If Upper(Trim(cSeek)) $ Upper( aAux[nI][3] )
	           aAdd( aBrowse, aAux[nI] )
	        Else                  
	           Exit
            EndIf
		Next
	
		oBrowse:nAt := 1
		nPos        := 1
/*/

	Endif	               	

//	nPos := Ascan(aBrowse,{|x|  Upper(Trim(cSeek)) $ Upper(x[nOrdem])})
//	If nPos > 0
//		oBrowse:nAt := nPos
//	Endif	

Else

	aBrowse := aClone( aBrowBkp )
	oBrowse:nAt := 1
	nPos        := 1
    oOrdem:nAt  := 1
Endif		

// Necessario redefinir estes dois comandos abaixo, antes do reflesh
oBrowse:SetArray(aBrowse)
oBrowse:bLine := {|| {aBrowse[oBrowse:nAt][1],aBrowse[oBrowse:nAt][2],aBrowse[oBrowse:nAt][3],aBrowse[oBrowse:nAt][4] }}

oBrowse:Refresh()

Return Nil

// Caso Caso Caso Caso Caso Caso Caso Caso Caso Caso Caso Caso Caso Caso -final
// Caso Caso Caso Caso Caso Caso Caso Caso Caso Caso Caso Caso Caso Caso 


// Timekeeper Timekeeper Timekeeper Timekeeper Timekeeper Timekeeper Timekeeper -inicio
// Timekeeper Timekeeper Timekeeper Timekeeper Timekeeper Timekeeper Timekeeper

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PesqTmkpBCS³ Autor ³ Adilson Soeiro       ³ Data ³ 23/01/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Programa para uso de pesquisa/Consulta Padrao               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³PESQCasoBCS                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PesqTmkpBCS()
Local oDlg
Local oTopPanel
Local oMainPanel
Local oBtnPanel1
Local oOrdem
Local oBtn1
Local oBtn2
Local oBrowse
Local cOrd    := ""
Local cSeek   := Space(30)
Local aOrdem  := { "Codigo Timekeeper","Nome do Timekeeper" } //"Timekeeper","Nome do Timekeeper"
Local aBrowse := {}
Local aBrowBkp:= {}
Local nSeek := 0
Local ni
Local nPos 
Local nTam
Local nOrdem := 1
Local lExport := .F.
Local aArea	:= GetArea()
Local cRet := space(06)
Local lRet := .F.
Local cKeySA1

/*
DEFAULT nInit := 1
nSeek  := nInit
For ni := 1 To Len(aEmpr[1]) 
	If aScan( aBrowse, {|x| x[1] == Subs(aEmpr[2][ni],1,At("/",aEmpr[2][ni])-1) } ) == 0
		Aadd(aBrowse,{Subs(aEmpr[2][ni],1,At("/",aEmpr[2][ni])-1), Subs(aEmpr[1][ni],1,At(" / ",aEmpr[1][ni]))})
	EndIf
Next
*/

//Fazer While de toda a tabela SA1 carregando o vetor aBrowse

dbselectArea("FSA")
FSA->(DbSetOrder(1))
dbSeek( xFilial("FSA") )
cFil := xFILIAL("FSA")

While cFil == FSA->FSA_FILIAL .and. FSA->(!eof())
	Aadd(aBrowse, { FSA->FSA_CODIGO, SUBS(TRIM(FSA->FSA_NOME)+" "+ FSA->FSA_SOBREN,1,40), FSA->FSA_SIGLA, SUBS(FSA->FSA_APELID,1,15) } )
    dbskip()
enddo
         
aBrowBkp := aClone( aBrowse )

if len(aBrowse) > 1

	DEFINE MSDIALOG oDlg FROM 00,00 TO 390,515 TITLE "TIMEKEEPER" PIXEL              //"Empresa/Filial"

	oDlg:SetMinimumSize(515,390)

	@00,00 MSPANEL oTopPanel SIZE 250,33

	oTopPanel:Align := CONTROL_ALIGN_TOP

	@00,00 MSPANEL oMainPanel SIZE 250,39

	oMainPanel:Align := CONTROL_ALIGN_ALLCLIENT

	@00,00 MSPANEL oBtnPanel1 SIZE 250,15

	oBtnPanel1:Align := CONTROL_ALIGN_BOTTOM

	@03,03 COMBOBOX oOrdem VAR cOrd ITEMS aOrdem SIZE 210,36 PIXEL OF oTopPanel ;
ON CHANGE (nOrdem := oOrdem:nAt,Iif(nOrdem == 1, aBrowse := Asort(aBrowse,,,{|x,y| x[1] < y[1] }), ( aBrowse := Asort(aBrowse,,,{|x,y| AllTrim(x[2]) < AllTrim(y[2])})  )),;
oBrowse:Refresh(),cSeek := Space(30),oSeek:Refresh())

// <Tail->  < AllTrim(y[2])}) , nOrdem++ ) ),;

@17,03 MSGET oSeek VAR cSeek SIZE 210,10 PIXEL OF oTopPanel

//  comandos sem uso ...
//  oSeek:bLostFocus := {|| If(!Empty(cSeek),(nPos := Ascan(aBrowse,{|x| x[nOrdem]+x[nOrdem+1] = Trim(cSeek) } ),;
//  If(nPos > 0,oBrowse:nAt := nPos,),oBrowse:Refresh()),)}

	@03,215 BUTTON "Pesquisar" SIZE 40,11 PIXEL OF oTopPanel ;                //"Pesquisar"
ACTION aSeekTmkpLike(cSeek,@nOrdem,@nPos,@oBrowse,aBrowse,aBrowBkp,@oOrdem)

	@00,00 LISTBOX oBrowse FIELDS HEADER "Timekeeper","Nome do Timekeeper","Apelido","Sigla" PIXEL SIZE 200,200  //"Empresa"###"Nome Empresa"

	oBrowse:SetArray(aBrowse)

	oBrowse:bLine := {|| {aBrowse[oBrowse:nAt][1],aBrowse[oBrowse:nAt][2],aBrowse[oBrowse:nAt][3],aBrowse[oBrowse:nAt][4] }}

	oBrowse:Align := CONTROL_ALIGN_ALLCLIENT

	oBrowse:bLDblClick := {|| lExport := .T.,nSeek := oBrowse:nAt,oDlg:End()}

//	oBrowse:nAt := 1//Ascan(aBrowse,{|x| x[1]+x[2] == aEmpr[2][nInit]})

	If oBrowse:nAt == 0
	   oBrowse:nAt := 1
	EndIf

	DEFINE SBUTTON oBtn1 FROM 02,02 TYPE 1 ENABLE OF oBtnPanel1 ONSTOP "Ok - <Ctrl-O>" ;                //"Ok - <Ctrl-O>"
ACTION (lExport := .T.,nSeek := oBrowse:nAt,oDlg:End())

	oBtn1:lAutDisable := .F.

	DEFINE SBUTTON oBtn2 FROM 02,32 TYPE 2 ENABLE OF oBtnPanel1 ONSTOP "Cancelar - <Ctrl-X>" ;     //"Cancelar - <Ctrl-X>"
ACTION oDlg:End()

	ACTIVATE MSDIALOG oDlg CENTER ON INIT (SetKey(15,oBtn1:bAction),SetKey(24,oBtn2:bAction),;
oDlg:bSet15 := oBtn1:bAction,oDlg:bSet24 := oBtn2:bAction)

Endif

// o retorno deverah ser sempre logico, retirado as linhas abaixo ...
// If nSeek > 0
// 	  Return aBrowse[nSeek][1]
// EndIf

If  nSeek > 0
	nTam := TamSX3("FSI_TIMEK")[1]
//	cKEY := subs( aBrowse[nSeek][1],1,nTam)
	cKEY := aBrowse[nSeek][1]
	cRet := cKEY
	cKEY := xFilial("FSA") + cKEY

	//Posiciono o SA1 somente para garantir a existencia do registro...
	//mas, o retorno eh de acordo com o cliente BCS...
	DbselectArea("FSA")
	Dbsetorder(1)
	If dbseek(cKEY)
	    lRet := .T.
    Endif
endif

// Return .T.
//RestArea(aArea)

Return lRet

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄ Ä ÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³aSeekTmkpLike³ Autor ³ Adilson Soeiro       ³ Data ³ 23/01/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄ  ÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Programa para uso de pesquisa/Consulta Padrao                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe e ³SchedPesqSM0                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³Generico                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function aSeekTmkpLike(cSeek,nOrdem,nPos,oBrowse,aBrowse,aBrowBkp,oOrdem)
Local   nI   := 0 
Local   aAux := ''                                                 

// esta opcao esta abaixo, quando o cSeek for vazio. Se estiver desligado havera multiplas pesquisas seletivas
If .T.
	aBrowse := aClone( aBrowBkp )
	oBrowse:nAt := 1
	nPos        := 1
Endif

If	!Empty(cSeek)
	if	nOrdem == 1 
		nOrdem :=1 

		nPos := Ascan(aBrowse,{|x|  Upper(Trim(cSeek)) $ Upper(x[nOrdem])})
		If nPos > 0
			oBrowse:nAt := nPos
		Endif	

	Else
		nOrdem := 2  
		aAux   := aClone( aBrowse )
		
        Asort( aAux,,,{|x,y| iif( Upper(Trim(cSeek)) $ Upper(x[2]),"1"+x[2],"2"+x[2]) < iif( Upper(Trim(cSeek)) $ Upper(y[2]),"1"+y[2],"2"+y[2]) } )

		aBrowse := {}

		For nI := 1 To Len( aAux )
	        If Upper(Trim(cSeek)) $ Upper( aAux[nI][2] )
	           aAdd( aBrowse, aAux[nI] )
	        Else                  
	           Exit
            EndIf
		Next
	
		oBrowse:nAt := 1
		nPos        := 1

	Endif	               	

//	nPos := Ascan(aBrowse,{|x|  Upper(Trim(cSeek)) $ Upper(x[nOrdem])})
//	If nPos > 0
//		oBrowse:nAt := nPos
//	Endif	

Else

	aBrowse := aClone( aBrowBkp )
	oBrowse:nAt := 1
	nPos        := 1
    oOrdem:nAt  := 1
//	nOrdem      : =1 

Endif		

// Necessario redefinir estes dois comandos abaixo, antes do reflesh
oBrowse:SetArray(aBrowse)
oBrowse:bLine := {|| {aBrowse[oBrowse:nAt][1],aBrowse[oBrowse:nAt][2],aBrowse[oBrowse:nAt][3],aBrowse[oBrowse:nAt][4] }}

oBrowse:Refresh()

Return Nil

// Timekeeper Timekeeper Timekeeper Timekeeper Timekeeper Timekeeper Timekeeper -final
// Timekeeper Timekeeper Timekeeper Timekeeper Timekeeper Timekeeper Timekeeper


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³            | Autor ³ Adilson Soeiro Olive³ Data ³15/04/2009³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Mudancas de Regras                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Mudanças de Regras                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM002                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Ambiente dual - GAV e Sisjuri
1 - Campo Timekeeper configurado como "NAO OBRIGATORIO"
2 - A funcao GvmPermApt() serah executado se o campo Timekeeper nao estiver vazio
    funcao GvmPermApt usada
    GAVM004 - Apontamento de Eventos   			nao eh usado
    GAVM006 - Apontamento de Horas     			modulo usado apenas no Sisjuri
    GAVM026 - Transferencia de Apontamentos		Não eh usado
    GAVM002 - Apontamento de Despesas			Regra alterada  :)

3 - Alterado a Ordem dos campos no manutencao em:
    GAVM002 - Apontamento de Despesas
    GAVM020 - Lancamento de Caixinha

4 - Execucao do UPDJura

5 - Alteracao na ordem de campos no dicionario somente quando for usado em conjunto com o Sisjuri
TABELA FSI - Apontamento de despesas

A ordem dos campos foi redefinida na tabela FSI.
a) O campo FSI_SJCASO estará acima do FSI_DATA
b) O campo FSI_SJCLIE estará acima do FSI_CODCLI (realizado anteriormente)
c) O campo FSI_LOCALI e FSI_DSCLOC estará abaixo do FSI_VLRTOT (realizado anteriormente)

-Nome do campo-	-Ordem-
FSI_FILIAL		(01)
FSI_REFER		(02)
FSI_CODDOC		(03)
FSI_ASSUNT		(04)
FSI_DESASS		(05)
FSI_CONTRA		(06)
FSI_SJCLIE		(07)
FSI_CODCLI		(08)
FSI_LOJA		(09)
FSI_NOMCLI		(10)
FSI_SJCASO		(11)
FSI_DATA		(12)
FSI_TIPOD		(13)
FSI_DESCRI		(14)
FSI_IDIORI		(15)
FSI_IDIOMA		(16)
FSI_NARRAT		(17)
FSI_IDITRD		(18)
FSI_NARRLI		(19)
FSI_PERCENT		(20)
FSI_VLRORI		(21)
FSI_DATDIG		(22)
FSI_TIMEK		(23)
FSI_NOMTMK		(24)
FSI_QUANT		(25)
FSI_SALDO		(26)
FSI_VLRUNI		(27)
FSI_VLRTOT		(28)
FSI_LOCALI 		(29)
FSI_DSCLOC	 	(30)

Demais campos com a ordem normal
FSI_MOEDA		(31)
FSI_VLMCON		(32)
FSI_OK			(33)
FSI_IDPFAT		(34)
FSI_FFATU		(35)
FSI_MSIDEN		(36)
FSI_IDPAI		(37)
FSI_ASSORI		(38)
FSI_STATUS		(39)
FSI_ORIGEM		(40)
FSI_CODRAT		(41)
FSI_CODRLI		(42)
FSI_DTLANC		(43)
FSI_DTLCFT		(44)
FSI_DATFAT		(45)
FSI_VLUREA		(46)
FSI_APPRIM		(47)
FSI_RATEIO		(48)
FSI_TIPRAT		(49)
FSI_CCUSTO		(50)
*/

