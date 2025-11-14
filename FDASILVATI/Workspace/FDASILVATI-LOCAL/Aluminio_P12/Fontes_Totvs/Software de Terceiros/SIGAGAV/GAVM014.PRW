#include "protheus.ch"
#include "gavm014.ch"

#define _LIDLG		aSize[ 7 ]
#define _CIDLG		0
#define _LFDLG		aSize[ 6 ]
#define _CFDLG		aSize[ 5 ]

Static cFilUsu	:= ""

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GAVM014   ºAutor  ³Alexandre B. Silva  º Data ³  22/02/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de manutenção de etapas                             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGAV                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                             
Function GAVM014

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aUser		:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define condições para a legenda                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCores := 	{	{ "FSU_STATUS == '1'", "BR_VERDE_OCEAN"  	 },;
		 				 	{ "FSU_STATUS == '2'", "BR_AMARELO_OCEAN"  },;
						 	{ "FSU_STATUS == '3'", "BR_VERMELHO_OCEAN" },;
						 	{ "FSU_STATUS == '4'", "BR_PRETO_OCEAN" } }
						
Local cGrupo		:= ""

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o tamanho dos DIALOG's padrões para todas as opções   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aSize := MsAdvSize( .T., SetMDIChild() )  // Define e utilização de janela padrão Microsiga

Private cCadastro	:= STR0001 // "Manutenção de Etapas"

Private cUserAtu	:= ""

Private lAdmin		:= VerSenha(133) // Administrador de Etapas ? 

Private cFiltro 	:= ""
Private cFilRot		:= ""

Private bFilFSU		:= { || FilBrowse( "FSU", @aIndFSU, @cFiltro ) }
Private aIndFSU		:= {}

// Altera array de rotinas
Private aRotina 	:= MenuDef()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a filtragem por usuario                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                           
PswOrder(2)
PswSeek(cUserName,.T.) // Retorna informações do usuário
aUser:= PswRet()

cUserAtu  := aUser[1][1]   // ID do Usuário

if !Empty(aUser[1][10])

	aEval(aUser[1][10],{ | _cGrp | cGrupo += _cGrp + "|" } )
//	cGrupo := aUser[1][10][1] // ID do Grupo do Usuário

EndIf

If !lAdmin

	// Ativa Filtro de Registros
	cFiltro := "FSU_FILIAL == '" + xFilial("FSU") + "' "

	If !Empty(cGrupo)
	
//		cFiltro += " .and. ((FSU_DESTIN=='1' .and. FSU_CODDES == '" + cGrupo + "') .or. "
		cFiltro += " .and. ((FSU_DESTIN=='1' .and. FSU_CODDES $ '" + cGrupo + "') .or. "
		cFiltro += " (FSU_DESTIN=='2' .and. FSU_CODDES == '" + cUserAtu + "')) "	
	
	Else
		
		cFiltro += " .and. (FSU_DESTIN=='2' .and. FSU_CODDES == '" + cUserAtu + "') "
	
	EndIf
		
	cFilRot := cFiltro // Guarda filtro original para uso posterior
	
	MsAguarde({|| Eval(bFilFSU)},STR0017) // "Aguarde. Filtrando registros."

EndIf
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
mBrowse(,,,,"FSU",,,,,,aCores)

If !Empty(aIndFSU)

	EndFilBrw("FSU",aIndFSU)

EndIf

Return NIL                                   
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GVM014PsqEºAutor  ³Alexandre B. Silva  º Data ³ 22/09/2005  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Realiza a pesquisa dos dados e mantém o filtro             º±±
±±º          ³ do controle de etapas                                      º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GAVM024                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM014PsqE(cAlias,nReg,nOpc)

EndFilBrw("FSU",aIndFSU)

AxPesqui(cAlias,nReg,nOpc)

MsAguarde({|| Eval(bFilFSU)},STR0017) // "Aguarde. Filtrando registros."

Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM014Manu | Autor ³ Alexandre B. Silva  ³ Data ³09/05/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutenção do controle de etapa ( Ações)                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM014Manu(nAcao)                                          ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±  
±±³Parametros³ nAcao : 1 - Iniciar,2 - Reverter,3 - Encerrar, 4 - Saltar  ³±±  
±±³          ³         5 - Visualizar                                     ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±  
±±³ Uso      ³ GAVM014                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM014Manu(nAcao)

