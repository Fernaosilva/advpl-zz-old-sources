#include "PLSMGER.CH"
#include "PLSA361.CH"
#INCLUDE "PROTHEUS.ch"
#INCLUDE "TCBROWSE.CH"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PLSA361   º Autor ³ David de Oliveira  º Data ³  20/10/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Rotina para Paramametrização de RDA                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Facilitador para Parametrização de RDA, envolvendo os se-  º±±
±±º          ³ guintes arquivos:                                          º±±
±±º          ³ BBI-Planos nao autorizados da RDA 					  	  º±±
±±º          ³ BE9-Procedimentos por Produto                              º±±
±±º          ³ BY0-AGRUPAMENTO RDA P/ NEGOCIACAO                          º±±
±±º          ³ BY1-AGRUPAMENTO RDA X PARAMETRIZAC                         º±±
±±º          ³ BY2-AGRUP. RDA X PARAMET X PRODUTO                         º±±
±±º          ³ BY3-AGRUP RDA X PARA X PLAN X PROC                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function PLSA361

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cCadastro := "Negociacao de Parametros de Pagamento"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta um aRotina proprio                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aRotina	 := MenuDef()

Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock

dbSelectArea("BY0")
dbSetOrder(1)

mBrowse( 6,1,22,75,"BY0")

Return 
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma ³PLSA361MOVAº Autor ³ David de Oliveira  º Data ³  20/10/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao³ Rotina para Controle de Inclusão,Alteração e Exclusão do    º±±
±±º         ³ Arquivo BY0                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º         ³                                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PL361MOVA(cAlias,nReg,nOpc)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local lMov := .F.
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona os Arquivos Relacionados                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
BY1->(DbSetOrder(1))
BY2->(DbSetOrder(1))
BY3->(DbSetOrder(1))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se Existe Parametrizações(BY1,BY2 E BY3) Para a NegociaÇÃO ³
//³ posicionada                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If BY1->(MsSeek(xFilial("BY1")+BY0->(BY0_CODOPE+BY0_SEQNEG)))

	While !BY1->(EoF()) .And. BY1->(BY1_FILIAL+BY1_CODOPE+BY1_SEQNEG)== xFilial("BY1")+BY0->(BY0_CODOPE+BY0_SEQNEG)
    //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se a parametrização ja foi confirmda sera possivel apenas Visualiza-la|
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If !Empty(BY1->BY1_DTCONF)
		
			MsgStop("Existem Parametrizações Confirmadas!")
			MsgAlert("É Permitido Apenas Vizualizar")
			AxVisual("BY0", BY0->(Recno()), 1)	
			Return
			
		Else
				
			lMov := .T.	
						
		EndIf
		
		BY1->(DbSkip())		
		
	EndDo
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Se a paraetrização não foi confirmda sera possivel alterar a Negociação|
	//³ ou excluir a mesma e suas parametrizações                              |	
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lMov
	
		If nOpc = K_Alterar			
		
			AxAltera( "BY0", BY0->(Recno()), nOpc)
		
		ElseIf nOpc = K_Excluir
		    //Se for confirmada a Exclusão da Negociação ira excluir os Arquivos relacionados a Mesma
			If AxDeleta( "BY0", BY0->(Recno()), nOpc) == 2
					
				While BY1->(MsSeek(xFilial("BY1")+BY0->(BY0_CODOPE+BY0_SEQNEG)))
							
					RecLock("BY1",.F.)
					BY1->(DbDelete())
					BY1->(MsUnlock())
						
					While BY2->(MsSeek(xFilial("BY2")+BY0->(BY0_CODOPE+BY0_SEQNEG)))
						  
						  RecLock("BY2",.F.)
						  BY2->(DbDelete())
						  BY2->(MsUnlock())
								  
						  While BY3->(MsSeek(xFilial("BY3")+BY0->(BY0_CODOPE+BY0_SEQNEG)))
		
							  	RecLock("BY3",.F.)
							  	BY3->(DbDelete())
								BY3->(MsUnlock())
								  	
						  Enddo
							
					EndDo
					    
				EndDo
						
			EndIf	
			
		EndIf
		
	EndIf

Else

	If nOpc = K_Alterar			
		
		AxAltera( "BY0", BY0->(Recno()), nOpc)	
	
	ElseIf nOpc = K_Excluir
		
		AxDeleta( "BY0", BY0->(Recno()), nOpc)

	EndIf

EndIf

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma ³PLSA361BRW º Autor ³ David de Oliveira  º Data ³  20/10/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao³ Rotina para acesso ao Cadastro de Parametrizações           º±±
±±º         ³ Arquivos Relacionados:                                      º±±
±±º         ³ BY1-AGRUPAMENTO RDA X PARAMETRIZAC                          º±±
±±º         ³ BY2-AGRUP. RDA X PARAMET X PRODUTO                          º±±
±±º         ³ BY3-AGRUP RDA X PARA X PLAN X PROC                          º±±
±±ÌÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º         ³                                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSA361BRW

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aCores
Private aCdCores  	:= { 	{ 'BR_VERDE'    ,OemtoAnsi(STR0019) },; 		//'Não Confirmada'
							{ 'BR_AMARELO'  ,OemtoAnsi(STR0020) },;		//'Apta a Confirmar'
							{ 'BR_VERMELHO' ,OemtoAnsi(STR0021) } }			//'Confirmada'
Private cCadastro := "Parametrizacao"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta um aRotina proprio                                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aRotina := { 	{STRPL01	,"AxPesqui"		,0,K_Pesquisar} ,;//Pesquisar
             			{STRPL02	,"PL361MOVB"	,0,K_Visualizar} ,;//Visualizar
             			{STRPL03 	,"PL361MOVB",0,K_Incluir} ,;//Incluir
             			{STRPL04	,"PL361MOVB",0,K_Alterar} ,;//Alterar
             			{STRPL05	,"PL361MOVB",0,K_Excluir} ,;//Excluir
             			{STR0022	,"PL361LEG",0,K_Excluir} ,;//Legenda
             			{STR0009 	,"PL361CONF",0,K_Alterar}}   //Confirma Negociação
             			
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definição das Cores que Serão Mostradas no Mbrowse                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aCores   :={ 	{ "BY1->BY1_CONF <> '1'", 'BR_VERDE' },;
				{ "BY1->BY1_CONF = '1' .AND. Empty(BY1->BY1_DTCONF)",  'BR_AMARELO' },;
             	{ "BY1->BY1_CONF = '1' .AND. !Empty(BY1->BY1_DTCONF)", 'BR_VERMELHO'} }

Private cDelFunc := ".T." // Validacao para a exclusao. Pode-se utilizar ExecBlock

PRIVATE cChaveBY1 	:= BY0->(BY0_CODOPE+BY0_SEQNEG)
PRIVATE cFil        := "" 

dbSelectArea("BY1")
dbSetOrder(1)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define o Filtro do Mbrowse                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
#IFDEF TOP
	cFil := "BY1_FILIAL = '"+xFilial("BY1")+"' .AND. BY1_CODOPE = '"+Subs(cChaveBY1,1,4)+"' .AND. BY1_SEQNEG = '"+Subs(cChaveBY1,5,6)+"'"             
#ELSE                
	cFil := "BY1_FILIAL = '"+xFilial("BY1")+"' AND BY1_CODOPE = '"+Subs(cChaveBY1,1,4)+"' AND BY1_SEQNEG = '"+Subs(cChaveBY1,5,6)+"'"            
#ENDIF

SET FILTER TO &cFil 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama funcao de Browse...                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
mBrowse( 6,1,22,75,"BY1",nil,nil,nil,nil,nil,aCores)

SET FILTER TO

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma ³PL361MOVB  º Autor ³ David de Oliveira  º Data ³  20/10/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao³ Rotina para InclusÃO,Alteração e Exclusão de Parametrizaçõesº±±
±±º         ³                                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±º         ³                                                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PL361MOVB(cAlias,nReg,nOpc)

