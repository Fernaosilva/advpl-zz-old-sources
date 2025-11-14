#Include "Protheus.ch"
#INCLUDE "FWMVCDEF.CH"
#INCLUDE "GPEM034.CH"

STATIC aEfd	  := If( cPaisLoc == "BRA", If(Findfunction("fEFDSocial"), fEFDSocial(), {.F.,.F.,.F.}), {.F.,.F.,.F.} )
Static lTela    := .T.
Static lIntTaf  := ((SuperGetMv("MV_RHTAF",, .F.) == .T.) .AND. Val(SuperGetMv("MV_FASESOC",/*lHelp*/,' ')) >= 2 )
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    	³ GPEM034    ³ Autor ³ Alessandro Santos       	                ³ Data ³ 17/05/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao 	³ Tela chamadora das rotina eventuais - eSocial.            			            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   	³                                                           	  		            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.               			            ³±±                  
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Analista     ³ Data     ³ FNC/Requisito  ³ Chamado ³  Motivo da Alteracao                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alessandro S.³17/05/2014³00000012843/2014³   TPJYJ3³Inclusao da rotina para tela com opcoes de in³±±
±±³             ³          ³                ³         ³tegracoes eventuais com o SIGATAF. eSocial   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alessandro S.³30/05/2014³00000016375/2014³   TPSIC2³Adicionado chamada para a rotina de abertura ³±±
±±³             ³          ³                ³         ³de folhas GPEM036 e ajustes na tela inicial. ³±±
±±³Marcia Moura |10/07/2014|00000017984/2014|   TPVLRZ³Adicionado chamada para a rotina de abertura ³±±
±±³             ³          ³                ³         ³de Desoneracao S-1380                        ³±±   
±±³Marcia Moura |10/07/2014|00000017984/2014|   TQAUEZ³Adicionado chamada para a rotina de abertura ³±±
±±³             ³          ³                ³         ³de Folha de Pagamento S-1200                 ³±± 
±±³Marcia Moura |11/08/2014|00000014123/2014|   TPNBN5³Programa recompilado com as alteracoes soli- ³±±
±±³             |          |                |         ³citadas pela rejeicao do SQA                 ³±± 
±±³Marcia Moura |06/08/2014|                |   TQAUN9³Programa que contem a funcao para o S-1300   ³±± 
±±³Marcia Moura |24/05/2017| DRHESOCP-211   |         ³Adaptacao novo leiaute 2.2.01                ³±± 
±±³Marcia Moura |26/05/2014|DRHESOCP-104    |         ³Refeita a geracao do evento S-1280           ³±±
±±³Oswaldo L    |05/06/2017|DRHESOCP-372    |         ³Layout S1200 para e-social                   ³±±
±±³             |          |                |         ³Aproveitamos para tratar Projeto SOYUZ e     ³±±
±±³             |          |                |         ³ajust tela(tinha componentes desposicionados)³±±
±±³Oswaldo L    |20/06/2017|DRHESOCP-348    |         ³Layout S1210 e-social ajuste chamada função  ³±±
±±³Oswaldo L    |20/07/2017|DRHESOCP-637    |         ³Erro era devido a falta do RHLIBDB no pacote ³±±
±±³             |          |                |         ³mas aproveitei p/ajustar passagem parametros ³±±
±±³Cecilia Car. |10/05/2018|DRHESOCP-4607   |         ³Ajuste para exibir a mensagem para orientar  ³±±
±±³             |          |                |         ³sobre a configuração dos parâmetros MV_RHTAF ³±±
±±³             |          |                |         ³e MV_FASESOC.                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±± 
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/

Function GPEM034()                       

Local aArea		 	:= GetArea()
Local oRetific		:= Nil
Local oIndic13		:= Nil
Local aIndic13      := {}
Local oEvenAll		:= Nil
Local cCompete		:= Space(6)
Local cTitle  		:= OemToAnsi(STR0001) + "-" + OemToAnsi(STR0002)
Local cRetific		:= ""
Local cIndic13		:= ""
Local cAliasTRB		:= GetNextAlias()
Local cPerIni		:= Space(6)
Local cPerFim		:= Space(6)  
Local nOpcA			:= 1
Local aRetific		:= {"Nao", "Sim"}
Local aIndic13		:= {"Nao", "Sim"}
Local aInfo   		:= {}
Local aObjects 		:= {}
Local aPosObj  	:= {}
Local aArrayFil		:= {}
Local aCheck		:= {.F., .F., .F., .F., .F., .F., .F., .F., .F.} //Itens checkBox
Local aObjCheck		:= Array(Len(aCheck)) //Objetos dos eventos
Local lEvenAll		:= .F.
Local aObjCoords	:= {}
Local oFont
Local bFecha  :=		{||nOpcA:=2,oDlg:End()}
                                
Local bOK1	:= {||IIF(fGp34TdOk1(cCompete, cPerIni, cPerFim,aCheck, aArrayFil, cAliasTRB,cIndic13), (fGP034Mark(aCheck, cCompete, cPerIni, cPerFim, aArrayFil, cRetific, cIndic13,cAliasTRB), nOpcA := 1), Nil)}
Local oBtFiliais
Local oBtFechar
Local aTitle := {}
local oPeriodo

Private oArq1Tmp 
Private cRotina		:= "GPEM034"
Private oMark
Private lPar06		:= .F.
Private oMark
Private oDlg                              

Private aLogs 		:= {}
Private cPeriodo