Local nOpcA			:= 0
Local oDlgAcao
Local oBtnOK
Local oBtnCanc

Local oFont1		:= TFont():New("Arial",07,10,,.T.)
// Cores do bitmap que indica a ação
Local aCores 		:= {"BR_AMARELO_OCEAN","BR_VERDE_OCEAN","BR_VERMELHO_OCEAN","BR_PRETO_OCEAN","BR_BRANCO_OCEAN"}
Local aDescAcao		:= {STR0004,STR0005,STR0006,STR0016,STR0003} //"Iniciar","Reverter","Encerrar","Saltar","Visualizar"
Local cDescEtapa	:= ""
Local cNomeCli		:= ""
Local oDtPrev
Local nPrazo		:= Posicione("FSW",1,xFilial("FSW")+FSU->FSU_TIPENT+FSU->FSU_CODENT+FSU->FSU_SEQETA,"FSW_PRAZO")
Local dDtIni		:= If(nAcao==1,dDataBase,FSU->FSU_DTINET)
Local dDtPrev		:= If(nAcao==1,GAVDatVenc(dDtIni,nPrazo),FSU->FSU_DTPREN)
Local cCodUsu		:= If(nAcao==1,cUserAtu,FSU->FSU_USUEXE)
Local oNomeUsu
Local cNomeUsu		:= GAVNomUsu(cCodUsu)
Local cJustifica	:= If(nAcao==1,Space(TamSX3("FSU_JUSTIF")[1]),FSU->FSU_JUSTIF)
Local lContinua		:= .T.
Local lAltCpo		:= (nAcao == 1 .and. lAdmin)
Local lJustifica	:= ((nAcao==3 .or. nAcao==4) .and. lAdmin .and. FSU->FSU_USUEXE != cUserAtu )

// Posiciona tabela de tipos de etapa
FSS->(DbOrderNickName("FSS_CODIGO"))
FSS->(DbSeek(xFilial("FSS")+FSU->FSU_CODETA))

SA1->(DbSetOrder(1))
SA1->(DbSeek(xFilial("SA1")+FSU->FSU_CODCLI+FSU->FSU_LOJA))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica validade da operação                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Do Case

	Case nAcao == 1 // Iniciar
	
		Do Case
		
			Case FSU->FSU_STATUS == "2"
		
				MsgStop(STR0013+STR0009) // "Não é possível iniciar esta etapa."##"Etapa iniciada."
				lContinua := .F.
				
			Case FSU->FSU_STATUS == "3"
			
				MsgStop(STR0013+STR0010) // "Não é possível iniciar esta etapa."##"Etapa encerrada."
				lContinua := .F.
				
			Case FSU->FSU_STATUS == "4"
			
				MsgStop(STR0013+STR0011) // "Não é possível iniciar esta etapa."##"Etapa saltada."
				lContinua := .F.
				
		EndCase
	
	Case nAcao == 2 // Reverter
	
		Do Case
		
			Case FSU->FSU_STATUS == "1"
		
				MsgStop(STR0014+STR0008) // "Não é possível reverter esta etapa."##"Etapa em aberto."
				lContinua := .F.
				
			Case FSU->FSU_STATUS == "3"
			
				MsgStop(STR0014+STR0010) // "Não é possível reverter esta etapa."##"Etapa encerrada."
				lContinua := .F.
				
			Case FSU->FSU_STATUS == "4"
			
				MsgStop(STR0014+STR0011) // "Não é possível reverter esta etapa."##"Etapa saltada."
				lContinua := .F.
				
			OtherWise
			
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³ Verifica permissão para liberação                    ³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				
				If !lAdmin // Se não for administrador, verifica se o usuário tem permissão para liberar a etapa
				
					If FSS->FSS_LIBERA == "2"   // Tipo de etapa não pode ser liberado
				
						MsgStop(STR0019) // "Etapa só pode ser revertida pelo Administrador."
				
						lContinua := .F.
						
					ElseIf cUserAtu != FSU->FSU_USUEXE // Não é o mesmo usuário que alocou
					
						MsgStop(STR0020) // "Etapa não pertence ao usuário atual."
						
						lContinua := .F.
						
					EndIf
					
				EndIf
			
		EndCase

	Case nAcao == 3 // Encerrar
	
		Do Case         
		
			Case FSU->FSU_STATUS == "1"
		
				MsgStop(STR0021+STR0008) // "Não é possível encerrar esta etapa."##"Etapa em aberto."
				lContinua := .F.
		
			Case FSU->FSU_STATUS == "3"
		
				MsgStop(STR0021+STR0010) // "Não é possível encerrar esta etapa."##"Etapa encerrada."
				lContinua := .F.
				
			Case FSU->FSU_STATUS == "4"
			
				MsgStop(STR0021+STR0011) // "Não é possível encerrar esta etapa."##"Etapa saltada."
				lContinua := .F.
		                
		EndCase

	Case nAcao == 4 // Saltar
	
		Do Case                        
		
			Case !lAdmin
			
				MsgStop(STR0022) // "Operação disponível apenas ao Administrador."
				lContinua := .F.
		
			Case FSU->FSU_STATUS == "3"
		
				MsgStop(STR0023+STR0010) // "Não é possível saltar esta etapa."##"Etapa encerrada."
				lContinua := .F.
				
			Case FSU->FSU_STATUS == "4"
			
				MsgStop(STR0023+STR0011) // "Não é possível saltar esta etapa."##"Etapa saltada."
				lContinua := .F.
				
		EndCase

