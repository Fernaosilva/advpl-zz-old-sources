#include "Protheus.ch"
#include "sdic.ch"
#INCLUDE "SMBKREST.ch"


Main Function SMBKREST()
/*****************************************************
* Backup e Restore de dados do First
*****************************************************/
                                                           
Local nxI, nxJ
Private cPathBack := "\BackUp\"
Private aArquBack := {}
Private cSenha 	:= ""
Private xRetorno
Private aBackUp	:= {}
Private cRootPath := GetPvProfString(GetEnvServer(),"RootPath","","totvsappserver.ini")
Private aArqu	   := Directory(cRootPath+cPathBack+"*.Bkp")
Private aArquRest := {}    
Private cDia := alltrim(strzero(day(Date()),2))
Private cMes := alltrim(strzero(month(Date()),2))
Private cAno := alltrim(str(year(Date())))
Private cDataArq := cDia + "_" + cMes + "_" + cAno
Private cTipoBase := GetPvProfString(GetEnvServer(),"RpoDB","","totvsappserver.ini")

Private cPathSyst := "\System\"
Private aArquSyst := Directory(cRootPath+cPathSyst+"*.*")
Private cBackSyst := ""

Private cPathData := "\Data\"
Private aArquData := Directory(cRootPath+cPathData+"*.*")
Private cBackData := ""

Private cPathProf := "\Profile\"
Private aArquProf := Directory(cRootPath+cPathProf+"*.*")
Private cBackProf := ""

Private cPathSpoo := "\Spool\"
Private aArquSpoo := Directory(cRootPath+cPathSpoo+"*.*")
Private cBackSpoo := ""

Private oDlg 
Private lChk1 := .T., lChk2 := .T., lChk3 := .T., lChk4 := .T., lChk5 := .T., lChkBack := .T., lChkRest := .F.
Private oLblEsq, oLblDir, oRadio, nRadio, oChkBack, oChkRest
Private aRadio 	:= {STR0001,STR0002} //'Backup'###'Restore'
Private oLblSystem, oLblData, oLblProfile, oLblSpool   
Private oOk := LoadBitMap(GetResources(), "LBTIK")
Private oNo := LoadBitMap(GetResources(), "LBNO")
Private cArquNoBack := FArquNoBack()  // Arquivos protegidos que não podem ser armazenados por causa de uso no momento.

// Cria o diretório de backup se não existir
MakeDir(cPathBack)

If MakeDir(cPathBack) == 0
	Help(2,"NODIR",STR0003,STR0004+cPathBack) //### //"Erro"###"Falha na criação da pasta "
	Return
EndIf

aArqu := aSort(aArqu,,,{|x,y| DToS(x[3])+x[4]+x[1] > DToS(y[3])+y[4]+y[1] }) //Ordena por data e hora e Nome
For nxI := 1 To Len(aArqu)
	Aadd(aArquRest,{.F.,aArqu[nxI,1]})
Next

DEFINE FONT oBold NAME "Arial" SIZE 0, -12 BOLD
DEFINE MSDIALOG oDlg FROM 0,0 TO 340,800 PIXEL TITLE STR0005  // //'Backup/Restore - Base First'

@ 13,080 CHECKBOX oChkBack VAR lChkBack PROMPT STR0006 	SIZE 100,20 PIXEL OF oDlg ; //"BackUp"
         ON CLICK( oDlg:Refresh(),;
         			 lChkRest := !lChkBack,;
         			 oChkBack:Refresh(),;
         			 oChkRest:Refresh())

@ 13,270 CHECKBOX oChkRest VAR lChkRest PROMPT STR0007 SIZE 100,20 PIXEL OF oDlg ; //"Restore"
         ON CLICK( oDlg:Refresh(),;
         			 lChkBack := !lChkRest,;
         			 oChkBack:Refresh(),;
         			 oChkRest:Refresh())

//-------------------------------------------------------------
//----------------------Lado Esquerdo (BACKUP)-----------------
//-------------------------------------------------------------

@ 05,005 TO 030,396 LABEL '' OF oDlg PIXEL //borda do cabecalho
@ 35,005 TO 130,200 LABEL '' OF oDlg PIXEL //borda do backup

@ 39,010 SAY "Backup" 	of oDlg SIZE 150,30 PIXEL FONT oBold

@ 50,010 CHECKBOX oChk1 VAR lChk1 PROMPT "System" 	SIZE 70,7 PIXEL OF oDlg ;
         ON CLICK( FAlteClick("B"), oDlg:Refresh() )
@ 60,010 CHECKBOX oChk2 VAR lChk2 PROMPT "Data" 	SIZE 70,7 PIXEL OF oDlg ;
         ON CLICK( FAlteClick("B"), oDlg:Refresh() )
