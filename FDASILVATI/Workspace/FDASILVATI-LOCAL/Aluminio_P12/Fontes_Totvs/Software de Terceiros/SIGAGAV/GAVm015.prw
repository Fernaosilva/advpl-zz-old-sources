#include "protheus.ch"
#include "gavm015.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GAVM015   ºAutor  ³Alexandre B. Silva  º Data ³  21/06/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de reversão de pré-faturas.                         º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGAV                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                             
Function GAVM015

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aArea			:= GetArea()
Local cPerg			:= 'GVM15A    ' // Pergunta padrão (SX1).
Local aCabecBrw		:= {} // Cabecalho de exibicao do arquivo de trabalho
Local cMarca		:= "" // Para uso no markbrowse
Local cArqTmp		:= ""
Local cIndTmp		:= ""

Local aCores := { { "FSP_STATUS == '1'","BR_AMARELO_OCEAN"},;
						{ "FSP_STATUS == '2'","BR_VERDE_OCEAN"},;
						{ "FSP_STATUS == '4'","BR_PRETO_OCEAN" } }

Private cCadastro := STR0001   //"Reversão de Pré-Faturas"

Private aRotina := 	MenuDef()
								
Private aRecFSP	:= {}
Private oMarkFSP	

Private cAlias	:= "" // Alias do arquivo de trabalho - tem que ser private