//Validacoes da rotina
If !(SuperGetMv("MV_RHTAF",, .F.) == .T.) //Valida parametro de controle integracao TAF
	MsgStop(OemToAnsi(STR0030), OemToAnsi(STR0029)) //#"Sistema não está configurado para integração com o módulo SIGATAF, verifique o parâmetro MV_RHTAF." #"Atencao"
	Return()
EndIf

If !(Val(SuperGetMv("MV_FASESOC",/*lHelp*/,' ')) >= 2 ) //Valida parametro de fase do e-social
	MsgStop(OemToAnsi(STR0040), OemToAnsi(STR0029)) //#"Sistema não está configurado para geração dos eventos periódicos, verifique o parâmetro MV_FASESOC." #"Atencao"
	Return()
EndIf

//Inclusao de helps
fGp34Help()

	
	aAdvSize	:= MsAdvSize( .F.,.F.,570)
	aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 5 , 15 }
	aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
	aObjSize	:= MsObjSize( aInfoAdvSize , aObjCoords )
	
	Define MsDialog oDlg FROM 0, 0 To 380, 930 Title cTitle Pixel
	
	// Cria o conteiner onde serão colocados os paineis
	oTela1     := FWFormContainer():New( oDlg )
	cIdTel1	  := oTela1:CreateHorizontalBox( 15 )
	cIdTel2   := oTela1:CreateHorizontalBox( 35 )
	cIdTel3	  := oTela1:CreateHorizontalBox( 45 )
	
	
	oTela1:Activate( oDlg, .F. )
	
	//Cria os paineis onde serao colocados os browses
	oPanel1  	:= oTela1:GeTPanel(cIdTel1)
	oPanel2  	:= oTela1:GeTPanel(cIdTel2)
	oPanel3  	:= oTela1:GeTPanel(cIdTel3)

	// Primeiro Painel
 	@ aObjSize[1,1]*0.5	, aObjSize[1,2]+2		SAY   OemToAnsi(STR0018) SIZE 038,007 OF oPanel1 PIXEL
	//@ (aObjSize[1,1]*0.5)+8 , aObjSize[1,2]+2 MSGET oPeriodo Var cPeriodo OF oPanel1 PIXEL WHEN .T. PICTURE GetSx3Cache( "RCH_PER" , "X3_PICTURE" ) F3 "RCH" HASBUTTON;
 	
	@ (aObjSize[1,1]*0.5)+8, aObjSize[1,2]+2	MSGET cCompete SIZE 010,007	OF oPanel1 PIXEL WHEN .T. PICTURE "@R 99/9999" 
	@ aObjSize[1,1]*0.5, aObjSize[1,2]+80 		SAY   OemToAnsi(STR0025) SIZE 038,007 OF oPanel1 PIXEL
	@ (aObjSize[1,1]*0.5)+8, aObjSize[1,2]+80 	MSCOMBOBOX oIndic13 VAR cIndic13 ITEMS aIndic13 SIZE 060,007 OF oPanel1 PIXEL WHEN .T. 
	
	
	// Segundo Painel (eventos da Folha)
	@ 0 , aObjSize[1,2]	GROUP oGroup TO 40,aObjSize[1,4]*0.64 LABEL OemToAnsi(STR0003) OF oPanel2  PIXEL	//"Folha de Pagamento"
	oGroup:oFont:=oFont

	@ aObjSize[1,1]*0.85, aObjSize[1,2]+5	CHECKBOX aObjCheck[1] VAR aCheck[1] SIZE 010,007 OF oPanel2 PIXEL WHEN .T. 
 	@ aObjSize[1,1]*0.85, aObjSize[1,2]+15	SAY OemToAnsi(STR0006)  SIZE 200,060 OF oPanel2 PIXEL

	@ aObjSize[1,1]*0.85, aObjSize[1,2]+250 CHECKBOX aObjCheck[2] VAR aCheck[2] SIZE 010,007 OF oPanel2 PIXEL WHEN .T. 
 	@ aObjSize[1,1]*0.85, aObjSize[1,2]+265 SAY   OemToAnsi(STR0007)  SIZE 200,060 OF oPanel2 PIXEL
 	
 	@ aObjSize[1,1]*1.800, aObjSize[1,2]+5	CHECKBOX aObjCheck[3] VAR aCheck[3] SIZE 010,007 OF oPanel2 PIXEL WHEN .T. 
 	@ aObjSize[1,1]*1.800, aObjSize[1,2]+15	SAY OemToAnsi(STR0011)  SIZE 250,060 OF oPanel2 PIXEL
 	

	// Terceiro Painel (eventos do Faturamento)

	@ 0 , aObjSize[1,2]	GROUP oGroup TO 45,aObjSize[1,4]*0.64 LABEL OemToAnsi(STR0004) OF oPanel3  PIXEL	//"Faturamento/Financeiro
	oGroup:oFont:=oFont

 	@ aObjSize[1,1]*0.890, aObjSize[1,2]+5 SAY   OemToAnsi(STR0008)  SIZE 200,050 OF oPanel3 PIXEL
   	@ aObjSize[1,1]*0.700, aObjSize[1,2]	+45+35 MSGET cPerIni  SIZE 010,007 PIXEL OF oPanel3 PICTURE "@R 99/9999" 	VALID ( VAL(SubStr(cPerIni,1,2)) > 0 .And. VAL(SubStr(cPerIni,1,2)) < 13 )

 	@ aObjSize[1,1]*0.890, aObjSize[1,2]+100+35 SAY   OemToAnsi(STR0009)  SIZE 200,050 OF oPanel3 PIXEL
   	@ aObjSize[1,1]*0.700, aObjSize[1,2]+135+65 MSGET cPerFim  SIZE 010,007 PIXEL OF oPanel3 PICTURE "@R 99/9999"	VALID ( VAL(SubStr(cPerFim,1,2)) > 0 .And. VAL(SubStr(cPerFim,1,2)) < 13 )
    
	// eventos coluna 1
	@ aObjSize[1,1]*2.000, aObjSize[1,2]+5	CHECKBOX aObjCheck[4] VAR aCheck[4] SIZE 010,007 OF oPanel3 PIXEL WHEN .T. 
 	@ aObjSize[1,1]*2.000, aObjSize[1,2]+15	SAY OemToAnsi(STR0010)  SIZE 250,060 OF oPanel3 PIXEL

	oBtFiliais		:= TButton():New( aObjSize[1,1]*11.000, aObjSize[1,2]+15+300 , "&"+"Processar",NIL,bOK1	, 060 , 012 , NIL , NIL , NIL , .T. )	// "Processar"
	oBtFechar		:= TButton():New( aObjSize[1,1]*11.000, aObjSize[1,2]+15+370, "&"+"Fechar",NIL,bFecha, 040 , 012 , NIL , NIL , NIL , .T. )	// "Fechar"
	


   	ACTIVATE MSDIALOG oDlg CENTERED 

	If Select(cAliasTRB) > 0
		DbCloseArea(cAliasTRB)
	EndIf
	
	If oArq1Tmp <> Nil
		oArq1Tmp:Delete()
		Freeobj(oArq1Tmp)
	EndIf