@ 70,010 CHECKBOX oChk3 VAR lChk3 PROMPT "Profile" SIZE 70,7 PIXEL OF oDlg ;
         ON CLICK( FAlteClick("B"), oDlg:Refresh() )
@ 80,10  CHECKBOX oChk4 VAR lChk4 PROMPT "Spool" 	SIZE 70,7 PIXEL OF oDlg ;
         ON CLICK( FAlteClick("B"), oDlg:Refresh() )

oLblSystem	:= TSay():New(051,50,{||STR0008}	,oDlg,,,,,,.t.,,,150,30) // //"Nome do arquivo gerado: system_dd_mm_aa_hhmmss.bkp"
oLblData	:= TSay():New(061,50,{||STR0009}	,oDlg,,,,,,.t.,,,150,30) // //"Nome do arquivo gerado: data_dd_mm_aa_hhmmss.bkp"
oLblProfile	:= TSay():New(071,50,{||STR0010},oDlg,,,,,,.t.,,,150,30) // //"Nome do arquivo gerado: profile_dd_mm_aa_hhmmss.bkp"
oLblSpool	:= TSay():New(081,50,{||STR0011}	,oDlg,,,,,,.t.,,,150,30) // //"Nome do arquivo gerado: spool_dd_mm_aa_hhmmss.bkp"
oLblEsq		:= TSay():New(100,10,{||STR0012 + cRootPath+cPathBack},oDlg,,,,,,.t.,,,180,10) // //"Patch para Backup - "

//-------------------------------------------------------------
//----------------------Lado Direito (RESTORE)-----------------
//-------------------------------------------------------------

@ 35,205 TO 130,396 LABEL '' OF oDlg PIXEL //borda do Restore
@ 39,210 SAY STR0007	of oDlg SIZE 150,30 PIXEL FONT oBold // //"Restore"
oListBox := TWBrowse():New(050,210,180,055,,{"",STR0013},,oDlg,,,,,,,,,,,,.F.,,.T.,,.F.,,,)  // //"Arquivos de Backup"
If Len(aArquRest) > 0
	oListBox:SetArray(aArquRest)
	oListBox:bLine 		 := { || {If(aArquRest[oListBox:nAt,1],oOk,oNo),aArquRest[oListBox:nAT][2]}}
	oListBox:bLDblClick 	 := { || FAlteClick("R"), aArquRest[oListBox:nAt,1] := !aArquRest[oListBox:nAt,1],oListBox:Refresh()}
	oListBox:bHeaderClick := { || {FAlteClick("R"),FRefrMark(),oListBox:Refresh() }}
	oListBox:bChange		 := { || {FAlteClick("R"),oLblDir2:Refresh(), oDlg:Refresh()}}
	oLblDir1		:= TSay():New(110,210,{||STR0014 },oDlg,,,,,,.t.,,,70,10) // //"Patch para Restore:"
	oLblDir2		:= TSay():New(120,210,{||cRootPath+cPathBack + Left(aArquRest[oListBox:nAT][2],At(".",aArquRest[oListBox:nAT][2])-1)},oDlg,,,,,,.t.,,,180,10)
EndIf

lChk5 := (Upper(AllTrim(cTipoBase)) <> "TOP")

@ 140,10  CHECKBOX oChk5 VAR lChk5 PROMPT "Reorganizar e Otimizar as Tabelas do Sistema (CTREE/CTREE Server ou DBF)" 	SIZE 200,7 PIXEL OF oDlg
oChk5:lActive := (Upper(AllTrim(cTipoBase)) <> "TOP")

DEFINE SBUTTON FROM 140,300 TYPE 2 ACTION oDlg:End() ENABLE OF oDlg
DEFINE SBUTTON FROM 140,330 TYPE 1 ACTION (FExecOPc() .And. oDlg:End()) ENABLE OF oDlg

ACTIVATE MSDIALOG oDlg CENTER

Return


Static Function FExecOpc()
/**********************************************************************
* Executa a opcao escolhida
***/

Local lRetorno := .F.

If ChkThread() 
	If MsgYesNo(STR0021 + Iif(lChkBack,STR0022,STR0023) ,STR0024) //"Deseja realmente realizar a operação de "###"backup?"###"restore?"###"Confirmação de operação"
		If lChk5
			MsgRun(PadC(STR0029,100),,{|| CursorWait(), FIndexPack() ,CursorArrow()}) // STR0029 "Reorganizando e Otimizando as Tabelas do Sistema ..."
		EndIf		
	
		If lChkBack
			If Upper(AllTrim(cTipoBase)) == "TOP"
				MsgInfo("O base de dados está em um Banco de Dados Relacional! Efetue o Backup do Banco para ter todos seus dados salvos. "+;
							"Este Backup salvará apenas os dados locais do servidor de aplicação.","Atenção!")
			EndIf				
			lRetorno := FExecBack()
		Else
			lRetorno := FExecRest() 
		EndIf
	else
		If lChk5
			MsgRun(PadC(STR0029,100),,{|| CursorWait(), FIndexPack() ,CursorArrow()}) // STR0029 "Reorganizando e Otimizando as Tabelas do Sistema ..."
		EndIf		
	
		lRetorno := .F.
	endif
	
	If lRetorno 
		msgalert(STR0025+ Iif(lChkBack,STR0006,STR0007) +STR0026)   //"Operação de "###"backup"###"restore"###" realizada com sucesso!"
	EndIf
