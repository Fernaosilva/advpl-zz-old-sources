#Include "Protheus.ch"
#Include "FiveWin.ch"
#Include "GPEM037.ch"
#define CMP_LAST_UPDATED "15/01/2008"				// Indique aqui a data da ultima alteracao

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GPEM037  ³ Autor ³ Marcos Kato            ³ Data ³ 07/11/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Manutencao da Informacoes da Renda Anual Chile              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ GPEM037()                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ FNC   ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luciana     ³09/12/09³0029512³Inclusao de tratamento na GeraBase para   ³±±
±±³            ³        ³   2009³apagar os registros da tabela SR4 a cada  ³±±
±±³            ³        ³       ³geracao de dados			               ³±±
±±³Francisco Jr³05/02/10³0002191³Compatibilizado fonte para uso na gestao  ³±±
±±³            ³        ³   2010³corporativa.                              ³±±
±±³Jonatas     ³24/03/10³0000775³Inclusao de tratamentos p/ reliquidacao e ³±±
±±³            ³        ³   2009³e Renta Anual.                            ³±±
±±³Jonatas     ³07/04/10³0007490³Inclusao de tratamento para desprezar os  ³±±
±±³            ³        ³   2010³registros de outras empresas da tabela RGV³±±
±±³Alex Fagunde³09/01/11³0000171³Adaptacao Novas Interfaces 11.5. Controle ³±±
±±³            ³        ³  /2011³MsAdvSize, para redimensionamento telas.  ³±±
±±³Ademar Jr.  ³22/03/11³000????³-Compatibilizacao do fonte da Fase 4 com a³±±
±±³            ³        ³  /2011³ Fase Normal do RH.                       ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function GPEM037()

Local cFiltraSRL					//Variavel para filtro
Local aIndexSRL	:= {}				//Variavel Para Filtro
Local aRegs
Private bFiltraBrw := {|| Nil}		//Variavel para Filtro

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private nVez 		:= 1
Private aColsComp 	:= {}
Private aHeaderComp	:= {}
Private aColsRec	:= {}
Private cAno		:= ""

M->RL_TIPOFJ := " "

cCadastro := OeMtoAnsi(STR0001) //"Manutencao da Renda Anual"
Private aRotina := MenuDef() 

aRegs := {}
aHelp := {STR0038} 
Aadd(aRegs,{"GPM037A","01",STR0037,STR0037,STR0037,"mv_ch1","N",04,0,0,"G" ,"","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","","",aHelp})

ValidPerg(aRegs,"GPM037M",.T.)
DbSelectArea("SR4")  
If SR4->( fieldpos("R4_NUM"))== 0 
	Aviso(STR0002,STR0003,{"OK"})//"Atencao"#"Tabelas desatualizadas. Execute o atualizador"
	Return
EndIf    

If !Pergunte("GPM037M",.T.)
	Return
EndIf


cAno 		:= Strzero(MV_PAR01,4)
cCadastro	:= OeMtoAnsi(STR0001) +STR0002+cAno //"Manutencao da Renda Anual""#" - Ano Calendario "
cFiltraSrl  := 'RL_CODRET =="'+Strzero(MV_PAR01,4)+'" '
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Endereca a funcao de BROWSE                                  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
/* 
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Carregando Filtro de BROWSE                                  ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/ 
bFiltraBrw	:= { || FilBrowse( "SRL" , @aIndexSRL , @cFiltraSRL ) }
Eval( bFiltraBrw ) 
mBrowse( 6, 1,22,75,"SRL")
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Deleta o filtro utilizando a funcao FilBrowse                     	   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
EndFilBrw("SRL",aIndexSrl)

Return
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp560Man  ³ Autor ³ J. Ricardo            ³ Data ³ 20.06.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Visualizacao,Inclusao,Alterecao do Arquivo da  ³±±
±±³          ³ DIRF                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ gp560Vis(ExpC1,ExpN1,ExpN2)                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias do arquivo                                   ³±±
±±³          ³ ExpN1 = Numero do registro                                 ³±±
±±³          ³ ExpN2 = Numero da opcao selecionada                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gpeM560                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function Gpem037M(cAlias,nReg,nOpc)

Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}
Local aButton		:= {}
Local bSet15		:= { || NIL }
Local bSet24		:= { || NIL }
Local nOpca			:= 0.00
Local oDlg
Local oGet			
Local aArea			:= GetArea()
Local nDel			:= 0.00
Local cX3Campo
Local cMCampo
Local aColsAnt		:= {}

Private nUsado		:= 0
Private aCols 		:= {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Matriz de Cabecalho para Enchoice³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Private aM037Obrig 	:= {}
Private aM037Nao   	:= {"RL_FILIAL"}
Private aM037Dif   	:= {"RL_MAT","RL_BENEFIC","RL_CPFCGC","RL_TIPOFJ","RL_ENDBENE","RL_UFBENEF"}
Private aLetra 		:= { "A", "B", "C", "D", "E", "F", "G", "H", "I" }

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a entrada de dados do Arquivo                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOpc == 3
	dbSelectArea("SX3")
	SX3->(dbSeek( "SRL"))
	While SX3->(!Eof()) .and. (SX3->X3_ARQUIVO == "SRL")
		cX3Campo := "SRL->"+(SX3->X3_CAMPO)
		cMCampo  := "M->"+(SX3->X3_CAMPO)
		If Ascan(aM037Nao,ALLTRIM(Upper(SX3->X3_CAMPO))) = 0
			If SX3->X3_CAMPO = "RL_CGCFONT"
				&(cMCampo) := SM0->M0_CGC
			Elseif SX3->X3_CAMPO = "RL_NOMFONT"
				&(cMCampo) := SM0->M0_NOMECOM
			Elseif SX3->X3_CAMPO = "RL_CODRET"
				&(cMCampo) := Strzero(MV_PAR01,4)
			Else
				If ValType(cX3Campo) = "C"
					&(cMCampo) := SPACE(LEN(&(cX3Campo)))
				ElseIf ValType(cX3Campo) = "N"
					&(cMCampo) := 0
				ElseIf ValType(cX3Campo) = "D"
					&(cMCampo) := CtoD("  /  /  ")
				ElseIf ValType(cX3Campo) = "L"
					&(cMCampo) := .F.
				Endif
			Endif
			AADD(aM037Obrig,SX3->X3_CAMPO)
		Endif
		SX3->( dbSkip())
	Enddo
ElseIf nOpc == 4
	dbSelectArea("SX3")
	SX3->( dbSeek( "SRL"))
	While SX3->(!Eof()) .and. (SX3->X3_ARQUIVO == "SRL")
		If Ascan(aM037Nao,ALLTRIM(Upper(SX3->X3_CAMPO))) == 0
			cX3Campo := "SRL->"+(SX3->X3_CAMPO)
			cMCampo  := "M->"+(SX3->X3_CAMPO)
			&cMCampo := &(cX3Campo) 
			If &cMCampo = Nil
				If ValType(cX3Campo) = "C"
					&(cMCampo) := SPACE(LEN(&(cX3Campo)))
				ElseIf ValType(cX3Campo) = "N"
					&(cMCampo) := 0
				ElseIf ValType(cX3Campo) = "D"
					&(cMCampo) := CtoD("  /  /  ")
				ElseIf ValType(cX3Campo) = "L"
					&(cMCampo) := .F.
				Endif
			Endif
			If Ascan(aM037Dif,ALLTRIM(Upper(SX3->X3_CAMPO))) = 0
				AADD(aM037Obrig,x3_campo)
			Endif
		Endif
		SX3->( dbSkip())
	Enddo
EndIf

Private aTELA[0][0],aGETS[0],aHeader[0],Continua:=.F.

nUsado := If( cAno >= '2007',39,29)
aAlter := {	"M037VLA","M037VLB","M037VLC","M037VLD","M037VLE","M037VLF","M037VLG","M037VLH","M037VLI"}//campos que podem ser alterados do acols

nUsado := 0
GeraTela(cAlias,@aHeader,@aCols,@nUsado,nOpc)

aColsAnt := Aclone(aCols)

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta as Dimensoes dos Objetos         					   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aAdvSize		:= MsAdvSize()
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }
aAdd( aObjCoords , { 015 , 080 , .T. , .F. } )
aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )
cCadastro		:= OeMtoAnsi(STR0001)  + STR0004 +cAno //"Manuten‡„o da Renda Anual"#" - Ano Calendario "

DEFINE MSDIALOG oDlg TITLE cCadastro From aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL 
	nOpca := EnChoice( cAlias , nReg , nOpc , NIL , NIL , NIL , NIL , aObjSize[1] ,If(nOpc==2.or. nopc==5,NIL,aM037Obrig),3 )
	dbSelectArea("SR4")                                                                        
  	oGet	:= MsGetDados():New(aObjSize[2,1],aObjSize[2,2],aObjSize[2,3],aObjSize[2,4],nOpc,/*LinhaOK*/,/*TudoOk*/," ",,aAlter,, ,12)
	bSet15	:= {||nOpca:=1,If(If(nOpc==3,Obrigatorio(aGets,aTela),.T.).and.oGet:TudoOk(),oDlg:End(),nOpca:=0)}
	bSet24	:= {||oDlg:End()}
	aButton := {}
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg , bSet15 , bSet24 , NIL , /*aButton*/) CENTERED 
	