Return Nil

/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³fGp34MAno    	³Autor³Marcia Moura       ³ Data ³15/08/2014³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Validar o lancamento de Mes/Ano ou Ano/Mes                  ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³<Vide Parametros Formais>									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³cMesAno = Mes/Ano ou Ano/Mes                                ³
³          ³nTipo = 1=Valida MM/AAAA 2=Valida AAAA/MM                   ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³Generico 	                                                ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/
Static Function fGp34MAno( cMesAno, nTipo )     
Local cMes
Local cAno
Local dData
Local lRet 	:= .F.
Local nTam

Default nTipo := 1

If Empty( cMesAno ) .Or. ( Len(cMesAno) <> Len(AllTrim(cMesAno)) )
	Return( .F. )
EndIf 

nTam := Len( cMesAno )

If nTipo == 1
	If nTam == 4
		cMes := StrZero(Val(Substr( cMesAno, 1, 2)), 2)
		cAno := StrZero( Val(Substr( cMesAno, 3, 2 )), 2)
	ElseIf nTam == 5
		cMes := StrZero(Val(Substr( cMesAno, 1, 2)), 2)
		cAno := StrZero( Val(Substr( cMesAno, 4, 2 )), 2)
	ElseIf nTam == 6
		cMes := StrZero(Val(Substr( cMesAno, 1, 2)), 2)
		cAno := StrZero( Val(Substr( cMesAno, 3, 4 )), 4)
	ElseIf nTam == 7
		cMes := StrZero(Val(Substr( cMesAno, 1, 2)), 2)
		cAno := StrZero( Val(Substr( cMesAno, 4, 4 )), 4)
	EndIf
ElseIf nTipo == 2
	If nTam == 4
		cAno := StrZero(Val(Substr( cMesAno, 1, 2)), 2)
		cMes := StrZero( Val(Substr( cMesAno, 3, 2 )), 2)
	ElseIf nTam == 5
		cAno := StrZero(Val(Substr( cMesAno, 1, 2)), 2)
		cMes := StrZero( Val(Substr( cMesAno, 4, 2 )), 2)
	ElseIf nTam == 6
		cAno := StrZero(Val(Substr( cMesAno, 1, 4)), 4)
		cMes := StrZero( Val(Substr( cMesAno, 5, 2 )), 2)
	ElseIf nTam == 7
		cAno := StrZero(Val(Substr( cMesAno, 1, 4)), 4)
		cMes := StrZero( Val(Substr( cMesAno, 6, 2 )), 2)
	EndIf
EndIf

dData := Ctod( "01/" + cMes + "/" + cAno )

If !Empty(dData) .and. dData >= Ctod( "01/01/1900" ) 
	lRet := .T.
EndIf

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fGp34TdOk1 ³ Autor ³ Alessandro Santos     ³ Data ³ 17/05/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pos-validacao do modelo relativo aos eventuais eSocial.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cCompete  - Competencia para geracao dos eventos             ³±±
±±³          ³ cPerIni   - Periodo inicial                                  ³±±
±±³          ³ cPerFim   - Periodo final                                    ³±±
±±³          ³ aCheck    - Array para controle de selecao dos eventos       ³±±
±±³          ³ aArrayFil - Array para armazenar as filiais selecionadas     ³±±
±±³          ³ cAliasTRB - Alias do arquivo temporario                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lRet = .T. ou .F.                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Uso Exclusivo Pais Brasil                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function fGp34TdOk1(cCompete, cPerIni, cPerFim, aCheck, aArrayFil, cAliasTRB, cIndic13)

Local aArea			:= GetArea()
Local nErro			:= 0
Local nI			:= 0
Local lRet 			:= .T.
Local aCheckAux 	:= aClone(aCheck) //Salva itens selecionados

lTela := .F.

//Limpa array
aArrayFil := {}     