EndCase

If lContinua // Nao encontrou nenhum problema de validacao

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Definição da tela de diálogo               ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE MSDIALOG oDlgAcao TITLE cCadastro FROM C(178),C(181) TO C(528),C(700) PIXEL OF oMainWnd
	
	@ C(005),C(014) TO C(020),C(175) LABEL STR0024 OF oDlgAcao PIXEL // "Etapa"
	@ C(010),C(020) BITMAP RESOURCE aCores[nAcao] SIZE C(07),C(07) NOBORDER ADJUST OF oDlgAcao PIXEL
	@ C(010),C(030) SAY FSS->FSS_CODIGO + ' - ' + FSS->FSS_DESCRI SIZE C(150),C(010) FONT oFont1 COLOR CLR_BLUE OF oDlgAcao PIXEL
	@ C(005),C(179) TO C(020),C(249) LABEL STR0025 OF oDlgAcao PIXEL // "Ação"
	@ C(010),C(181) SAY Upper(aDescAcao[nAcao]) FONT oFont1 SIZE C(070),C(010) COLOR CLR_RED OF oDlgAcao PIXEL
	
	@ C(025),C(014) TO C(140),C(249) LABEL STR0026 PIXEL OF oDlgAcao // "Dados da Etapa"
	
	@ C(035),C(020) SAY STR0027 + FSU->FSU_PREFAT SIZE C(100),C(010) OF oDlgAcao PIXEL // "Pré-Fatura : "
	@ C(035),C(140) SAY STR0028 + DtoC(FSU->FSU_DTEMPF) SIZE C(100),C(010) OF oDlgAcao PIXEL // "Data P.F.: "
	
	@ C(055),C(020) SAY STR0029 + SA1->A1_COD + " " + SA1->A1_LOJA + " - " + SA1->A1_NOME SIZE C(200),C(010) OF oDlgAcao PIXEL // "Cliente: "
	
	@ C(075),C(020) SAY STR0030 SIZE C(40),C(10) OF oDlgAcao PIXEL // "Usuário: "
	@ C(075),C(060) MSGET cCodUsu F3 "USR" VALID GVM014VUsu(cCodUsu,@cNomeUsu,oNomeUsu,1) WHEN lAltCpo SIZE C(40),C(10) OF oDlgAcao PIXEL
	@ C(075),C(110) SAY oNomeUsu VAR cNomeUsu SIZE C(100),C(10) OF oDlgAcao PIXEL

	@ C(095),C(020) SAY STR0031 SIZE C(40),C(10) OF oDlgAcao PIXEL // "Data de Início: "
	@ C(095),C(060) MSGET dDtIni	VALID GVM014VDta(dDtIni,@dDtPrev,oDtPrev,nPrazo) WHEN lAltCpo SIZE C(40),C(10) OF oDlgAcao PIXEL
	
	@ C(095),C(110) SAY STR0032 SIZE C(80),C(10) OF oDlgAcao PIXEL // "Previsão de Encerramento: "
	@ C(095),C(190) MSGET oDtPrev VAR dDtPrev WHEN .F. SIZE C(40),C(10) OF oDlgAcao PIXEL
	
	@ C(115),C(020) SAY STR0033 SIZE C(40),C(10) OF oDlgAcao PIXEL // "Justificativa: "
	@ C(115),C(060) MSGET cJustifica PICTURE PesqPict("FSU","FSU_JUSTIF") WHEN lJustifica SIZE C(150),C(10) OF oDlgAcao PIXEL

	oBtnOk := SButton():New( C(145), C(079),1, { || nOpca := 1, oDlgAcao:End() },oDlgAcao)
	oBtnCanc := SButton():New( C(145), C(154),2, { || oDlgAcao:End() },oDlgAcao)
	
	ACTIVATE MSDIALOG oDlgAcao CENTERED
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se confirmou a operação, atualiza base     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	
	If nOpca == 1 
	
		Begin Transaction
	
			FSU->(RecLock("FSU",.F.))
	   	
			Do Case
			
				Case nAcao == 1

			   	FSU->FSU_STATUS := "2"
			   	FSU->FSU_DTINET := dDtIni
			  		FSU->FSU_USUEXE := cCodUsu
			  		FSU->FSU_DTPREN := dDtPrev
			  		
				Case nAcao == 2
				
					FSU->FSU_STATUS := "1"
					FSU->FSU_DTINET := CtoD("  /  /  ")
					FSU->FSU_USUEXE := ""

				Case nAcao == 3
	   	
			   	FSU->FSU_STATUS := "3"
			   	FSU->FSU_DTENCE := dDataBase
			   	
				Case nAcao == 4
			  
			   	FSU->FSU_STATUS := "4"
			   	FSU->FSU_DTENCE := dDataBase
			
			   	If Empty(FSU->FSU_DTINET)
			   	
			   		FSU->FSU_DTINET := dDataBase
			   		
			   	EndIf
			   	   	
			EndCase
		   	
			// Administrador está encerrando ou cancelando etapa de outro usuário
	   	If lJustifica
			   	
	   		FSU->FSU_USUADM := cUserAtu
		   	FSU->FSU_JUSTIF := cJustifica
			   		
	   	EndIf

	   	FSU->(MsUnlock())
	   	
			// Faz verificacao de última etapa encerrada ou cancelada, para liberar pre-fatura para faturamento
	   	If (nAcao == 3 .or. nAcao == 4) .and. GVM014VEta()
		     
				FSP->(DbOrderNickName("FSP_NUMPFA"))
				FSP->(DbSeek(xFilial("FSP")+FSU->FSU_PREFAT))
				
				FSP->(RecLock("FSP",.F.))

				// Se houver valor, libera para faturamento. Senao, passa para "Sem Valor Financeiro"
				FSP->FSP_STATUS := If(FSP->FSP_VLRHON+FSP->FSP_VLDESP+FSP->FSP_VLEVCO+FSP->FSP_VLRCFI>0,"2","4")
				
				FSP->(MsUnlock())
					
	   	EndIf
	   	
	   End Transaction
	   
	EndIf	
	