If nOpcA == 1 .and. nOpc # 2
	Begin Transaction
		If nOpc == 5 //Exclusao
			nDel := 0
			FDel037(@nDel)
	    Else
			gp037Grava("SR4",aColsAnt,nUsado)				
			EvalTrigger()
		EndIf	
	End Transaction
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Restaura a integridade da janela                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aColsComp 	:= {}
aHeaderComp	:= {}
nOpca 		:= 0
dbSelectArea(cAlias)
RestArea( aArea )
Return nOpca          

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp037Grava³ Autor ³ Marcos Kato            ³ Data ³ 20.02.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Grava no arquivo da Renda                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gp560Grava                                                 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function gp037Grava(cAlias,aColsAnt,nUsado)
Local nX 		:= 0
Local nY 		:= 0
Local cQrySrl	:=""
Local aAreaSRL 	:= SRL->( GetArea() )
ChkFile("SRL")
ChkFile("SR4")

cQrySrl:="SELECT RL_MAT,RL_TIPOFJ,RL_CPFCGC,RL_CODRET "
cQrySrl+="FROM "+RETSQLNAME("SRL")+" " 
cQrySrl+="WHERE D_E_L_E_T_='' " 
cQrySrl+="AND RL_CODRET='"+M->RL_CODRET+"' " 
cQrySrl+="AND RL_CPFCGC='"+M->RL_CPFCGC+"' " 

cQrySrl := ChangeQuery(cQrySrl)

If Select("TRBSRL")>0
	DbSelectArea("TRBSRL")
	TRBSRL->(DbCloseArea())
Endif

dbUseArea(.T.,"TOPCONN",TcGenQry(,,cQrySRL),"TRBSRL",.F.,.T.)
If TRBSRL->(!Eof()) .and. Inclui                                 
	Alert(STR0063,STR0039)//"RUT ja cadastrado na manutencao de renda."
	RestArea( aAreaSRL )
	Return .T.
Else
	Begin Transaction
	dbSelectArea("SRL")
	SRL->(dbSetOrder(1))                   
	If dbSeek(xFilial("SRL")+M->RL_MAT+M->RL_TIPOFJ+M->RL_CPFCGC+M->RL_CODRET)
		RecLock("SRL",.F.)
	Else
		RecLock("SRL",.T.)
	Endif
	SRL->RL_FILIAL  := xFilial("SRL")
	SRL->RL_MAT     := M->RL_MAT
	SRL->RL_TIPOFJ  := M->RL_TIPOFJ
	SRL->RL_CGCFONT := M->RL_CGCFONT
	SRL->RL_NOMFONT := M->RL_NOMFONT
	SRL->RL_CODRET  := M->RL_CODRET
	SRL->RL_CPFCGC  := M->RL_CPFCGC
	SRL->RL_BENEFIC := M->RL_BENEFIC
	SRL->RL_ENDBENE := M->RL_ENDBENE
	SRL->RL_UFBENEF := M->RL_UFBENEF
	If Type("SRL->RL_COMPLE1") # 'U'
		SRL->RL_COMPLE1 := M->RL_COMPLE1
	Endif
	
	If Type("SRL->RL_CIDABEN") # 'U'
		SRL->RL_CIDABEN := M->RL_CIDABEN
	Endif
	
	If Type("SRL->RL_NUMDOC") # 'U'
		SRL->RL_NUMDOC := M->RL_NUMDOC
	Endif
	
	For nX := 1 TO 12
		For nY := 2 to nUsado
			If aCols[nX,nY] # aColsAnt[nX,nY] .And. aCols[nX,nY] >= 0.00
				cTipDirf := aLetra[nY-1]
				dbSelectArea("SR4")
				If dbSeek(SRL->RL_FILIAL+SRL->RL_MAT+SRL->RL_CPFCGC+SRL->RL_CODRET +cAno+ StrZero(nX,2) + cTipDirf)
					RecLock("SR4",.F.,.T.)
				Else
					RecLock("SR4",.T.)
				Endif
				SR4->R4_FILIAL  := SRL->RL_FILIAL
				SR4->R4_MAT     := SRL->RL_MAT
				SR4->R4_CPFCGC  := SRL->RL_CPFCGC
				SR4->R4_CODRET  := SRL->RL_CODRET
				SR4->R4_TIPOREN := cTipDirf
				SR4->R4_VALOR   := aCols[nX,nY]
				SR4->R4_MES     := STRZERO(nX,2)
				SR4->R4_ANO		:= cANO
			Endif
		Next nY
	Next nX
	End Transaction
Endif
RestArea( aAreaSRL )
Return .T.
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³F037DEL   ³ Autor ³ Marcos Kato           ³ Data ³ 07.11.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Exclusao                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ F037DEL                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function FDel037(nDel)
Begin Transaction

	dbSelectArea("SR4")
	SR4->(dbGoTop())	
	SR4->(dbSeek(xFilial("SRL")+SRL->RL_MAT+SRL->RL_CPFCGC+SRL->RL_CODRET+cAno ))
	While SR4->(!Eof()) .And. SRL->RL_FILIAL+SRL->RL_MAT+SRL->RL_CPFCGC+SRL->RL_CODRET+cAno == ;
						SR4->R4_FILIAL+SR4->R4_MAT+SR4->R4_CPFCGC+SR4->R4_CODRET+SR4->R4_ANO 
		RecLock("SR4",.F.)
		dbDelete()
		SR4->(MsUnlock())
		nDel ++
      dbSkip()
	EndDo

	dbSelectArea("SRL")
	If dbSeek(SRL->RL_FILIAL+SRL->RL_MAT+SRL->RL_TIPOFJ+SRL->RL_CPFCGC+SRL->RL_CODRET)
		RecLock("SRL",.F.)
		dbDelete()         
		SRL->(MsUnlock())
	EndIf
	aColsComp 	:= {}
	aHeaderComp := {}
End Transaction
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³GeraTela  ³ Autor ³                       ³ Data ³ 20.06.95 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera o aHeader e aCols                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GeraTela                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Static Function GeraTela(cAlias,aHeader,aCols,nUsado,nOpc)
Local aMes   := {STR0010,STR0011,STR0012,STR0013,STR0014,STR0015,; //"Janeiro    R$"###"Fevereiro  R$"###"Marco      R$"###"Abril      R$"###"Maio       R$"###"Junho      R$"
                 STR0016,STR0017,STR0018,STR0019,STR0020,STR0021}  //"Julho      R$"###"Agosto     R$"###"Setembro   R$"###"Outubro    R$"###"Novembro   R$"###"Dezembro   R$"
Local aDirfv[12,29]
Local nX
Local nY

If cAno >="2007"
	aDirfv:= array(12,39)
EndIf