/*ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
  ³ Variaveis utilizadas para parametros                                           ³
  ³ mv_par01        //  Pre-Fatura de                                              ³
  ³ mv_par02        //  Pre-Fatura ate                                             ³
  ³ mv_par03        //  Cliente de                                                 ³
  ³ mv_par04        //  Loja de                                                    ³
  ³ mv_par05        //  Cliente ate                                                ³
  ³ mv_par06        //  Loja ate                                                   ³
  ³ mv_par07        //  Reverte apontamentos manuais (1=Sim,2=Não)                 ³
  ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
	
AjustaSX1(cPerg)
	
If Pergunte(cPerg,.T.)

	MsAguarde({ || cAlias := MontaTrb(aCabecBrw,@cArqTmp,@cIndTmp) } , STR0023	)  // Executa filtro //"Aguarde. Filtrando registros."

	If !Empty(cAlias) // Gerou arquivo temporario

		cMarca := GetMark(,cAlias,"FSP_OK") // Recebe marca para utilização no borwse

		// Abre markbrowse na area temporaria
		MarkBrow(cAlias,"FSP_OK",,aCabecBrw,,cMarca,"GVM015MAll()",,,,"GVM015Mark()",{ | _oM | oMarkFSP := GetMarkBrow() },,,aCores)
		
		(cAlias)->(DbCloseArea())
	
		If File(cIndTmp+OrdBagExt())
			FErase(cIndTmp+OrdBagExt())
		EndIf
	
		If File(cArqTmp+".DBF")
			FErase(cArqTmp+".DBF")
		EndIf
		
	EndIf

EndIf
	
RestArea(aArea)

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GVM015Leg   ³ Autor ³ Alexandre B. Silva    ³ Data ³ 21/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Define a legenda (verde ou vermelha) do markbrowse            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM015Leg()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVM015                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                         
Function GVM015Leg         

Return FSP->FSP_STATUS $ '3|5|6'

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GVM015Vis   ³ Autor ³ Alexandre B. Silva    ³ Data ³ 04/07/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Visualização de pre-fatura (axvisual)                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM015Vis()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVM015                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                         
Function GVM015Vis(cAlias,nReg,nOpc)

Local aArea 	:= GetArea()
Local cCadBkp 	:= cCadastro

FSP->(DbGoTo((cAlias)->NUMREC))
GAVM009A("FSP",(cAlias)->NUMREC,nOpc)

RestArea(aArea)
cCadastro := cCadBkp

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GVM015MAll  ³ Autor ³ Alexandre B. Silva    ³ Data ³ 21/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava marca no campo OK, de todos os registros do Browse      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM015MAll()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVM015                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                         
Function GVM015MAll

Local aArea		:= GetArea()

(cAlias)->(DbGoTop())

While !(cAlias)->(Eof()) 

	GVM015Mark()                    
	
	(cAlias)->(DbSkip())
	
Enddo

RestArea(aArea)

MarkBRefresh()

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GVM015Mark  ³ Autor ³ Alexandre B. Silva    ³ Data ³ 21/06/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Grava marca no campo OK, do registro atual do Browse          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM015Mark()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVM015                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                         
Function GVM015Mark

Local cMarca 	:= ThisMark()
Local nPosRec	:= 0  
Local nTamOK	:= TamSX3("FSP_OK")[1]

(cAlias)->(RecLock(cAlias,.F.))
	
If (cAlias)->(IsMark("FSP_OK",cMarca))
		
	(cAlias)->FSP_OK := Space(nTamOK)
			
	nPosRec := aScan(aRecFSP,{ |_x| _x[1]==(cAlias)->NUMREC } )
	aDel(aRecFSP,nPosRec)
	aSize(aRecFSP,Len(aRecFSP)-1)
		
Else                           
		
	(cAlias)->FSP_OK := cMarca

	aAdd(aRecFSP,{(cAlias)->NUMREC,(cAlias)->FSP_NUMPFA})
		
EndIf                     
		
(cAlias)->(MsUnlock())

MarkBRefresh()

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM015REV  | Autor ³ Alexandre B. Silva  ³ Data ³21/06/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a reversão (exclusão) de pre-faturas                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM015Rev()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM015                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                                                    
Function GVM015Rev(cAlias,nReg,nOpc)   

Local nLoopFSP	:= 0 // Controle de Laço
Local nLenFSP	:= Len(aRecFSP) // Número de elementos selecionados
Local oProcess  // Objeto do processo 
Local cMensagem	:= "" // Msg de retorno da rotina de reversão
Local aMensagens	:= {} // Array com as mensagens de erro retornadas pela rotina de reversão

If nLenFSP == 0 // Não há pré-faturas selecionadas

	MsgStop(STR0024) // "Não foi selecionada nenhuma pré-fatura para reversão."

ElseIf MsgYesNo(STR0022) // "Confirma reversão da(s) Pré-Fatura(s)?"

	/*
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Faz a classificação do array de pré-faturas por ordem ³
	//³decrescente de número                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	*/

	aRecFSP	:= aSort(aRecFSP,,,{ |_x,_y| _x[2] > _y[2] } )

	/*
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Envia para processamento³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	*/               

	For nLoopFSP := 1 to nLenFSP
	
		cMensagem	:= ""

		oProcess:=	MsNewProcess():New( {|| cMensagem := GVM015RvPF(aRecFSP[nLoopFSP][1],oProcess)})
		oProcess:Activate()                            
		
		If !Empty(cMensagem)
		
			aAdd(aMensagens,cMensagem)
			
		EndIf
		
	Next nLoopFSP
	
	If !Empty(aMensagens)
	
		BMKLogErr(aMensagens,.T.)
		
	EndIf
		
	oMarkFSP:oWnd:oParent:End()

EndIf
	
Return NIL     

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM015RvPF | Autor ³ Alexandre B. Silva  ³ Data ³21/06/2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Faz a reversão (exclusão) de pre-faturas                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM015RvPF(nRecno,oProcess)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM015                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                                                                                                    
Function GVM015RvPF(nRecno,oProcess)