EndIf // If lContinua

Return NIL

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa   ³   C()   ³ Autores ³ Norbert/Ernani/Mansano ³ Data ³10/05/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao  ³ Funcao responsavel por manter o Layout independente da       ³±±
±±³           ³ resolucao horizontal do Monitor do Usuario.                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function C(nTam)                                                         

Local nHRes	:=	oMainWnd:nClientWidth	// Resolucao horizontal do monitor

	If nHRes == 640	// Resolucao 640x480 (soh o Ocean e o Classic aceitam 640)
		nTam *= 0.8                                                                
	ElseIf (nHRes == 798).Or.(nHRes == 800)	// Resolucao 800x600
		nTam *= 1                                                                  
	Else	// Resolucao 1024x768 e acima                                           
		nTam *= 1.28                                                               
	EndIf                                                                         
                                                                                
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿                                               
	//³Tratamento para tema "Flat"³                                               
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ                                               
	If "MP8" $ oApp:cVersion                                                      
		If (Alltrim(GetTheme()) == "FLAT") .Or. SetMdiChild()
			nTam *= 0.90
		EndIf                                                                      
	EndIf                                                                         

Return Int(nTam)                                                                

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM014Alt  | Autor ³ Alexandre B. Silva  ³ Data ³18/05/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina de alterção do controle de etapas                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM014LEG()                                                ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM014                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM014Alt(cAlias,nReg,nOpc)

