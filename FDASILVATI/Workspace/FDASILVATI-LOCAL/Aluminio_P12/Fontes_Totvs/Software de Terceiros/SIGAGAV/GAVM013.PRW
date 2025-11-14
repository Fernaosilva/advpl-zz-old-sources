#include "protheus.ch"  
#include "gavm013.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GAVM013   ºAutor  ³Alexandre B. Silva  º Data ³  21/02/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Rotina de geração de etapas                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ SIGAGAV                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
Parametros : cPFatIni, cPFatFim => Pré-faturas inicial e final para a geração das etapas
                                   Se não forem informadas, utiliza Pergunte() para solicitar os parâmetros
             lGeraSVF => Indica se gera etapas para pre-faturas sem valor financeiro
*/                             

Function GAVM013(cPFatIni, cPFatFim, lGeraSVF )

/*
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definição de variáveis³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
*/        
Local cPerg := "GVM013"
Local aArea	:= BMKArea()

DEFAULT lGeraSVF := .T.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Verifica se o programa esta sendo executado p/modulo SIGAGAV ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If ! AmIIn(65)

	Return .F.

EndIf

If ValType(cPFatIni) == "U" // Não passou parâmetros, chama a tela para solicitá-los

	/*
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Tela de parametros      ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	*/                          
	If Pergunte(cPerg,.T.)
	
		cPFatIni := mv_par01
		cPFatFim := mv_par02
		lGeraSVF := mv_par03 == 1
		
		/*
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³Envia para processamento³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		*/
		
		MsAguarde({ || GVM013Gera(cPFatIni, cPFatFim, lGeraSVF)},STR0001,STR0002) // "Processando." - "Gerando Etapas"
	
	Endif

Else

	GVM013Gera(cPFatIni, cPFatFim, lGeraSVF)
	
EndIf                   

BMKArea(aArea)

Return NIL           

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM013Gera   ³Autor ³  Alexandre B. Silva  ³Data³ 21/02/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera as etapas das pre-faturas                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function GVM013Gera(cPFatIni, cPFatFim, lGeraSVF)

Local lGerou		:= .T.
Local aGetArea		:= GetArea()
Local aGetFSU		:= FSU->( GetArea() )
Local lStusFat		:= .F.
Local lSkEtapa		:= .F.

FSP->(DbOrderNickName("FSP_NUMPFA"))
FSP->(DbSeek(xFilial("FSP")+cPFatIni,.T.))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define a ordem "Codigo de Pre-Fatura" para a tabela de controle de etapas ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
FSU->( dbOrderNickName("FSU_PREFAT") )

While FSP->( !EOF() ) .and. FSP->(FSP_FILIAL + FSP_NUMPFA) <= xFilial("FSP")+cPFatFim

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pré-fatura faturada ou sem vlr. fin³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lStusFat := !FSP->FSP_STATUS $ If(lGeraSVF,"1|2|4","1|2")
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Pré-fatura com etapas já cadastradas ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	lSkEtapa := FSU->( dbSeek(xFilial("FSU")+FSP->FSP_NUMPFA) )
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica se a etapa ja cadastrada ou ja revisada³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !(lStusFat .or. lSkEtapa)
	
		Begin Transaction
		
			lGerou := GVM013Grv(FSP->(Recno())) // Chama a rotina de gravação de etapas
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Marca a pré-fatura como Revisada ou Liberada para Faturamento³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			RecLock("FSP", .F.)	
			
			// Se gerou, fica em aberto, senão libera para faturamento ou deixa sem valor financeiro	
			FSP->FSP_STATUS := If(lGerou,"1",If(FSP->FSP_STATUS=="4","4","2"))
	
			FSP->( MsUnlock() )
			
		End Transaction
		
	EndIf

	FSP->( dbSkip() )	

Enddo

RestArea( aGetFSU )
RestArea( aGetArea )

Return NIL                

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GVM013Grv    ³Autor ³  Alexandre B. Silva  ³Data³ 18/05/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera  as etapas de pre-faturas                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GVM013Grv(nRecFSP)