Local aRecnos 		:= {} // Array auxiliar para guardar os recnos e valores dos apontamentos e assuntos atualiza-los
Local nValAux		:= 0
Local nLoop			:= 0         
Local nLenAux		:= 0   
Local aRefFTI		:= {} // Array com referências de grupos de despesa para atualização de status
Local nTotHor		:= 0.00 // Total de horas da pre-fatura, para subtração no campo FS4->FS4_HORFAT
Local lUltPFat		:= .T.             
Local cMensagem		:= "" // Mensagem de erro
Local lRevPrim		:= .F.
Local lGVM015REV	:= ExistBlock("GVM015REV")
Local aRecsFS4		:= {} // Array de recnos de condicoes financeiras

FSL->(DbOrderNickName("FSL_IDPFAT")) // Apontamentos de honorários
FSI->(DbOrderNickName("FSI_IDPFAT")) // Apontamentos de despesas
FTI->(DbOrderNickName("FTI_CODIGO")) // Grupo de despesas
FSR->(DbOrderNickName("FSR_IDPFAT")) // Apontamentos de eventos contratuais
FS8->(DbOrderNickName("FS8_IDPAI"))  // Tabela de retificações
FSP->(DbOrderNickName("FSP_IDPFAT")) // Pré-faturas
FTP->(DbOrderNickName("FTP_IDPFAT")) // Controle de Pre-Faturas
FSC->(DbOrderNickName("FSC_CODIGO")) // Contratos
FTH->(DbOrderNickName("FTH_CODIGO")) // Junção de contratos
FTC->(DbOrderNickName("FTC_IDPFAT")) // Controle de periodos

FSP->(DbGoTo(nRecno)) // Posiciona pré-fatura

// Procura arquivo de controle da pre-fatura  

FTP->(DbSeek(xFilial("FTP")+FSP->FSP_IDPFAT)) 
/*
If FSP->FSP_DATA < GavDtUltPF(FTP->FTP_CONTRA)

	cMensagem := STR0025 + FSP->FSP_NUMPFA + STR0026 // "A Pré-Fatura " ##### " não pode ser revertida, pois existe(m) Pré-Fatura(s) posteriores."
	
Else
*/
	oProcess:SetRegua1(11)
	oProcess:IncRegua1(STR0008,0) // "Andamento Global"
	
	// Ponto de Entrada antes da reversão
	If lGVM015REV
		ExecBlock("GVM015REV",.F.,.F.)
	EndIf

	Begin Transaction
	
		/*
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tratametno dos apontamentos de honorarios³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		*/
		
		oProcess:SetRegua2(FSL->(LastRec()))
	
		aRecnos := {}
	
		FSL->(DbSeek(xFilial("FSL")+FSP->FSP_IDPFAT))                              
		
		While !FSL->(Eof()) .and. FSL->FSL_FILIAL == xFilial("FSL") .and. FSL->FSL_IDPFAT == FSP->FSP_IDPFAT
		
			oProcess:IncRegua2(STR0009) // "Selecionando apontamentos para reversão."
		
			/*
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Exclusão dos registros filhos, quando for necessário ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			*/ 
			
			lRevPrim := .F. // Para reversao do flag de apontamento primario qdo for adiamento

			FS8->(DbSeek(xFilial("FS8")+"FSL"+FSL->FSL_MSIDEN))
			While !FS8->(Eof()) .and. FS8->FS8_FILIAL == xFilial("FS8") .and. FS8->FS8_ALIAS == "FSL" .and. ;
						FS8->FS8_IDPAI == FSL->FSL_MSIDEN
			
				If FS8->FS8_CODCRI == "016" 
					
					If mv_par07 == 1 .or. !Empty(FS8->FS8_ORIGEM)
				     
						GAVDelApo("FSL",FSL->(Recno()),.F.,"3")
						lRevPrim := .T.
						
					EndIf