//Validacoes da rotina
	If !fGp34MAno( cCompete, 1)
		MsgStop(OemToAnsi(STR0032)) //"Competencia inconsistente"  
		lRet := .F.	
		nErro := 1
	Endif
	
	If Empty(cCompete) .and. nErro = 0    //Vaida competencia
		MsgStop(OemToAnsi(STR0023)) //#"Necessário preencher a competência."
		lRet := .F.	
		nErro += nErro
	Endif
	
	If aScan(aCheck, {|x| x}) == 0  .and. nErro = 0 //Valida eventos 
		MsgStop(OemToAnsi(STR0022)) //#"Necessário selecionar um evento para integração com o TAF"
		lRet := .F.	  
		nErro += nErro
	Endif
	
	If cIndic13 == "Sim"  .and. nErro = 0
			For nI := 4 To Len(aCheck) 
				If aCheck[nI] 
					MsgStop(OemToAnsi(STR0031)) //#"O tipo de Folha 13 é incompativel com o Registros Faturamento/Financeiro"
					lRet := .F.  
					nErro += nErro
					Exit
				EndIf
			Next nI			
	Endif 
	
	// aqui o usuario informou periodo inicial e final e nenhum evento 

	If aScan(aCheck, {|x| x}) > 0 .and. nErro = 0
		For nI := 4 To Len(aCheck) 
			If aCheck[nI] .AND. nI <> 9 .and. (Empty(cPerIni) .OR. Empty(cPerFim)) 
				MsgStop(OemToAnsi(STR0024)) //#"Para eventos Financeiro/Faturamento, necessário informar período inicial e período final"
				lRet := .F.      
				nErro += nErro
				Exit
			EndIf  
			if !Empty(cPerIni) .or. !Empty(cPerFim)
				If aCheck[nI] .AND. (!fGp34MAno( cPerIni, 1) .OR. !fGp34MAno( cPerFim, 1))  
					MsgStop(OemToAnsi(STR0033)) //#"Periodo Inicial ou Final Inconsistentes"
					lRet := .F.
					nErro += nErro
					Exit
				EndIf                                                                         
				If aCheck[nI] .AND. ( substr(cPerIni, 3,4)+substr(cPerIni,1,2) > substr(cPerFim, 3,4)+substr(cPerFim,1,2))  
					MsgStop(OemToAnsi(STR0034)) //#"Periodo Inicial nao deve ser superior ao periodo Final"
					lRet := .F.
					nErro += nErro
					Exit
				EndIf                                                                         
			Endif				
		Next nI			
	
	Endif	

//Restaura itens selecionados
if nErro> 0
	lRet := .F.
eNDIF

RestArea(aArea)
Return(lRet)




/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³fCriaTmp()³ Autor ³ Alessandro Santos     ³ Data ³ 03/09/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Cria tabela temporaria para utilizar na fwmarkbrouwse      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Uso Exclusivo Pais Brasil                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ oDlgEven  - Tela onde serao criados os objetos             ³±±
±±³          ³ aPosObj   - Dimensoes da tela                              ³±±
±±³          ³ cAliasTRB - Alias do arquivo temporario                    ³±±
±±³          ³ aPosObj   - Array com as dimensoes da tela                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function fCriaTmp(cAliasTRB)   

Local oMarkFil		:= Nil
Local oFilAll		:= Nil
Local cArq 			:= ""
Local cQryWhere 	:= ""
Local nPos			:= 0
Local aArea		 	:= GetArea()
Local aAreaSM0		:= SM0->(GetArea())
Local aAreaC1E    	:= C1E->(GetArea())
Local cAliasC1E  	:= GetNextAlias()
Local oView 		:= FWViewActive()	
Local aStru   		:= {}

Local aSM0    		:= FWLoadSM0(.T.,,.T.)
Local lInverte  	:= .F.
Local lContinua		:= .T.
Local cMark   		:= GetMark()
Local aLstIndices := {}
Private cCadastro 	:= OemToAnsi(STR0005)
Private aRotina	:= {}

//Estrutura da tabela temporaria
Aadd(aStru, {"OK"		, "C", 2						, 0})
Aadd(aStru, {"FILTAF"	, "C", TamSx3("C1E_FILTAF")[1]	, 0})
Aadd(aStru, {"NOME"  	, "C", 100						, 0})
Aadd(aStru, {"CNPJ"  	, "C", TamSx3("CTT_CEI")[1]  	, 0})
Aadd(aStru, {"DTINI" 	, "C", TamSx3("C1E_DTINI")[1]	, 0})
Aadd(aStru, {"DTFIN" 	, "C", TamSx3("C1E_DTFIN")[1]	, 0})

oArq1Tmp := RhCriaTrab(cAliasTRB, aStru, aLstIndices)
//Busca informacoes C1E - Complemento empresas	
#IFDEF TOP
	If !ExeInAs400()
		cQryWhere := "%C1E_ATIVO = '1'%"
		
		//Query para buscar informacoes de processos e varas		
		BeginSql alias cAliasC1E
			SELECT 
				C1E_FILTAF, C1E_NOME, C1E_DTINI, C1E_DTFIN 	, 	C1E_CODFIL 		
			FROM 
				%table:C1E% C1E									
			WHERE
				%exp:cQryWhere% AND C1E.%notDel% 												   			
		EndSql				
	EndIf
#ELSE
	cAliasC1E := "C1E"	
#ENDIF

//Posiciona no inicio do arquivo
dbSelectArea(cAliasC1E)
(cAliasC1E)->(dbGoTop())