Local cAlias		:= Alias()
Local aArea			:= BMKArea("FSW,FSH,FS7,FTH,FT7,FSC,FSB,FSI,FSS")
Local nSaveSx8 		:= GetSx8Len()
Local lGerou 		:= .F.
Local cQuery		:= ""
Local lJContrato	:= .F. // Variável que controla se já carregou a junção de contratos (qdo for pre por esta entidade)
Local lJAssunto		:= .F. // Variável que controla se já carregou a junção de assuntos (qdo for pre por esta entidade)
Local aEntidades	:= {} // Array para armazenar todas as entidades que terao verificacao de etapas
Local nLoop			:= 0
Local nLenEntida	:= 0
Local cChave		:= ""
Local nTamCpoEnt	:= TamSX3("FSW_CODENT")[1] // Tamanho do campo de codigo de entidade, para adequacao no seek
Local lDespesas		:= .T. // Indica se ira gerar controle de etapas de despesas
Local lHonorario	:= .T. // Indica se ira gerar controle de etapas de honorarios
Local aAreaAux		:= {}
// Array para armazenar codigos dos assuntos que fazem parte da pre-fatura, para geracao de etapas com desdobramento
Local aAssuntos	:= {} 

FSW->(DbOrderNickName("FSW_ENTIDA"))
FSU->(DbOrderNickName("FSU_PREFAT"))
FTH->(DbOrderNickName("FTH_CODIGO"))
FSH->(DbOrderNickName("FSH_CONTRA"))
FT7->(DbOrderNickName("FT7_CODIGO"))
FS7->(DbOrderNickName("FS7_ASSUNT"))
FSB->(DbOrderNickName("FSB_CONTRA"))
FSI->(DbOrderNickName("FSI_IDPFAT"))
FSL->(DbOrderNickName("FSL_IDPFAT"))
FSS->(DbOrderNickName("FSS_CODIGO"))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza flags de geracao por despesas e por honorarios³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
lDespesas := FSI->(DbSeek(xFilial("FSI")+FSP->FSP_IDPFAT))
lHonorario := (FSP->FSP_VLRHON + FSP->FSP_VLEVCO + FSP->FSP_VLRCFI > 0) .or. ;
					FSL->(DbSeek(xFilial("FSL")+FSP->FSP_IDPFAT))

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Carrega array de entidades para geracao³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If lJContrato := (FSP->FSP_ENTIDA == "1") // Juncao de contrato

	FTH->(DbSeek(xFilial("FTH") + FSP->FSP_CODENT))
	
	If !Empty(FTH->FTH_CODETA)

		aAdd(aEntidades,{"1",Padr(FTH->FTH_CODIGO,nTamCpoEnt)})
		
	EndIf
	
ElseIf lJAssunto := (FSP->FSP_ENTIDA == "3") // Juncao de assunto

	FT7->(DbSeek(xFilial("FT7")+FSP->FSP_CODENT))

	If !Empty(FT7->FT7_CODETA)

		aAdd(aEntidades,{"3",Padr(FT7->FT7_CODIGO,nTamCpoEnt)})
		
	EndIf
	
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Seleciona entidades que também poderão gerar etapas, ³
//³além da entidade da pré-fatura.                      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cQuery := "Select FTP.FTP_CONTRA, FTP.FTP_ASSUNT,FTP.FTP_DATFIM "
cQuery += "  From " + RetSqlName("FTP") + " FTP "
cQuery += " Where FTP.FTP_FILIAL = '" + xFilial("FTP") + "' "
cQuery += "   And FTP.FTP_IDPFAT = '" + FSP->FSP_IDPFAT + "' "
cQuery += "   And FTP.D_E_L_E_T_ = ' ' "
cQuery += "  Order by FTP_ASSUNT "

cQuery := ChangeQuery(cQuery)

If Select("TRBFTP") > 0
	
	TRBFTP->(DbCloseArea())
	
EndIf

DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'TRBFTP', .F., .T.)

TcSetField("TRBFTP","FTP_DATFIM","D",8,0)

TRBFTP->(DbGoTop())

