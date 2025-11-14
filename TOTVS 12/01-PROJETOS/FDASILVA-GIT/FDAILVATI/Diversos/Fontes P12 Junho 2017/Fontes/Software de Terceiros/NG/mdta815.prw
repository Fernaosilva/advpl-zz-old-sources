#INCLUDE "MDTA815.ch"
#INCLUDE "Protheus.ch"

#DEFINE _nVERSAO 2 //Versao do fonte

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MDTA815  ³ Autor ³ Jackson Machado		  ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa para Retorno das OS                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Objetivo  ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDTA815()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Guarda conteudo e declara variaveis padroes ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aNGBEGINPRM := NGBEGINPRM(_nVERSAO)	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Armazena variaveis p/ devolucao (NGRIGHTCLICK) 						     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aOldMenu
Local aNGCAD02 := {}

If !NGCADICBASE("TBB_MODULO","A","TBB",.F.)
	If !NGCADICBASE("TJK_CODPLA","A","TJK",.F.)
		If !NGINCOMPDIC("UPDMDT38","TDGQ95")
			Return .F.
		Endif
	Endif

	Private asMenu
	Private lTipo := .F.

	aOldMenu := ACLONE(asMenu)
	Private aROTINA := MenuDef()

	Private cCadastro := STR0001  //"Retorno das Ordens de Simulação"
	Private LCORRET := .F.
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Endereca a funcao de BROWSE                                  ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	Dbselectarea("TJR")
	Dbseek(xFILIAL('TJR'))
	Set Filter To  TJR_SITUAC == "3" .And. TJR_TERMIN == "2"

	If Eof()
   	Help("",1,"ARQVAZIO")
		Else
	   mBrowse(6,1,22,75,"TJR",,'TJR->TJR_DATINP < dDataBase')
	Endif

	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Devolve a condicao original do arquivo principal             ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Dbselectarea("TJR")
	Set Filter To
	Dbsetorder(1)

	Dbselectarea("TJR")
	Dbsetorder(1)
	Dbseek(xFILIAL('TJR'))
	
Else 

	SGAA210()

Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Retorna conteudo de variaveis padroes       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
NGRETURNPRM(aNGBEGINPRM)
Return .T.                              

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT815Fin ³ Autor ³ Jackson Machado		  ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Programa para Finalizacao da Os                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Tabelas   ³TJR - Ordem do Plano de Simulacao                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMDT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Function MDT815Fin(cAlia,nRecno,nOpcx)
Local nRet := 0, cEmergencia := '', cSeq := ''

cEmergencia := TJR->TJR_PLAEME                                
cSeq := TJR->TJR_SEQUEN

aChoice := {"TJR_CODORD","TJR_CODPLA","TJR_DATINR","TJR_DATFIN","TJR_OBSERV"}
nRet := NgCad01("TJR",nRecno,4)
If nRet = 1
   DbSelectArea("TJO")
   DbSetOrder(1)
   If DbSeek(xFilial("TJO")+cEmergencia+cSeq)
	   RecLock("TJO",.f.)
	   TJO->TJO_DATPLA := TJR->TJR_DATINR
	   MsUnLock("TJO")
	EndIf   
   DbSelectArea("TJR")
   RecLock("TJR",.f.)
   If Empty(TJR->TJR_USUARI)
   		TJR->TJR_USUARI := AllTrim( SubStr( cUsuario, 7, 15 ) )
   Endif
   TJR->TJR_TERMIN := "1"
   MsUnLock("TJR")
EndIf
Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT815Leg ³ Autor ³ Jackson Machado		³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta a legenda 				                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT815Leg()
BrwLegenda(cCadastro,STR0002,{{"ENABLE",Oemtoansi(STR0003)},; //"Legenda"###"Em Dia"
                              {"BR_VERMELHO",STR0004}} )  //"Atrasada"
Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDT815Chk ³ Autor ³ Jackson Machado		³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Chamada do checklist					                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT815Chk()

Local OLDROT, nfor := 0
Local oTempTJU, oTempTJN
Private cARQTRAZ, cARQTRAK 
//Variaveis de tamanho de tela e objetos
Private aInfo := {}, aPosObj := {}
Private aSize := MsAdvSize(,.f.,430), aObjects := {}
Private cAliasCE	:= GetNextAlias() //Tabela 'Checklists Executados' 'TQB'
Private cAliasOC	:= GetNextAlias() //Tabela 'Opção do  Checklist'   'TBE'