AADD(aHeader,{STR0022 , "M037MES"  ,"@!"                    ,  13    , 0  ,  "!EMPTY()"    ,"û", "C" , " " }) //"mes"
AADD(aHeader,{STR0023 , "M037VLA"  ,"@E 99,999,999,999.99"  ,  15    , 2  ,  "POSITIVO()"  ,"û", "N" , " " }) //"Honorario Bruto"
AADD(aHeader,{STR0024 , "M037VLB"  ,"@E 99,999,999,999.99"  ,  15    , 2  ,  "POSITIVO() " ,"û", "N" , " " }) //"Imposto Retido"
AADD(aHeader,{STR0025 , "M037VLC"  ,"@E 99,999,999,999.99"  ,  15    , 2  ,  "POSITIVO() " ,"û", "N" , " " }) //"Partic.Asignacion"
AADD(aHeader,{STR0026 , "M037VLD"  ,"@E 99,999,999,999.99"  ,  15    , 2  ,  "POSITIVO() " ,"û", "N" , " " }) //"Sueldos,Jubilac.,Pension Bruta"
AADD(aHeader,{STR0027 , "M037VLE"  ,"@E 99,999,999,999.99"  ,  15    , 2  ,  "POSITIVO() " ,"û", "N" , " " }) //"Cotiz.Prev.Cargo del Trab.Pens."
AADD(aHeader,{STR0028 , "M037VLF"  ,"@E 99,999,999,999.99"  ,  15    , 2  ,  "POSITIVO() " ,"û", "N" , " " }) //"Mayor Retencion Solicitada " 
AADD(aHeader,{STR0029 , "M037VLG"  ,"@E 99,999,999,999.99"  ,  15    , 2  ,  "POSITIVO() " ,"û", "N" , " " }) //"Renta Exenta Y/O no gravada "
AADD(aHeader,{STR0030 , "M037VLH"  ,"@E 99,999,999,999.99"  ,  15    , 2  ,  "POSITIVO() " ,"û", "N" , " " }) //"Rebaja por Zonas Extremas"
AADD(aHeader,{STR0064 , "M037VLI"  ,"@E 99,999,999,999.99"  ,  15    , 2  ,  "POSITIVO() " ,"û", "N" , " " }) //"Rebaja por Zonas Extremas"

nUsado := If(cAno >= '2007',39,29)

For nX := 1 to 12
    For nY := 1 TO nUsado
		If nY == 1
			aDirfv[nX,nY] := aMes[nX]
		Else
			aDirfv[nX,nY] := 0.00
		Endif
	Next nY
Next nX

If nOpc # 3
	dbSelectArea("SR4")
	dbSeek(SRL->RL_FILIAL+SRL->RL_MAT+SRL->RL_CPFCGC+SRL->RL_CODRET+cAno )
	While !Eof() .And. SRL->RL_FILIAL+SRL->RL_MAT+SRL->RL_CPFCGC+SRL->RL_CODRET+cAno ==;
				 SR4->R4_FILIAL+SR4->R4_MAT+SR4->R4_CPFCGC+SR4->R4_CODRET+SR4->R4_ANO
		nMes   := Val(SR4->R4_MES)
		nElem  := Ascan(aLetra,Alltrim(SR4->R4_TIPOREN))  
		If nElem >0
			adirfv[nMes,nElem+1] := SR4->R4_VALOR
		EndIf	
		dbSkip(1)
	Enddo
Endif
aCols := Aclone(aDirfv)
Return
 
/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ MenuDef		³Autor³  Luiz Gustavo     ³ Data ³15/12/2006³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Isola opcoes de menu para que as opcoes da rotina possam    ³
³          ³ser lidas pelas bibliotecas Framework da Versao 9.12 .      ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEM560                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/   
Static Function MenuDef()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Array contendo as Rotinas a executar do programa      ³
//³ ----------- Elementos contidos por dimensao ------------     ³
//³ 1. Nome a aparecer no cabecalho                              ³
//³ 2. Nome da Rotina associada                                  ³
//³ 3. Usado pela rotina                                         ³
//³ 4. Tipo de Transa‡„o a ser efetuada                          ³
//³    1 - Pesquisa e Posiciona em um Banco de Dados             ³
//³    2 - Simplesmente Mostra os Campos                         ³
//³    3 - Inclui registros no Bancos de Dados                   ³
//³    4 - Altera o registro corrente                            ³
//³    5 - Remove o registro corrente do Banco de Dados          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aRotina :=	{	{ STR0005 	  ,"AxPesqui"  		, 0 , 1,,.F.},; //"Pesquisar"
						{ STR0006 	  ,"gpem037M" 		, 0 , 2},; //"Visualizar"
						{ STR0007 	  ,"gpem037M"  		, 0 , 3},; //"Incluir" 
						{ STR0008	  ,"gpem037M"  		, 0 , 4},; //"Alterar"
						{ STR0009 	  ,"gpem037M"  		, 0 , 5}} //"Excluir"                 

Return aRotina                            
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³         ³ Autor ³ Marcos Kato	          ³ Data ³   06.11.08    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Gera os dados da Certificacao de Renda e da Declaracao Anual de   ³±±
±±³          ³renda do CHILE							        				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Chile 	                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data     ³   BOPS    ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³          ³           ³											 ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function GPEM037A()
Local cCadastro := OemToAnsi(STR0035)
Local aSays 	:= {}, aButtons  := {}
Local nOpca		:= 0 
Private cString:="SRA"                 
Private cAnoRef, cFilDe, cFilAte, cCcDe, cCcAte, cMatDe, cMatAte, cNomDe, cNomAte, cSituacao, cCategoria


Pergunte("GPM037G",.F.)
AADD(aSays,OemToAnsi(STR0036))
AADD(aButtons, {  5,.T.,{|| Pergunte("GPM037G",.T. ) } } )
AADD(aButtons, {  1,.T.,{|o| nOpca := 1,FechaBatch()}} )
AADD(aButtons, {  2,.T.,{|o| FechaBatch() }} )

//==================================================================================================================
//Montagem da Tela Inicial
//==================================================================================================================
FormBatch( cCadastro, aSays, aButtons )
//==================================================================================================================
//Caso haja a confirmacao do processo executa o processamento da geracao do arquivo
//==================================================================================================================
If nOpca == 1
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carregando variaveis mv_par?? para Variaveis do Sistema.     ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cAnoRef    := mv_par01 //Ano de Referencia
	cFilDe     := mv_par02 //Filial De
	cFilAte    := mv_par03 //Filial Ate
	cCcDe      := mv_par04 //Centro de Custo De
	cCcAte     := mv_par05 //Centro de Custo Ate
	cMatDe     := mv_par06 //Matricula Des
	cMatAte    := mv_par07 //Matricula Ate
	cNomDe     := mv_par08 //Nome De
	cNomAte    := mv_par09 //Nome Ate
	cSituacao  := mv_par10 //Situacoes a Imprimir
	cCategoria := mv_par11 //Categorias a Imprimir     
	GeraBase()
Endif

Return 
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GeraBase ³ Autor ³ Marcos Kato           ³ Data ³ 06.11.08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Geracao da informacao da Renda Anual                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ R037Imp(lEnd,WnRel,cString,cAnoRef)                   	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GeraBase()
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Define Variaveis Locais (Basicas)                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cInicio,cFim,cTipAfas,cCodRet
Local nTipRen:=0, nMes:=0, nCont:=0
Local aInfo := {},aTipRen:=Array(9,12,2),aGravaSr4 := {}
Local aLogProc:={},aLogDesc:={},aProcTitLog:={},aTitulo:={},aLogOcor:={},aCGC:={}


//Variavel Cabecalho SRL
Local cFilSra	:= cMatSra	:= cNomSra	:= cRutSra	:= cTFJSra	:= cEndSra	:= ""
Local cEstSra	:= cCCSra	:= cNomFont	:= cRutFont := ""

//Variavel Detalhe SR4
Local nVlrSR4	:= 0
Local cTipMov	:= cMes		:= "" 
Local aAreaSR4	:={} 
Local aArea		:= GetArea()
Local cTipDec	:= mv_par12
Local lQuery	:= .F.
Local lSubsTp	:= .F.
Local lBusRGV	:= .F.
Local cAliasRGV	:= "RGV"
Local cAliasSRV	:= "SRV"
Local cAliasSRD	:= "SRD"
Local cIncDIRF	:= ""
Local aStruRGV	:= {}
Local aStruSRD	:= SRD->( dbStruct() )
Local aTpMR		:= { "A", "B", "C", "D", "E", "F", "G", "H", "I" }
Local nPosMR	:= 0
Local nPosCpo	:= 0
Local cAntFil	:= Replicate("!", FWGETTAMFILIAL)
Local aCodPd	:= {}
Local nPosPd	:= 0
Local nTamCod	:= TamSX3('RV_COD')[1]
Local nTamNum	:= TamSX3('R4_NUM')[1]
Local nI		:= 0
Local lFound	:= .F.