Local I__f := 0
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL nOpca	 := 0
LOCAL nOpcO	 := nOpc
LOCAL oDlg
PRIVATE oSay 
PRIVATE aCols   := {}
PRIVATE aHeader  := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis BY2                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE oGet01
PRIVATE aCab01
PRIVATE aCols01
PRIVATE aVet01 := {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis BY3                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE oGet02
PRIVATE aCab02
PRIVATE aCols02
PRIVATE aVet02 := {}          
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis para Enchoice...                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
PRIVATE oEnchoice
PRIVATE aTELA[0][0]
PRIVATE aGETS[0]
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis...                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private cCodInt := ''
Private cSeqNeg := ''
Private cSeqpar := ''
Private cGruPrd := ''
Private cCodPrd	:= ''
Private cVerPrd := ''
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se a Parametrização ja foi confirmada não será possivel Alterar ou exclui-la|
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If (nOpcO = K_Excluir .or. nOpcO = K_Alterar) .And. !Empty(BY1->BY1_DTCONF)

	MsgStop("Parametrização ja Confirmada!")
	MsgAlert("Será possível apenas visualizar a Parametrização!")
	
	nOpcO := K_Visualizar

EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta aCols e aHeader BY2...                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Store Header "BY2" TO aCab01 For .T.
If nOpcO == K_Incluir
	
	Copy "BY1" TO Memory Blank

	Store COLS Blank "BY2" TO aCols01 FROM aCab01
	
Else
	Copy "BY1" TO MEMORY

	BY2->(DbSetOrder(1))
	If BY2->(MsSeek(xFilial("BY2")+BY1->(BY1_CODOPE+BY1_SEQNEG+BY1_SEQPAR)))
		Store COLS "BY2" TO aCols01 FROM aCab01 VETTRAB aVet01 While BY2->(BY2_FILIAL+BY2_CODOPE+BY2_SEQNEG+BY2_SEQPAR) == BY1->(BY1_FILIAL+BY1_CODOPE+BY1_SEQNEG+BY1_SEQPAR)
	Else
		Store COLS Blank "BY2" TO aCols01 FROM aCab01
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta aCols e aHeader BY3...                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Store Header "BY3" TO aCab02 For .T.
If nOpcO == K_Incluir
	
	Store COLS Blank "BY3" TO aCols02 FROM aCab02
	
Else
	BY3->(DbSetOrder(1))
	If BY3->(MsSeek(xFilial("BY3")+BY1->(BY1_CODOPE+BY1_SEQNEG+BY1_SEQPAR)))
		Store COLS "BY3" TO aCols02 FROM aCab02 VETTRAB aVet02 While BY3->(BY3_FILIAL+BY3_CODOPE+BY3_SEQNEG+BY3_SEQPAR) ==;
																     BY1->(BY1_FILIAL+BY1_CODOPE+BY1_SEQNEG+BY1_SEQPAR)
	Else
		Store COLS Blank "BY3" TO aCols02 FROM aCab02
	EndIf
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega variaveis de Apoio..                                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cCodInt := M->BY1_CODOPE 
cSeqNeg := M->BY1_SEQNEG
cSeqpar := M->BY1_SEQPAR
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Dialogo...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlg TITLE cCadastro FROM 008.2,010.3 TO 034.4,100.3 OF GetWndDefault()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Folders...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
@ 105,003 FOLDER oFolder SIZE 350,090 OF oDlg PIXEL	PROMPTS	OemtoAnsi(STR0010),OemtoAnsi(STR0011)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Enchoice BY1...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Zero();oEnchoice := MsMGet():New(cAlias,nReg,nOpcO,,,,,{015,001,100,355},,,,,,oDlg,,,.F.)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta GetDados BY2...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oGet01 := TPLSBrw():New(020,005,341,070,nil  ,oFolder:aDialogs[1],nil, nil, nil ,nil   ,nil, .T.   ,nil  ,.T.   ,nil   ,aCab01,aCols01,.F.,"BY2",nOpcO,"Plano",nil,nil,nil,aVet01,nil,nil,nil)
oGet01:bLostFocus := {||	cGruPrd := oGet01:FieldGet("BY2_CODGRU"),;
							cCodPrd := oGet01:FieldGet("BY2_CODPRO"),;
							cVerPrd := oGet01:FieldGet("BY2_VERPRO")}
oGet01:bChange    := {||Eval(oGet01:bLostFocus),oGet02:ForceRefresh(oGet01)}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta GetDados BY3...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
bFilter:= {|nLine,aCols02,aCab02| aCols02[nLine,GdFieldPos("BY3_CODGRU",aCab02)]==cGruPrd .and.;
								   aCols02[nLine,GdFieldPos("BY3_CODPRO",aCab02)]==cCodPrd .and.;
								   aCols02[nLine,GdFieldPos("BY3_VERPRO",aCab02)]==cVerPrd}                                                     
oGet02 := TPLSBrw():New(020,005,341,070,nil,oFolder:aDialogs[2],nil, nil,nil,nil,nil,.T.,nil,.T.,nil,aCab02,aCols02,.F.,"BY3",nOpcO,"Procedimento",nil,nil,nil,aVet02,nil,nil,bFilter)
oGet02:oPai       := oGet01
oGet02:aOrigem    := {"BY2_CODGRU","BY2_CODPRO","BY2_VERPRO"}
oGet02:aRelac     := {"BY3_CODGRU","BY3_CODPRO","BY3_VERPRO"}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa o Dialogo...                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACTIVATE MSDIALOG oDlg ON INIT Eval({ || EnchoiceBar(oDlg,{|| nOpca := 1,If(Obrigatorio(oEnchoice:aGets,oEnchoice:aTela),oDlg:End(),nOpca:=2),If(nOpca==1,oDlg:End(),.F.) },{||oDlg:End()},.F.,{})})
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Rotina de gravacao dos dados...                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpca == K_OK

   If nOpcO <> K_Visualizar
   
      PLUPTENC("BY1",nOpcO)   	
      
      oGet01:Grava()

      oGet02:Grava()
      
   Endif   
   
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSTDEBY3  ³ Autor ³ David de Oliveira  ³ Data ³ 20.10.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pesquisa generica de Procedimentos na TDE                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PLSTDEBY3(cCodTab,cCodPad,cNivel,cCodInt)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define variaveis...                                                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
LOCAL cChave     := Space(40)
LOCAL oDlgPesPro           
LOCAL nLin       := 1
LOCAL oTipoPes
LOCAL oSayPro
LOCAL nOpca      := 0
LOCAL aBrowPro   := {}
LOCAL aVetPad    := { {"","",""} }
LOCAL oBrowPro
LOCAL bRefresh   := { || If(!Empty(cChave),PLSAPPROBY3(AllTrim(cChave),Subs(cTipoPes,1,1),lChkChk,aBrowPro,aVetPad,oBrowPro,cCodTab,cCodPad,cNivel,cCodInt),.T.), If( Empty(aBrowPro[1,1]) .And. !Empty(cChave),.F.,.T. )  }
LOCAL cValid     := "{|| Eval(bRefresh) }"
LOCAL bOK        := { || If(!Empty(cChave),(nLin := oBrowPro:nAt,nOpca := 1,lOk:=.T.,oDlgPesPro:End()),Help("",1,"PLSMCON")) }
LOCAL bCanc      := { || nOpca := 3,oDlgPesPro:End() }
LOCAL nReg                                   
LOCAL oGetChave
LOCAL aTipoPes   := {}
LOCAL nOrdem     := 1
LOCAL cTipoPes   := ""
LOCAL oChkChk
LOCAL lChkChk    := .T.
PRIVATE aOpcoes  := {}

aBrowPro         := aClone(aVetPad)

BX8->(DBSetOrder(1))
If BX8->(DBSeek(xFilial("BX8")+'PLSPESTES'))
   While !BX8->(EOF()) .And. xFilial("BX8")+'PLSPESTES' == AllTrim(BX8->(BX8_FILIAL+BX8_RDMAKE))
         aadd(aTipoPes,AllTrim(Str(nOrdem,2))+"-"+BX8->BX8_OPCAO)
         aadd(aOpcoes,{AllTrim(BX8->BX8_CHAVE)})
         nOrdem ++
   BX8->(DBSkip())
   Enddo
Else
   aTipoPes := {STR0012,STR0013} //"1-Nome do Procedimento"###"2-Codigo do Procedimento"

   aadd(aOpcoes,{"BA8_DESCRI"})
   aadd(aOpcoes,{"BA8_CODPRO"})
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define dialogo...                                                        ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DEFINE MSDIALOG oDlgPesPro TITLE STR0014 FROM 008.2,000 TO 025,ndColFin OF GetWndDefault() //"Pesquisa de Procedimentos na TDE"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta objeto que recebera o a chave de pesquisa  ...                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oGetChave := TGet():New(020,085,{ | U | IF( PCOUNT() == 0, cChave, cChave := U ) },oDlgPesPro,210,008 ,"@!",&cValid,nil,nil,nil,nil,nil,.T.,nil,.F.,nil,.F.,nil,nil,.F.,nil,nil,cChave)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta Browse...                                                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oBrowPro := TcBrowse():New( 043, 008, 378, 075,,,, oDlgPesPro,,,,,,,,,,,, .F.,, .T.,, .F., )

oBrowPro:AddColumn(TcColumn():New(STR0015,nil,; //"Procedimento"
         nil,nil,nil,nil,060,.F.,.F.,nil,nil,nil,.F.,nil))     
         oBrowPro:ACOLUMNS[1]:BDATA     := { || aBrowPro[oBrowPro:nAt,1] }
oBrowPro:AddColumn(TcColumn():New(STR0016,nil,; //"Nivel"
         nil,nil,nil,nil,020,.F.,.F.,nil,nil,nil,.F.,nil))     
         oBrowPro:ACOLUMNS[2]:BDATA     := { || aBrowPro[oBrowPro:nAt,2] }         
oBrowPro:AddColumn(TcColumn():New(STR0017,nil,; //"Descricao"
         nil,nil,nil,nil,090,.F.,.F.,nil,nil,nil,.F.,nil))     
         oBrowPro:ACOLUMNS[3]:BDATA     := { || aBrowPro[oBrowPro:nAt,3] }
 
@ 020,008 COMBOBOX oTipoPes  Var cTipoPes ITEMS aTipoPes SIZE 070,010 OF oDlgPesPro PIXEL COLOR CLR_HBLUE
@ 020,315 CHECKBOX oChkChk   Var lChkChk PROMPT STR0018 PIXEL SIZE 080, 010 OF oDlgPesPro //"Pesquisar Palavra Chave"

oBrowPro:SetArray(aBrowPro)
oBrowPro:BLDBLCLICK := bOK
oTipoPes:bLostFocus := {|| oGetChave:Refresh(),oGetChave:SetFocus(),.T.}
oGetChave:SetFocus()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Ativa o Dialogo...                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ACTIVATE MSDIALOG oDlgPesPro ON INIT Eval({ || oGetChave:SetFocus(), EnChoiceBar(oDlgPesPro,bOK,bCanc,.F.) })

If nOpca == K_OK
   If !Empty(aBrowPro[nLin,1])
      BA8->(DbGoTo(aBrowPro[nLin,4]))
   Endif   
Endif
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Retorno da Funcao...                                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(nOpca == K_OK)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PLSAPPROBY3³ Autor ³ David de Oliveira  ³ Data ³ 20.10.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Pesquisa o procedimento na base de dados ...              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PLSAPPROBY3(cChave,cTipoPes,lChkChk,aBrowPro,aVetPad,oBrowPro,cCodTab,cCodPad,cNivel,cCodInt)
Local aArea   := GetArea()
LOCAL cSQL  
LOCAL cRetBA8

If '"' $ cChave .Or. ;
   "'" $ cChave
   Aviso( "Caracter Invalido", ;
          "Existem caracteres invalidos em sua pesquisa.",;
          { "Ok" }, 2 ) 	                                                                    
   Return(.F.)
Endif   

cRetBA8 := BA8->(RetSQLName("BA8"))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Limpa resultado...                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aBrowPro := {}

cSQL := "SELECT BA8_CODTAB, BA8_CODPRO, BA8_DESCRI ,BA8_NIVEL "
cSQL += ","+cRetBA8+".R_E_C_N_O_ AS BA8REG FROM "+cRetBA8+"  "
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Prepara a consulta                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSQL += " WHERE "
cSQL += "BA8_FILIAL = '"+xFilial("BA8")+"' AND BA8_CODTAB = '"+cCodInt+cCodTab+"'  "
cSQL += "AND BA8_CDPADP = '"+cCodPad+"' AND BA8_NIVEL = '"+cNivel+"'  "
cSQL += " AND "+cRetBA8+".D_E_L_E_T_ = ' ' AND "   

If lChkChk
   cSQL += aOpcoes[Val(cTipoPes),1]+" LIKE '%"+AllTrim(cChave)+"%' "
Else
   cSQL += aOpcoes[Val(cTipoPes),1]+" LIKE '"+AllTrim(cChave)+"%' "
Endif

cSQL += "ORDER BY BA8_FILIAL,"+aOpcoes[Val(cTipoPes),1]
                                        
PLSQuery(cSQL,"TrbPes")

TrbPes->(DbGoTop())
While ! TrbPes->(Eof())
      TrbPes->(aadd(aBrowPro,{BA8_CODPRO,BA8_NIVEL,BA8_DESCRI,BA8REG}))
TrbPes->(DbSkip())
Enddo
      
TrbPes->(DbCloseArea())   
RestArea(aArea)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Testa resultado da pesquisa...                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aBrowPro) == 0
   aBrowPro := aClone(aVetPad)
Endif       
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Atualiza browse...                                                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
oBrowPro:nAt := 1 // Configuro nAt para um 1 pois estava ocorrendo erro de "array out of bound" qdo se fazia
                  // uma pesquisa mais abrangante e depois uma uma nova pesquisa menos abrangente
                  // Exemplo:
                  // 1a. Pesquisa: "A" - Tecle <END> para ir ao final e retorne ate a primeira linha do browse
                  // (via seta para cima ou clique na primeira linha)
                  // 2a. Pesquisa: "AV" - Ocorria o erro
oBrowPro:SetArray(aBrowPro)
oBrowPro:Refresh()
oBrowPro:SetFocus() 
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Fim da Rotina...                                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Return(.T.)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PL361CONF  ³ Autor ³ David de Oliveira  ³ Data ³ 20.10.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Rotina Para a confirmação de Parametrização de uma Negoc. |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PL361CONF
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definição de Variáveis                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aCritica := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Chama Rotina Para Gravação da Conferência                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Proc2BarGauge({|| PL361CONFE(aCritica) },"Processando Paramtetrização "+ BY1->BY1_DESC)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso tenha critica...                                                    ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Len(aCritica) > 0

	PLSCRIGEN(aCritica,{ {"COD RDA","@C",70},{"CAUSA CRITICA","@C",170 }, {"LOCALCRITICA","@C",170 }, {"DESCRI CRITICA","@C",170 } },"Criticas")

Endif

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ PL361CONF  ³ Autor ³ David de Oliveira  ³ Data ³ 20.10.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Rotina Para gravação dos parametros da negociação na RDA  |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Altera‡„o                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PL361CONFE(aCritica)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Definição de Variaveis                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cSql 		:= ""
Local cTabBAU	:= RetSqlName("BAU") 
Local cTabBB8	:= RetSqlName("BB8") 
Local cTabBAX	:= RetSqlName("BAX")
Local cTabBY2	:= RetSqlName("BY2")
Local cTabBY3	:= RetSqlName("BY3")
Local cCritBBI  := "Cadastro RDA / Complemento / Especialidade / Plano"
Local nQtd		:= 1
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se a Parametrização pode ser Confirmada                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If BY1->BY1_CONF = '0'
	MsgStop("Paramâmetrização não pode ser Confirmada!")	
	MsgAlert("Verifique o Campo Confirmar Negociação!")
	Return
EndIf