//					Exit //Comentado temporariamente, para conter maiores problemas com adiamentos duplicados
								
				EndIf
		
				FS8->(DbSkip())
				
			Enddo	                 
	
			/*
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Reversão das retificações efetuadas³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			*/ 
			
			nValAux := GavDelReti("FSL",FSL->FSL_MSIDEN,Nil,{"014"},mv_par07==1)

			aAdd(aRecnos,{FSL->(Recno()),nValAux,lRevPrim})
		
			FSL->(DbSkip())
					
		Enddo                                              
		
		oProcess:IncRegua1(STR0008) // "Andamento Global"	
		
		nLenAux := Len(aRecnos)                           
		
		oProcess:SetRegua2(nLenAux)	
		
		For nLoop := 1 to nLenAux  
		
			oProcess:IncRegua2(STR0010) // "Atualizando apontamentos."
		
			FSL->(DbGoTo(aRecnos[nLoop][1]))                                                   
			
			nTotHor	+= FSL->FSL_SALDO
			
			FSL->(RecLock("FSL",.F.))
			
			FSL->FSL_SALDO += aRecnos[nLoop][2]
			FSL->FSL_APPRIM := If(aRecnos[nLoop][3],"2",FSL->FSL_APPRIM)
			FSL->FSL_IDPFAT 	:= " "
					
			FSL->(MsUnlock())
			
			FSL->(FKCommit())		
			
		Next nLoop
		
		oProcess:IncRegua1(STR0008) // "Andamento Global"	
		     
		/*
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tratametno dos apontamentos de despesas  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		*/
		                                                      
		oProcess:SetRegua2(FSI->(LastRec()))	
		
		aRecnos := {}	
		
		FSI->(DbSeek(xFilial("FSI")+FSP->FSP_IDPFAT))
		
		While !FSI->(Eof()) .and. FSI->FSI_FILIAL == xFilial("FSI") .and. FSI->FSI_IDPFAT == FSP->FSP_IDPFAT
		
			oProcess:IncRegua2(STR0009) // "Selecionando apontamentos para reversão."
		
			/*
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Exclusão dos registros filhos, quando for necessário ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			*/ 
			
			lRevPrim := .F. // Para reversao do flag de apontamento primario qdo for adiamento

			FS8->(DbSeek(xFilial("FS8")+"FSI"+FSI->FSI_MSIDEN))
			While !FS8->(Eof()) .And. FS8->FS8_FILIAL == xFilial("FS8") .and. FS8->FS8_ALIAS == "FSI" .and. ;
						FS8->FS8_IDPAI == FSI->FSI_MSIDEN
			
				If FS8->FS8_CODCRI == "016" 
					
					If mv_par07 == 1 .or. !Empty(FS8->FS8_ORIGEM)
				     
						GAVDelApo("FSI",FSI->(Recno()),.F.,"3")
						lRevPrim := .T.
						
					EndIf

					Exit
								
				EndIf
		
				FS8->(DbSkip())
				
			Enddo	                 
	
			/*
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Reversão das retificações efetuadas³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			*/                                       
			nValAux := GavDelReti("FSI",FSI->FSI_MSIDEN,Nil,Nil,mv_par07==1,.T.)

			
			If aScan(aRefFTI,FSI->FSI_REFER) == 0 // O grupo da despesa ainda não consta da relação de rev. de status
			
				aAdd(aRefFTI,FSI->FSI_REFER)
				
			EndIf
					
			aAdd(aRecnos,{FSI->(Recno()),nValAux,lRevPrim})
			
			FSI->(DbSkip())
			                                                
		Enddo                                              
		
		oProcess:IncRegua1(STR0008) // "Andamento Global"		
		
		nLenAux := Len(aRecnos)                           
		
		oProcess:SetRegua2(nLenAux)	
		
		For nLoop := 1 to nLenAux  
		
			oProcess:IncRegua2(STR0010) // "Atualizando apontamentos."
		
			FSI->(DbGoTo(aRecnos[nLoop][1]))
			FSI->(RecLock("FSI",.F.))
			FSI->FSI_APPRIM := If(aRecnos[nLoop][3],"2",FSI->FSI_APPRIM)			