Private aCodSeq	:= {}
Private nTamCpf	:= TamSX3("RA_CIC")[1] 
Private cSr4Tmp	:= "SR4"
Private cCodSeq	:= StrZero( 0 , nTamNum )
                                      
#IFDEF TOP
	lQuery	:= !ExeInAs400()
	lSubsTp	:=  "MSSQL" $  AllTrim( Upper( TcGetDb() ) ) .Or. AllTrim( Upper( TcGetDb() ) ) == 'SYBASE'
#ENDIF

If cPaisLoc == "CHI" .And. Sx2ChkTable( "RGV"  )
	aStruRGV	:= RGV->( dbStruct() )
	lBusRGV		:= .T.
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Limpar SR4 e RCS se forem encontrados no SR4 informacoes dos funcionarios solicitados.³
//³Apenas serao limpos os dados dos funcionario selecionados para geracao.               ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ 
If cTipDec == 2 //Guarda o numero do certificado se o tipo de declaracao for Retificatoria

	cSr4Tmp	:= GetNextAlias()

	If lQuery

		cQuery := "SELECT DISTINCT R4_FILIAL, R4_MAT, R4_ANO, R4_CPFCGC,R4_CODRET, R4_MES, R4_TIPOREN, R4_NUM FROM "+RetSqlName("SR4")+" "
		cQuery += "WHERE "
	    cQuery += " R4_FILIAL 		>=	'"	+ cFilDe 	+ "'" 
	    cQuery += " AND R4_FILIAL 	<= 	'"	+ cFilAte 	+ "'"
	    cQuery += " AND R4_MAT 		>= 	'" 	+ cMatDe 	+ "'"
 			cQuery += " AND R4_MAT 		<= 	'" 	+ cMatAte 	+ "'"                                       
	    cQuery += " AND R4_ANO 		=  	'" 	+ cAnoRef 	+ "'"
		If Type("SR4->R4_ORIGEM") # "U" 
	    	cQuery +=  "AND R4_ORIGEM = '1'"
		EndIf 
		cQuery += " AND EXISTS(" 
		cQuery += " SELECT R_E_C_N_O_ FROM " + RetSqlName("SRA") +""
		cQuery += " WHERE "         
		cQuery += " RA_FILIAL = R4_FILIAL " 
		cQuery += " AND RA_MAT = R4_MAT "                 
		cQuery += " AND D_E_L_E_T_ = ' ')"
		cQuery := ChangeQuery(cQuery)
   
		ChkFile("SR4",.F.)
		dbUseArea(.T., "TOPCONN", TCGenQry(,,cQuery), cSr4Tmp, .F., .T.)
	Else
		/*
   		dbSelectArea("SRA")
		SRA->( dbSeek(cFilDe+cMatDe,.T.))
		While SRA->( !EOF()) 
	
	
			If SRA->RA_FILIAL < cFilDe .or. SRA->RA_FILIAL > cFilAte
				SRA->( dbSkip() )
				loop
			Endif                
			If SRA->RA_MAT < cMatDe .or. SRA->RA_MAT > cMatAte
				SRA->( dbskip() )
				loop             
			EndIf
				
			dbSelectArea("SR4")
			dbSetOrder(1)
			cChave	:= If( nTamCpf == 11, SRA->RA_FILIAL+ SRA->RA_MAT+ SRA->RA_CIC+ space(3) +cCodRet + cAnoRef ,;
										   SRA->RA_FILIAL+ SRA->RA_MAT+ SRA->RA_CIC+ cCodRet + cAnoRef )
			SR4->(dbSeek( cChave ) )
		EndDo
		*/
	EndIf
	
	While !( cSr4Tmp )->( Eof() ) .And. ( If( lQuery, .T., SR4->R4_FILIAL+SR4->R4_MAT+SR4->R4_CPFCGC+SR4->R4_CODRET+SR4->R4_ANO == cChave ) )   
		aAdd( aCodSeq, {(cSr4Tmp)->(R4_FILIAL),(cSr4Tmp)->(R4_MAT),(cSr4Tmp)->(R4_CPFCGC), (cSr4Tmp)->(R4_CODRET),(cSr4Tmp)->(R4_ANO), (cSr4Tmp)->(R4_MES), (cSr4Tmp)->(R4_TIPOREN),(cSr4Tmp)->(R4_NUM)})
		( cSr4Tmp )->( dbSkip() )
	Enddo	
Endif

If lQuery

	cQuery := "DELETE FROM "+RetSqlName("SR4")+" "
	cQuery += "WHERE "
    cQuery += " R4_FILIAL 		>=	'"	+ cFilDe 	+ "'" 
    cQuery += " AND R4_FILIAL 	<= 	'"	+ cFilAte 	+ "'"
    cQuery += " AND R4_MAT 		>= 	'" 	+ cMatDe 	+ "'"
 			cQuery += " AND R4_MAT 		<= 	'" 	+ cMatAte 	+ "'"                                       
    cQuery += " AND R4_ANO 		=  	'" 	+ cAnoRef 	+ "'"
	If Type("SR4->R4_ORIGEM") # "U" 
    	cQuery +=  "AND R4_ORIGEM = '1'"
	EndIf 
	cQuery += " AND EXISTS(" 
	cQuery += " SELECT R_E_C_N_O_ FROM " + RetSqlName("SRA") +""
	cQuery += " WHERE "         
	cQuery += " RA_FILIAL = R4_FILIAL " 
	cQuery += " AND RA_MAT = R4_MAT "                 
	cQuery += " AND D_E_L_E_T_ = ' ')"
	TcSqlExec(cQuery)
	dbSelectArea("SR4")
	dbCloseArea()   
	ChkFile("SR4",.F.)
Else
	dbSelectArea("SRA")
	SRA->( dbSeek(cFilDe+cMatDe,.T.))
	While SRA->( !EOF()) 

		If SRA->RA_FILIAL < cFilDe .or. SRA->RA_FILIAL > cFilAte
			SRA->( dbSkip() )
			Loop
		Endif                
		If SRA->RA_MAT < cMatDe .or. SRA->RA_MAT > cMatAte
			SRA->( dbskip() )
			Loop             
		EndIf
			
		dbSelectArea("SR4")
		dbSetOrder(1)
		cChave	:= If( nTamCpf == 11, SRA->RA_FILIAL+ SRA->RA_MAT+ SRA->RA_CIC+ space(3) +cCodRet + cAnoRef ,;
									   SRA->RA_FILIAL+ SRA->RA_MAT+ SRA->RA_CIC+ cCodRet + cAnoRef )
		SR4->(dbSeek( cChave ) )
		While SR4->( !eof()) .and. SR4->R4_FILIAL+SR4->R4_MAT+SR4->R4_CPFCGC+SR4->R4_CODRET+SR4->R4_ANO == cChave
			RecLock("SR4",.F.,.T.)
			dbDelete()
			MsUnlock()
			SR4->(dbSkip())
		EndDo
		SRA->( dbSkip() )
	EndDo
EndIf

DbSelectArea( "SRA")
SRA->(DbSetOrder(1))
SRA->(DbGoTop())
SRA->(DbSeek(cFilDe + cMatDe,.T.))
cInicio  := "SRA->RA_FILIAL +SRA->RA_MAT"
cFim     := cFilAte + cMatAte

aAdd( aLogProc, {"1",STR0057})//"Funcionario sem Rut"
aAdd( aLogProc, {"2",Replicate("-",80)})
aAdd( aLogProc, {"4",Space(80)})
aAdd( aLogProc, {"5",Replicate("-",80)})
aAdd( aLogProc, {"6",STR0058})//"Funcionario com Rut Duplicado"