IncProcG1("Aguarde. Buscando dados no servidor...")
ProcessMessage()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona as RDA de acordo parametrizado no Arquivo BY0 de Negoiação     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSql := " SELECT BAU_CODIGO, BAU_NOME, BAU_DATBLO, BAX_CODLOC, BAX_CODESP, BAX_CODSUB, BAX_DATINC, "+cTabBAX+".R_E_C_N_O_ AS RECBAX, BAX_DATBLO, "
cSql += " BB8_LOCAL, BB8_DATBLO "
cSql += " FROM "+cTabBAU+", "+cTabBB8+", "+cTabBAX+" "
cSql += " WHERE BAU_FILIAL = '"+xFilial("BAU")+"' "
cSql += " AND BAX_FILIAL = '"+xFilial("BAX")+"' "
cSql += " AND BB8_FILIAL = '"+xFilial("BB8")+"' "
cSql += " AND BAU_CODIGO = BB8_CODIGO "
cSql += " AND BAX_CODIGO = BB8_CODIGO "
cSql += " AND BAX_CODLOC = BB8_CODLOC "
cSql += " AND BAU_CODIGO BETWEEN '"+BY0->BY0_RDADE+"' AND '"+BY0->BY0_RDAATE+"' "
cSql += " AND BAU_TIPPRE BETWEEN '"+BY0->BY0_CLADE+"' AND '"+BY0->BY0_CLAATE+"' "
cSql += " AND BB8_REGMUN BETWEEN '"+BY0->BY0_LCDDE+"' AND '"+BY0->BY0_LCDATE+"' "
cSql += " AND BB8_LOCAL BETWEEN '"+BY0->BY0_LOCDE+"' AND '"+BY0->BY0_LOCATE+"' "
cSql += " AND BAX_CODESP BETWEEN '"+BY0->BY0_ESPDE+"' AND '"+BY0->BY0_ESPATE+"' "
cSql += " AND "+cTabBAU+".D_E_L_E_T_ <> '*' "
cSql += " AND "+cTabBB8+".D_E_L_E_T_ <> '*' "
cSql += " AND "+cTabBAX+".D_E_L_E_T_ <> '*' "
PLSQuery(cSQL,"TRBRDA")

nQtd:=1
TRBRDA->(DBEval( { | | nQtd ++ }))
BarGauge1Set(nQtd)               

TRBRDA->(DbGoTop())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Caso não exista nenhuma RDA parametrizada                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If TRBRDA->(EoF())
	MsgAlert("Nao Existe Informações para RDA Informada")
	MsgAlert("Por favor verifique o Cacadastro da RDA, RDA/Local de Atendimento e RDA / Local / Especialidade")
	TRBRDA->(DbCloseArea())
    Return
EndIf
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Seleciona as Parametrizações Selecionadas                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cSql := " SELECT * "
cSql += " FROM "+cTabBY2+" "
cSql += " WHERE BY2_FILIAL = '"+xFilial("BY2")+"' "
cSql += " AND BY2_CODOPE = '"+PlsIntPad()+"' "
cSql += " AND BY2_SEQNEG = '"+BY1->BY1_SEQNEG+"' "
cSql += " AND BY2_SEQPAR = '"+BY1->BY1_SEQPAR+"' "
cSql += " AND "+cTabBY2+".D_E_L_E_T_ <> '*' "

PLSQuery(cSQL,"TRBPAR")

If TRBPAR->(EoF())
	MsgAlert("Nao Existe Produtos Informados para Parametrização")
	TRBPAR->(DbCloseArea())
	TRBRDA->(DbCloseArea())
	Return
EndIf

cSql := " SELECT BY3_CODOPE, BY3_SEQNEG, BY3_SEQPAR, BY3_CODGRU,BY3_CODPRO  "
cSql += " FROM "+cTabBY3+" "
cSql += " WHERE BY3_FILIAL = '"+xFilial("BY3")+"' "
cSql += " AND BY3_CODOPE = '"+PlsIntPad()+"' "
cSql += " AND BY3_SEQNEG = '"+BY1->BY1_SEQNEG+"' "
cSql += " AND BY3_SEQPAR = '"+BY1->BY1_SEQPAR+"' "
cSql += " AND (BY3_CODGRU <>'"+Space(4)+"' OR BY3_CODPRO <>'"+Space(4)+"') "
cSql += " AND "+cTabBY3+".D_E_L_E_T_ <> '*' "

PLSQuery(cSQL,"TRBPRD")

If TRBPRD->(EoF())
	MsgAlert("Nao Existe Procedimentos Informados para Parametrização")
	TRBPRD->(DbCloseArea())
	TRBPAR->(DbCloseArea())
	TRBRDA->(DbCloseArea())
	Return
EndIf

TRBPRD->(DbCloseArea())