While (cAliasC1E)->(!EOF())
	lContinua := .T.	
	
	//Validacao DBF
	#IFNDEF TOP
		If (cAliasC1E)->C1E_ATIVO <> "1"
			lContinua := .F.
		EndIf	
	#ENDIF
	
	//Busca CNPJ
	nPos := aScan(aSM0, {|x| alltrim(x[1] + X[2]) == AllTrim((cAliasC1E)->C1E_CODFIL/*FILTAF*/)})  

	//Alimentando a tabela 
	RecLock(cAliasTRB, .T.)
		(cAliasTRB)->FILTAF	:= (cAliasC1E)->C1E_FILTAF
		(cAliasTRB)->NOME  	:= (cAliasC1E)->C1E_NOME
		(cAliasTRB)->CNPJ 	:= IIF(nPos > 0, aSM0[nPos, 18], "")
		(cAliasTRB)->DTINI 	:= (cAliasC1E)->C1E_DTINI
		(cAliasTRB)->DTFIN 	:= (cAliasC1E)->C1E_DTFIN
	(cAliasTRB)->(MsUnlock()) 
	
	(cAliasC1E)->(dbSkip())
EndDo

//Definindo a visualização das informacoes
			
//Posicionando no inicio da tabela temporaria
(cAliasTRB)->(dbGoTop())
		
#IFDEF TOP
	(cAliasC1E)->(DbCloseArea())
#ENDIF

RestArea(aAreaSM0)
RestArea(aAreaC1E)
RestArea(aArea)


Return()


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o      ³fGP400Mark³ Autor   ³ Marcia Moura                    ³ Data ³ 04/09/2014 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o   ³ FwMarkBrowse para selecao das Filiais                              	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe     ³ fGP400Mark()                                                 			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso        ³ Generico                                                    			  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fGP034Mark(aCheck, cCompete, cPerIni, cPerFim, aArrayFil, cRetific, cIndic13,cAliasTRB) 

Local oSize
Local oPanel4
Local oTela2
Local oGroup
Local oFont    
Local lMArcar := .F.                                                                                   
//
Local bOK2	:= {||IIF(fGp34TdOk2(cAliasTRB), (oDlgGrid:End(), nOpcB := 1), Nil)}

Local bFecha := {||oDlgGrid:End()}  

Local nOpcB := 0
Local aButtons := {}
Local aStru := {}
Local aStruCTT := {}
Local nX    := 0
Local nPosFilTaf := 0	
Local nPosNome   := 0 	
Local nPosCnpj   := 0 
Local nPosDini   := 0 
Local nPosDfin   := 0 
Private cRotina		:= "GPEM034"
Private oMark
Private oDlgGrid
Private aColumns := {}
//Tabela Auxiliar
fCriaTmp(cAliasTRB)

Dbselectarea('C1E')
aStru		    := C1E->(DBSTRUCT())
Dbselectarea('CTT')
aStruCTT		    := CTT->(DBSTRUCT())
	
nPosFilTaf := aScan( aStru , { |x| x[1] == "C1E_FILTAF" } )
nPosNome   := aScan( aStru , { |x| x[1] == "C1E_NOME" } )
nPosCnpj   := aScan( aStruCTT , { |x| x[1] == "CTT_CEI" } )
nPosDini := aScan( aStru , { |x| x[1] == "C1E_DTINI" } )
nPosDfin := aScan( aStru , { |x| x[1] == "C1E_DTFIN" } )
	

			
If nPosFilTaf > 0 			
	AAdd(aColumns,FWBrwColumn():New())
			
	aColumns[Len(aColumns)]:SetData( &("{||(cAliasTRB)->"+ strtran( aStru[nPosFilTaf][1],"C1E_", "",1,1   ) +"}") )
	aColumns[Len(aColumns)]:SetTitle("Filial" ) 
	aColumns[Len(aColumns)]:SetSize(aStru[nPosFilTaf][3]) 
	aColumns[Len(aColumns)]:SetDecimal(aStru[nPosFilTaf][4])
	aColumns[Len(aColumns)]:SetPicture(PesqPict("C1E",  aStru[nPosFilTaf][1]))
EndIf		
			
If nPosNome > 0 		 	
	AAdd(aColumns,FWBrwColumn():New())
			
	aColumns[Len(aColumns)]:SetData( &("{||(cAliasTRB)->"+ strtran(aStru[nPosNome][1],"C1E_", "",1,1   )+"}") )
	aColumns[Len(aColumns)]:SetTitle("Nome") 
	aColumns[Len(aColumns)]:SetSize(aStru[nPosNome][3]) 
	aColumns[Len(aColumns)]:SetDecimal(aStru[nPosNome][4])
	aColumns[Len(aColumns)]:SetPicture(PesqPict("C1E",  aStru[nPosNome][1]))
EndIf	
	 
	 	
If nPosCnpj > 0 		 	
	AAdd(aColumns,FWBrwColumn():New())
			
	aColumns[Len(aColumns)]:SetData( &("{||(cAliasTRB)->"+ strtran(aStruCTT[nPosCnpj][1],"CTT_CEI", "CNPJ",1,1   )+"}") )
	aColumns[Len(aColumns)]:SetTitle("Cnpj") 
	aColumns[Len(aColumns)]:SetSize(aStruCTT[nPosCnpj][3]) 
	aColumns[Len(aColumns)]:SetDecimal(aStruCTT[nPosCnpj][4])
	aColumns[Len(aColumns)]:SetPicture(  "@R 99.999.999/9999-99"   )
EndIf	
	 	
If nPosDini > 0 		 	
	AAdd(aColumns,FWBrwColumn():New())
			
	aColumns[Len(aColumns)]:SetData( &("{||(cAliasTRB)->"+ strtran(aStru[nPosDini][1],"C1E_", "",1,1   )+"}") )
	aColumns[Len(aColumns)]:SetTitle("Dt. Ini. Validade") 
	aColumns[Len(aColumns)]:SetSize(aStru[nPosDini][3]) 
	aColumns[Len(aColumns)]:SetDecimal(aStru[nPosDini][4])
	aColumns[Len(aColumns)]:SetPicture(PesqPict("C1E",  aStru[nPosDini][1]))