EndIf
     
Return(lRetorno)



Static Function FExecBack()
/**********************************************************************
* Executa a opcao de backup
***/

Local nxI, nxJ
Local lRetorno := .T.

cBackSyst := "System_"+cDataArq+"_"+StrTran(Time(),":","")+".Bkp"
cBackData := "Data_"+cDataArq+"_"+StrTran(Time(),":","")+".Bkp"
cBackProf := "Profile_"+cDataArq+"_"+StrTran(Time(),":","")+".Bkp"
cBackSpoo := "Spool_"+cDataArq+"_"+StrTran(Time(),":","")+".Bkp"

If lChk1
	Aadd(aBackUp,{cPathSyst,aArquSyst,cBackSyst})
EndIf

If lChk2
	Aadd(aBackUp,{cPathData,aArquData,cBackData})
EndIf

If lChk3
	Aadd(aBackUp,{cPathProf,aArquProf,cBackProf})
EndIf

If lChk4
	Aadd(aBackUp,{cPathSpoo,aArquSpoo,cBackSpoo})
EndIf

If Len(aBackUp) == 0
	Help(2,"NOBACK",STR0003,STR0015) //### //"Erro"###"Nenhuma pasta para Backup foi marcada "
	Return(.F.)
EndIf

If !FBlockSis()
	Return(.F.)
EndIf

// Executa o backup das pastas
For nxJ := 1 To Len(aBackUp)
	aArquBack := {}
	For nxI := 1 To Len(aBackUp[nxJ][2])
		If !(aBackUp[nxJ][2][nxI][1] $cArquNoBack)
			Aadd(aArquBack,aBackUp[nxJ,1]+aBackUp[nxJ][2][nxI][1])
		EndIf	
	Next	
	If Len(aArquBack) > 0
		MsgRun(PadC(STR0016+aBackUp[nxJ][3],100),,{|| CursorWait(), FMakeBack(aArquBack,cPathBack+aBackUp[nxJ][3],cSenha,@xRetorno) ,CursorArrow()}) // //"Aguarde, criando arquivo de Backup "
		
		If Empty(xRetorno)
			Help(2,"ERROBACKUP",STR0003,STR0017+cPathBack+aBackUp[nxJ][3]) //### //"Erro"###"Não foi possível criar o Backup "
			lRetorno := .F.
		EndIf
	EndIf	
Next
                        
Return(lRetorno)


Static Function FExecRest()
/**********************************************************************
* Executa a opcao de Restore
***/

Local nxI
Local xRetorno := .T.
Local lRestOk  := .F.

For nxI := 1 To Len(aArquRest)	
   If aArquRest[nxI,1]
      lRestOk := .T.
		MsgRun(PadC(STR0018+aArquRest[nxI,2],100),,{|| CursorWait(), FMakeRest(cPathBack+aArquRest[nxI,2],@xRetorno) ,CursorArrow()}) // //"Aguarde, restaurando Backup "
		
		If !(xRetorno)
			Help(2,"ERRORESTORE",STR0003,STR0019+cPathBack+aArquRest[nxI,2]) //### //"Erro"###"Não foi possível restaurar o Backup "
		EndIf
		
	EndIf	
Next

If !lRestOk
	Help(2,"NORESTODE",STR0003,STR0020) //### //"Erro"###"Nenhum arquivo foi marcado para restore."
	xRetorno := .F.
EndIf

Return(xRetorno)



Static Function FMakeBack(aArquBack,cArquBack,cSenha,xRetorno)
/**********************************************************************
* BackUp Sistema. Função so funciona no RootPath
***/

xRetorno := MSCOMPRESS(aArquBack,cArquBack,cSenha)

Return(xRetorno)


Static Function FMakeRest(cArquBack,xRetorno)
/**********************************************************************
* Restore do BackUp do Sistema. Função so funciona no RootPath
***/

Private cPathRest := Substr(cArquBack,1,(At(".",cArquBack))-1)

MakeDir(cPathRest)

If MakeDir(cPathRest) == 0
	xRetorno := .F.