DbSelectArea("BBI")
DbSelectArea("BBF")
BBF->(DbSetOrder(1))
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Inicia a verificação apartir das RDAS selecionadas                       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
While !TRBRDA->(EoF())	
		
	IncProcG1("RDA ["+TRBRDA->BAU_CODIGO+"-"+TRBRDA->BAU_NOME+" LOCAL-"+TRBRDA->BAX_CODLOC+" ESPEC.-"+TRBRDA->BAX_CODESP+"]")
	ProcessMessage()
	
	TRBPAR->(DbGoTop())
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Para da RDA Verifica/Grava as parametrizações                            ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	While !TRBPAR->(EoF())
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se for uma Nova Negociacao Executa Rotina Especifica para Nova Negociaçao³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If BY1->BY1_TPPAR = '1'			
			//Verifica se a parametrização esta a nivel de Grupo
			If !Empty(TRBPAR->BY2_CODGRU)
				//Verifica se RDA esta bloqueada
				If 	(!Empty(TRBRDA->BAU_DATBLO) .And. TRBRDA->BAU_DATBLO <= TRBPAR->BY2_VIGDE) .or.;
					(!Empty(TRBRDA->BAU_DATBLO) .And. Empty(TRBPAR->BY2_VIGDE))
				  
					aadd(	aCritica,{	TRBRDA->BAU_CODIGO ,;
										"Grupo "+TRBPAR->BY2_CODGRU+" Bloqueio "+Dtoc(TRBRDA->BAU_DATBLO)+" Vig Ini "+DtoC(TRBPAR->BY2_VIGDE),;
										"Cadastro RDA \ Alterar",;
										"RDA bloqueada antes da Vigência Inicial Parametrizada no Grupo" } )
					TRBPAR->(DbSkip())
					Loop							
				EndIf				
				//Verifica Data inclusão Especialidade da RDA
				If	BBF->(MsSeek(xFilial("BBF")+TRBRDA->BAU_CODIGO+PlsIntPad()+TRBRDA->BAX_CODESP)) .And.;
				    (!Empty(BBF->BBF_DATINC) .And. BBF->BBF_DATINC >= TRBPAR->BY2_VIGDE) .AND. !EMPTY(TRBPAR->BY2_VIGDE)
							  
					aadd(	aCritica,{	TRBRDA->BAU_CODIGO ,;
										"Grupo "+TRBPAR->BY2_CODGRU+" Inclusão "+Dtoc(BBF->BBF_DATINC)+" Vig Ini "+DtoC(TRBPAR->BY2_VIGDE),;
										"Cadastro RDA \ Alterar",;
										"Especialidade Incluida depois da Vigência Inicial Parametrizada no Grupo" } )
					TRBPAR->(DbSkip())
					Loop							
				EndIf
				//Verifica se RDA esta com Especialidade Bloqueada
				If	BBF->(MsSeek(xFilial("BBF")+TRBRDA->BAU_CODIGO+PlsIntPad()+TRBRDA->BAX_CODESP)) .And.;
				    ((!Empty(BBF->BBF_DATBLO) .And. BBF->BBF_DATBLO <= TRBPAR->BY2_VIGDE) .or.;
			    	(BBF->BBF_DATBLO .And. Empty(TRBPAR->BY2_VIGDE)))
							  
					aadd(	aCritica,{	TRBRDA->BAU_CODIGO ,;
										"Grupo "+TRBPAR->BY2_CODGRU+" Bloqueio "+Dtoc(BBF->BBF_DATBLO)+" Vig Ini "+DtoC(TRBPAR->BY2_VIGDE),;
										"Cadastro RDA \ Alterar",;
										"Especialidade bloqueada antes da Vigência Inicial Parametrizada no Grupo" } )
					TRBPAR->(DbSkip())
					Loop							
				EndIf
				//Verifica se RDA esta com Local Bloqueado bloqueado
				If 	(!Empty(TRBRDA->BB8_DATBLO) .And. TRBRDA->BB8_DATBLO <= TRBPAR->BY2_VIGDE) .or.;
					(!Empty(TRBRDA->BB8_DATBLO) .And. Empty(TRBPAR->BY2_VIGDE))					
				  
					aadd(	aCritica,{	TRBRDA->BAU_CODIGO ,;
										"Grupo "+TRBPAR->BY2_CODGRU+" Local "+TRBRDA->BAX_CODLOC+"."+TRBRDA->BB8_LOCAL+" Bloqueio "+Dtoc(TRBRDA->BB8_DATBLO)+" Vig Ini "+DtoC(TRBPAR->BY2_VIGDE),;
										"Cadastro RDA \ Complemento",;
										"Local Atend. bloqueado antes da Vigência Inicial Parametrizada no Grupo" } )
					TRBPAR->(DbSkip())
					Loop							
				EndIf
				//Verifica data de Inclusão do Local x Especialidade da RDA
				If 	(!Empty(TRBRDA->BAX_DATINC) .And. TRBRDA->BAX_DATINC >= TRBPAR->BY2_VIGDE) .AND. !Empty(TRBPAR->BY2_VIGDE)
				  
					aadd(	aCritica,{	TRBRDA->BAU_CODIGO ,;
										"Grupo "+TRBPAR->BY2_CODGRU+" Local/Espec "+TRBRDA->BAX_CODLOC+"."+TRBRDA->BB8_LOCAL+"/"+TRBRDA->BAX_CODESP+" Inclusão "+Dtoc(TRBRDA->BAX_DATINC)+" Vig Ini "+DtoC(TRBPAR->BY2_VIGDE),;
										"Cadastro RDA \ Complemento",;
										"Especialidade Incluida depois da Vigência Inicial Parametrizada no Grupo" })
					TRBPAR->(DbSkip())
					Loop							
				EndIf
				//Verifica se RDA esta com Especialidade bloqueada
				If 	(!Empty(TRBRDA->BAX_DATBLO) .And. TRBRDA->BAX_DATBLO <= TRBPAR->BY2_VIGDE) .or.;
					(!Empty(TRBRDA->BAX_DATBLO) .And. Empty(TRBPAR->BY2_VIGDE))					
				  
					aadd(	aCritica,{	TRBRDA->BAU_CODIGO ,;
										"Grupo "+TRBPAR->BY2_CODGRU+" Local/Espec "+TRBRDA->BAX_CODLOC+"."+TRBRDA->BB8_LOCAL+"/"+TRBRDA->BAX_CODESP+" Bloqueio "+Dtoc(TRBRDA->BAX_DATBLO)+" Vig Ini "+DtoC(TRBPAR->BY2_VIGDE),;
										"Cadastro RDA \ Complemento",;
										"Especialidade bloqueada antes da Vigência Inicial Parametrizada no Grupo" })
					TRBPAR->(DbSkip())
					Loop							
				EndIf
				//Se a parametrização para o Grupo ja existir na RDA x Plano Critica				
				BBI->(DbSetOrder(4))
				If BBI->(MsSeek(xFilial("BBI")+TRBRDA->BAU_CODIGO+BY1->BY1_CODOPE+TRBRDA->(BAX_CODLOC+BAX_CODESP)+TRBPAR->BY2_CODGRU))
			        
			        aadd(aCritica,{TRBRDA->BAU_CODIGO , "LOCAL "+TRBRDA->BAX_CODLOC+" ESPC "+TRBRDA->BAX_CODESP+" Grupo "+TRBPAR->BY2_CODGRU, cCritBBI ,"Grupo Ja Paramtrizado na RDA" } )
			        TRBPAR->(DbSkip())
			        Loop	
			        
				Else
    				//Rotina para Gravação de Nova Negociação
				    PlsNovaNeg(TRBRDA->BAU_CODIGO,;
				    			TRBRDA->BAX_CODLOC,;
				    			TRBRDA->BAX_CODESP,;
				    			TRBRDA->BAX_CODSUB,;
				    			TRBPAR->BY2_CODOPE,;
				    			TRBPAR->BY2_SEQNEG,;
				    			TRBPAR->BY2_SEQPAR,;
				    			TRBPAR->BY2_CODGRU,;
				    			Space(7),;
				    			aCritica,;
				    			TRBRDA->RECBAX)
				
				EndIf
			//Verifica se a parametrização esta a nivel de Produto	
			ElseIf !Empty(TRBPAR->BY2_CODPRO)
				//Verifica se RDA esta bloqueada
				If  (!Empty(TRBRDA->BAU_DATBLO) .And. TRBRDA->BAU_DATBLO <= TRBPAR->BY2_VIGDE) .OR.;
					(!Empty(TRBRDA->BAU_DATBLO) .And. Empty(TRBPAR->BY2_VIGDE))					
				  
					aadd(	aCritica,{	TRBRDA->BAU_CODIGO ,;
										"Produto "+TRBPAR->BY2_CODPRO+" Bloqueio "+Dtoc(TRBRDA->BAU_DATBLO)+" Vig Ini "+DtoC(TRBPAR->BY2_VIGDE),;
										"Cadastro RDA \ Alterar",;
										"RDA bloqueada antes da Vigência Inicial Parametrizada no Produto" } )
					TRBPAR->(DbSkip())
					Loop
												
				EndIf
				//Verifica Data de Inclusão da RDA
				If	BBF->(MsSeek(xFilial("BBF")+TRBRDA->BAU_CODIGO+PlsIntPad()+TRBRDA->BAX_CODESP)) .And.;
				    (!Empty(BBF->BBF_DATINC) .And. BBF->BBF_DATINC >= TRBPAR->BY2_VIGDE) .AND. !EMPTY(TRBPAR->BY2_VIGDE)
				    							  
					aadd(	aCritica,{	TRBRDA->BAU_CODIGO ,;
										"Produto "+TRBPAR->BY2_CODPRO+" Inclusão "+Dtoc(BBF->BBF_DATINC)+" Vig Ini "+DtoC(TRBPAR->BY2_VIGDE),;
										"Cadastro RDA \ Alterar",;
										"Especialidade Incluída depois da Vigência Inicial Parametrizada no Produto" } )
					TRBPAR->(DbSkip())
					Loop							
				EndIf
				//Verifica se RDA esta com Especialidade Bloqueada
				If	BBF->(MsSeek(xFilial("BBF")+TRBRDA->BAU_CODIGO+PlsIntPad()+TRBRDA->BAX_CODESP)) .And.;
				    ((!Empty(BBF->BBF_DATBLO) .And. BBF->BBF_DATBLO <= TRBPAR->BY2_VIGDE) .or.;
				    (!Empty(BBF->BBF_DATBLO) .And. Empty(TRBPAR->BY2_VIGDE)))
							  
					aadd(	aCritica,{	TRBRDA->BAU_CODIGO ,;
										"Produto "+TRBPAR->BY2_CODPRO+" Bloqueio "+Dtoc(BBF->BBF_DATBLO)+" Vig Ini "+DtoC(TRBPAR->BY2_VIGDE),;
										"Cadastro RDA \ Alterar",;
										"Especialidade bloqueada antes da Vigência Inicial Parametrizada no Produto" } )
					TRBPAR->(DbSkip())
					Loop							
				EndIf
				//Verifica se RDA esta COM Local bloqueado
				If  (!Empty(TRBRDA->BB8_DATBLO) .And. TRBRDA->BB8_DATBLO <= TRBPAR->BY2_VIGDE) .OR.;
					(!Empty(TRBRDA->BB8_DATBLO) .And. Empty(TRBPAR->BY2_VIGDE))					
				  
					aadd(	aCritica,{	TRBRDA->BAU_CODIGO ,;
										"Produto "+TRBPAR->BY2_CODPRO+" Local "+TRBRDA->BAX_CODLOC+"."+TRBRDA->BB8_LOCAL+" Bloqueio "+Dtoc(TRBRDA->BB8_DATBLO)+" Vig Ini "+DtoC(TRBPAR->BY2_VIGDE),;
										"Cadastro RDA \ Complemento",;
										"Local Atd. bloqueado antes da Vigência Inicial Parametrizada no Produto" } )
					TRBPAR->(DbSkip())
					Loop
												
				EndIf
				//Verifica se RDA esta COM Especialidade bloqueada
				If  (!Empty(TRBRDA->BAX_DATINC) .and. TRBRDA->BAX_DATINC <= TRBPAR->BY2_VIGDE) .and. !Empty(TRBPAR->BY2_VIGDE)	
				  
					aadd(	aCritica,{	TRBRDA->BAU_CODIGO ,;
										"Produto "+TRBPAR->BY2_CODPRO+" Local/Espec "+TRBRDA->BAX_CODLOC+"."+TRBRDA->BB8_LOCAL+"/"+TRBRDA->BAX_CODESP+" Inclusão "+Dtoc(TRBRDA->BAX_DATINC)+" Vig Ini "+DtoC(TRBPAR->BY2_VIGDE),;
										"Cadastro RDA \ Complemento",;
										"Especialidade Incluida depois da Vigência Inicial Parametrizada no Produto" } )
					TRBPAR->(DbSkip())
					Loop
												
				EndIf
				//Verifica se RDA esta COM Especialidade bloqueada
				If  (!Empty(TRBRDA->BAX_DATBLO) .and. TRBRDA->BAX_DATBLO <= TRBPAR->BY2_VIGDE) .OR.;
					(!Empty(TRBRDA->BAX_DATBLO) .And. Empty(TRBPAR->BY2_VIGDE))					
				  
					aadd(	aCritica,{	TRBRDA->BAU_CODIGO ,;
										"Produto "+TRBPAR->BY2_CODPRO+" Local/Espec "+TRBRDA->BAX_CODLOC+"."+TRBRDA->BB8_LOCAL+"/"+TRBRDA->BAX_CODESP+" Bloqueio "+Dtoc(TRBRDA->BAX_DATBLO)+" Vig Ini "+DtoC(TRBPAR->BY2_VIGDE),;
										"Cadastro RDA \ Complemento",;
										"Especialidade bloqueada antes da Vigência Inicial Parametrizada no Produto" } )
					TRBPAR->(DbSkip())
					Loop
												
				EndIf
				//Se a parametrização para o Produto ja existir na RDA x Plano Critica
				BBI->(DbSetOrder(1))
				If BBI->(MsSeek(xFilial("BBI")+TRBRDA->BAU_CODIGO+BY1->BY1_CODOPE+TRBRDA->(BAX_CODLOC+BAX_CODESP)+TRBPAR->BY2_CODPRO))
				
					aadd(aCritica,{TRBRDA->BAU_CODIGO , "LOCAL "+TRBRDA->BAX_CODLOC+" ESPC "+TRBRDA->BAX_CODESP+" PRODUTO "+TRBPAR->BY2_CODPRO, cCritBBI ,"Produto Ja Paramtrizado na RDA" } )
			        TRBPAR->(DbSkip())
			        Loop		
			        
				Else
				    //Rotina para Gravação de Nova Negociação
				    PlsNovaNeg(TRBRDA->BAU_CODIGO,;
				    			TRBRDA->BAX_CODLOC,;
				    			TRBRDA->BAX_CODESP,;
				    			TRBRDA->BAX_CODSUB,;
				    			TRBPAR->BY2_CODOPE,;
				    			TRBPAR->BY2_SEQNEG,;
				    			TRBPAR->BY2_SEQPAR,;
				    			Space(4),;
				    			TRBPAR->(BY2_CODPRO+BY2_VERPRO),;
				    			aCritica,;
				    			TRBRDA->RECBAX)
				    
				EndIf		
			
			EndIf	
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Se for uma Alteração ou Exclusão Executa Rotina Especifica               |
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
        ElseIf BY1->BY1_TPPAR $ '2,3'        	
  			//Verifica se a parametrização esta a nivel de Grupo
  			If !Empty(TRBPAR->BY2_CODGRU)
  				//Verifica se RDA esta bloqueada
				If 	!Empty(TRBRDA->BAU_DATBLO) .And.;
					TRBRDA->BAU_DATBLO <= TRBPAR->BY2_VIGDE .and. BY1->BY1_TPPAR = '2'
				  
					aadd(	aCritica,{	TRBRDA->BAU_CODIGO ,;
										"Grupo "+TRBPAR->BY2_CODGRU+" Bloqueio "+Dtoc(TRBRDA->BAU_DATBLO)+"Vig Ini "+DtoC(TRBPAR->BY2_VIGDE),;
										"Cadastro RDA",;
										"RDA bloqueada antes da Vigência Inicial Parametrizada no Grupo" } )
					TRBPAR->(DbSkip())
					Loop
					
				ElseIf 	!Empty(TRBRDA->BAU_DATBLO) .And.;
						TRBRDA->BAU_DATBLO < TRBPAR->BY2_VIGATE .and. BY1->BY1_TPPAR = '3'
					
					aadd(	aCritica,{	TRBRDA->BAU_CODIGO ,;
										"Grupo "+TRBPAR->BY2_CODGRU+" Bloqueio "+Dtoc(TRBRDA->BAU_DATBLO)+"Vig Final "+DtoC(TRBPAR->BY2_VIGATE),;
										"Cadastro RDA",;
										"RDA bloqueada antes da Vigência Final Parametrizada no Grupo P/ Cancelamento" } )
					TRBPAR->(DbSkip())
					Loop											
					
				EndIf
				//Verifica data de Inclusão da Especialidade da RDA
				If	BBF->(MsSeek(xFilial("BBF")+TRBRDA->BAU_CODIGO+PlsIntPad()+TRBRDA->BAX_CODESP)) .And.;
				    !Empty(BBF->BBF_DATINC) .And.;
				    BBF->BBF_DATINC >= TRBPAR->BY2_VIGDE .AND. !EMPTY(TRBPAR->BY2_VIGDE)
							  
					aadd(	aCritica,{	TRBRDA->BAU_CODIGO ,;
										"Produto "+TRBPAR->BY2_CODGRU+" Inclusão "+Dtoc(BBF->BBF_DATINC)+" Vig Ini "+DtoC(TRBPAR->BY2_VIGDE),;
										"Cadastro RDA \ Alterar",;
										"Especialidade Incluida depois da Vigência Inicial Parametrizada no Produto" } )
					TRBPAR->(DbSkip())
					Loop							
				EndIf
				//Verifica se RDA esta com Especialidade Bloqueada
				If	BBF->(MsSeek(xFilial("BBF")+TRBRDA->BAU_CODIGO+PlsIntPad()+TRBRDA->BAX_CODESP)) .And.;
				    !Empty(BBF->BBF_DATBLO) .And.;
				    BBF->BBF_DATBLO <= TRBPAR->BY2_VIGDE
							  
					aadd(	aCritica,{	TRBRDA->BAU_CODIGO ,;
										"Produto "+TRBPAR->BY2_CODGRU+" Bloqueio "+Dtoc(BBF->BBF_DATBLO)+" Vig Ini "+DtoC(TRBPAR->BY2_VIGDE),;
										"Cadastro RDA \ Alterar",;
										"Especialidade bloqueada antes da Vigência Inicial Parametrizada no Produto" } )
					TRBPAR->(DbSkip())
					Loop							
				EndIf
  				//Verifica se RDA esta bloqueada
				If 	!Empty(TRBRDA->BB8_DATBLO) .And.;
					TRBRDA->BB8_DATBLO <= TRBPAR->BY2_VIGDE .and. BY1->BY1_TPPAR = '2'
				  
					aadd(	aCritica,{	TRBRDA->BAU_CODIGO ,;
										"Grupo "+TRBPAR->BY2_CODGRU+" Local "+TRBRDA->BAX_CODLOC+"."+TRBRDA->BB8_LOCAL+" Bloqueio "+Dtoc(TRBRDA->BB8_DATBLO)+"Vig Ini "+DtoC(TRBPAR->BY2_VIGDE),;
										"Cadastro RDA \ Complemento",;
										"Local Atd. bloqueado antes da Vigência Inicial Parametrizada no Grupo" } )
					TRBPAR->(DbSkip())
					Loop
					
				ElseIf 	!Empty(TRBRDA->BB8_DATBLO) .And.;
						TRBRDA->BB8_DATBLO < TRBPAR->BY2_VIGATE .and. BY1->BY1_TPPAR = '3'
					
					aadd(	aCritica,{	TRBRDA->BAU_CODIGO ,;
										"Grupo "+TRBPAR->BY2_CODGRU+" Local "+TRBRDA->BAX_CODLOC+"."+TRBRDA->BB8_LOCAL+" Bloqueio "+Dtoc(TRBRDA->BB8_DATBLO)+"Vig Final "+DtoC(TRBPAR->BY2_VIGATE),;
										"Cadastro RDA \ Complemento",;
										"Local Atd. bloqueado antes da Vigência Final Parametrizada no Grupo P/ Cancelamento" } )
					TRBPAR->(DbSkip())
					Loop											
					
				EndIf				
  				//Verifica se RDA esta bloqueada
				If 	!Empty(TRBRDA->BAX_DATINC) .And.;
					TRBRDA->BAX_DATINC >= TRBPAR->BY2_VIGDE .and. BY1->BY1_TPPAR = '2' .and. !Empty(TRBPAR->BY2_VIGDE)
				  
					aadd(	aCritica,{	TRBRDA->BAU_CODIGO ,;
										"Grupo "+TRBPAR->BY2_CODGRU+" Local/Espec "+TRBRDA->BAX_CODLOC+"."+TRBRDA->BB8_LOCAL+"/"+TRBRDA->BAX_CODESP+" Inclusão "+Dtoc(TRBRDA->BAX_DATINC)+"Vig Ini "+DtoC(TRBPAR->BY2_VIGDE),;
										"Cadastro RDA \ Complemento",;
										"Espcialidade Incluida depois da Vigência Inicial Parametrizada no Grupo" } )
					TRBPAR->(DbSkip())
					Loop
					
				ElseIf 	!Empty(TRBRDA->BAX_DATINC) .And.;
						TRBRDA->BAX_DATINC > TRBPAR->BY2_VIGATE .and. BY1->BY1_TPPAR = '3' .and. !Empty(TRBPAR->BY2_VIGATE)
					
					aadd(	aCritica,{	TRBRDA->BAU_CODIGO ,;
										"Grupo "+TRBPAR->BY2_CODGRU+" Local/Espec "+TRBRDA->BAX_CODLOC+"."+TRBRDA->BB8_LOCAL+"/"+TRBRDA->BAX_CODESP+" Inclusão "+Dtoc(TRBRDA->BAX_DATINC)+"Vig Final "+DtoC(TRBPAR->BY2_VIGATE),;
										"Cadastro RDA \ Complemento",;
										"especialidade Incluida depois da Vigência Final Parametrizada no Grupo P/ Cancelamento" } )
					TRBPAR->(DbSkip())
					Loop											
					
				EndIf				  				
  				//Verifica se RDA esta bloqueada
				If 	!Empty(TRBRDA->BAX_DATBLO) .And.;
					TRBRDA->BAX_DATBLO <= TRBPAR->BY2_VIGDE .and. BY1->BY1_TPPAR = '2'
				  
					aadd(	aCritica,{	TRBRDA->BAU_CODIGO ,;
										"Grupo "+TRBPAR->BY2_CODGRU+" Local/Espec "+TRBRDA->BAX_CODLOC+"."+TRBRDA->BB8_LOCAL+"/"+TRBRDA->BAX_CODESP+" Bloqueio "+Dtoc(TRBRDA->BAX_DATBLO)+"Vig Ini "+DtoC(TRBPAR->BY2_VIGDE),;
										"Cadastro RDA \ Complemento",;
										"Espcialidade bloqueada antes da Vigência Inicial Parametrizada no Grupo" } )
					TRBPAR->(DbSkip())
					Loop
					
				ElseIf 	!Empty(TRBRDA->BAX_DATBLO) .And.;
						TRBRDA->BAX_DATBLO < TRBPAR->BY2_VIGATE .and. BY1->BY1_TPPAR = '3'
					
					aadd(	aCritica,{	TRBRDA->BAU_CODIGO ,;
										"Grupo "+TRBPAR->BY2_CODGRU+" Local/Espec "+TRBRDA->BAX_CODLOC+"."+TRBRDA->BB8_LOCAL+"/"+TRBRDA->BAX_CODESP+" Bloqueio "+Dtoc(TRBRDA->BAX_DATBLO)+"Vig Final "+DtoC(TRBPAR->BY2_VIGATE),;
										"Cadastro RDA \ Complemento",;
										"especialidade bloqueada antes da Vigência Final Parametrizada no Grupo P/ Cancelamento" } )
					TRBPAR->(DbSkip())
					Loop											
					
				EndIf				
				//Se a parametrização para o Grupo nao existir na RDA x Plano Critica
				BBI->(DbSetOrder(4))
				If !BBI->(MsSeek(xFilial("BBI")+TRBRDA->BAU_CODIGO+BY1->BY1_CODOPE+TRBRDA->(BAX_CODLOC+BAX_CODESP)+TRBPAR->BY2_CODGRU))
			        
			        aadd(aCritica,{TRBRDA->BAU_CODIGO , "LOCAL "+TRBRDA->BB8_LOCAL+" ESPC "+TRBRDA->BAX_CODESP+" GRUPO "+TRBPAR->BY2_CODGRU, cCritBBI ,"Grupo não Paramtrizado na RDA" } )
			        TRBPAR->(DbSkip())
			        Loop		
			        
				Else
				    //Rotina para Gravação de Alteração ou Exclusão Negociação
				    PlsAltExcNeg (TRBRDA->BAU_CODIGO,;
				    			 TRBRDA->BAX_CODLOC,;
				    			 TRBRDA->BAX_CODESP,;
 				    			 TRBRDA->BAX_CODSUB,;				    			 
				    			 TRBPAR->BY2_CODOPE,;
				    			 TRBPAR->BY2_SEQNEG,;
				    			 TRBPAR->BY2_SEQPAR,;
				    			 TRBPAR->BY2_CODGRU,;
				    			 Space(7),;
				    			 aCritica,;
				    			 BY1->BY1_TPPAR,;
				    			 TRBRDA->RECBAX)
				
				EndIf
			//Verifica se a parametrização esta a nivel de Grupo	
			ElseIf !Empty(TRBPAR->BY2_CODPRO)
  				//Verifica se RDA esta bloqueada
				If 	!Empty(TRBRDA->BAU_DATBLO) .And.;
					TRBRDA->BAU_DATBLO <= TRBPAR->BY2_VIGDE .and. BY1->BY1_TPPAR = '2'
				  
					aadd(	aCritica,{	TRBRDA->BAU_CODIGO ,;
										"Produto "+TRBPAR->(BY2_CODPRO+BY2_VERPRO)+" Bloqueio "+Dtoc(TRBRDA->BAU_DATBLO)+"Vig Ini "+DtoC(TRBPAR->BY2_VIGDE),;
										"Cadastro RDA",;
										"RDA bloqueada antes da Vigência Inicial Parametrizada no Produto" } )
					TRBPAR->(DbSkip())
					Loop
					
				ElseIf 	!Empty(TRBRDA->BAU_DATBLO) .And.;
						TRBRDA->BAU_DATBLO < TRBPAR->BY2_VIGATE .and. BY1->BY1_TPPAR = '3'
					
					aadd(	aCritica,{	TRBRDA->BAU_CODIGO ,;
										"Produto "+TRBPAR->(BY2_CODPRO+BY2_VERPRO)+" Bloqueio "+Dtoc(TRBRDA->BAU_DATBLO)+"Vig Final "+DtoC(TRBPAR->BY2_VIGATE),;
										"Cadastro RDA",;
										"RDA bloqueada antes da Vigência Final Parametrizada no Produto P/ Cancelamento" } )
					TRBPAR->(DbSkip())
					Loop											
					
				EndIf
				//Verifica Data de Inclusã da Especialidade da RDA
				If	BBF->(MsSeek(xFilial("BBF")+TRBRDA->BAU_CODIGO+PlsIntPad()+TRBRDA->BAX_CODESP)) .And.;
				    !Empty(BBF->BBF_DATINC) .And.;
				    BBF->BBF_DATINC <= TRBPAR->BY2_VIGDE .AND. !EMPTY(TRBPAR->BY2_VIGDE)
							  
					aadd(	aCritica,{	TRBRDA->BAU_CODIGO ,;
										"Produto "+TRBPAR->(BY2_CODPRO+BY2_VERPRO)+" Bloqueio "+Dtoc(BBF->BBF_DATINC)+" Vig Ini "+DtoC(TRBPAR->BY2_VIGDE),;
										"Cadastro RDA \ Alterar",;
										"Especialidade Incluida depois da Vigência Inicial Parametrizada no Produto" } )
					TRBPAR->(DbSkip())
					Loop							
				EndIf
				//Verifica se RDA esta com Especialidade Bloqueada
				If	BBF->(MsSeek(xFilial("BBF")+TRBRDA->BAU_CODIGO+PlsIntPad()+TRBRDA->BAX_CODESP)) .And.;
				    !Empty(BBF->BBF_DATBLO) .And.;
				    BBF->BBF_DATBLO <= TRBPAR->BY2_VIGDE
							  
					aadd(	aCritica,{	TRBRDA->BAU_CODIGO ,;
										"Produto "+TRBPAR->(BY2_CODPRO+BY2_VERPRO)+" Bloqueio "+Dtoc(BBF->BBF_DATBLO)+" Vig Ini "+DtoC(TRBPAR->BY2_VIGDE),;
										"Cadastro RDA \ Alterar",;
										"Especialidade bloqueada antes da Vigência Inicial Parametrizada no Produto" } )
					TRBPAR->(DbSkip())
					Loop							
				EndIf
  				//Verifica se RDA esta Local Atd. bloqueado
				If 	!Empty(TRBRDA->BB8_DATBLO) .And.;
					TRBRDA->BB8_DATBLO <= TRBPAR->BY2_VIGDE .and. BY1->BY1_TPPAR = '2'
				  
					aadd(	aCritica,{	TRBRDA->BAU_CODIGO ,;
										"Produto "+TRBPAR->(BY2_CODPRO+BY2_VERPRO)+" Local "+TRBRDA->BAX_CODLOC+"."+TRBRDA->BB8_LOCAL+" Bloqueio "+Dtoc(TRBRDA->BB8_DATBLO)+"Vig Ini "+DtoC(TRBPAR->BY2_VIGDE),;
										"Cadastro RDA \ Complemento",;
										"RDA bloqueada antes da Vigência Inicial Parametrizada no Produto" } )
					TRBPAR->(DbSkip())
					Loop
					
				ElseIf 	!Empty(TRBRDA->BB8_DATBLO) .And.;
						TRBRDA->BB8_DATBLO < TRBPAR->BY2_VIGATE .and. BY1->BY1_TPPAR = '3'
					
					aadd(	aCritica,{	TRBRDA->BAU_CODIGO ,;
										"Produto "+TRBPAR->BY2_CODPRO+" Local "+TRBRDA->BAX_CODLOC+"."+TRBRDA->BB8_LOCAL+" Bloqueio "+Dtoc(TRBRDA->BB8_DATBLO)+"Vig Final "+DtoC(TRBPAR->BY2_VIGATE),;
										"Cadastro RDA \ Complemento",;
										"RDA bloqueada antes da Vigência Final Parametrizada no Produto P/ Cancelamento" } )
					TRBPAR->(DbSkip())
					Loop											
					
				EndIf				
				//Verifica se RDA esta bloqueada
				If 	!Empty(TRBRDA->BAX_DATINC) .And.;
					TRBRDA->BAX_DATINC >= TRBPAR->BY2_VIGDE .and. BY1->BY1_TPPAR = '2' .and. !Empty(TRBPAR->BY2_VIGDE)
				  
					aadd(	aCritica,{	TRBRDA->BAU_CODIGO ,;
										"Produto "+TRBPAR->(BY2_CODPRO+BY2_VERPRO)+" Local/Espec "+TRBRDA->BAX_CODLOC+"."+TRBRDA->BB8_LOCAL+"/"+TRBRDA->BAX_CODESP+" Inclusão "+Dtoc(TRBRDA->BAX_DATINC)+"Vig Ini "+DtoC(TRBPAR->BY2_VIGDE),;
										"Cadastro RDA \ Complemento",;
										"Espcialidade Incluida depois da Vigência Inicial Parametrizada no Grupo" } )
					TRBPAR->(DbSkip())
					Loop
					
				ElseIf 	!Empty(TRBRDA->BAX_DATINC) .And.;
						TRBRDA->BAX_DATINC > TRBPAR->BY2_VIGATE .and. BY1->BY1_TPPAR = '3' .and. !Empty(TRBPAR->BY2_VIGATE)
					
					aadd(	aCritica,{	TRBRDA->BAU_CODIGO ,;
										"Produto "+TRBPAR->(BY2_CODPRO+BY2_VERPRO)+" Local/Espec "+TRBRDA->BAX_CODLOC+"."+TRBRDA->BB8_LOCAL+"/"+TRBRDA->BAX_CODESP+" Inclusão "+Dtoc(TRBRDA->BAX_DATINC)+"Vig Final "+DtoC(TRBPAR->BY2_VIGATE),;
										"Cadastro RDA \ Complemento",;
										"especialidade Incluida depois da Vigência Final Parametrizada no Grupo P/ Cancelamento" } )
					TRBPAR->(DbSkip())
					Loop											
					
				EndIf				  				
  				//Verifica se RDA esta bloqueada
				If 	!Empty(TRBRDA->BAX_DATBLO) .And.;
					TRBRDA->BAX_DATBLO <= TRBPAR->BY2_VIGDE .and. BY1->BY1_TPPAR = '2'
				  
					aadd(	aCritica,{	TRBRDA->BAU_CODIGO ,;
										"Produto "+TRBPAR->(BY2_CODPRO+BY2_VERPRO)+" Local/Espec "+TRBRDA->BAX_CODLOC+"."+TRBRDA->BB8_LOCAL+"/"+TRBRDA->BAX_CODESP+" Bloqueio "+Dtoc(TRBRDA->BAX_DATBLO)+"Vig Ini "+DtoC(TRBPAR->BY2_VIGDE),;
										"Cadastro RDA \ Complemento",;
										"Espcialidade bloqueada antes da Vigência Inicial Parametrizada no Grupo" } )
					TRBPAR->(DbSkip())
					Loop
					
				ElseIf 	!Empty(TRBRDA->BAX_DATBLO) .And.;
						TRBRDA->BAX_DATBLO < TRBPAR->BY2_VIGATE .and. BY1->BY1_TPPAR = '3'
					
					aadd(	aCritica,{	TRBRDA->BAU_CODIGO ,;
										"Grupo "+TRBPAR->(BY2_CODPRO+BY2_VERPRO)+" Local/Espec "+TRBRDA->BAX_CODLOC+"."+TRBRDA->BB8_LOCAL+"/"+TRBRDA->BAX_CODESP+" Bloqueio "+Dtoc(TRBRDA->BAX_DATBLO)+"Vig Final "+DtoC(TRBPAR->BY2_VIGATE),;
										"Cadastro RDA \ Complemento",;
										"especialidade bloqueada antes da Vigência Final Parametrizada no Grupo P/ Cancelamento" } )
					TRBPAR->(DbSkip())
					Loop											
					
				EndIf
				//Se a parametrização para o Grupo nao existir na RDA x Plano Critica
				BBI->(DbSetOrder(1))
				If !BBI->(MsSeek(xFilial("BBI")+TRBRDA->BAU_CODIGO+BY1->BY1_CODOPE+TRBRDA->(BAX_CODLOC+BAX_CODESP)+TRBPAR->BY2_CODPRO))
				
					aadd(aCritica,{TRBRDA->BAU_CODIGO , "LOCAL "+TRBRDA->BAX_CODLOC+" ESPC "+TRBRDA->BAX_CODESP+" PRODUTO "+TRBPAR->BY2_CODPRO, cCritBBI ,"Produto não Paramtrizado na RDA" } )
			        TRBPAR->(DbSkip())
			        Loop		
			        
				Else
   				    //Rotina para Gravação de Alteração ou Exclusão Negociação
				    PlsAltExcNeg (TRBRDA->BAU_CODIGO,;
				    			 TRBRDA->BAX_CODLOC,;
				    			 TRBRDA->BAX_CODESP,;
	 			    			 TRBRDA->BAX_CODSUB,;
				    			 TRBPAR->BY2_CODOPE,;
				    			 TRBPAR->BY2_SEQNEG,;
				    			 TRBPAR->BY2_SEQPAR,;
				    			 Space(4),;
				    			 TRBPAR->(BY2_CODPRO+BY2_VERPRO),;
				    			 aCritica,;
				    			 BY1->BY1_TPPAR,;
				    			 TRBRDA->RECBAX)
				    
				EndIf		
			
			EndIf
        
        EndIf
		
		TRBPAR->(DbSkip())
		
	EndDo

	TRBRDA->(DbSkip())
	