ProcRegua(SRA->(RecCount()))// Total de elementos da regua
Do While SRA->(!Eof() .And. &cInicio <= cFim)
	MsgRun(STR0059,SRA->RA_MAT+" - "+SRA->RA_NOME,{||})//Aguarde...
	
	If 	(SRA->RA_NOME < cNomDe)    .Or. (SRA->Ra_NOME > cNomAte)    .Or. ;
		(SRA->RA_MAT < cMatDe)     .Or. (SRA->Ra_MAT > cMatAte)     .Or. ;
		(SRA->RA_CC < cCcDe)       .Or. (SRA->Ra_CC > cCcAte)
		SRA->(DbSkip())
		Loop
	EndIf
	If aScan(aCgc,Alltrim(SRA->RA_CIC))>0             
		aAdd( aLogProc, {"7",SRA->RA_MAT+"-"+SRA->RA_NOME})
		SRA->(DbSkip())
		Loop
	Endif
	aadd(aCgc,Alltrim(SRA->RA_CIC))	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Verifica o tipo de Afastamento ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cTipAfas := " "
	dDtAfas  := dDtRet := ctod("")
	fChkAfas(SRA->RA_FILIAL,SRA->RA_MAT,ctod("31/12/"+cAnoRef),@dDtAfas,@dDtRet,@cTipAfas)
	If cTipAfas $"OPQRXY"
		cTipAfas := "A"
	ElseiF cTipAfas $"HIJKLMNSUV" .Or.;
		(!Empty(SRA->RA_DEMISSA) .And. cAnoRef >= Alltrim(str(year(SRA->RA_DEMISSA))))
		cTipAfas := "D"
	ElseIf cTipAfas == "F"
		cTipAfas := "F"
	Else
		cTipAfas := " "
	EndIf
	If Alltrim(str(year(dDtAfas))) > cAnoRef
		cTipAfas := " "
	EndIf
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Consiste situacao e categoria dos funcionarios			     |
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If !( SRA->RA_SITFOLH $ cSituacao ) .OR.  ! ( SRA->RA_CATFUNC $ cCategoria )
		SRA->(DbSkip())
		Loop
	Endif
	If Alltrim(str(year(SRA->RA_ADMISSA))) > cAnoRef
		SRA->(DbSkip())
		Loop
	Endif
	If !Empty(SRA->RA_DEMISSA) .And. Alltrim(str(year(SRA->RA_DEMISSA))) < cAnoRef
		SRA->(DbSkip())
		Loop
	Endif
	If Empty(SRA->RA_CIC)
		aAdd( aLogProc, {"3",SRA->RA_MAT+"-"+SRA->RA_NOME})
		SRA->(DbSkip())
		Loop
	Endif
	
	cFilSRV	:= xFilial( "SRV", SRA->RA_FILIAL )
	
	If SRA->RA_FILIAL # cAntFil

		cAntFil := SRA->RA_FILIAL
		aCodPd	:= {}

		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Carrega Variaveis CODIGOS DA FOLHA                           ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		If lQuery
		
			cAliasSRV := GetNextAlias()
	
			cQuery	:= "SELECT RV_FILIAL, RV_COD, RV_TIPOCOD, RV_DIRF "
			
			If lBusRGV
				cQuery	+= ", RV_RELIQ "
			EndIf
			
			cQuery	+= "FROM " + RetSqlname("SRV") + " SRV "
			cQuery	+= "WHERE	RV_FILIAL		= '" + cFilSRV + "'	AND "
			cQuery	+= "      	SRV.D_E_L_E_T_	= ' ' "
			cQuery	+= "ORDER BY 1,2 "
			cQuery	:= ChangeQuery(cQuery)
			dbUseArea( .T., "TOPCONN", TcGenQry( , , cQuery ), cAliasSRV )
		Else
			dbSelectArea(cAliasSRV)
			dbSetOrder(1)
			dbSeek( cFilSRV, .T. )
		EndIf
		
		//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
		//³ Criacao do array aCodPd com informacoes do SRV para a Renta Anual:			  ³
		//³ Cod. Vb. + Descricao + Cod. Reliq + Desconto Reliq. + Base Reliq. + Inc. DIRF ³
		//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While (cAliasSRV)->( !Eof() .And. cFilSRV == RV_FILIAL )
			aAdd( aCodPd, { RV_COD, RV_TIPOCOD, If( lBusRGV, RV_RELIQ, Space(nTamCod) ), .F., .F., RV_DIRF } )
			(cAliasSRV)->( dbSkip() )
		EndDo
		
		If lQuery
			(cAliasSRV)->( dbCloseArea() )
		EndIf
		
		For nI := 1 To Len(aCodPd)
			If !Empty( aCodPd[nI,3] )
				If ( nPosPd := aScan( aCodPd, { |x| x[1] == aCodPd[nI,3] } ) ) > 0
					If aCodPd[nPosPd,2] == "2"
						aCodPd[nPosPd,4] := .T.
					ElseIf aCodPd[nPosPd,2] == "3"
						aCodPd[nPosPd,5] := .T.
					EndIf
				EndIf
			EndIf
		Next nI
	Endif
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Carrega lancamentos do SRD via query						 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If lQuery
	
		cAliasSRD := GetNextAlias()

		cQuery	:= "SELECT RD_FILIAL, RD_MAT, RD_DATARQ, RD_PD, RD_VALOR "
		cQuery	+= "FROM " + RetSqlname("SRD") + " SRD "
		cQuery	+= "WHERE	RD_FILIAL		= '" + SRA->RA_FILIAL	 + "'	AND "
		cQuery	+= "     	RD_MAT			= '" + SRA->RA_MAT		 + "'	AND "
		
		If lSubsTp
	 		cQuery += " SUBSTRING(RD_DATARQ,1,4) = '"	+ cAnoRef	+ "'	AND "
	 	Else
	 		cQuery += " SUBSTR(RD_DATARQ,1,4) = '"		+ cAnoRef	+ "'	AND "
	 	EndIf
		
		cQuery	+= "      	SRD.D_E_L_E_T_	= ' ' "
		cQuery	+= " ORDER BY 1,2,3,4 "
		cQuery	:= ChangeQuery(cQuery)
		dbUseArea( .T., "TOPCONN", TcGenQry( , , cQuery ), cAliasSRD )
		
		If ( nPosCpo := Ascan( aStruSRD, { |x| x[1] = "RD_VALOR" } ) ) > 0
			TcSetField( cAliasSRD, aStruSRD[nPosCpo][1], aStruSRD[nPosCpo][2], aStruSRD[nPosCpo][3], aStruSRD[nPosCpo][4] )
		EndIf
		
		lFound := !(cAliasSRD)->(Eof())
	Else
		dbSelectArea(cAliasSRD)
		(cAliasSRD)->(dbSetOrder(1))
		lFound := dbSeek( SRA->( RA_FILIAL + RA_MAT + cAnoRef ), .T. )
	EndIf
	
	If lFound
		cFilSra := SRA->RA_FILIAL
		cMatSra	:= SRA->RA_MAT
		cNomSra	:= SRA->RA_NOME
		cRutSra	:= ALLTRIM(SRA->RA_CIC)+Space(14-LEN(ALLTRIM(SRA->RA_CIC)))
		cTFJSra := "1"//Somente pessoa fisica
		cEndSRA := SRA->RA_ENDERECO
		cEstSra := SRA->RA_ESTADO
		cCCSra	:= SRA->RA_CC 
		cCodRet	:= cAnoRef
		//Reiniciando as Variaveis
		For nTipRen:=1 To 9
			For nMes:=1 To 12
				aTipRen[nTipRen][nMes][1] := ""
				aTipRen[nTipRen][nMes][2] := 0		
			Next
		Next	

		If fInfo(@aInfo,cFilSra)
			cNomFont := aInfo[3]
			cRutFont := aInfo[8]
		Endif

		//======================================================================================================================================================================================
		// "A"-Honorario Bruto // "B"-Imposto Retido // "C"-Participacao o Asignacion // "D"-Sueldos,Jubilacion,Pension Bruta // "E"-Cotizacion Previsional de cargo del Trabajador o Pensionado
		// "F"-Mayor Retencion Solicitada // "G"-Renta Total y/o no gravada // "H"-Rebajas por Zonas Extremas
		//======================================================================================================================================================================================
		While (cAliasSRD)->( !Eof() .And. ( RD_FILIAL + RD_MAT == SRA->( RA_FILIAL + RA_MAT ) ) .And. ( Substr( RD_DATARQ, 1, 4 ) == cAnoRef ) )
			If ( nPosPd := aScan( aCodPd, { |x| x[1] == (cAliasSRD)->RD_PD } ) ) > 0
				If !aCodPd[nPosPd,4] // Despreza verbas de descontos de impostos reliquidados
					If aCodPd[nPosPd,6] $ "A#B#C#D#E#F#G#H"
						cTipMov	:= aCodPd[nPosPd,6]
						cMes   	:= Substr( (cAliasSRD)->RD_DATARQ, 5, 2 )
						nVlrSR4	:= (cAliasSRD)->RD_VALOR
					Endif
					//===========================================
					//Grava somente se houver valor no movimento
					//===========================================
					If nVlrSR4 > 0
						If ( nPosMR := aScan( aTpMR, { |x| x == cTipMov } ) ) > 0

							aTipRen[nPosMR][Val(cMes)][1] := cTipMov

							If aCodPd[nPosPd,5] // Verbas de base de imposto reliquidados do SRD devem ser subtraidas da base total gerada na folha
								aTipRen[nPosMR][Val(cMes)][2] -= nVlrSR4
							Else
								aTipRen[nPosMR][Val(cMes)][2] += nVlrSR4
							EndIf
						EndIf
					Endif
				EndIf
				
				cTipMov:= ""
				cMes   := ""
				nVlrSR4:= 0
			Endif
			DbSelectArea(cAliasSRD)
			(cAliasSRD)->(dbSkip())
		EndDo
		
		If lBusRGV
			If lQuery
			
				cAliasRGV := GetNextAlias()
		
				cQuery	:= "SELECT RGV_FILIAL, RGV_MAT, RGV_DATARQ, RGV_PD, RGV_ANOMES, RGV_VALOR, RGV_EFETIV, RGV_EMPRES, RV_DIRF "
				cQuery	+= "FROM "	+ RetSqlName("RGV") + " RGV, " + RetSqlname("SRV") + " SRV "
				cQuery	+= "WHERE	RGV_FILIAL		= '" + SRA->RA_FILIAL	+ "'	AND "
				cQuery	+= "		RGV_MAT			= '" + SRA->RA_MAT	 	+ "'	AND "
	
				If lSubsTp
			 		cQuery += " SUBSTRING(RGV_DATARQ,1,4) = '"	+ cAnoRef	+ "'	AND "
			 	Else
			 		cQuery += " SUBSTR(RGV_DATARQ,1,4) = '"		+ cAnoRef	+ "'	AND "
			 	EndIf
				
				cQuery	+= "		RGV_EFETIV		IN(' ','S')						AND "
				cQuery	+= "		RGV_PD			= RV_COD AND "
				cQuery	+= "		(RGV_EMPRES		= ' ' OR "
				cQuery	+= "		RGV_EMPRES		= '" + cEmpAnt + "' ) AND "
				cQuery	+= "		RGV.D_E_L_E_T_	= ' ' AND "
				cQuery	+= "		RV_FILIAL		= '" + cFilSRV + "' AND "
				cQuery	+= "		SRV.D_E_L_E_T_	= ' ' "
				cQuery	:= ChangeQuery(cQuery)
				dbUseArea( .T., "TOPCONN", TcGenQry( , , cQuery ), cAliasRGV )
				
				If ( nPosCpo := Ascan( aStruRGV, { |x| x[1] = "RC_VALOR" } ) ) > 0
					TcSetField( cAliasRGV, aStruRGV[nPosCpo][1], aStruRGV[nPosCpo][2], aStruRGV[nPosCpo][3], aStruRGV[nPosCpo][4] )
				EndIf
			Else
				dbSelectArea(cAliasRGV)
				dbSetOrder(2)
				dbSeek( SRA->( RA_FILIAL + RA_MAT + cAnoRef ), .T. )
			EndIf
			
			While (cAliasRGV)->( !Eof() .And. RGV_FILIAL + RGV_MAT + Left( RGV_DATARQ, 4 ) == SRA->( RA_FILIAL + RA_MAT + cAnoRef ) )
				
				//=================================================
				// Despreza lctos. de rescisoes simuladas           
				//=================================================
				If (cAliasRGV)->RGV_EFETIV == "N"
					(cAliasRGV)->( dbSkip() )
					Loop
				EndIf
				
				//=========================================================
				// Despreza os lanctos de transferencias de outras empresas
				//=========================================================
		      	If (cAliasRGV)->RGV_EMPRES # cEmpAnt .And. !Empty((cAliasRGV)->RGV_EMPRES)
					(cAliasRGV)->( dbSkip() )
					Loop
				Endif
	
				//=================================================
				// Retorna incidencia p/ DIRF da verba posicionada
				//=================================================
				If lQuery
					cIncDIRF := (cAliasRGV)->RV_DIRF
				Else
					cIncDIRF := PosSrv( (cAliasRGV)->RGV_PD, (cAliasRGV)->RGV_FILIAL, "RV_DIRF", , .F. )
				EndIf
	
				If cIncDIRF $ "A#B#C#D#E#F#G#H"
					cTipMov	:= cIncDIRF
					cMes   	:= Right( (cAliasRGV)->RGV_DATARQ, 2 )
					nVlrSR4	:= (cAliasRGV)->RGV_VALOR
				Endif
				
				//===========================================
				//Troca incidencia da DIRF para separar imposto
				//reliquidado por provento pago no ano seguinte
				//===========================================
				If cIncDIRF == "B" .And. Left( (cAliasRGV)->RGV_ANOMES, 4 ) == Soma1(cAnoRef)
					cIncDIRF	:= "I"
					cTipMov		:= cIncDIRF
				EndIf
				
				//===========================================
				//Grava somente se houver valor no movimento
				//===========================================
				If nVlrSR4 > 0
					If ( nPosMR := aScan( aTpMR, { |x| x == cTipMov } ) ) > 0
						aTipRen[nPosMR][Val(cMes)][1] := cTipMov
						aTipRen[nPosMR][Val(cMes)][2] += nVlrSR4
					EndIf
				Endif
				
				cTipMov	:= ""
				cMes   	:= ""
				nVlrSR4	:= 0
				(cAliasRGV)->( dbSkip() )
			EndDo
			
			If lQuery
				(cAliasRGV)->( dbCloseArea() )
			EndIf
		EndIf
		
		For nTipRen:=1 To 9
			For nMes:=1 To 12 
				If !Empty(aTipRen[nTipRen][nMes][1]) .and. aTipRen[nTipRen][nMes][2]>0 
					aAdd(aGravaSR4,{cFilSra,cMatSra,cRutSra,cCodRet,cAnoRef,StrZero(nMes,2),aTipRen[nTipRen][nMes][1],aTipRen[nTipRen][nMes][2]})
				Endif
			Next		
		Next
		If Len(aGravaSR4)>0
			Begin Transaction		
			GravaCab(cFilSra,cMatSra,cNomSra,cRutSra,cTFJSra,cEndSra,cEstSra,cCCSra,cNomFont,cRutFont,cCodRet)
			GravaDet(aGravaSR4,aCodSeq,cTipDec)
			End Transaction
		Endif	               
		aGravaSr4:={}
	Endif
	
	If lQuery
		(cAliasSRD)->( dbCloseArea() )
	EndIf
	
	dbSelectArea("SRA")
	SRA->(DbSkip())