EndIf	

	 	
If nPosDfin > 0 		 	
	AAdd(aColumns,FWBrwColumn():New())
			
	aColumns[Len(aColumns)]:SetData( &("{||(cAliasTRB)->"+ strtran(aStru[nPosDfin][1],"C1E_", "",1,1   )+"}") )
	aColumns[Len(aColumns)]:SetTitle("Dt. Fin. Validade") 
	aColumns[Len(aColumns)]:SetSize(aStru[nPosDfin][3]) 
	aColumns[Len(aColumns)]:SetDecimal(aStru[nPosDfin][4])
	aColumns[Len(aColumns)]:SetPicture(PesqPict("C1E",  aStru[nPosDfin][1]))
EndIf	
	

DbSelectArea(cAliasTRB)

//Tela
oSize := FwDefSize():New(.F.)

oSize:AddObject( "CABECALHO",(oSize:aWindSize[3]*1.1),(oSize:aWindSize[3]*0.4) , .F., .F. ) // Não dimensionavel
oSize:aMargins 	:= { 0, 0, 0, 0 } 		// Espaco ao lado dos objetos 0, entre eles 3		
oSize:lProp 		:= .F. 				// Proporcional             
oSize:Process() 	   					// Dispara os calculos  

DEFINE MSDIALOG oDlgGrid TITLE OemToAnsi( STR0001 ) From 0,0 TO 380,930 OF oMainWnd PIXEL 


// Cria o conteiner onde serão colocados os paineis
oTela2		:= FWFormContainer():New( oDlgGrid )
cIdGrid  	:= oTela2:CreateHorizontalBox( 80 )        

oTela2:Activate( oDlgGrid, .F. )

//Cria os paineis onde serao colocados os browses
oPanel4	:= oTela2:GeTPanel( cIdGrid )
	
@ oSize:GetDimension("CABECALHO","LININI")+1 , oSize:GetDimension("CABECALHO","COLINI")+4	GROUP oGroup TO oSize:GetDimension("CABECALHO","LINEND") * 0.090 ,oSize:GetDimension("CABECALHO","COLEND") * 0.431   LABEL OemToAnsi(STR0001) OF oDlgGrid PIXEL
oGroup:oFont:=oFont
@ oSize:GetDimension("CABECALHO","LININI")+9 , oSize:GetDimension("CABECALHO","COLINI")+6 SAY OemToAnsi(STR0004) Of oDlgGrid Pixel
			
oMark := FWMarkBrowse():New()
oMark:SetAlias(cAliasTrb)
oMark:SetTemporary(.T.)
//oMark:SetFields(aColsMark) 

oMark:SetColumns(aColumns)
		
//oMark:SetOnlyFields( { 'OK', 'FILTAF', 'NOME', 'CNPJ', 'DTINI', 'DTFIN' } )

//Indica o container onde sera criado o browse
oMark:SetOwner(oPanel4)
oMark:bAllMark := { || SetMarkAll(oMark:Mark(),lMarcar := !lMarcar,cAliasTRB ), oMark:Refresh(.T.)  }

oMark:SetFieldMark('OK') 

oMark:SetMenuDef("GPEM034")
oMark:Activate()

ACTIVATE MSDIALOG oDlgGrid CENTERED ON INIT EnchoiceBar(oDlgGrid, bOK2 ,bFecha,NIL, aButtons)	                              

if nOpcB == 1             
	 aArrayFil		:= {}
	//Adiciona filiais selecionadas
	(cAliasTRB)->(dbGoTop())
	
	While (cAliasTRB)->(!EOF())
		If !Empty((cAliasTRB)->OK) 
			aAdd(aArrayFil, Padr((cAliasTRB)->FILTAF, FWSIZEFILIAL()))
		EndIf
		(cAliasTRB)->(dbSkip())	
	EndDo 

	fGp34InTaf(aCheck, cCompete, cPerIni, cPerFim, aArrayFil, cRetific, cIndic13)
Endif

PgsShared()

(cAliasTRB)->(dbCloseArea())

Return() 


Static Function fTela1
Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fGp34InTaf ³ Autor ³ Alessandro Santos     ³ Data ³ 19/05/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Chamada das integracoes a serem realizadas com o SIGATAF.    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aCheck    - Array para controle de selecao dos eventos       ³±±
±±³          ³ cCompete  - Competencia para geracao dos eventos             ³±±
±±³          ³ cPerIni   - Periodo inicial                                  ³±±
±±³          ³ cPerFim   - Periodo final                                    ³±±
±±³          ³ aFilSM0   - Array com as filiais para integracao             ³±±
±±³          ³ lRetific  - Integracao retificadora                          ³±±
±±³          ³ cIndic13  - Integracao tipo de folha 13/Normal               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Uso Exclusivo Pais Brasil                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function fGp34InTaf(aCheck, cCompete, cPerIni, cPerFim, aArrayFil, cRetific, cIndic13)

Local aArea	 		:= GetArea()
Local lRetific		:= cRetific == "Sim" //Controle retificadora
Local lIndic13		:= cIndic13 == "Sim" //Tipo de Folha
Local aTitle		:= {}
Local lContinua     := .T.
Local cChoice		:= "" 

Aadd(aTitle, OemToAnsi(STR0038)) //##"Monitoramento Envio de Eventos - TAF" 