EndDo
TRBPAR->(DbCloseArea())
TRBRDA->(DbCloseArea())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava a Data da Confirmação no arquivo BY1                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
RecLock("BY1",.F.)
	
BY1->BY1_DTCONF := DdataBase
	
BY1->(MsUnlock())

MsgAlert("Parametrização Realizada!")

Return()
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsNovaNegº Autor ³ David de Oliveira  º Data ³  20/10/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Rotina para Gravação de uma Nova Parametrização            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PlsNovaNeg(cCodigo, cCodLoc, cCodEsp, cCodSbEsp, cCodInt, cSeqNeg, cSeqPar, cCodGrp, cCodPro, aCritica, nRecBax)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                                         |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
Local cSql		  := ""           
Local cTabBA8 	  := RetSqlName("BA8")
Local cFilBA8     := xFilial("BA8")
Local cCritBE9 	  := "Cadastro RDA / Complemento / Especialidade / Plano / Procedimento"
Local cChaveBE9   := ''
local nQtd		  := 1
Local aNiveis	  := {}
Local cExecProc   := GetNewPar("MV_PLSESPL","1")
//Grava Fator multiplicador
BAX->(DbGoTo(nRecBax))
Reclock("BAX",.F.)
BAX->BAX_FTAPTO := BY1->BY1_FTAPTO
BAX->BAX_FTENFE := BY1->BY1_FTENFE
BAX->(MsUnlock())
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava informações no nívelde RDA x Plano                                 |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
Reclock("BBI",.T.)
BBI->BBI_FILIAL	:= 	xFilial("BBI")
BBI->BBI_CODIGO	:=	TRBRDA->BAU_CODIGO
BBI->BBI_CODINT :=  cCodInt
BBI->BBI_CODLOC	:=	TRBRDA->BAX_CODLOC
BBI->BBI_CODESP	:=	TRBRDA->BAX_CODESP
BBI->BBI_CODGRU	:= 	cCodGrp
BBI->BBI_CODPRO	:= 	SubStr(cCodPro,1,4)     
BBI->BBI_DESPRO := Posicione("BI3",1,xFilial("BI3")+SubStr(cCodPro,1,4),"BI3_DESCRI")
BBI->BBI_VERSAO := 	SubStr(cCodPro,5,3)
BBI->BBI_ATIVO 	:= 	'1'               
BBI->BBI_CODSUB := cCodSbEsp
BBI->(MsUnlock())