End       
aSort(aLogProc,,,{|x,y| x[1]+x[2] < y[1]+y[2] }) // coloca o log em ordem por tipo de ocorrencia             
aAdd( aLogProc, {"9",Replicate("=",80)                               ,""} )
aAdd( aLogProc, {"9",STR0060+ " " + Time() + "  "  + Dtoc( MsDate() ),""} )//"Final do Processo de Geracao"

For nCont := 1 To Len(aLogProc)
	aAdd(aLogDesc,aLogProc[nCont][2])
Next
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Adiciona Informacoes do Processamento no Log Geral           			³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aAdd( aProcTitLog   ,STR0061 )//"Log de Ocorrencias" 	
aAdd( aTitulo		, aProcTitLog[1] )
aAdd( aLogOcor		, aLogDesc       )
MsAguarde( { || fMakeLog(aLogOcor,aTitulo,"",.T.,"GPEM037A",STR0062 ,"M","P",,.F.) } ,STR0061) //"Log de Ocorrencias"#"Informacoes de incosistencia na geracao dos dados da renda anual"
	/*fMakeLog(	aLogFile 	,;	//Array que contem os Detalhes de Ocorrencia de Log
	aLogTitle	,;	//Array que contem os Titulos de Acordo com as Ocorrencias
	cPerg		,;	//Pergunte a Ser Listado
	lShowLog	,;	//Se Havera "Display" de Tela
	cLogName	,;	//Nome Alternativo do Log
	cTitulo		,;	//Titulo Alternativo do Log
	cTamanho	,;	//Tamanho Vertical do Relatorio de Log ("P","M","G")
	cLandPort	,;	//Orientacao do Relatorio ("P" Retrato ou "L" Paisagem )
	aRet		,;	//Array com a Mesma Estrutura do aReturn
	lAddOldLog	 ;	//Se deve Manter ( Adicionar ) no Novo Log o Log Anterior
	)*/