//			FSI->FSI_SALDO 	+= aRecnos[nLoop][2]
			FSI->FSI_IDPFAT 	:= " "
			
			FSI->(MsUnlock())
			
			FSI->(FKCommit())
				
		Next nLoop	             
		
		oProcess:IncRegua1(STR0008) // "Andamento Global"	
		
		/*
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tratametno dos apontamentos de eventos   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		*/
		
		oProcess:SetRegua2(FSR->(LastRec()))
		
		aRecnos := {}
		
		FSR->(DbSeek(xFilial("FSR")+FSP->FSP_IDPFAT))
		
		While !FSR->(Eof()) .and. FSR->FSR_FILIAL == xFilial("FSR") .and. FSR->FSR_IDPFAT == FSP->FSP_IDPFAT
		
			oProcess:IncRegua2(STR0009) // "Selecionando apontamentos para reversão."
		
			aAdd(aRecnos,FSR->(Recno()))
		
			FSR->(DbSkip())
			
		Enddo
		
		oProcess:IncRegua1(STR0008) // "Andamento Global"	
		
		nLenAux := Len(aRecnos)                           
		
		oProcess:SetRegua2(nLenAux)	
		
		For nLoop := 1 to nLenAux  
		
			oProcess:IncRegua2(STR0010) // "Atualizando apontamentos."
		
			FSR->(DbGoTo(aRecnos[nLoop]))
			FSR->(RecLock("FSR",.F.))
			
			FSR->FSR_IDPFAT 	:= " "
			
			FSR->(MsUnlock())
			
			FSR->(FKCommit())		
			
		Next nLoop	             
		
		oProcess:IncRegua1(STR0008) // "Andamento Global"		
		
		/*
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tratamentto das Etapas de Pre-Fatura        ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		*/	                                 
		
		FSU->(DbOrderNickName("FSU_PREFAT"))
		
		aRecnos := {}
		
		oProcess:SetRegua2(FSU->(LastRec()))		
		
		FSU->(DbSeek(xFilial("FSU")+FSP->FSP_NUMPFA))
		While !FSU->(Eof()) .and. FSU->FSU_FILIAL == xFilial("FSU") .and. FSU->FSU_PREFAT == FSP->FSP_NUMPFA
		
			oProcess:IncRegua2(STR0011) // "Selecionando Etapas de Pré-Fatura."
		
			aAdd(aRecnos,FSU->(Recno()))
		     
			FSU->(DbSkip())
		
		Enddo                                                 
		
		oProcess:IncRegua1(STR0008) // "Andamento Global"			
		
		/*
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Exclusao do arquivo de etapas pre-fat. ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		*/	                                 	                  	
	
		nLenAux := Len(aRecnos)                                     
		
		oProcess:SetRegua2(nLenAux)	
		
		For nLoop := 1 to nLenAux  
		
			oProcess:IncRegua2(STR0012) // "Excluindo etapas da Pré-Fatura."
	
			FSU->(DbGoTo(aRecnos[nLoop]))
			FSU->(RecLock("FSU",.F.))
			FSU->(DbDelete())
			FSU->(MsUnlock())
			FSU->(FKCommit())            
			                                                      
		Next nLoop                                               
		
		oProcess:IncRegua1(STR0008) // "Andamento Global"				
		
		/*
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Tratamento do arquivo de contr.pre-fat.  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		*/	                                 	                  
		             