While !TRBFTP->(Eof())

	If Empty(TRBFTP->FTP_ASSUNT) 
	
		FSC->(DbGoTo(GavContrato(TRBFTP->FTP_CONTRA,TRBFTP->FTP_DATFIM))) // Posiciona contrato

		If !Empty(FSC->FSC_CODETA)

			aAdd(aEntidades,{"2",Padr(TRBFTP->FTP_CONTRA,nTamCpoEnt)}) // Adiciona contrato
			
		EndIf
		
		If !lJContrato // Nao incluiu juncao por entidade da pre-fatura, vai pesquisar se existe para o contrato
		
			If FSH->(DbSeek(xFilial("FSH")+TRBFTP->FTP_CONTRA)) .and. ; // Verifica se faz parte de juncao
				!aScan(aEntidades, { | _aEnt | _aEnt[1]=="1" .and. _aEnt[2] == FSH->FSH_CODIGO}) > 0 // e se ainda nao foi selecionada
				
				FTH->(DbSeek(xFilial("FTH")+FSH->FSH_CODIGO))
				
				If !Empty(FTH->FTH_CODETA)
				
					aAdd(aEntidades,{"1",Padr(FTH->FTH_CODIGO,nTamCpoEnt)})
					
				EndIf
				
			EndIf
			
		EndIf
		
	Else // Empty(TRBFTP->FTP_ASSUNT)

		aAdd(aAssuntos,TRBFTP->FTP_ASSUNT) // Para geracao de etapas com desdobramento

		FSB->(DbSeek(xFilial("FSB")+TRBFTP->FTP_CONTRA+TRBFTP->FTP_ASSUNT)) // Posiciona assunto
		
		If !Empty(FSB->FSB_CODETA)

			aAdd(aEntidades,{"4",Padr(TRBFTP->FTP_ASSUNT,nTamCpoEnt)}) // Adiciona assunto
			
		EndIf
		
		If !lJAssunto // Nao incluiu juncao por entidade da pre-fatura, vai pesquisar se existe para o contrato
		
			If FS7->(DbSeek(xFilial("FS7")+TRBFTP->FTP_ASSUNT)) // Verifica se faz parte de juncao
			
				// Verifica se existe juncao para o contrato da juncao
				While !FS7->(Eof()) .and. FS7->FS7_FILIAL+FS7->FS7_ASSUNT == xFilial("FS7")+TRBFTP->FTP_ASSUNT
				
					If FS7->FS7_CONTRA == TRBFTP->FTP_CONTRA
					
						If !aScan(aEntidades, { | _aEnt | _aEnt[1]=="3" .and. _aEnt[2] == FS7->FS7_CODIGO}) > 0 // Se ainda nao foi selecionada
						
							FT7->(DbSeek(xFilial("FT7")+FS7->FS7_CODIGO))
							
							If !Empty(FT7->FT7_CODETA)
							
								aAdd(aEntidades,{"3",Padr(FT7->FT7_CODIGO,nTamCpoEnt)})
							
							EndIf
							
						EndIf
						
						Exit // Sai do While
					
					EndIf
					
					FS7->(DbSkip())
					
				EndDo
								
			EndIf
			
		EndIf
	
	EndIf

	TRBFTP->(DbSkip())
	
EndDo

// Ordena array de Entidades da maior para menor (J.Contrato->Contrato->J.Assunto->Assunto)
aEntidades := aSort(aEntidades,,,{ | _x, _y | _x[1]+_x[2] < _y[1]+_y[2]})

nLenEntida	:= Len(aEntidades)

// Percorre entidades para geracao das etapas
For nLoop := 1 to nLenEntida

	// Posiciona tabela de etapas
	FSW->(DbSeek(cChave := xFilial("FSW")+aEntidades[nLoop][1]+aEntidades[nLoop][2]))
	
	While !FSW->(Eof()) .and. xFilial("FSW")+FSW->FSW_ENTIDA+FSW->FSW_CODENT == cChave

		//Posiciona tabela de especies de etapas para verificar tipo de apontamentos
		FSS->(DbSeek(xFilial("FSS")+FSW->FSW_CODETA))		

		If FSS->FSS_TPAPON == "1" .or. ;// Ambos os tipos de apontamentos
			(FSS->FSS_TPAPON == "2" .and. lHonorario) .or. ; // Honorarios
			(FSS->FSS_TPAPON == "3" .and. lDespesas) // Despesas

			If FSW->FSW_DESDOB $ "1|3" .or. ; // Não desdobra ou contrato (não tem implementação ainda)
				FSW->FSW_ENTIDA $ "1|4" .or. ;// Junção de Contrato ou Assunto, não tem controle de quebras por revisor
				Len(aAssuntos) == 0 // Nao existem assuntos no controle de pre-faturas (temporario, apenas ate a reformulacao da gravacao de pre-faturas)

				GravaEtapa(If(FSW->FSW_ENTIDA=="4",Posicione("FSB",1,xFilial("FSB")+FSW->FSW_CODENT,"FSB_TMKREV"),""))

			Else