DbSelectArea("BY3")
BY3->(DbSetOrder(1))

DbSelectArea("BE9")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Selicona as Informações referentes aos Procedimentos da Parametrização   |
//³ para gravar a nível de RDA x Plano x Procedimento                        |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
If BY3->(MsSeeK(xFilial("BY3")+cCodInt+cSeqNeg+cSeqPar+cCodGrp+cCodPro))
		
	While 	BY3->(BY3_FILIAL+BY3_CODOPE+BY3_SEQNEG+BY3_SEQPAR+BY3_CODGRU+BY3_CODPRO+BY3_VERPRO) ==;
		    xFilial("BY3")+cCodInt+cSeqNeg+cSeqPar+cCodGrp+cCodPro
		//Seleciona Procedimento na Tabela BA8
		cSql := " SELECT BA8_CDPADP,BA8_NIVEL,BA8_CODPRO, BA8_DESCRI "
		cSql += " FROM "+cTabBA8+" "
		cSql += " WHERE BA8_FILIAL = '"+cFilBA8+"' "
		cSql += " AND BA8_CODTAB = '"+BY3->(BY3_CODOPE+BY3_CODTAB)+"' "			 
		cSql += " AND BA8_CDPADP = '"+BY3->BY3_CODPAD+"' "			 			 
		cSql += " AND BA8_NIVEL = '"+BY3->BY3_NIVEL+"' "			
		cSql += " AND BA8_CODPRO BETWEEN '"+BY3->BY3_PRODE+"' AND '"+BY3->BY3_PROATE+"' "			 
		cSql += " AND "+cTabBA8+".D_E_L_E_T_ <> '*' "
				
		PLSQuery(cSQL,"TRBPRO")
		
		nQtd:=1
		TRBPRO->(DBEval( { | | nQtd ++ }))
		BarGauge2Set(nQtd)
		
		TRBPRO->(DbGoTop())
		
		While !TRBPRO->(EoF())
			
			IncProcG2("Processando [GRUPO-"+cCodGrp+" PRODUTO-"+cCodPro+" PROCEDIMENTO-"+TRBPRO->BA8_CODPRO+"-"+TRBPRO->BA8_DESCRI+"]")
			ProcessMessage()
						
			cChaveBE9  := xFilial("BE9")+cCodInt+cCodigo+cCodLoc+cCodEsp+cCodGrp+SubStr(cCodPro,1,4)+BY3->BY3_CODTAB+TRBPRO->(BA8_CDPADP+BA8_CODPRO)			   	
			
			BE9->(DbSetOrder(11))
			//Verifica se o Procedimento ja Existe na RDA x PLano x Procedimento senão critica
		    If BE9->(MsSeek(cChaveBE9))

	     		aadd(aCritica,{TRBRDA->BAU_CODIGO , "LOCAL "+cCodLoc+" ESPC "+cCodEsp+" PROC "+BY3->BY3_CODTAB+"-"+TRBPRO->BA8_CDPADP+"-"+TRBPRO->BA8_CODPRO , cCritBE9 ,"Procedimento Ja Paramtrizado na RDA" } )
				TRBPRO->(DbSkip())
			 	Loop
			       
			Else
                  
               	Reclock("BE9",.T.)
               	BE9->BE9_FILIAL := xFilial("BE9")
				BE9->BE9_CODIGO := cCodigo
				BE9->BE9_CODTAB := BY3->BY3_CODTAB
				BE9->BE9_CODPAD := TRBPRO->BA8_CDPADP
				BE9->BE9_CODPRO := TRBPRO->BA8_CODPRO
				BE9->BE9_NIVEL  := TRBPRO->BA8_NIVEL
				BE9->BE9_VALCH  := BY3->BY3_VALCH 
				BE9->BE9_BLOPAG := BY3->BY3_BLOPAG
				BE9->BE9_VALREA := BY3->BY3_VALREA
				BE9->BE9_USRECT := BY3->BY3_USRECT
				BE9->BE9_ATIVO  := BY3->BY3_ATIVO
				BE9->BE9_VLRECT := BY3->BY3_VLRECT
				BE9->BE9_PERDES := BY3->BY3_PERDES
				BE9->BE9_CODGRU := cCodGrp
				BE9->BE9_CODPLA := SubStr(cCodPro,1,4)
				BE9->BE9_CODLOC := cCodLoc
				BE9->BE9_CODINT := cCodInt
				BE9->BE9_CODESP := cCodEsp
				BE9->BE9_CODSUB := cCodSbEsp
				BE9->BE9_CDNV01 := Pls361Niv("CDNV01",TRBPRO->BA8_CODPRO,TRBPRO->BA8_CDPADP)
				BE9->BE9_CDNV02 := Pls361Niv("CDNV02",TRBPRO->BA8_CODPRO,TRBPRO->BA8_CDPADP)
				BE9->BE9_CDNV03 := Pls361Niv("CDNV03",TRBPRO->BA8_CODPRO,TRBPRO->BA8_CDPADP)
				BE9->BE9_CDNV04 := Pls361Niv("CDNV04",TRBPRO->BA8_CODPRO,TRBPRO->BA8_CDPADP)
				BE9->BE9_BANDA  := BY3->BY3_BANDA
				BE9->BE9_ATEND  := BY3->BY3_ATEND
				BE9->BE9_URG    := BY3->BY3_URG
				BE9->BE9_ELET   := BY3->BY3_ELET
				BE9->BE9_ATEINT := BY3->BY3_ATEINT
				BE9->BE9_ATEEXT := BY3->BY3_ATEEXT				
				BE9->BE9_INDIC  := BY3->BY3_INDIC
				BE9->BE9_INDAMB := BY3->BY3_INDAMB
				BE9->BE9_NET    := BY3->BY3_NET
				BE9->BE9_CALL   := BY3->BY3_CALL
				BE9->BE9_PF     := BY3->BY3_PF
				BE9->BE9_PJ     := BY3->BY3_PJ
				BE9->BE9_VIGDE  := TRBPAR->BY2_VIGDE
				BE9->BE9_VIGATE := TRBPAR->BY2_VIGATE
               	BE9->(MsUnlock())		
			   		
		    Endif              
					
			TRBPRO->(DbSkip())	
		EndDo
		
		TRBPRO->(DbCloseArea())			
		
		BY3->(DbSkip())
	EndDo