//Se existirem filiais com periodo vigente aArrayFil contera informacoes
If Len(aArrayFil) > 0    
	If aCheck[1] .Or. aCheck[2]
        If !fDLGCHECK( @cChoice )
            Return()
        EndIf
	EndIf
	//S-1280 - Informacoes complementares - Desoneracao
	If aCheck[4] //.AND. FindFunction("fEfd1380")
		aAdd(aLogs, OemToAnsi(STR0010)) 
		fInt1280(cCompete, cPerIni, cPerFim, aArrayFil, lRetific, lIndic13,@aLogs)
	EndIf

	//S-1200 - Servicos Tomados mediante Cessao de Mao de Obra	
	If aCheck[1] .AND. FindFunction("fEfd1200")		
		aAdd(aLogs, OemToAnsi(STR0006)) 
		fEfd1200(cCompete, cPerIni, cPerFim, aArrayFil, lRetific, lIndic13, @aLogs, cChoice)	
	EndIf
	
	//S-1300 - Cntrinuicao sindical patronal
	If aCheck[3] .AND. FindFunction("fInt1300")
		aAdd(aLogs, OemToAnsi(STR0011)) 
		fInt1300(cCompete, cPerIni, cPerFim, aArrayFil, lRetific, lIndic13,@aLogs)
	EndIf
	
	If aCheck[2] .AND. FindFunction("fEfd1210")
		aAdd(aLogs, OemToAnsi(STR0007)) //##"Cntrinuicao sindical patronal
		fEfd1210(cCompete, cPerIni, cPerFim, aArrayFil, lRetific, lIndic13,@aLogs,cChoice)
	EndIf
	
	//S-1320 - Servicos Prestados mediante Cessao de Mao de Obra
	If aCheck[4] .AND. FindFunction("fEfdS1320")
	   //	fEfdS1320(cCompete, cPerIni, cPerFim, aArrayFil, lRetific, lIndic13)
	EndIf
	
	//S-1330 - Servicos Tomados de Cooperativa de Trabalho
	If aCheck[5] .AND. FindFunction("fEfdS1330")
   //		fEfd1300(cCompete, cPerIni, cPerFim, aArrayFil, lRetific, lIndic13)    
	EndIf
	
	//S-1340 - Serviços Prestados pela Cooperativa de Trabalho
	If aCheck[6] .AND. FindFunction("fEfdS1340")
		//fEfdS1340(cCompete, cPerIni, cPerFim, aArrayFil, lRetific, lIndic13)
	EndIf
	
	//S-1350 - Aquisicao de Producao
	If aCheck[7] .AND. FindFunction("fEfdS1350")
		//fEfdS1350(cCompete, cPerIni, cPerFim, aArrayFil, lRetific, lIndic13)
	EndIf
	
	//S-1360 - Comercializacao da Producao
	If aCheck[8] .AND. FindFunction("fEfdS1360")
		//fEfdS1360(cCompete, cPerIni, cPerFim, aArrayFil, lRetific, lIndic13)
	EndIf
	

	If Len(aLogs) > 0	
		fMakeLog({aLogs}, aTitle, Nil, Nil, , OemToAnsi(STR0001), "M", "P",, .F.) //"Log de Ocorrencias - Cargas TAF"
		aLogs := {}
    Endif
EndIf
	
RestArea(aArea)
		
Return()	



/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fGp34TdOk2 ³ Autor ³ Alessandro Santos     ³ Data ³ 17/05/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Pos-validacao do modelo relativo aos eventuais eSocial.      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ aArrayFil - Array para armazenar as filiais selecionadas     ³±±
±±³          ³ cAliasTRB - Alias do arquivo temporario                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ lRet = .T. ou .F.                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Uso Exclusivo Pais Brasil                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function fGp34TdOk2(cAliasTRB)

Local aArea			:= GetArea()
Local nErro			:= 0
Local nI			:= 0
Local lRet 			:= .T.

//Limpa array
aArrayFil := {}     

//Adiciona filiais selecionadas
(cAliasTRB)->(dbGoTop())
	
While (cAliasTRB)->(!EOF())
	If !Empty((cAliasTRB)->OK) 
		aAdd(aArrayFil, Padr((cAliasTRB)->FILTAF, FWSIZEFILIAL()))
	EndIf
	(cAliasTRB)->(dbSkip())	
EndDo 
			
//Valida filiais 
If Len(aArrayFil) == 0 		
	MsgStop(OemToAnsi(STR0021)) //#"Necessário selecionar uma filial para integração com o TAF"
	lRet := .F.
EndIf

RestArea(aArea)
Return(lRet)

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fGp34EvAll ³ Autor ³ Alessandro Santos     ³ Data ³ 30/05/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Marca/Desmarca todos os eventos para integracao com TAF      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ lEvenAll  - Controla se marca ou desmarca                    ³±±
±±³          ³ aCheck    - Array com os eventos                             ³±±
±±³          ³ aObjCheck - Objetos dos eventos                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Uso Exclusivo Pais Brasil                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function fGp34EvAll(lEvenAll, aCheck, aObjCheck)

Local nI := 0

//Atualiza check evento atual
lEvenAll := !lEvenAll

//Atualiza checks de todos os eventos
For nI := 1 To Len(aCheck)
	aCheck[nI] := lEvenAll
Next nI

//Atualiza objetos
For nI := 1 To Len(aObjCheck)
	aObjCheck[nI]:Refresh()
Next nI

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fGp34Help  ³ Autor ³ Alessandro Santos     ³ Data ³ 20/05/14 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Adiciona helps nos campos criados por TGet.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ eSocial - Uso Exclusivo Pais Brasil                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function fGp34Help()

Local aArea		:= GetArea()
Local cKey  	:= ""
Local aHelpPor := {}
Local aHelpSpa := {}
Local aHelpEng := {}

//Help competencia
cKey  := "PCCOMPETE"