dbSelectArea("SRL") 
SRL->(dbGoTop())

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³          ³ Autor ³ Marcos Kato	          ³ Data ³   06.11.08    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava os dados do cabecalho doo funcionarios      				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Chile 	                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GravaCab(cFilSra,cMatSra,cNomSra,cRutSra,cTFJSra,cEndSra,cEstSra,cCCSra,cNomFont,cRutFont,cCodRet)
Local cChave	:= ""
cChave:=cFilSra+cMatSra+cTFJSra+cRutSra+cCodRet
//RL_FILIAL, RL_MAT, RL_TIPOFJ, RL_CPFCGC, RL_CODRET
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava no Arquivo de Cabecalho da DIRF/INFORME                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
DbSelectArea("SRL")   
SRL->(Dbsetorder(1))
If DbSeek( cChave )
	RecLock("SRL",.F.)
Else
	RecLock("SRL",.T.)
Endif
SRL->RL_FILIAL   := cFilSra
SRL->RL_MAT      := cMatSra
SRL->RL_BENEFIC  := cNomSra
SRL->RL_CPFCGC   := cRutSra
SRL->RL_TIPOFJ   := cTFJSra
SRL->RL_CODRET   := cCodRet
SRL->RL_ENDBENE  := cEndSra
SRL->RL_UFBENEF  := cEstSra
If SRL->(FieldPos("RL_CC"))# 0
	SRL->RL_CC	 := cCCSra
Endif
SRL->RL_CGCFONT  := cRutFont
SRL->RL_NOMFONT  := cNomFont
SRL->(MsUnlock())
Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³          ³ Autor ³ Marcos Kato	          ³ Data ³   06.11.08    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Grava os dados detalhados do funcionarios referente a informacoes  ³±±
±±³          ³sobre Renda								        				 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³                                                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Chile 	                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GravaDet(aGravaSR4,aCodSeq, cTipDec)
Local nSR4		:= 1
Local cChave	:= ""
Local cCodSeq	:= GetSx8Num("SR4","R4_NUM")

For nSr4:= 1 To Len(aGravaSR4)    
	//Chave R4_FILIAL, R4_MAT, R4_CPFCGC, R4_CODRET, R4_ANO, R4_MES, R4_TIPOREN
	cChave := aGravaSr4[nSr4][1]+aGravaSr4[nSr4][2]+aGravaSr4[nSr4][3]+aGravaSr4[nSr4][4]+aGravaSr4[nSr4][5]+aGravaSr4[nSr4][6]+aGravaSr4[nSr4][7]
	DbSelectArea("SR4")
	SR4->(DbSetOrder(1))
	If SR4->(DbSeek(cChave))   
		//Deletando os Registos 
		RecLock("SR4",.F.)  
		DbDelete()
		SR4->(MsUnLock())       		
		//recriando 
		RecLock("SR4",.T.)
	Else
		RecLock("SR4",.T.)
	Endif
	SR4->R4_FILIAL  := aGravaSr4[nSr4][1]
	SR4->R4_MAT     := aGravaSr4[nSr4][2]
	SR4->R4_CPFCGC  := aGravaSr4[nSr4][3]
	SR4->R4_CODRET  := aGravaSr4[nSr4][4]
	SR4->R4_ANO		:= aGravaSr4[nSr4][5]
	SR4->R4_MES     := aGravaSr4[nSr4][6]
	SR4->R4_TIPOREN := aGravaSr4[nSr4][7]  
	SR4->R4_VALOR	:= aGravaSr4[nSr4][8]
	SR4->R4_NUM		:= cCodSeq
	If  cTipDec == 2
	  	If (cSeq:= Ascan(aCodSeq,{|x| x[3] == aGravaSr4[nSr4][3] })) > 0 
			cCodSeq:=aCodSeq[cSeq,8] 
			SR4->R4_NUM		:= cCodSeq
		Endif		
	Endif
	SR4->(MsUnLock())       
Next 
ConfirmSX8()
Return
Return
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³RHUpdChi2 ³ Autor ³ Marcos Kato           ³ Data ³ 24.12.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Atualizacao dos dicionarios                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ RhUpdChi2  - Para execucao a partir do Remotew             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaGPE                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Main Function RhUpdChi2()

cArqEmp := "SigaMat.Emp"
nModulo		:= 09
__cInterNet := Nil
PRIVATE lHistorico:=.F.
PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd

#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

Set Dele On

OpenSm0()
DbGoTop()

cMens := OemToAnsi(STR0039) + Chr(13) + OemToAnsi(STR0040) + Chr(13) + OemToAnsi(STR0041) + Chr(13)
//"Atencao !"##"Esta rotina atualizara as tabelas da localizao para Chile"##"Nao devem existir usuarios utilizando o sistema durante a atualizacao !"
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ So continua se conseguir abrir o SX2 como exclusivo                                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Aviso(OemToAnsi(STR0039) + CMP_LAST_UPDATED, cMens,{OemToAnsi(STR0065),OemToAnsi(STR0043)},3) == 1 //"Actualizacion de Datos v. "##"Ok"
	lHistorico:=.T.
EndIf


DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE OemToAnsi(STR0004)//"Actualizacion del Diccionario "	
	
ACTIVATE WINDOW oMainWnd;
			ON INIT  If(lHistorico,(Processa({|lEnd| UPDPROC(@lEnd)},OemToAnsi(STR0044),OemToAnsi(STR0045),.F.) , oMainWnd:End()),oMainWnd:End()) //###
                                                                               //"Procesando"##"Aguarde , procesando preparacion de los archivos"
Return(NIL)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdProc   ³ Autor ³Generico               ³ Data ³   / /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdProc(lEnd)
Local cTexto   := ""
Local cFile    := ""
Local nRecno   := 0
Local nCont    :=0
Local cMask    := STR0046 //"Archivo texto (*.TXT) |*.txt|"
Local cCodEmp := "!!"
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}
Local aButton		:= {}
Local bSet15		:= { || NIL }
Local bSet24		:= { || NIL }

ProcRegua(1)
IncProc(OemToAnsi(STR0047))//"Verificando a integridade dos dicionarios..."

dbSelectArea("SM0")
dbGotop()
RpcSetType(2)
nRecno := SM0->(Recno())
RpcSetEnv(SM0->M0_CODIGO, FwGetCodFilial)
RpcClearEnv()
OpenSm0Excl()

dbSelectArea("SM0")
dbGotop()
While !Eof()
		
	If cCodEmp = Replicate("!", FwGetTamFilial) .Or. FwGetCodFilial # cCodEmp
		cCodEmp := SM0->M0_CODIGO
	
		RpcSetType(2)
		nRecno := SM0->(Recno())
		RpcSetEnv(SM0->M0_CODIGO, FwGetCodFilial)
		SM0->(DbGoTo(nRecno))
		cTexto += Replicate("-",128) + CHR(13) + CHR(10)
		cTexto += OemToAnsi(STR0048) + SM0->M0_CODIGO + OemToAnsi(STR0049) + FwGetCodFilial + "-" + SM0->M0_NOME + CHR(13) + CHR(10)//"Empresa:"##" Sucursal: "
		
		IncProc(OemToAnsi(STR0050))//	"Atualizando Tabelas..."
		UPDATUSX3()
	Endif	
	SM0->(dbSkip())
	nRecno := SM0->(Recno())
	SM0->(dbSkip(-1))                                                                            
	RpcClearEnv()
	OpenSm0Excl()
	SM0->(DbGoTo(nRecno))