EndIf

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Pls361Niv º Autor ³ David de Oliveira  º Data ³  20/10/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Rotina para Identificar a Eastrutura do Codigo             º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Pls361Niv(cNiv,cCodPro, cCodPad)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaração de Variaveis                                                  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
Local aNiveis := PLSESPNIV(cCodPad)
Local nPos  	:= aScan(aNiveis[2],{|x| x[4] = cNiv})
Local cCodAux   := ''

If nPos > 0 
    //Grava estrututa do Codigo (Grupo, Sub-Grupo, Item)
	cCodAux := SubStr(cCodPro,aNiveis[nPos,1],aNiveis[nPos,2])
	
EndIf

Return(cCodAux)
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PlsNovaNegº Autor ³ David de Oliveira  º Data ³  20/10/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Rotina para Gravação de Alteração ou Exclusão de			  º±±
±±º          ³ 	Parametrizacao                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PlsAltExcNeg(cCodigo, cCodLoc, cCodEsp, cCodSbEsp, cCodInt, cSeqNeg, cSeqPar, cCodGrp, cCodPro, aCritica,cTip,nRecBax)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaração de Variaveis                                                  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
Local cSql		  := ""           
Local cTabBA8 	  := RetSqlName("BA8")
Local cFilBA8     := xFilial("BA8")
Local cCritBE9 	  := "Cadastro RDA / Complemento / Especialidade / Plano / Procedimento"
Local cChaveBE9   := ''
Local nQtd		  := 1
Local lAlt		  := .T.
Local lIntExt     := .T.
Local aNiveis	  := {}
//Grava Fator multiplicador
BAX->(DbGoTo(nRecBax))
Reclock("BAX",.F.)
BAX->BAX_FTAPTO := BY1->BY1_FTAPTO
BAX->BAX_FTENFE := BY1->BY1_FTENFE
BAX->(MsUnlock())

DbSelectArea("BY3")
BY3->(DbSetOrder(1))

DbSelectArea("BE9")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Selicona as Informações referentes aos Procedimentos da Parametrização   |
//³ para gravar a nível de RDA x Plano x Procedimento                        |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
If BY3->(MsSeeK(xFilial("BY3")+cCodInt+cSeqNeg+cSeqPar+cCodGrp+cCodPro))
	//Obtem a estrutura de Codificação do Procedimento (Ex.: Grupo, Sub-Grupo e Item)
	aNiveis := PLSESPNIV(BY3->BY3_CODPAD)
	//Seleciona Procedimento na Tabela BA8
	While 	BY3->(BY3_FILIAL+BY3_CODOPE+BY3_SEQNEG+BY3_SEQPAR+BY3_CODGRU+BY3_CODPRO+BY3_VERPRO) ==;
		    xFilial("BY3")+cCodInt+cSeqNeg+cSeqPar+cCodGrp+cCodPro
		
		cSql := " SELECT BA8_CDPADP,BA8_NIVEL,BA8_CODPRO, BA8_DESCRI "
		cSql += " FROM "+cTabBA8+" "
		cSql += " WHERE BA8_FILIAL = '"+cFilBA8+"' "
		cSql += " AND BA8_CODTAB = '"+BY3->(BY3_CODOPE+BY3_CODTAB)+"' "			 
		cSql += " AND BA8_CDPADP = '"+BY3->BY3_CODPAD+"' "			 			 
		cSql += " AND BA8_NIVEL = '"+BY3->BY3_NIVEL+"' "			
		cSql += " AND BA8_CODPRO BETWEEN '"+BY3->BY3_PRODE+"' AND '"+BY3->BY3_PROATE+"' "			 
		cSql += " AND "+cTabBA8+".D_E_L_E_T_ <> '*' "
		
		PLSQuery(cSQL,"TRBPRO")
		
		nQtd:=1
		TRBPRO->(DBEval( { | | nQtd ++ }))
		BarGauge2Set(nQtd)
		
		TRBPRO->(DbGoTop())
		
		While !TRBPRO->(EoF())
			
			IncProcG2("Processando [GRUPO-"+cCodGrp+" PRODUTO-"+cCodPro+" PROCEDIMENTO-"+TRBPRO->BA8_CODPRO+"-"+TRBPRO->BA8_DESCRI+"]")
			ProcessMessage()
			//Verifica se o Procedimento não Existe na RDA x PLano x Procedimento senão critica
			cChaveBE9  := xFilial("BE9")+cCodInt+cCodigo+cCodLoc+cCodEsp+cCodGrp+SubStr(cCodPro,1,4)+BY3->BY3_CODTAB+TRBPRO->(BA8_CDPADP+BA8_CODPRO)			   	
			
			BE9->(DbSetOrder(11))
					   		
		    If BE9->(MsSeek(cChaveBE9))

	     		While !BE9->(EoF()) .and. 	BE9->(BE9_FILIAL+BE9_CODINT+BE9_CODIGO+BE9_CODLOC+BE9_CODESP+BE9_CODGRU+BE9_CODPLA+BE9_CODTAB+BE9_CODPAD+BE9_CODPRO) =;
   											cChaveBE9
	   				//Tratamento para ALteração de Negociação
	   				If cTip = '2'
		   				//Verifica a Vigencia Informada e Parametrizada na RDA x Plano x Procedimento
		   				If 	!Empty(BE9->BE9_VIGATE) .OR.;
		   					BE9->BE9_VIGATE > TRBPAR->BY2_VIGDE .OR.;
		   					BE9->BE9_VIGDE > TRBPAR->BY2_VIGDE
			   				
			   				lAlt := .F.
			   					   				
		   				Else
			   				
			   				Reclock("BE9",.F.)
			   				BE9->BE9_VIGATE := TRBPAR->BY2_VIGDE-1 
			   				BE9->(MsUnlock())   				
			   				
			               	Reclock("BE9",.T.)
			               	BE9->BE9_FILIAL := xFilial("BE9")
							BE9->BE9_CODIGO := cCodigo
							BE9->BE9_CODTAB := BY3->BY3_CODTAB
							BE9->BE9_CODPAD := TRBPRO->BA8_CDPADP
							BE9->BE9_CODPRO := TRBPRO->BA8_CODPRO
							BE9->BE9_NIVEL  := TRBPRO->BA8_NIVEL
							BE9->BE9_VALCH  := BY3->BY3_VALCH 
							BE9->BE9_BLOPAG := BY3->BY3_BLOPAG
							BE9->BE9_VALREA := BY3->BY3_VALREA
							BE9->BE9_USRECT := BY3->BY3_USRECT
							BE9->BE9_ATIVO  := BY3->BY3_ATIVO
							BE9->BE9_VLRECT := BY3->BY3_VLRECT
							BE9->BE9_PERDES := BY3->BY3_PERDES
							BE9->BE9_CODGRU := cCodGrp
							BE9->BE9_CODPLA := SubStr(cCodPro,1,4)
							BE9->BE9_CODLOC := cCodLoc
							BE9->BE9_CODINT := cCodInt
							BE9->BE9_CODESP := cCodEsp
							BE9->BE9_CODSUB := cCodSbEsp
							BE9->BE9_CDNV01 := Pls361Niv("CDNV01",TRBPRO->BA8_CODPRO,TRBPRO->BA8_CDPADP)
							BE9->BE9_CDNV02 := Pls361Niv("CDNV02",TRBPRO->BA8_CODPRO,TRBPRO->BA8_CDPADP)
							BE9->BE9_CDNV03 := Pls361Niv("CDNV03",TRBPRO->BA8_CODPRO,TRBPRO->BA8_CDPADP)
							BE9->BE9_CDNV04 := Pls361Niv("CDNV04",TRBPRO->BA8_CODPRO,TRBPRO->BA8_CDPADP)
							BE9->BE9_BANDA  := BY3->BY3_BANDA
							BE9->BE9_ATEND  := BY3->BY3_ATEND
							BE9->BE9_URG    := BY3->BY3_URG
							BE9->BE9_ELET   := BY3->BY3_ELET
							BE9->BE9_ATEINT := BY3->BY3_ATEINT
							BE9->BE9_ATEEXT := BY3->BY3_ATEEXT							
							BE9->BE9_INDIC  := BY3->BY3_INDIC
							BE9->BE9_INDAMB := BY3->BY3_INDAMB
							BE9->BE9_NET    := BY3->BY3_NET
							BE9->BE9_CALL   := BY3->BY3_CALL
							BE9->BE9_PF     := BY3->BY3_PF
							BE9->BE9_PJ     := BY3->BY3_PJ
							BE9->BE9_VIGDE  := TRBPAR->BY2_VIGDE
							BE9->BE9_VIGATE :=	TRBPAR->BY2_VIGATE
			               	BE9->(MsUnlock())
			               	
			               	lAlt := .T.
		
						EndIf	
  	   				//Tratamento para ALteração de Negociação
			        ElseIf cTip = '3'
   		   				//Verifica a Vigencia Informada e Parametrizada na RDA x Plano x Procedimento
			        	If 	!Empty(BE9->BE9_VIGATE) .OR.;
		   					BE9->BE9_VIGATE > TRBPAR->BY2_VIGATE .OR.;
		   					BE9->BE9_VIGDE > TRBPAR->BY2_VIGATE
			   				
			   				lAlt := .F.
			   					   				
		   				Else
			   				
			   				If BE9->BE9_ATEINT = BY3->BY3_ATEINT .And.;
			   				   BE9->BE9_ATEEXT = BY3->BY3_ATEEXT

				   				Reclock("BE9",.F.)
				   				BE9->BE9_VIGATE := TRBPAR->BY2_VIGATE  
				   				BE9->(MsUnlock())
				   				
				   				lAlt 	:= .T.
				   				lIntExt := .T.
				   			Else
				   			
				   				lIntExt := .F.
				   			   				
							EndIf

			   			EndIf
			   							        
			        EndIf
			        
			        BE9->(DbSkip())
			   	EndDo
			   	//Critica de Alteração
			   	If !lAlt
			        
			        aadd(aCritica,{TRBRDA->BAU_CODIGO , "LOCAL "+cCodLoc+" ESPC "+cCodEsp+" PROC "+BY3->BY3_CODTAB+"-"+TRBPRO->BA8_CDPADP+"-"+TRBPRO->BA8_CODPRO , cCritBE9 ,"Não Encontrado Vigência em abero ou menor do que o Parametro" } )
			        
			    EndIf
			    //Critica de Exclusão
			    If !lIntExt
			    
			    	aadd(aCritica,{TRBRDA->BAU_CODIGO , "LOCAL "+cCodLoc+" ESPC "+cCodEsp+" PROC "+BY3->BY3_CODTAB+"-"+TRBPRO->BA8_CDPADP+"-"+TRBPRO->BA8_CODPRO , cCritBE9 ,"Tipo de Atendimento (INT/EXT) Diferentes do Parametrizado na RDA" } )	
			    	
			    EndIf
		    Endif              
					
			TRBPRO->(DbSkip())	
		EndDo			
		
		TRBPRO->(DbCloseArea())
		
		BY3->(DbSkip())
		
	EndDo

EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSA660LEG ³ Autor ³ David de Oliveirata ³ Data ³ 20.10.06 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Exibe a legenda...                                         ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PL361Leg()

BrwLegenda(cCadastro,"Status" ,aCdCores)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±±
±±³Funcao    ³ PLSA660LEG ³ Autor ³ David de Oliveira   ³ Data ³ 20.10.06 ³±±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±±
±±³Descricao ³ Rotina para Copia de Negociação                            ³±±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function PL361COP()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaração de Variaveis                                                  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
Local aPrmt 	:= {}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Rotina do Markbrowse de selecao de parametrizações                       |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
aPrmt 		:= PL361MRK()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se foi selecionado alguma parametrização                        |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
If Len(aPrmt) > 0

	Processa({|| Run_Copia(aPrmt)},"Copiando...")
	
Else
    MsgAlert("Não existe Parametrizações Selecionadas")
    MsgStop("A Cópia Não será feita!")
    Return