Local nOpcA 	:= 0
Local aCposAlt	:= { "FSU_DESTIN","FSU_CODDES","FSU_TIMEK" }
Local oEnch
Local oDlg

Private aTela[0][0]
Private aGets[0]        

If FSU->FSU_STATUS == "1" // Apenas pode alterar etapas em aberto

	RegToMemory(cAlias,.F.)

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Montagem da tela principal                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	DEFINE MSDIALOG oDlg TITLE cCadastro FROM _LIDLG, _CIDLG TO _LFDLG, _CFDLG of oMainWnd PIXEL
	              
	oEnch := MsMGet():New(cAlias, nReg, nOpc, , , ,,,aCposAlt,,,,,,, .T.)  
	AlignObject( oDlg, { oEnch:oBox }, 1, 1, {100} )
	
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg, { || If( Obrigatorio(aGets,aTela), (nOpcA := 1, oDlg:End()),;
																					 nOpcA := 0 ) },{ || oDlg:End() })
																					 
	If nOpcA == 1 // Confirmou a alteração
	
		Begin Transaction

			FSU->(RecLock("FSU",.F.))
			
			FSU->FSU_DESTIN := M->FSU_DESTIN
			FSU->FSU_CODDES := M->FSU_CODDES
			
			FSU->(MsUnlock())
			
		End Transaction
		
	EndIf

Else // FSU->FSU_STATUS == "1"

	MsgStop(STR0037) // "Somente etapas em aberto podem ser alteradas."

EndIf // FSU->FSU_STATUS == "1"


Return Nil

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM014LEG  | Autor ³ Alexandre B. Silva  ³ Data ³22/02/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exibe uma legenda contendo as descricoes das cores dos     ³±±
±±³          ³ status das etapas                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM014LEG()                                                ³±± 
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM014                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM014LEG()

Local aLegenda := { 		{"BR_VERDE_OCEAN", 	 STR0008},; // "Etapa em aberto."
		  						{"BR_AMARELO_OCEAN",  STR0009},; // "Etapa iniciada."
								{"BR_VERMELHO_OCEAN", STR0010},; // "Etapa encerrada."
								{"BR_PRETO_OCEAN",    STR0011} } // "Etapa saltada."

Local cLegenda := STR0012 // "Status de Etapas."

BrwLegenda( cLegenda, STR0007, aLegenda )	 //"Status de Etapas"###"Legenda"

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM014Veta | Autor ³ Alexandre B. Silva  ³ Data ³24/02/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Verifica etapas para consultar se pode liberar pre-fatura. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM014VEta()                                               ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM014                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GVM014VEta

Local lRet		:= .T.
Local cQuery	:= ""
Local aArea		:= GetArea()

If Select("TMPFSU") > 0

	TMPFSU->(DbCloseArea())
	
EndIf

cQuery := "Select Count(*) TOTAL "
cQuery += "  From " + RetSqlName("FSU") + " "
cQuery += " Where D_E_L_E_T_ = ' ' "
cQuery += "   And FSU_PREFAT = '" + FSU->FSU_PREFAT + "' "
cQuery += "   And FSU_STATUS In ('1','2') "

cQuery := ChangeQuery(cQuery)

DbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),"TMPFSU",.F.,.T.)

TcSetField("TMPFSU","TOTAL","N",14,0)