Aadd(aObjects,{050,050,.t.,.t.})
Aadd(aObjects,{020,020,.t.,.t.})
Aadd(aObjects,{100,100,.t.,.t.})
aInfo := {aSize[1],aSize[2],aSize[3],aSize[4],0,0}
aPosObj := MsObjSize(aInfo, aObjects,.t.)
DbSelectArea("TJR")

lINVERTE  := .F.
cMARCA    := GetMark()
nORDEM  := TJR->TJR_CODORD
nPLANO  := TJR->TJR_CODPLA
OLDROT  := aCLONE(aROTINA)

DbSelectArea("TJU")

aDBF := {}
AADD(aDBF,{"TJU_OK"     ,"C",02, 0 })
AADD(aDBF,{"TJU_ORDEM"  ,"C",06, 0 })
AADD(aDBF,{"TJU_PLANO"  ,"C",06, 0 })
AADD(aDBF,{"TJU_CHKLIS"  ,"C",06, 0 })
AADD(aDBF,{"TJU_SEQCHK" ,"C",03, 0 })
AADD(aDBF,{"TJU_DESCHK","C",60, 0 })
AADD(aDBF,{"TJU_USUARI","C",10, 0 })

oTempTJU := FWTemporaryTable():New( cAliasCE, aDBF )
oTempTJU:AddIndex( "1", {"TJU_ORDEM","TJU_PLANO","TJU_CHKLIS"} )
oTempTJU:Create()

aTRBQ := {}
AADD(aTRBQ,{"TJU_OK"     ,Nil," "    ,})
AADD(aTRBQ,{"TJU_CHKLIS"  ,Nil,STR0005,}) //"CheckList"
AADD(aTRBQ,{"TJU_SEQCHK" ,Nil,STR0027,}) //"Sequência"
AADD(aTRBQ,{"TJU_DESCHK",Nil,STR0007,}) //"Descrição"
AADD(aTRBQ,{"TJU_USUARI",Nil,STR0008,}) //"Executante"

aDBF3 := TJN->(DbStruct())
AADD(aDBF3,{"TJN_RESPOS","C",10,0})
AADD(aDBF3,{"TJN_OK"    ,"C",2,0})