//		FS4->(DbOrderNickName("FS4_NUMPFA")) // Condições Financeiras
		                                                               
		FSC->(DbOrderNickName("FSC_CODIGO")) // Contratos
		
		FSB->(DbOrderNickName("FSB_CONTRA")) // Assuntos
		
		oProcess:SetRegua2(FTP->(LastRec()))
		
		aRecnos := {}	
			
		FTP->(DbSeek(xFilial("FTP")+FSP->FSP_IDPFAT))
		
		While !FTP->(Eof()) .and. FTP->FTP_FILIAL = xFilial("FTP") .and. FTP->FTP_IDPFAT == FSP->FSP_IDPFAT
		
			oProcess:IncRegua2(STR0013) // "Atualizando Controle de Pré-Faturas."
			
			/*
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Tratamento das condições financeiras³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			*/
		
			If Empty(FTP->FTP_ASSUNT)	
	
				Do Case                                                                          
				
					Case FTP->FTP_CNDFIN $ "02|03" // Máximo ou Limite de Horas ou Valor
					                                                 
						FS4->(DbOrderNickName("FS4_CONTRA")) // Condições Financeiras

						FS4->(DbSeek(xFilial("FS4")+FTP->FTP_CONTRA))
						
						If FS4->FS4_FLGLIM == "2" // Por Vigencia
	
							FS4->(RecLock("FS4",.F.))
							FS4->FS4_VLRFAT -= FSP->FSP_VLRHON
							FS4->FS4_HORFAT -= nTotHor
							FS4->(MsUnlock())
							
						EndIf
				
					Case FTP->FTP_CNDFIN == "05" // Fechado
					
						aRecsFS4 := {}

						FS4->(DbOrderNickName("FS4_NUMPFA")) // Condições Financeiras

						FS4->(DbSeek(xFilial("FS4")+FSP->FSP_NUMPFA))
						
						FS4->(DbEval( { || aAdd(aRecsFS4,FS4->(Recno())) }, Nil, ;
											{ || FS4->FS4_FILIAL+FS4->FS4_NUMPFA == xFilial("FS4")+FSP->FSP_NUMPFA },;
											Nil, Nil, .T. ))

						aEval(aRecsFS4, { | _nRec | ;
												FS4->(DbGoTo(_nRec)),;
												FS4->(RecLock("FS4",.F.)),;
												FS4->FS4_DTPFAT := ctod("  /  /  "),;
												FS4->FS4_NUMPFA := "" ,;
												FS4->(MsUnlock()) } )
												
				EndCase
								
			EndIf
			                 
			aAdd(aRecnos,FTP->(Recno())) // Adiciona elemente para posterior exclusao
		
			FTP->(DbSkip())
			                                                         
		Enddo                                                       
		
		oProcess:IncRegua1(STR0008) // "Andamento Global"					
		
		/*
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Exclusao do arquivo de contr.pre-fat.  ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		*/	                                 	                  	
		
		nLenAux := Len(aRecnos)      
		
		oProcess:SetRegua2(nLenAux)		
		
		For nLoop := 1 to nLenAux  
		
			oProcess:IncRegua2(STR0014) // "Excluindo Controle de Pré-Faturas."
			
			FTP->(DbGoTo(aRecnos[nLoop]))
			FTP->(RecLock("FTP",.F.))
			FTP->(DbDelete())
			FTP->(MsUnlock())
			FTP->(FKCommit())
			
		Next nLoop	             	
	                                                                                                               
		
		oProcess:IncRegua1(STR0008) // "Andamento Global"
		
		// Exclusao do controle de periodo de faturamento
		If FTC->(DbSeek(xFilial("FTC")+FSP->FSP_IDPFAT))
			FTC->(RecLock("FTC",.F.))
			FTC->(DbDelete())
			FTC->(MsUnlock())
			FTC->(FKCommit())
		EndIf

		/*
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Exclusão da Pre-Fatura                   ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		*/
		                                         
		FSP->(RecLock("FSP",.F.))
		FSP->(DbDelete())
		FSP->(MsUnlock())
		
		oProcess:IncRegua1(STR0008) // "Andamento Global"	
		
	End Transaction
	
	// Reverte grupo de despesas, se já estava com status de "Faturado"  

	aEval(aRefFTI, { | _cRef | ;
							FTI->(DbSeek(xFilial("FTI")+_cRef)), ;
							FTI->(RecLock("FTI",.F.)), ;
							FTI->FTI_STATUS := GAVStGrDes(FTI->FTI_CODIGO), ;
							FTI->(MsUnlock())	 } )