// Verifica se existe somente uma etapa em aberto, ou seja, a mesma que está sendo encerrada ou saltada,
// pois esta verificacao esta dentro da transacao e o banco, portanto, nao foi atualizado.
// Se a rotina de verificacao for retirada da transacao, o campo tem que estar com valor 0 (zero), e nao 1
lRet := TMPFSU->TOTAL == 1 

TMPFSU->(DbCloseArea())

RestArea(aArea)

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM014Filt | Autor ³ Alexandre B. Silva  ³ Data ³25/02/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Filtra registros para apresentação do browse               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM014Filt()                                               ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM014                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM014Filt(cAlias,nReg,nOpc) 
// cFilUsu e uma variavel static

EndFilBrw(cAlias,aIndFSU)
	
cFilUsu := BuildExpr(cAlias,NIL,cFilUsu,.F.)

cFiltro := cFilRot + If(Empty(cFilUsu),""," .And. (" + cFilUsu + ")")

MsAguarde({ || Eval(bFilFSU) },STR0017)  //"Aguarde. Filtrando registros."
	
Return NIL

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM014VUsu | Autor ³ Alexandre B. Silva  ³ Data ³15/02/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a validação do campo de usuário que irá alocar a etapa.³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM014VUsu(cCodUsu)                                        ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ X3_VALID do campo FSU_USUEXE                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GVM014VUsu(cCodUsu,cNomeUsu,oNomeUsu,nRotina)

Local lRet	:= .T.
Local lUsu	:= If(nRotina==1,.T.,M->FSU_DESTIN=="2")

Default nRotina := 1 //Ações 'normais' (iniciar,reverter,encerrar e saltar)

PswOrder(1)
lRet := PswSeek(cCodUsu,lUsu)

If !lRet

	MsgStop(If(lUsu,STR0034,STR0038)) // "Usuário nao cadastrado."###"Grupo não cadastrado."
	
ElseIf nRotina == 1 .and. ValType(oNomeUsu) == "O" .and. ValType(cNomeUsu) == "C"

	cNomeUsu := GavNomUsu(cCodUsu)
	oNomeUsu:Refresh()

EndIf

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM014VDta | Autor ³ Alexandre B. Silva  ³ Data ³09/05/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a validação do campo de data inicial da etapa.         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM014VDta(dDtIni,@dDtPrev,oDtPrev,nPrazo)                 ³±±  
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM014                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function GVM014VDta(dDtIni,dDtPrev,oDtPrev,nPrazo)

Local lRet := .T.

dDtPrev := GavDatVenc(dDtIni,nPrazo)
oDtPrev:Refresh()

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MenuDef    | Autor ³ Alexandre B. Silva  ³ Data ³14/12/2006³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Menu funcional                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ MenuDef                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM009                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MenuDef

Local lAdmin	:= VerSenha(133) // Administrador de Etapas ? 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define array do botão de acçoes                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aRotAcoes	:= {	{ STR0004, "GVM014Manu(1)"	, 0, 4, 0 },; // "Iniciar"
								{ STR0005, "GVM014Manu(2)"	, 0, 4, 0 },; // "Reverter"
								{ STR0006, "GVM014Manu(3)"	, 0, 4, 0 } }	// "Encerrar"

Local aRotina := {	{ STR0002, "GVM014PsqE"	, 0, 1, 0},;  // "Pesquisar"
		  					{ STR0003, "GVM014Manu(5)"	, 0, 2, 0 },; // "Visualizar"
							{ STR0015, aRotAcoes		, 0, 4, 0, .F. },; // "Ações"
							{ STR0007, "GVM014Leg"	, 0, 8, 0, .F. } }	// "Legenda"

If lAdmin // Administrador de etapas, vai adicionar botão para saltar e alterar etapas

	aAdd(aRotAcoes,{ STR0016, "GVM014Manu(4)"	, 0, 4, 0 }) // "Saltar"
	aAdd(aRotAcoes,{ STR0036, "GVM014Alt", 0, 4, 0 } ) // "Alterar"
	
Else // Se for usuario comum, libera opcao de filtro personalizado, pois vai perder o padrao do sistema

	aAdd(aRotina,{ STR0035, "GVM014Filt" , 0, 8, 0, .F. })  // "Filtro"
	
EndIf

Return aRotina