/*			
				If FSW->FSW_ENTIDA == "2" // Contrato

					cQuery := "Select FSB_TMKREV "
					cQuery += "  From " + RetSqlName("FSB") + " FSB "
					cQuery += " Where FSB.FSB_FILIAL = '" + xFilial("FSB") + "' "
					cQuery += "   And FSB.FSB_CONTRA = '" + AllTrim(FSW->FSW_CODENT) + "' "
					cQuery += "   And FSB.FSB_STATUS <> '6' "
					cQuery += "   And FSB.D_E_L_E_T_ = ' ' "
					cQuery += " Group By FSB.FSB_TMKREV "
					cQuery += " Order By FSB.FSB_TMKREV "
				
				Else // Junção de assuntos
				
					cQuery := "Select FSB_TMKREV "
					cQuery += "  From " + RetSqlName("FSB") + " FSB, "	
					cQuery += RetSqlName("FS7") + " FS7 "
					cQuery += " Where  FSB.FSB_FILIAL = '" + xFilial("FSB") + "' "
					cQuery += "   And FSB.FSB_CODIGO = FS7.FS7_ASSUNT "
					cQuery += "   And FSB.FSB_STATUS <> '6' "
					cQuery += "   And FSB.D_E_L_E_T_ = ' ' "
					cQuery += "   And FS7.FS7_FILIAL = '" + xFilial("FS7") + "' "
					cQuery += "   And FS7.FS7_CODIGO = '" + AllTrim(FSW->FSW_CODENT) + "' "
					cQuery += "   And FS7.D_E_L_E_T_ = ' ' "
					cQuery += " Group By FSB.FSB_TMKREV "
					cQuery += " Order By FSB.FSB_TMKREV "
					
				EndIf
				*/

				cQuery := "Select FSB_TMKREV "
				cQuery += "  From " + RetSqlName("FSB") + " FSB "
				cQuery += " Where FSB.FSB_FILIAL = '" + xFilial("FSB") + "' "
				cQuery += "   And FSB.FSB_CODIGO IN " + GAVAInSql(aAssuntos) + " "
				cQuery += "   And FSB.D_E_L_E_T_ = ' ' "
				cQuery += " Group By FSB.FSB_TMKREV "
				cQuery += " Order By FSB.FSB_TMKREV "
				
				cQuery := ChangeQuery(cQuery)
				
				aAreaAux := GetArea()

				If Select("TRBASS") > 0
				
					TRBASS->(DbCloseArea())
					
				EndIf
			
				DbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), 'TRBASS', .F., .T.)
				
				TRBASS->(DbGoTop())
				
				TRBASS->(DbEval( { || GravaEtapa(TRBASS->FSB_TMKREV) } ))
				
				TRBASS->(DbCloseArea())
				
				RestArea(aAreaAux)

			EndIf
			
			lGerou := .T.

		EndIf
		
		FSW->(DbSkip())

	EndDo

Next nLoop

While GetSX8Len() > nSaveSx8

	ConfirmSX8()

End

TRBFTP->(DbCloseArea())
			
BMKArea(aArea)
DbSelectArea(cAlias)
		
Return lGerou

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GravaEtapa   ³Autor ³  Alexandre B. Silva  ³Data³ 07/07/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava as etapas de pre-faturas                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GravaEtapa(cCodTmk)

	// Gera tabela de controle de etapas
	
	FSU->(RecLock("FSU",.T.))
	
	FSU->FSU_FILIAL	:= xFilial("FSU")
	FSU->FSU_CODIGO	:= GetSx8Num("FSU","FSU_CODIGO")
	FSU->FSU_PREFAT	:= FSP->FSP_NUMPFA
	FSU->FSU_TPENPF	:= FSP->FSP_ENTIDA
	FSU->FSU_CDENPF	:= FSP->FSP_CODENT
	FSU->FSU_CODCLI	:= FSP->FSP_CODCLI
	FSU->FSU_LOJA	:= FSP->FSP_LOJA
	FSU->FSU_TIPENT	:= FSW->FSW_ENTIDA
	FSU->FSU_CODENT	:= FSW->FSW_CODENT
	FSU->FSU_CODETA	:= FSW->FSW_CODETA
	FSU->FSU_SEQETA	:= FSW->FSW_SEQETA
	FSU->FSU_DESTIN	:= FSW->FSW_DESTIN
	FSU->FSU_CODDES	:= FSW->FSW_CODDES

	FSU->FSU_TIMEK	:= cCodTmk

	FSU->FSU_DTEMPF	:= FSP->FSP_DATA
	
	FSU->FSU_STATUS := "1"
	
	FSU->(MsUnlock())
				
Return Nil