Else
	Commit
	xRetorno := MsDeComp(cArquBack,cPathRest+"\")
EndIf

Return(xRetorno)


Static Function FRefrMark()
/**********************************************************************
* Marca e desmarca os itens da lista
***/

Local nxI

For nxI := 1 To Len(aArquRest)
   aArquRest[nxI,1] := !aArquRest[nxI,1]
Next

Return(aArquRest)


Static Function FArquNoBack()
/**********************************************************************
* Arquivos que não sao entram no Backup - Arquivos de controle de licenças protegidos
***/

Local cArquAuxi := ""
Local nQtdUsers := GetUserRM()
Local nxI 		 := 0

For nxI := 1 To nQtdUsers
	cArquAuxi += "LICEN"+StrZero(nxI,2)+".CTL/"
Next

Return(cArquAuxi)


Static Function FAlteClick(cBackRest)
/**********************************************************************
* Alterna os checks de backup e restore
***/

If cBackRest == "B"
	lChkRest := .F.
	lChkBack := .T.
	oChkBack:Refresh()
	oChkRest:Refresh()
Else
	lChkRest := .T.
	lChkBack := .F.
	oChkBack:Refresh()
	oChkRest:Refresh()
EndIf

Return(.T.)


Function FIndexPack(aDicBra)
/**********************************************************************
* Reindexa e dá pack nas tabelas do sistema
***/

Local lRet 	 := .T.
Local nxI, cIndice
Default aDicBra := SMALLBRA()

For nxI := 1 To Len(aDicBra)
	dbSelectArea(aDicBra[nxI,1])
	cIndice := cPathData+aDicBra[nxI,1]+RetIndExt()
	dbCloseArea()
	ChkFile(aDicBra[nxI,1],.T.)
	dbCloseArea()
	If File(cIndice) 
		If FErase(cIndice) <> 0
			MsgStop(STR0030+cIndice+STR0031) // STR0030 "Indice " ### STR0031 " não pode ser removido!"
			lRet := .F.
			Exit
		EndIf
	EndIf	
	ChkFile(aDicBra[nxI,1],.T.)
	dbCloseArea()
Next

Return(lRet)


Function FBlockSis()
/**********************************************************************
* Bloqueia o sistema para a entrada de outros usuários durante o backup
***/

Local lRet 		 := .T.
Local aArquBlok := FExclCtl()
Local nUsers    := GetUserRM()
Local nxI

If Len(aArquBlok) > 1
	MsgStop("Esta rotina deve ser executada apenas com este usuáro logado no sistema. Feche todas as outras sessões"+;
				" do sistema e retire os outros usuários.","Atenção")
	lRet := .F.
EndIf

For nxI := 1 To nUsers
	CheckStatRM(nUsers)
Next	

Return(lRet)


Function FExclCtl()
/**********************************************************************
* Tenta apagar os arquivos Ctl
***/

Local aArquBlok := Directory(cRootPath+cPathSyst+"*.Ctl")
Local nHdl, nxI

For nxI := 1 To Len(aArquBlok)
	nHdl := FOpen(aArquBlok[nxI,1])
	If nHdl > 0
		FClose(nHdl)
		FErase(AllTrim(aArquBlok[nxI,1]))
	EndIf	
Next	

Return(Directory(cRootPath+cPathSyst+"*.Ctl"))

//-------------------------------------------------------------------
/*/{Protheus.doc} ChkThread
Verifica se existe thread aberta

@return lRet
@author rodrigo.simoes
@since 25/06/2013
@version 1.0
/*/
//-------------------------------------------------------------------
Static Function ChkThread()
Local aInfo      := {}
Local nID        := 0
Local nI         := 0
Local lRet       := .T.
Local cMsg1      := ""
Local cMsg2      := ""
Local cMsg3      := "" 

aInfo      := GetUserInfoArray()
nID        := ThreadID()

For nI := 1 To Len(aInfo)
	If  aInfo[nI][3] <> nID .And. !("MAIN WINDOW" $  Upper(aInfo[nI][11])) .AND. UPPER(aInfo[nI][1]) != "SMALLDIC"
		cMsg1      := STR0032 + CRLF		//"Tarefa em execução:"
		cMsg2      := Substr(Alltrim(aInfo[nI][11]),48,80)
		cMsg3      := STR0033 +  STR0034 + AllTrim(aInfo[nI][1]) + Space(40- (9+len(AllTrim(aInfo[nI][1])))) + STR0035 + AllTrim(aInfo[nI][2]) // "Solicite o fechamento do sistema para:  " ### "Usuário: " ### "Estação: " 
		Help(2,"TAREFA", AllTrim(cMsg1) + AllTrim(cMsg2), AllTrim(cMsg3))
		lRet       := .F.	
		Exit
	EndIf
Next nI

Return lRet 