//EndIf 

Return cMensagem

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ GVM015VLeg  ³ Autor ³ Alexandre B. Silva    ³ Data ³ 15/02/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Exibe descrição das legendas do markbrowse                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GVM015VLeg()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ GAVM015                                                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/                         
Function GVM015VLeg

Local aLegenda := { 	{"BR_AMARELO_OCEAN", STR0032},; // "Em Aberto"
							{"BR_VERDE_OCEAN", 	STR0033 },; // "Liberada Para Faturamento."
							{"BR_PRETO_OCEAN", STR0034 } } // "Sem Valor Financeiro."

BrwLegenda( STR0030, STR0027, aLegenda )	 //"Status de Pré-Faturas"###"Legenda"

Return .T.

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustaSX1    ³Autor ³  Alexandre B. Silva  ³Data³ 05/04/04 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta perguntas do SX1 para reversão de pre-faturas       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function AjustaSX1(cPerg)

PutSx1(cPerg, "01",STR0015,STR0015,STR0015,"mv_ch1","C",06,0,0,"G",;
					"","FSP","","","mv_par01") // 	"Pré-Fatura De :"       
					
PutSx1(cPerg, "02",STR0016,STR0016,STR0016,"mv_ch2","C",06,0,0,"G",;
					"","FSP","","","mv_par02") 	 // 	"Pré-Fatura Até:"
					
PutSx1(cPerg, "03",STR0017,STR0017,STR0017,"mv_ch3","C",06,0,0,"G",;
					"","SA1","","","mv_par03") //  "Cliente de  :"
					
PutSx1(cPerg, "04",STR0018,STR0018,STR0018,"mv_ch4","C",02,0,0,"G",;
					"","   ","","","mv_par04") 	 // 	"Loja De     :"
					
PutSx1(cPerg, "05",STR0019,STR0019,STR0019,"mv_ch5","C",06,0,0,"G",;
					"","SA1","","","mv_par05") 	// "Cliente Até :"
					
PutSx1(cPerg, "06",STR0020,STR0020,STR0020,"mv_ch6","C",02,0,0,"G",;
					"","   ","","","mv_par06") 	 // 	"Loja Até    :"
					
PutSx1(cPerg, "07",STR0005,STR0005,STR0005,"mv_ch7","N",01,0,1,"C",; // "Reverte retificações manuais?"
					"","","","","mv_par07",STR0006,STR0006,STR0006,"",; // "Sim"
					STR0007,STR0007,STR0007) // "Não"					