AAdd(aHelpPor, "Insira a competência para as integrações")
AAdd(aHelpPor, "dos eventos periódicos com o SIGATAF.")
AAdd(aHelpEng, "Insira a competência para as integrações")
AAdd(aHelpEng, "dos eventos periódicos com o SIGATAF.")
AAdd(aHelpSpa, "Insira a competência para as integrações")
AAdd(aHelpSpa, "dos eventos periódicos com o SIGATAF.")

PutHelp(cKey, aHelpPor, aHelpEng, aHelpSpa)

//Help periodo inicial
cKey  := "PCPERINI"

aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}

AAdd(aHelpPor, "Insira o período inicial para as")
AAdd(aHelpPor, "integrações dos eventos periódicos")
AAdd(aHelpPor, "Financeiro/Faturamento (Exceto S-1380)")
AAdd(aHelpPor,"	com o SIGATAF.")
AAdd(aHelpEng, "Insira o período inicial para as")
AAdd(aHelpEng, "integrações dos eventos periódicos")
AAdd(aHelpEng, "Financeiro/Faturamento (Exceto S-1380)")
AAdd(aHelpEng,"	com o SIGATAF.")
AAdd(aHelpSpa, "Insira o período inicial para as")
AAdd(aHelpSpa, "integrações dos eventos periódicos")
AAdd(aHelpSpa, "Financeiro/Faturamento (Exceto S-1380)")
AAdd(aHelpSpa,"	com o SIGATAF.")


PutHelp(cKey, aHelpPor, aHelpEng, aHelpSpa)

//Help periodo final
cKey  := "PCPERFIM"

aHelpPor := {}
aHelpSpa := {}
aHelpEng := {}

AAdd(aHelpPor, "Insira o período Final para as")
AAdd(aHelpPor, "integrações dos eventos periódicos")
AAdd(aHelpPor, "Financeiro/Faturamento (Exceto S-1380)")
AAdd(aHelpPor,"	com o SIGATAF.")
AAdd(aHelpEng, "Insira o período Final para as")
AAdd(aHelpEng, "integrações dos eventos periódicos")
AAdd(aHelpEng, "Financeiro/Faturamento (Exceto S-1380)")
AAdd(aHelpEng,"	com o SIGATAF.")
AAdd(aHelpSpa, "Insira o período Final para as")
AAdd(aHelpSpa, "integrações dos eventos periódicos")
AAdd(aHelpSpa, "Financeiro/Faturamento (Exceto S-1380)")
AAdd(aHelpSpa,"	com o SIGATAF.")

PutHelp(cKey, aHelpPor, aHelpEng, aHelpSpa)

RestArea(aArea)

Return()

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³SetMarkAll  ³ Autor ³ Leandro Drumond       ³ Data ³ 17/10/13 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Marca/desmarca todos os itens 			                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ SetMarkAll(cMarca,lMarcar )                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function SetMarkAll(cMarca,lMarcar,cAliasTRB)

Local cAliasMark:=cAliasTRB
Local aAreaMark  := (cAliasMark)->( GetArea() )

dbSelectArea(cAliasMark)
(cAliasMark)->( dbGoTop() )

While !(cAliasMark)->( Eof() )
	RecLock( (cAliasMark), .F. )
	(cAliasMark)->OK := IIf( lMarcar , cMarca, '  ' )
	MsUnLock()
	(cAliasMark)->( dbSkip() )
EndDo

RestArea(aAreaMark)
Return .T.

/*/{Protheus.doc} fDLGCHECK
Montagem de dialog para check da consulta de dados
@type function
@author Eduardo
@since 18/05/2018
@version 1.0
@param cChoice, caractere, (Descrição do parâmetro)
@return ${return}, ${return_description}
/*/
Function fDLGCHECK( cChoice )

Local lRet      := .F.
Local cOrd      := "1"
Local oDlg      := Nil
Local oCheck1   := Nil
Local oBtnOk    := Nil
Local oBtnCl    := Nil
Local bSet15
Local bSet24
Local aObjects      := {}
Local aInfo         := {}
Local aPosObj       := {}
Local aArrayFil     := {}
Local aCheck        := {.F.}
Local nChoice         := 1
//Monta as Dimensões da tela
aAdvSize    := MsAdvSize()

DEFINE MSDIALOG oDlg FROM 0,0 TO 120,300 PIXEL TITLE OemToAnsi("Informação"/*STR0039*/) 
bSet15 := {|| lRet := .T., oDlg:End()}
bSet24 := {|| oDlg:End()}
aInfo   := {aAdvSize[1], aAdvSize[2], aAdvSize[3], aAdvSize[4], 3, 3}
AAdd(aObjects,{100, 075, .T., .T.}) 
AAdd(aObjects,{100, 125, .T., .T.})
aPosObj := MsObjSize(aInfo, aObjects, .T.)

//oGroup := TGROUP():New(aPosObj[1, 1], aPosObj[1, 2], aPosObj[1, 3]-50, aPosObj[1, 4]-200, OemToAnsi("Dados Complementares"), oDlg, CLR_BLUE,, .T.) //#"Eventos"
oCheck1 := TCheckBox():New(aPosObj[1, 1]+10, aPosObj[1, 2]+10, OemtoAnsi(STR0039), {|| aCheck[1]}, oDlg, 250, 10,, {|| aCheck[1] := !aCheck[1]},,,,,, .T.,,,)  
oDlg:lEscClose := .F.

ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg , bSet15 , bSet24 , Nil , Nil ) CENTERED
If aCheck[1]
    cChoice:= "1"
Else
    cChoice:= "0"
EndIF
 
Return ( lRet )