EndDo

dbSelectArea("SM0")
dbGotop()
RpcSetEnv(SM0->M0_CODIGO, FwGetCodFilial,,,,, { "AE1" })

cTexto := OemToAnsi(STR0051)+CHR(13)+CHR(10)+cTexto	//"Log. de atualizacao"
__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta as Dimensoes dos Objetos         					   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aAdvSize		:= MsAdvSize()
aAdvSize[5]		:=	(aAdvSize[5]/100) * 90	//horizontal
aAdvSize[6]		:=  (aAdvSize[6]/100) * 80	//Vertical
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 0 , 0 }
aAdd( aObjCoords , { 015 , 080 , .T. , .F. } )
aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )
cCadastro		:= OeMtoAnsi(STR0001)  + STR0004 +cAno //"Manuten‡„o da Renda Anual"#" - Ano Calendario "

DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
DEFINE MSDIALOG oDlg TITLE OemToAnsi(STR0052) From aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL 
	@ aObjSize[1,1]+5 , aObjSize[1,2]  GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL 
	oMemo:bRClicked := {||AllwaysTrue()}
	oMemo:oFont:=oFont

	bSet15	:= {||(cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto)))}
	bSet24	:= {||oDlg:End()}
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar( oDlg , bSet15 , bSet24 , NIL , /*aButton*/) CENTERED 

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³UpdAtuSX3 ³ Autor ³Generico               ³ Data ³   / /    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Processamento do Compatibilizador                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function UpdAtuSX3()

Local aSX3   	:= {}
Local aEstrut	:= {}   
Local aArqUpd	:= {}
Local i      	:= 0
Local j      	:= 0
Local lSX3	 	:= .F.
Local cTexto 	:= ''
Local cAlias 	:= ''   

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Preencha a matriz aSX3 com os campos a serem criados. Utilize a mesma ordem indicada na       ³
//³ matriz aEstrut                                                                                ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aEstrut := {"X3_ARQUIVO","X3_ORDEM"	,"X3_CAMPO","X3_TIPO","X3_TAMANHO","X3_DECIMAL","X3_TITULO","X3_TITSPA","X3_TITENG","X3_DESCRIC","X3_DESCSPA","X3_DESCENG",							"X3_PICTURE","X3_VALID",															 "X3_USADO",	"X3_RELACAO","X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK","X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER","X3_CBOX",				  "X3_CBOXSPA",						 "X3_CBOXENG",						"X3_PICTVAR","X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL"}

aAdd(aSX3,{"SR4","10","R4_NUM" ,"C",7,0,"Numero Seq.","Numero Sec.","Seq. Number"  ,"Numero Seq. Certificacao","Numero Sec. Certificacion","Cert. Sequencial Number"  ,"@!","" ,"€€€€€€€€€€€€€€ ","GETSX8NUM('SR4', 'R4_NUM')"  ,"",1,"„€","","","","","","","","","","","","","","","","","S","",""})


ProcRegua(Len(aSX3))
dbSelectArea("SX3")
dbSetOrder(2)

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(aSX3[i,3])
			RecLock("SX3",.T.)
		Else
			RecLock("SX3",.F.)
		Endif
		For j:=1 To Len(aSX3[i])
			If FieldPos(aEstrut[j])>0
				FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
			EndIf
		Next j
		dbCommit()
		MsUnLock("SX3")
		lSX3 := .T.
		If !(aSX3[i,1]$cAlias)
			cAlias += aSX3[i,1]+"/"
			aAdd(aArqUpd,aSX3[i,1])
		EndIf
		IncProc(OemToAnsi(STR0028))	//"Atualizando Dicionário de Dados..."
	EndIf
Next i   

__SetX31Mode(.F.)
For i := 1 To Len(aArqUpd)
	IncProc(OemToAnsi(STR0056)+"["+aArqUpd[i]+"]") //"Analisando estruturas. Espere..."
	If Select(aArqUpd[i])>0
		dbSelecTArea(aArqUpd[i])
		dbCloseArea()
	EndIf
	X31UpdTable(aArqUpd[i])
	If __GetX31Error()
		Alert(__GetX31Trace())
		Aviso(OemToAnsi(STR0039),OemToAnsi(STR0054)+ aArqUpd[i] + OemToAnsi(STR0055),{OemToAnsi(STR0054)},2)//"¡ Atencao !"##"Ocorreu um erro desconhecido durante a atualizacao da tabela : "". Verifique a integridade do dicionario e da tabela."
		cTexto += OemToAnsi(STR0054)+aArqUpd[i] +CHR(13)+CHR(10)//"Ocorreu um erro desconhecido durante a atualizacao da tabela : "
	EndIf
Next i		

If lSX3
	cTexto := OemToAnsi(STR0027)+cAlias+CHR(13)+CHR(10) //"Tabelas atualizadas : "   
Endif                                                                             
Return cTexto    
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³AjustaSX1 ºAutor  ³Microsiga           º Data ³  07/11/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function AjustaSx1(cPerg)
Local aArea		:= GetArea()
Local aRegs 	:= {}
Local aHelpP	:= {}
Local aHelpE	:= {}
Local aHelpI	:= {}

If cPaisLoc=="CHI"     
	Aadd(aRegs,{cPerg,"01","Ano de Referencia?","¿Ano de Referencia?","Reference Year ?","mv_ch1","C",4,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","","S"})
	Aadd(aRegs,{cPerg,"02","Filial De  ?","¿De Sucursal  ?","From Branch  ?","mv_ch2","C",2,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","XM0","","S"})
	Aadd(aRegs,{cPerg,"03","Filial Até  ?","¿A Sucursal  ?","To Branch    ?","mv_ch3","C",2,0,0,"G","naovazio","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","XM0","","S"})
	Aadd(aRegs,{cPerg,"04","Centro de Custo De ?" ,"¿De Centro de Costo ?","From Cost Center ?","mv_ch4","C",9,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","SI3","","S"})	
	Aadd(aRegs,{cPerg,"05","Centro de Custo Até?" ,"¿A Centro de Costo ?","To Cost Center ?","mv_ch5","C",9,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","SI3","","S"})	
	Aadd(aRegs,{cPerg,"06","Matricula De ?" ,"¿De Matricula ?","From Registration ?","mv_ch6","C",6,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SRA","","S"})
	Aadd(aRegs,{cPerg,"07","Matricula Ate ?","¿A Matricula ?" ,"To Registration ?"  ,"mv_ch7","C",6,0,0,"G","naovazio","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","SRA","","S"})
	Aadd(aRegs,{cPerg,"08","Nome De ?" ,"¿De Nombre ?","From name ?","mv_ch8","C",30,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","","","S"})
	Aadd(aRegs,{cPerg,"09","Nome Ate ?","¿A Nombre ?" ,"To name ?"  ,"mv_ch9","C",30,0,0,"G","naovazio","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","","","S"})	
	Aadd(aRegs,{cPerg,"10","Situacoes a Gerar ?" ,"¿Situaciones a Generar ?","Status to Generate ?","mv_cha","C",5,0,0,"G","fSituacao","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","","","S"})	
	Aadd(aRegs,{cPerg,"11","Categorias a Gerar ?" ,"¿Categorias a Generar ?","Categories to Generate ?","mv_chb","C",15,0,0,"G","fCategoria","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","","","S"})
	Aadd(aRegs,{cPerg,"12","Tipo de Declaração","Tipo de Declaracion","Tipo de Declaração","mv_chc","N", 1,0,1,"C","naovazio","mv_par12","Original","Original","Original","","","Retificadora","Rectificatoria","Retificadora","","","","","","","","","","","","","","","","","","","S","","","","S"})
	ValidPerg(aRegs,cPerg,.T.)


	DbSelectArea("SX1")
	SX1->(dbSetOrder(1))
	If DbSeek(cPerg+Space(10-len(cPerg))+"12")
		Do While SX1->(!Eof()).And. UPPER(Alltrim(cPerg))=="GPM037G"
			If "%"$SX1->X1_PERGUNT
				RecLock("SX1",.F.)
				DbDelete()
				SX1->(MsUnlock())   
			Endif
			cPerg:=SX1->X1_GRUPO
			SX1->(DbSkip())
		End
	Endif           
Endif	
RestArea(aArea) 
Return