EndIf

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Run_Copia º Autor ³ David de Oliveira  º Data ³  20.10.06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Codigo para copia de Prametrizações                        º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PLS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function Run_Copia(aPrmt)
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaração de Variaveis                                                  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
LOCAL adados  :={}
LOCAL ncols   := 0
LOCAL nCont   := 0
LOCAL nSeqNeg := 0
LOCAL cCampo  := ""
LOCAL cChave  := ""
LOCAL G,H,I,J,K,L,nI

LOCAL aArray  :=	{{"BY0","BY0_FILIAL+BY0_CODOPE+BY0_SEQNEG"},;
				 {"BY1","BY1_FILIAL+BY1_CODOPE+BY1_SEQNEG"},;
				 {"BY2","BY2_FILIAL+BY2_CODOPE+BY2_SEQNEG"},;
				 {"BY3","BY3_FILIAL+BY3_CODOPE+BY3_SEQNEG"}}
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Alimenta vaiaveis de Apoio                                               |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
nSeqNeg := PLS361SEQ("BY0","BY0_SEQNEG")
cChave  := BY0->(BY0_CODOPE+BY0_SEQNEG)

ProcRegua(Len(aArray))

For i:= 1 To Len(aArray)
    aDados:={}
    nCols :=Len(&(aArray[i,1])->(DbStruct()))
    nCont := 0
	dbSelectArea(aArray[i,1])
	dbSetOrder(1)
    If MsSeek(xFilial(aArray[i,1])+cChave)
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Carrega matriz com o registro com os dados a serem clonado                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	   While !(&(aArray[i,1])->(Eof())) .and. ( xFilial(aArray[i,1])+cChave == &(aArray[i,2]) )
	   	   If 	aArray[i,1] == "BY0" .OR.;
	   	   		(Ascan(aPrmt,{|x| x[1] = &(aArray[i,1]+"->"+aArray[i,1]+"_SEQPAR") }) > 0) 
		   	   nCont++
			   aadd(aDados,Array(nCols))
			   For nI := 1 to nCols
			     aDados[nCont,nI] := &(aArray[i,1])->(FieldGet(nI))
			   Next                           			   
		   EndIf
		   &(aArray[i,1])->(DbSkip())
	   End	   
       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	   //³Grava as informaçoes clonadas                                                       ³
	   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
       For h:=1 to Len(aDados)
	       
	       RecLock(aArray[i,1],.T.)
           For g:= 1 to nCols
               &(aArray[i,1])->(FieldPut(g,aDados[h,g]))
           Next 
 	       //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	       //³Grava as informaçoes especificas de cada Copia                                       ³
	       //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
		   If aArray[i,1] == "BY0"
		   	   &(aArray[i,1])->(FieldPut(FieldPos("BY0_SEQNEG"),nSeqNeg))
           ElseIf aArray[i,1] == "BY1"
           		&(aArray[i,1])->(FieldPut(FieldPos("BY1_SEQNEG"),nSeqNeg))
           		&(aArray[i,1])->(FieldPut(FieldPos("BY1_CONF"),""))
         		&(aArray[i,1])->(FieldPut(FieldPos("BY1_DTCONF"),StoD("")))
	       ElseIf aArray[i,1] == "BY2"                                   
	           &(aArray[i,1])->(FieldPut(FieldPos("BY2_SEQNEG"),nSeqNeg))
	       ElseIf aArray[i,1] == "BY3"
	           &(aArray[i,1])->(FieldPut(FieldPos("BY3_SEQNEG"),nSeqNeg))
	       EndIf                                               
	                  
	       &(aArray[i,1])->(MsUnlock())		
	       
       Next
    EndIf                               
    IncProc()
Next
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³PL361MRK   ºAutor  ³David de Oliveira   º Data ³  20.10.06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina markbrowse para selecionar Parametrizacoes          º±±
±±º          ³ a erem clonadas                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PLS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PL361MRK()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaração de Variaveis                                                  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
Local aDados 	:= {}
Local aPrmt	 	:= {}
Local nCnt
Local oDlgMar
Local oDados
Local bOk		:= {|| nOpca := 1, oDlgMar:End() }
Local bCancel	:= {|| nOpca := 2, oDlgMar:End() }
Local nOpca		:= 0

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Posiciona nas parametrizações da Negociação Posicionada                  |
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
BY1->( dbSetorder(01) )
If BY1->( MsSeek(xFilial("BY1")+BY0->(BY0_CODOPE+BY0_SEQNEG)))
	//Filtra as Parametrizações da Negociação Posicionada
	BY1->( dbEval({|| Aadd(aDados, {.F., BY1_SEQPAR, BY1_TPPAR, BY1_DESC, BY1_CONF, BY1_DTCONF })},,;
								 	{|| BY1_FILIAL+BY1_CODOPE+BY1_SEQNEG == xFilial("BY0")+BY0->(BY0_CODOPE+BY0_SEQNEG)}) )
	               
	DEFINE MSDIALOG oDlgMar TITLE "Selecione as Parametrizações Desejadas" FROM 018,005 TO 28, 100 
	
	oDados := TcBrowse():New( 013, 002, 372, 062,,,, oDlgMar,,,,,,,,,,,, .F.,, .T.,, .F., )
	
	ADD COLUMN TO oDados BITMAP DATA IF(!aDados[oDados:nAt,1],;
										LoadBitmap( GetResources(), "LBNO" ),;
										LoadBitmap( GetResources(), "LBOK" )) TITLE "" WIDTH 015 NOHILITE
	
	oDados:AddColumn(TcColumn():New("Codigo Parametrização",nil,nil,nil,nil,nil,075,.F.,.F.,nil,nil,nil,.F.,nil))
	oDados:ACOLUMNS[2]:BDATA     := {|| aDados[oDados:nAt,2] }
	
	oDados:AddColumn(TcColumn():New("Tipo Parametrização",nil,nil,nil,nil,nil,115,.F.,.F.,nil,nil,nil,.F.,nil))
	oDados:ACOLUMNS[3]:BDATA     := {|| X3COMBO("BY1_TPPAR",aDados[oDados:nAt,3]) }
	
	oDados:AddColumn(TcColumn():New("Descricao",nil,nil,nil,nil,nil,155,.F.,.F.,nil,nil,nil,.F.,nil))
	oDados:ACOLUMNS[4]:BDATA     := {|| aDados[oDados:nAt,4] }
	
	oDados:AddColumn(TcColumn():New("Confirma Negociação",nil,nil,nil,nil,nil,195,.F.,.F.,nil,nil,nil,.F.,nil))
	oDados:ACOLUMNS[5]:BDATA     := {|| X3COMBO("BY1_CONF",aDados[oDados:nAt,5]) }
	
	oDados:AddColumn(TcColumn():New("Data Confirmação",nil,nil,nil,nil,nil,235,.F.,.F.,nil,nil,nil,.F.,nil))
	oDados:ACOLUMNS[6]:BDATA     := {|| aDados[oDados:nAt,6] }
	
	oDados:BLDBLCLICK := {|| (aDados[oDados:nAt][1] := Iif(aDados[oDados:nAt][1], .F., .T.),;
							  oDados:SetArray(aDados),;
							  oDados:Refresh()) }
	oDados:SetArray(aDados)
	oDados:Refresh()
	
	ACTIVATE MSDIALOG oDlgMar ON INIT Eval({||EnChoiceBar(oDlgMar,{||Eval(bOk)},{||Eval(bCancel)},.F.)} )
	//Obtem as parametrizações selecionadas e grava no Array de Apoio	
	If nOpca == K_OK
		For nCnt := 1 To Len(aDados)  
			If aDados[nCnt][1]
				AADD(aPrmt,{aDados[nCnt][2]})
			Endif
		Next
	Endif

Else 

	MsgStop("Não foram encontradas Parametrizações")

EndIf

Return(aPrmt)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³Pls361Vld  ºAutor  ³David de Oliveira   º Data ³  20.10.06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina para valiadção dos Dados Incluidos nas tabelas    º±±
±±º          ³ BY2 e BY3                                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PLS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function Pls361Vld(cAlias)
//Declaração de Variaveis
Local lRet := .T.
//CAse para identificaçãod a Tabelas que sera Analisada
Do Case
	Case cAlias = "BY2"
    	If (!Empty(M->BY2_CODGRU) .and. aScan(oGet01:Acols,{|x| x[4] = M->BY2_CODGRU}) > 0) .OR.;
    	   (!Empty(M->(BY2_CODPRO+BY2_VERPRO)) .AND. aScan(oGet01:Acols,{|x| x[5]+x[6] = M->(BY2_CODPRO+BY2_VERPRO)}) > 0)	
    		MsgAlert("Grupo ou Produto ja Informado na Parametrização")
    		lRet := .F.
    	EndIf
 	Case cAlias = "BY3"
     	If (aScan(oGet02:Acols,{|x|	x[7]  = M->BY3_CODTAB .AND.;
     								X[9]  = M->BY3_CODPAD .AND.;
     								X[11] <= M->BY3_PRODE .AND. M->BY3_PRODE <= X[12]}) > 0)
        	MsgAlert("Procedimento De ja Informado na Parametrização ou em algum Intervalo")
    		lRet := .F.    		
  		ElseIf (aScan(oGet02:Acols,{|x|	x[7]  = M->BY3_CODTAB .AND.;
     								X[9]  = M->BY3_CODPAD .AND.;
     								X[11] <= M->BY3_PROATE .AND. M->BY3_PROATE <= X[12]}) > 0)
        	MsgAlert("Procedimento Até ja Informado na Parametrização ou em algum Intervalo")
    		lRet := .F.
  		ElseIf (aScan(oGet02:Acols,{|x|	x[7]  = M->BY3_CODTAB .AND.;
     								X[9]  = M->BY3_CODPAD .AND.;
     								((M->BY3_PRODE <= X[11] .AND. X[11] <= M->BY3_PROATE) .OR. (M->BY3_PRODE <= X[12] .AND. X[12] <= M->BY3_PROATE))}) > 0)
			MsgAlert("Ja existe Procedimentos Parametrizados neste Intervalo")
    		lRet := .F.
  		EndIf
EndCase

Return lRet

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³pPL361SEQ  ºAutor  ³David de Oliveira   º Data ³  20.10.06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina para incremento de sequencia de Negociação e       º±±
±±º          ³ Parametrização                                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ PLS                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function PLS361SEQ(cArq,cCampo)
//Declaracao de variaveis
Local cSeq := ""
Local cSql := ""
Local cArqAlias := RetSqlName(cArq)
//query para selecionar ultima sequencia
cSql := " SELECT MAX("+cCampo+") AS SEQ"
cSql += " FROM "+cArqAlias+" "
cSql += " WHERE "+cArq+"_FILIAL = '"+xFilial(cArq)+"' " 
cSql += " AND "+cArq+"_CODOPE = '"+PlsIntPad()+"' "
If cArq = "BY1"
	cSql += " AND BY1_SEQNEG = '"+BY0->BY0_SEQNEG+"' "	
EndIf
cSql += " AND D_E_L_E_T_ <> '*' "  

PLSQuery(cSQL,"TrbSeq")
//incrementa última sequencia com +1
cSeq := StrZero(val(TrbSeq->SEQ)+1,6)

TrbSeq->(DbCloseArea())

Return cSeq 

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³MenuDef   ³ Autor ³ Darcio R. Sporl       ³ Data ³19/04/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Utilizacao de menu Funcional                               ³±±
±±³          ³                                                            ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³    1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³   DATA   ³ Programador   ³Manutencao efetuada                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³          ³               ³                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
Private aRotina := {	{ STRPL01 , 'AxPesqui' 		, 0 , K_Pesquisar  	, 0 , .F.},; //'Pesquisar'
                        { STRPL02 , "AxVisual" 		, 0 , K_Visualizar 	, 0 , Nil},; //'Visualizar'
                        { STRPL03 , "AxInclui" 		, 0 , K_Incluir    	, 0 , Nil},; //'Incluir'
                        { STRPL04 , "PL361MOVA" 	, 0 , K_Alterar    	, 0 , Nil},; //'Alterar'
                        { STRPL05 , "PL361MOVA" 	, 0 , K_Excluir    	, 0 , Nil},; //"Excluir"
                        { STR0001 , "PL361COP()" 	, 0 , K_Excluir    	, 0 , Nil},; //"Copia"
                        { STR0008 , "PLSA361BRW"	, 0 , K_Alterar		, 0 , Nil}}
Return(aRotina)