Return NIL

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MontaTrb   | Autor ³ Alexandre B. Silva  ³ Data ³16/01/2007³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para montagem do arquivo temporario de markbrowse   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GAVM015                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros passados por referencia: aCabecBrw, cArqTmp, cIndTmp
/*/
Static Function MontaTrb(aCabecBrw,cArqTmp,cIndTmp)

Local cAlias 	:= GetNextAlias()
Local cQuery 	:= ""
Local cAliasQry	:= GetNextAlias()
Local aStruTmp	:= {}

Local nLoop		:= 0
Local nNumCampo := 0

Local lGVM015FL := ExistBlock("GVM015FL") // P.E. para adicionar filtros na query
Local cFilPE	:= "" // Filtro adicional do P.E.

aStruTmp := FSP->(DbStruct())
aAdd(aStruTmp,	{ "NUMREC", "N", 12, 0} )

// Monta query
cQuery := "Select * "
cQuery += "  From " + RetSqlName("FSP") + " FSP "
cQuery += " Where FSP_FILIAL = '" + xFilial("FSP") + "' "
cQuery += "   And FSP_NUMPFA Between '" + mv_par01 + "' And '" + mv_par02 + "' "
cQuery += "   And FSP_CODCLI Between '" + mv_par03 + "' And '" + mv_par05 + "' "
cQuery += "   And FSP_LOJA Between '" + mv_par04 + "' And '" + mv_par06 + "' "
cQuery += "   And FSP_STATUS Not In ('3','5','6') "
cQuery += "   And D_E_L_E_T_ = ' ' "

// P.E. para adicionar condições ao filtro
If lGVM015FL

	cFilPE := ExecBlock("GVM015FL",.F.,.F.)
	If ValType(cFilPE) == "C" .And. !Empty(cFilPE)
	
		cQuery += cFilPE
		
	EndIf
	
EndIf

cAliasQry := GetNextAlias()

cQuery := ChangeQuery(cQuery)

If Select(cAliasQry) > 0
	(cAliasQry)->(DbCloseArea())
EndIf

DbUseArea(.T.,"TOPCONN",TCGenQry(,,cQuery),cAliasQry,.F.,.T.)

aEval(aStruTmp,{ | _Stru | If(_Stru[2] != "C",TcSetField(cAliasQry,_Stru[1],_Stru[2],_Stru[3],_Stru[4]),Nil) } )
TcSetField(cAliasQry,"R_E_C_N_O_","N",12,0)

// Inicializa array de cabecalho
aCabecBrw := {{ "FSP_OK", "", "","" }}

// Cria Estrutura para a exibicao do markbrowse
SX3->(DbSetOrder(1))
SX3->(DbSeek("FSP"))
SX3->(DbEval( { || If((aScan(aStruTmp,{ | _aStru | AllTrim(_aStru[1])==AllTrim(SX3->X3_CAMPO) } ) > 0) ;
												.And. SX3->(X3uso(SX3->X3_USADO)) .And. ;
												cNivel >= SX3->X3_NIVEL .And. SX3->X3_BROWSE == "S" ;
												.And. SX3->X3_CONTEXT != "V",;
							aAdd(aCabecBrw,{  SX3->X3_CAMPO,"", SX3->(X3Titulo()), SX3->X3_PICTURE } ),;
							Nil) },;
					Nil, { || SX3->X3_ARQUIVO == "FSP" }, Nil, Nil, .T. ))

// Cria arquivo temporário para markbrowse
If Select(cAlias) > 0
	(cAlias)->(DbCloseArea())
EndIf

cArqTmp := CriaTrab(aStruTmp,.T.)
DbUseArea(.T.,,cArqTmp,cAlias)
cIndTmp := CriaTrab(Nil,.F.)
IndRegua(cAlias,cIndTmp,"FSP_NUMPFA",,.T.,STR0031) // "Gerando arquivo temporário"

nNumCampo := Len(aStruTmp)-1 // Exclui o campo NUMREC

(cAliasQry)->(DbGoTop())
While !(cAliasQry)->(Eof())

	(cAlias)->(RecLock(cAlias,.T.))
	
	For nLoop := 1 To nNumCampo
	
		(cAlias)->(FieldPut(nLoop,(cAliasQry)->&(aStruTmp[nLoop][1])))
				
	Next nLoop

	(cAlias)->&("FSP_OK") := " "
	(cAlias)->NUMREC := (cAliasQry)->R_E_C_N_O_

	(cAlias)->(MsUnlock())

	(cAliasQry)->(DbSkip())
	
EndDo

(cAliasQry)->(DbCloseArea())

DBSelectArea(cAlias)
(cAlias)->(DbGoTop())

Return cAlias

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

Local aRotina := { 	{ STR0003, "GVM015Vis",			0,	2, 0 },;		 // "Visualizar"
						{ STR0004, "GVM015Rev",   	0,	8, 0 },; 	 	// "Reverter"
						{ STR0027, "GVM015VLeg",	0, 8, 0, .F. } }	// "Legenda"*/
								
Return aRotina