aCposAlTJV := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Agrega no array aHeader os campos de Usuarios...     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If Len(aCposAlTJV) > 0
   For nfor := 1 To Len(aCposAlTJV)
      DbSelectArea("SX3")
      DbSetOrder(2)
      If DbSeek(aCposAlTJV[nfor])
         Aadd(aDBF3,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
      EndIf
   Next
EndIf

oTempTJN := FWTemporaryTable():New( cAliasOC, aDBF3 )
oTempTJN:AddIndex( "1", {"TJN_CODCHK","TJN_CODOPC"} )
oTempTJN:Create()

dbSelectArea("TJU")
dbSetOrder(3)
dbSeek(xFILIAL("TJU")+TJR->TJR_CODORD+TJR->TJR_CODPLA)
While !Eof() .And. TJU->TJU_FILIAL == xFILIAL("TJU") .And.;
   TJU->TJU_ORDEM == TJR->TJR_CODORD .And. TJU->TJU_PLANO == TJR->TJR_CODPLA

   DbSelectArea("TJM")
   DbSetOrder(1)
   DbSeek(xFILIAL('TJM')+TJU->TJU_CHKLIS)
   (cAliasCE)->(DbAppend())
   (cAliasCE)->TJU_OK     := If(Empty(TJU->TJU_OK),"  ",cMARCA)
   (cAliasCE)->TJU_ORDEM  := TJU->TJU_ORDEM
   (cAliasCE)->TJU_PLANO  := TJU->TJU_PLANO
   (cAliasCE)->TJU_CHKLIS := TJU->TJU_CHKLIS
   (cAliasCE)->TJU_DESCHK := TJM->TJM_DESCHK
   (cAliasCE)->TJU_USUARI := TJU->TJU_USUARI
   (cAliasCE)->TJU_SEQCHK := TJU->TJU_SEQCHK
   MsUnlock(cAliasCE)

	dbSelectArea("TJV")
   dbSetOrder(2)
	dbSeek(xFilial("TJV")+TJR->TJR_CODORD+TJU->TJU_CHKLIS)
	While !Eof() .And. TJV->TJV_ORDEM == TJR->TJR_CODORD .And. TJV->TJV_CHKLIS == TJU->TJU_CHKLIS
		dbSelectArea(cAliasOC)
      RecLock(cAliasOC,.T.)
		(cAliasOC)->TJN_CODCHK	:= TJV->TJV_CHKLIS
		(cAliasOC)->TJN_CODOPC	:= TJV->TJV_OPCAO
		(cAliasOC)->TJN_RESPOS	:= TJV->TJV_RESPOS
		(cAliasOC)->TJN_TIPRES	:= TJV->TJV_TIPRES
		(cAliasOC)->TJN_CONDOP	:= TJV->TJV_OPERAD
		(cAliasOC)->TJN_CONDIN	:= TJV->TJV_CONDIN
		(cAliasOC)->TJN_OK		:= TJV->TJV_OK
		MsUnlock(cAliasOC)
		dbSelectArea("TJV")
	   dbSetOrder(2)
	   dbSkip()
	End

   DbSelectArea("TJU")
   DbSkip()
End

dbSelectArea(cAliasCE)
dbGotop()
nOPCA   := 0
Define MsDialog oDLG1 Title STR0010 From aSize[7],0 To aSize[6],aSize[5] Of oMAINWND PIXEL   //"CheckLists Executados"
@ 20,20  Button STR0011 Of oDLG1 Size 40,12 Action (MDTProcChk('TJR',Recno(),1)) PIXEL  //"Incluir"
@ 20,80  Button STR0012 Of oDLG1 Size 40,12 Action (MDTProcChk('TJR',Recno(),2)) PIXEL //"Excluir"
@ 20,140 Button STR0008 Of oDLG1 Size 40,12 Action (MDT815Excu()) PIXEL  //"Executante"
@ 20,200 Button STR0013 Of oDLG1 Size 40,12 Action (MDT815BCON()) PIXEL   //"Conhecimento"
                                                                              			


   oMARK       := MsSelect():NEW(cAliasCE,"TJU_OK",,aTRBQ,@lINVERTE,@cMARCA,{35,1,aSize[4],aSize[3]})
   oMARK:bMARK := {| | MDTA845(cMARCA,lINVERTE)}
   oMARK:oBROWSE:lHASMARK = .T.
   oMARK:oBROWSE:lCANALLMARK := .T.
   oMARK:oBROWSE:bALLMARK := {|| MDT815Inv(cMARCA) }

Activate MsDialog oDLG1 On Init EnchoiceBar(oDLG1,{|| nOPCA := 1,If(!MDTA815Efi(),nOPCA  := 0,oDLG1:End())},{||oDLG1:End()})

If nOpca == 1
	MDT815GChk()
EndIf

oTempTJU:Delete()
oTempTJN:Delete()

Return Nil


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MDT815Excu³ Autor ³ Jackson Machado		  ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao do executante do CheckList                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT815Excu()
If Empty((cAliasCE)->TJU_OK)
   ShowHelpDlg(STR0014,{STR0015},2,{STR0029},2)  //"ATENÇÃO"###"Nao Foi Selecionada o CheckList Como Executado"###"Selecione o Check-list para que o mesmo esteja como Executado."
   Return
EndIf
cNomUsu := Space(40)
cCodUsu := (cAliasCE)->TJU_USUARI

DbSelectArea("SRA")
DbSetorder(1)
If DbSeek(xFilial("SRA")+cCodUsu)
   cNomUsu := SRA->RA_NOME
   lRefresh := .t.
EndIf

nExec := 0
Define Msdialog oDlg7 From 300,120 To 420,490 Title Oemtoansi(STR0016) Pixel   //"Executante do CheckList"
	@ 0, 0 BITMAP oBmp RESNAME "PROJETOAP" oF oDlg7 SIZE 35,250 NOBORDER WHEN .F. PIXEL
   @ 0.5,1  Say Oemtoansi(STR0008)  //"Executante"
   @ 0.5,4.7  MsGet cCodUsu  Picture '@!' Size 60,7 F3 "SRA" Valid MDT815Usu(cCodUsu) HASBUTTON
   NgHelp("cCodUsu",STR0028)//"Informe o código do executante do checklist."
   @ 1.5,1  Say Oemtoansi(STR0017)  //"Nome"
   @ 1.5,4.7 MsGet cNomUsu  When .F. Size 140,7

   Define SButton From 45, 120 Type 1 Enable Of oDlg7 Action ( nExec:=1,oDlg7:End() )
   Define SButton From 45, 150 Type 2 Enable Of oDlg7 Action ( nExec:=2,oDlg7:End() )

Activate Msdialog oDlg7 Centered

If nExec == 1
   DbSelectArea(cAliasCE)
   nRECNO := Recno()
   Reclock(cAliasCE,.f.)
   (cAliasCE)->TJU_USUARI := cCodUsu
   MsUnlock(cAliasCE)
   DbGotop()
   oMARK:oBROWSE:Refresh()
   DbGoto(nRECNO)
EndIf

DbSelectArea(cAliasCE)

Return             

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MDT815Usu ³ Autor ³ Jackson Machado		  ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consistencia do Usuario/Executante                    	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT815Usu(cUsu)
If !Empty(cUsu)
   DbSelectArea("SRA")
   DbSetOrder(1)
   If !DbSeek(xFilial("SRA")+cUsu)
      Help(" ",1,"REGNOIS") 
      Return .f.
   Else
      cNomUsu := SRA->RA_NOME
      lRefresh := .t.
   EndIf
EndIf   

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MDT815Inv ³ Autor ³ Jackson Machado		  ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inverte Marcadores                                    	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT815Inv()
Local nREG := (cAliasCE)->(Recno())

DbSelectArea(cAliasCE)
DbGotop()
While !Eof()
   (cAliasCE)->TJU_OK := IIF(TJU_OK == "  ",cMARCA,"  ")
   If Empty((cAliasCE)->TJU_OK)
      (cAliasCE)->TJU_USUARI := Space(Len(TJU->TJU_USUARI))
   EndIf
   DbSkip()
End

(cAliasCE)->(DbGoto(nREG))
lREFRESH := .T.
Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MDT815Inv ³ Autor ³ Jackson Machado		  ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consistencia final dos CheckLists e Respostas         	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDTA815Efi()
Dbselectarea(cAliasCE)
Dbgotop()
While !Eof()
   If !Empty((cAliasCE)->TJU_OK)
      Dbselectarea("TJM")
      Dbsetorder(1)
      If Dbseek(xfilial("TJM")+(cAliasCE)->TJU_CHKLIS)
         If TJM->TJM_TIPOPC <> "1"
            Dbselectarea(cAliasOC)
            Dbsetorder(1)
            If Dbseek((cAliasCE)->TJU_CHKLIS)
               lREPOS := .F.
               While !Eof() .And. (cAliasOC)->TJN_CODCHK = (cAliasCE)->TJU_CHKLIS
                  If !Empty((cAliasOC)->TJN_OK)
                     lREPOS := .T.
                     Exit
                  Endif
                  Dbskip()
               End
               
               If !lREPOS
                  Msginfo(STR0018+" "+(cAliasCE)->TJU_CHKLIS,STR0019) //"Nao foi selecionado as respostas das opcoes do CheckList"###"Não Conformidade"
                  Return .f.
               Endif
            Else
               Msginfo(STR0018+" "+(cAliasCE)->TJU_CHKLIS,STR0019)   //"Nao foi selecionado as respostas das opcoes do CheckList"###"Não Conformidade"
               Return .f.
            Endif
         Endif
      Endif
   Endif
   Dbselectarea(cAliasCE)
   Dbskip()
End
Return .t.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MenuDef  ³ Autor ³ Jackson Machado		  ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Utilizacao de Menu Funcional.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMDT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Array com opcoes da rotina.                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Parametros do array a Rotina:                               ³±±
±±³          ³1. Nome a aparecer no cabecalho                             ³±±
±±³          ³2. Nome da Rotina associada                                 ³±±
±±³          ³3. Reservado                                                ³±±
±±³          ³4. Tipo de Transa‡„o a ser efetuada:                        ³±±
±±³          ³		1 - Pesquisa e Posiciona em um Banco de Dados           ³±±
±±³          ³    2 - Simplesmente Mostra os Campos                       ³±±
±±³          ³    3 - Inclui registros no Bancos de Dados                 ³±±
±±³          ³    4 - Altera o registro corrente                          ³±±
±±³          ³    5 - Remove o registro corrente do Banco de Dados        ³±±
±±³          ³5. Nivel de acesso                                          ³±±
±±³          ³6. Habilita Menu Funcional                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MenuDef()
Local lPyme := Iif(Type("__lPyme") <> "U",__lPyme,.F.)
Local aRotina :=	{{STR0020,"PesqBrw" , 0, 1},;  //"Pesquisar"
                   {STR0021,"NGCAD01", 0, 2},;  //"Visualizar"
                   {STR0022,"MDT815Fin", 0, 4},; //"Finalizar"
                   {STR0005,"MDT815Chk", 0, 4},;  //"CheckList"
                   {STR0023,"MDT815Exc", 0, 5},;  //"Cancelar"
                   {STR0002,"MDT815Leg", 0, 6}}  //"Legenda"
                   
If !lPyme
   AAdd( aRotina, { STR0013, "MsDocument", 0, 4 } )   //"Conhecimento"
EndIf

Return aRotina

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MDT815BCON³ Autor ³Jackson Machado		  ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcionalidade do botao do conhecimento                     |±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function MDT815BCON()

dbSelectArea("TJU")
dbSetOrder(01)
If dbSeek(xFilial("TJU") + (cAliasCE)->TJU_ORDEM + (cAliasCE)->TJU_PLANO + (cAliasCE)->TJU_CHKLIS)
	MsDocument('TJU',Recno(),4)
Else
	MsgInfo(STR0024)   //"Nenhum CheckList selecionado."
EndIf

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ MDT815GChk  ³ Autor ³ Jackson Machado		  ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao para gravar os CheckLists.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMDT                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT815GChk()

dbSelectArea("TJV")
dbSetOrder(1)
dbSeek(xFilial("TJV")+TJR->TJR_CODORD+TJR->TJR_CODPLA)
While !Eof() .And. TJV->TJV_FILIAL == xFilial("TJV") .And. TJV->TJV_ORDEM == TJR->TJR_CODORD .And.;
		TJV->TJV_PLANO == TJR->TJR_CODPLA

	Reclock("TJV",.F.)
	dbDelete()
	MsUnlock("TJV")
	dbSelectArea("TJV")
	dbSkip()
End

dbSelectArea(cAliasCE)
dbgotop()
While !Eof()
   If !Empty((cAliasCE)->TJU_OK)
      Dbselectarea("TJM")
      Dbsetorder(1)
      If Dbseek(xfilial("TJM")+(cAliasCE)->TJU_CHKLIS)
         If TJM->TJM_TIPOPC <> "1"
            dbSelectArea(cAliasOC)
            dbSetOrder(1)
            dbseek((cAliasCE)->TJU_CHKLIS)
				While !Eof() .And. (cAliasOC)->TJN_CODCHK = (cAliasCE)->TJU_CHKLIS
					If !Empty((cAliasOC)->TJN_OK)
						dbSelectArea("TJV")
						dbSetOrder(1)
						If !dbSeek(xFilial("TJV")+TJR->TJR_CODORD+TJR->TJR_CODPLA+(cAliasOC)->TJN_CODCHK+(cAliasOC)->TJN_CODOPC)
							Reclock("TJV",.T.)
						Else
							Reclock("TJV",.F.)
						EndIf
						TJV->TJV_FILIAL	:= xFilial("TJV")
						TJV->TJV_ORDEM	:= TJR->TJR_CODORD
						TJV->TJV_PLANO	:= TJR->TJR_CODPLA
						TJV->TJV_CHKLIS	:= (cAliasOC)->TJN_CODCHK
						TJV->TJV_OPCAO	:= (cAliasOC)->TJN_CODOPC
						TJV->TJV_RESPOS	:= (cAliasOC)->TJN_RESPOS
						TJV->TJV_USUARI	:= (cAliasCE)->TJU_USUARI
						TJV->TJV_TIPRES	:= (cAliasOC)->TJN_TIPRES
						TJV->TJV_OPERAD	:= (cAliasOC)->TJN_CONDOP
						TJV->TJV_CONDIN	:= (cAliasOC)->TJN_CONDIN
						TJV->TJV_OK		:= (cAliasOC)->TJN_OK
						MsUnlock("TJV")
					EndIf
					dbSelectArea(cAliasOC)
					dbSkip()
     			End
         EndIf
      EndIf
   Else
		dbSelectArea("TJV")
		dbSetOrder(1)
		dbSeek(xFilial("TJV")+TJR->TJR_CODORD+TJR->TJR_CODPLA+(cAliasCE)->TJU_CHKLIS)
		While !Eof() .And. TJV->TJV_FILIAL == xFilial("TJV") .And. TJV->TJV_ORDEM == TJR->TJR_CODORD .And.;
				TJV->TJV_PLANO == TJR->TJR_CODPLA .And. TJV->TJV_CHKLIS == (cAliasCE)->TJU_CHKLIS

			Reclock("TJV",.F.)
			dbDelete()
			MsUnlock("TJV")
			
			dbSelectArea("TJV")
			dbSkip()
		End
   EndIf
   dbSelectArea("TJU")
   dbSetOrder(1)
   If dbSeek(xFilial("TJU")+TJR->TJR_CODORD+TJR->TJR_CODPLA+(cAliasCE)->TJU_CHKLIS)
	   Reclock("TJU",.F.)
	   TJU->TJU_OK		:= (cAliasCE)->TJU_OK
	   TJU->TJU_USUARI	:= (cAliasCE)->TJU_USUARI
	   MsUnlock("TJU")
	EndIf

	dbSelectArea(cAliasCE)
	dbSkip()
End

Return .T.

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³  MDT815Exc  ³ Autor ³ Jackson Machado		  ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Funcao para cancelar a Ordem de Simulacao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaMDT                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±± 
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ F.O  ³  Motivo da Alteracao                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³            ³        ³      ³                                             ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDT815Exc()

dbSelectArea("TJR")
Reclock("TJR",.F.)
TJR->TJR_SITUACA := "1"
TJR->TJR_TERMINO := "1"
TJR->TJR_DATFIN := dDataBase
MsUnlock("TJR")

Return .T.

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDTProcChk³ Autor ³ Jackson Machado		  ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inclui/Exclui um CheckList                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDTProcChk(cALIAS,nREG,nOPCX)
Local cSeekST5 := ""
Private cCadastro := OemtoAnsi(STR0025) //"CheckList Executado"
nOPCA   := 0
aCOLS   := {} 
lSEQETA := .F.

M->TJU_CHKLIS := Space(6)
M->TJU_DESCHK := Space(30)
 
DbSelectArea("TJU")  
DbSetOrder(01)
M->TJU_SEQCHK := Space(3)

If nOPCX == 2
  	TJM->( DbSeek(xFilial("TJM") + (cAliasCE)->TJU_CHKLIS) )
  	M->TJU_CHKLIS	:= (cAliasCE)->TJU_CHKLIS
  	M->TJU_DESCHK	:= TJM->TJM_DESCHK    
   M->TJU_SEQCHK  := (cAliasCE)->TJU_SEQCHK
EndIf

If nOPCx <> 1
   If Empty(M->TJU_CHKLIS)
      Return
   Endif
Endif

DEFINE MSDIALOG oDlg5 TITLE cCADASTRO+" - "+STR0026+Alltrim(TJR->TJR_CODORD)+' - '+If(nOPCX = 1,STR0011,STR0012) From 16,17 To 23,80 OF oMainWnd //" - Ordem: "###"Incluir"###"Excluir"

oPanel1 := TPanel():New(,,,oDlg5,,,,,,, aPosObj[1,3], .F., .F. )
	oPanel1:Align := CONTROL_ALIGN_ALLCLIENT
	
@ 12.5,05 SAY OemToAnsi(STR0005) SIZE 37,7 OF oPanel1 PIXEL //"CheckList"
@ 12.5,85 SAY OemToAnsi(STR0007) SIZE 37,7 OF oPanel1 PIXEL  //"Descrição"

@ 27.5,05 SAY OemToAnsi(STR0027) SIZE 37,7 OF oPanel1 PIXEL  //"Sequência"


@ 12,035 MSGET M->TJU_CHKLIS   SIZE 025,7 OF oPanel1 PIXEL F3 "TJM" VALID MDTTJUChk(M->TJU_CHKLIS,.T.) WHEN (nOPCX == 1) HASBUTTON
@ 12,115 MSGET M->TJU_DESCHK SIZE 130,7 OF oPanel1 PIXEL When .f.
   
@ 27,035 MSGET M->TJU_SEQCHK  SIZE 025,7 OF oPanel1 PIXEL WHEN (nOPCX == 1)

ACTIVATE MSDIALOG oDlg5 ON INIT EnchoiceBar(oDlg5,{||nOpca:=1,oDlg5:End()},{||oDlg5:End()})

If nOPCA == 1
   If nOPCx == 1
      DbSelectArea("TJU")
      RecLock("TJU",.t.)
      TJU->TJU_FILIAL	:= xFilial("TJU")
      TJU->TJU_ORDEM		:= TJR->TJR_CODORD
      TJU->TJU_PLANO		:= TJR->TJR_CODPLA
      TJU->TJU_CHKLIS	:= M->TJU_CHKLIS
		TJU->TJU_SEQCHK	:= M->TJU_SEQCHK
      MsUnlock("TJU")

      DbSelectArea(cAliasCE)
      RecLock(cAliasCE,.t.)
      (cAliasCE)->TJU_ORDEM	 := TJR->TJR_CODORD
      (cAliasCE)->TJU_PLANO	 := TJR->TJR_CODPLA
      (cAliasCE)->TJU_CHKLIS := M->TJU_CHKLIS
      (cAliasCE)->TJU_DESCHK := M->TJU_DESCHK 
      (cAliasCE)->TJU_SEQCHK := M->TJU_SEQCHK
      MsUnlock(cAliasCE)
   Else
      DbSelectArea("TJU")
      DbSetOrder(01)
      If DbSeek( xFilial("TJU") + (cAliasCE)->TJU_ORDEM + (cAliasCE)->TJU_PLANO + (cAliasCE)->TJU_CHKLIS)
         RecLock("TJU",.F.)
         DbDelete()
         MsUnlock("TJU")
      EndIf
      DbSelectArea(cAliasCE)
      DbDelete()
		Pack
   Endif

Endif
DbSelectArea(cAliasCE)
DbGoTop()

oMARK:oBROWSE:Refresh()
 
Return .T. 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³MDTTJUChk ³ Autor ³ Jackson Machado		  ³ Data ³02/06/2011³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Consiste o campo CheckList                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³                                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function MDTTJUChk(cCHKLIS, l210)
Local lRet := .t., OldAli := Alias()

If l210 == NIL
   l210 := .F.
Endif

DbSelectArea("TJM")
If !DbSeek(xFILIAL("TJM") + cCHKLIS)
   Help(" ",1,"REGNOIS")
   lRet := .f.
Endif

If !lCORRET
   DbSelectArea("TJU")
   If DbSeek(xFILIAL("TJU") + TJR->TJR_CODORD + TJR->TJR_CODPLA + cCHKLIS)
      Help(" ",1,"JAGRAVADO")
      lRet := .f.
   Endif
Endif

If Len(aCOLS) > 0 .And. lRET
   If !lCORRET
      If aSCAN(aCOLS, {|x| x[2] == M->TJU_CHKLIS}) > 0
          Help(" ",1,"JAGRAVADO")
          lRet := .f.
      Endif
   Else
      If aSCAN(aCOLS, {|x| x[1] == M->TJU_CHKLIS}) > 0
         Help(" ",1,"JAGRAVADO")
         lRet := .f.
      Endif
   Endif
Endif

DbSelectArea(OLDALI)
M->TJU_DESCHK := TJM->TJM_DESCHK

If !l210
   If !lCORRET
      aCols[n][3] := TJM->TJM_DESCHK
   Else
      aCols[n][2] := TJM->TJM_DESCHK
   Endif
Endif

lRefresh := .t.
Return lRET

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MDT815VAL ºAutor  ³Jackson Machado     º Data ³  01/11/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida as datas na finalizacao                             º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Function MDT815VAL(dInicio,dFim)

If !Empty(dInicio) .AND. !Empty(dFim) 
	If !VALDATA(dInicio,dFim,'DATAMENOR')
		Return .F.
	Endif
Endif

Return .T.