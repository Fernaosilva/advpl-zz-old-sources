#include "protheus.ch"
#INCLUDE "tbiconn.ch"

Main Function GavAtu

Local cMsg := ""

SET DELE ON
IF ( Type( "oMainWnd" ) == "O" )
	cMsg := "Esta rotina não pode ser executada a partir do menu." + CRLF
	cMsg += CRLF
	cMsg += "Deverá ser executada via IDE."
	MsgInfo( cMsg , "Aviso!!!" )
	Return( NIL )
EndIF

Private oMainWnd

DEFINE WINDOW oMainWnd FROM 001,001 TO 400,500 TITLE "Atualização do Dicionário de Dados"
ACTIVATE WINDOW oMainWnd MAXIMIZED ON INIT ExecAtCet()

Return Nil

//-----------------------------------------------------------------------------

Static Function ExecAtCet()

Local aSays		:= {}
Local aButtons	:= {}
Local nOpcA		:= 0 
Local cEmp		:= ""
Local cFil		:= ""

Private lFinalCET	:= .F.
Private lInconsis	:= .F.
Private aLog		:=	{}
Private aTitle		:= 	{}
Private aTotRegs	:= array(08)
Private cLog		:= ""

aFill(aTotRegs,0)     
 
IF !CETOpenSM0(.T.)
	__Quit()
EndIF
	
cEmp := SM0->M0_CODIGO
cFil := SM0->M0_CODFIL

dbCloseAll()

MsgRun( "Aguarde. Preparando Ambiente..." , "Atualização do Dicionário de Dados" , { || RpcSetEnv( cEmp , cFil,,,"CFG" ) } )

cCadastro 	:= OemToAnsi("Atualização Arquivos")
cModulo	  	:= "GAV"
nModulo	  	:= 65
__cInternet	:= NIL //Para que a OurSpool Possa ser Executada

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Monta Dialog para Confirmacao da Atualizacao                  ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aAdd(aSays,"  Este programa tem como objetivo fazer a atualização do dicionário de dados  ")
aAdd(aSays,"  e tabelas do módulo SIGAGAV.")
aAdd(aSays,"  Para a atualização será necessário acesso exclusivo aos arquivos, não ")
aAdd(aSays,"  podendo estar em uso por outras estações.")

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Botos OK e Cancela da Dialog                            	   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aAdd(aButtons, { 1,.T.,{ |o| nOpca := 1 ,FechaBatch() } } )
aAdd(aButtons, { 2,.T.,{ |o| nOpca := 0 ,FechaBatch() } } )

FormBatch( cCadastro, aSays, aButtons )

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³Verifica a Opcao Selecionada Pelo Usuario               	   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
IF ( nOpca == 1 )
	Proc2BarGauge( { || FpAtuCET()},"Atualização do Dicionário","Processando...","")
	/*
	IF ( lFinalCET )
		IF !( lInconsis )
			cLogTxt := "Maiores detalhes em GAVLOG.##R."
			cLog := "Atualização do Dicionário Finalizada."
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Abre o SX6 para poder imprimir.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			SM0->( dbGoTop() )
			While SM0->(!EOF())
				cArqSx6 := "SX6" + SM0->M0_CODIGO + "0"
				cIndSx6 := cArqSx6
				cNumVer	:= Subs(GetVersao(),5,4)
				cExtArq	:= If (cNumVer$ "5.07/5.08/6.08",".DBF",GetDbExtension())//--Abertura Sx6  
				If ( MsFile(cArqSX6+cExtArq,,__LocalDriver) )
					MsOpEndbf(.T.,__LocalDriver,cArqSX6,"SX6",.F.,.F.)
					MsOpenIdx(cIndSx6+'1','X6_FIL+X6_VAR' ,.T.,,,cIndSx6)
					dbSetIndex(cIndSx6)  
					Exit
				EndIf
				SM0->(dbSkip())
			EndDo	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Abre o SX2 para poder imprimir.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cArqSx2 := "SX2" + SM0->M0_CODIGO + "0"
			cIndSx2 := cArqSx2
			If ( MsFile(cArqSX2+cExtArq,,__LocalDriver) )
				MsOpEndbf(.T.,__LocalDriver,cArqSX2,"SX2",.F.,.F.)
				MsOpenIdx(cIndSx2+'1','X2_CHAVE' ,.T.,,,cIndSx2)
				dbSetIndex(cIndSx2)  
			EndIf
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Abre o SX3 para poder imprimir.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cArqSx3 := "SX3" + SM0->M0_CODIGO + "0"
			cIndSx3 := cArqSx3
			If ( MsFile(cArqSX3+cExtArq,,__LocalDriver) )
				MsOpEndbf(.T.,__LocalDriver,cArqSX3,"SX3",.F.,.F.)
				MsOpenIdx(cIndSx3+'1','X3_ARQUIVO+X3_ORDEM' ,.T.,,,cIndSx3)
				dbSetIndex(cIndSx3)  
			EndIf
					
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Abre o SINDEX para poder imprimir.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			cArqSix := "SIX" + SM0->M0_CODIGO + "0"
			cIndSix := cArqSix
			If ! File(cArqSix+cExtArq)
				cArqSix := "SINDEX" 
				cIndSix := cArqSix
			Endif
			If ( MsFile(cArqSIX+cExtArq,,__LocalDriver) )
				MsOpEndbf(.T.,__LocalDriver,cArqSIX,"SIX",.F.,.F.)
				MsOpenIdx(cIndSIX+'1','INDICE+ORDEM' ,.T.,,,cIndSIX)
				dbSetIndex(cIndSIX)  
			EndIf
			fMakeLog(aLog,aTitle,,,"GAVLOG","Atualização do Dicionário de Dados","M","P",,.F.)
		Else       
			cLogTxt := "Não foi possível abrir SIGAMAT.EMP"
		EndIF
			
		dbCloseAll()

		RpcClearEnv()
		
		Final(cLog,cLogTxt)
	EndIF
	*/
	
	MsgInfo( "Atualização Concluída.", "Aviso." )
	
Else

	MsgInfo( "Operação cancelada pelo usuário" , "Aviso!!!" )

EndIF

dbCloseAll()
RpcClearEnv()
__Quit()


Return( NIL )

//-------------------------------------------------------------------------

Static Function FpAtuCET()

Local cTexto   	:= ""
Local cM0Atual	:= "@#"
Local aSix		:= u_GAVSIX()
Local aSx1		:= u_GAVSX1()
Local aSx2		:= u_GAVSX2()
Local aSx3		:= u_GAVSX3()
Local aSx6		:= u_GAVSX6()
Local aSx7		:= u_GAVSX7()
Local aSxa		:= u_GAVSXA()
Local aSxb		:= u_GAVSXB()

//Fechamento de Todos os Arquivos
dbCloseAll()

//Abertura do SIGAMAT.EMP exclusivo
IF !CETOpenSM0()
	lFinalCET := .T.
	lInconsis := .T.
	Return( NIL )
EndIF

DbSelectArea("SM0")
BarGauge1Set(SM0->( RecCount() ) * 4)
SM0->( dbGoTop() )

While SM0->( !Eof() )

	IncProcG1( "Atualizacao da Empresa: " + SM0->M0_CODIGO )
	
	IF ( SM0->M0_CODIGO <> cM0Atual )

		cM0Atual:= SM0->M0_CODIGO
		cTexto 	:= SM0->M0_CODIGO+"/"+SM0->M0_CODFIL
  		If aTotRegs[1]== 0
			cLog := "Atualizacao de Dados"
			Aadd(aTitle,cLog)  
			Aadd(aLog,{})
			aTotRegs[1] := len(aLog)
  		EndIf                  
  
		Aadd(aLog[aTotRegs[1]],{})
		Aadd(aLog[aTotRegs[1]],"Empresa "+SM0->M0_CODIGO+" - Filial "+SM0->M0_CODFIL )  
		Aadd(aLog[aTotRegs[1]],"======================")  
		 
		CETUpd(aSix,aSx1,aSx2,aSx3,aSx6,aSx7,aSxa,aSxb,SM0->M0_CODIGO)

	EndIF

	dbSelectArea("SM0")
	dbSkip()

End While

lFinalCET := .T.

Return( NIL )
//------------------------------------------------------------------------------------------
Static Function CETUpd(aSix,aSx1,aSx2,aSx3,aSx6,aSx7,aSxa,aSxb,cEmpUpd)

Local nInd := 0
Local cAlias := ''
Local cArq := ''
Local cArqBkp := ''
Local aArea := GetArea()
Local cArqSx2 := ''
Local cIndSx2 := ''
Local cExtArq	:= GetDbExtension()
Local aAtuDic := {	{'SX1', { || AtuSX('SX1','X1_GRUPO+X1_ORDEM',aSx1,cEmpUpd) } }, ;
							{'SX6', { || AtuSX('SX6','X6_FIL+X6_VAR',aSx6,cEmpUpd) } }, ;
							{'SX7', { || AtuSX('SX7','X7_CAMPO+X7_SEQUENC',aSx7,cEmpUpd) } }, ;
							{'SXA', { || AtuSX('SXA','XA_ALIAS+XA_ORDEM',aSxa,cEmpUpd) } }, ;
							{'SXB', { || AtuSX('SXB','XB_ALIAS+XB_TIPO+XB_SEQ+XB_COLUNA',aSxb,cEmpUpd) } }, ;
							{'SIX', { || AtuSX('SIX','INDICE+ORDEM',aSix,cEmpUpd,aSx2) } }, ;
							{'SX2', { || AtuSX('SX2','X2_CHAVE',aSx2,cEmpUpd) } }, ;
							{'SX3', { || AtuSX('SX3','X3_CAMPO',aSx3,cEmpUpd,aSx2) } } }
Local aArqsX2 := {}
Local nPosX2 := 0

Local aStruNew := {}

BarGauge2Set( Len(aSx2) )
//--INICIALIZA O PROCESSO

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Abre o SX2 para preparar nome de arquivo
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqSx2 := "SX2" + cEmpUpd + "0"
cIndSx2 := cArqSx2
If ( MsFile(cArqSX2+cExtArq,,__LocalDriver) )
	MsOpEndbf(.T.,__LocalDriver,cArqSX2,"SX2",.F.,.F.)
	MsOpenIdx(cIndSx2+'1','X2_CHAVE' ,.T.,,,cIndSx2)
	dbSetIndex(cIndSx2)  
EndIf

IncProcG1()

For nInd := 1 to Len(aSx2)

	cAlias := aSx2[nInd][1]

	IncProcG2("Fazendo Backup da Base de Dados")
	
	If Select(cAlias) > 0
		(cAlias)->(DbCloseArea())
	EndIf
	
	If SX2->(DbSeek(cAlias))
		cArq := AllTrim(SX2->X2_ARQUIVO)
	Else
		cArq := cAlias+cEmpUpd+'0'
	EndIf
	
	cArqBkp := cArq + 'BKPGAV'
	
	If MsFile(cArq,,"TOPCONN")
	
		If MsFile(cArqBkp,,"TOPCONN")
			MsErase(cArqBkp)
		EndIf

		MsRename(cArq,cArqBkp)

		aAdd(aArqsX2,{cArq,cArqBkp})

	EndIf

Next nInd

IncProcG1()

BarGauge2Set( Len(aAtuDic ) )

For nInd := 1 To Len(aAtuDic)

	IncProcG2("Atualizando Dicionário - Arquivo " + aAtuDic[nInd][1])	
	Eval(aAtuDic[nInd][2])

Next nInd

If Select('SX2') > 0
	SX2->(DbCloseArea())
EndIf

cArqSx2 := "SX2" + cEmpUpd + "0"
cIndSx2 := cArqSx2
If ( MsFile(cArqSX2+cExtArq,,__LocalDriver) )
	MsOpEndbf(.T.,__LocalDriver,cArqSX2,"SX2",.F.,.F.)
	MsOpenIdx(cIndSx2+'1','X2_CHAVE' ,.T.,,,cIndSx2)
	dbSetIndex(cIndSx2)  
EndIf

IncProcG1()

BarGauge2Set( Len(aSx2 ) )

For nInd := 1 To Len(aSx2)

	IncProcG2("Restaurando Backups de Dados")
	cAlias := aSx2[nInd][1]

	If SX2->(DbSeek(cAlias))
		cArq := AllTrim(SX2->X2_ARQUIVO)
	Else
		cArq := cAlias+cEmpUpd+'0'
	EndIf

	If (nPosX2 := aScan(aArqsX2,{ | _x | _x[1] == cArq } ) ) > 0

		aStruNew := CriaStru(cAlias,cEmpUpd)

		If MSCreate(cArq,aStruNew,"TOPCONN")

			DbUseArea(.T.,"TOPCONN",cArq,cAlias,.F.,.F.)

			__dbApp(aArqsX2[nPosX2][2], , , , , , , "TOPCONN" )
		
			MsErase(aArqsX2[nPosX2][2])
			
			(cAlias)->(DbCloseArea())
			
		EndIf

	EndIf

Next nInd

Return Nil
//------------------------------------------------------------------------------------------
Static Function AtuSX(cAlias,cChave,aStruDic,cEmpUpd,aSx2)

Local nIndDic := 0
Local cExtArq	:= GetDbExtension()
Local cArqSX := ''
Local cIndSx := ''
Local nLen := Len(aStruDic)
Local cSeek := ''
Local nIndLin := 0
Local lAchou  := .T.
Local aRecnos := {}
Local cUltSeq := ''

DEFAULT aSx2 := {}

//Fecha alias ativo
If Select(cAlias) > 0
	(cAlias)->(DbCloseArea())
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Abre o SX para atualizacao
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqSx := cAlias + cEmpUpd + "0"
cIndSx := cArqSx
If ( MsFile(cArqSX+cExtArq,,__LocalDriver) )
	MsOpEndbf(.T.,__LocalDriver,cArqSX,cAlias,.F.,.F.)
	MsOpenIdx(cIndSx+'1',cChave ,.T.,,,cIndSx)
	dbSetIndex(cIndSx)  
EndIf

//Tratamentos especiais
If cAlias == 'SX3'

	aRecnos := {}

	If SX3->(DbSeek('FTS'))
		While !SX3->(Eof()) .And. Left(SX3->X3_CAMPO,3) == 'FTS'
			aAdd(aRecnos,SX3->(Recno()))
			SX3->(DbSkip())
		EndDo
	EndIf
	If SX3->(DbSeek('FTV'))
		While !SX3->(Eof()) .And. Left(SX3->X3_CAMPO,3) == 'FTV'
			aAdd(aRecnos,SX3->(Recno()))
			SX3->(DbSkip())
		EndDo
	EndIf
	If SX3->(DbSeek('FTW'))
		While !SX3->(Eof()) .And. Left(SX3->X3_CAMPO,3) == 'FTW'
			aAdd(aRecnos,SX3->(Recno()))
			SX3->(DbSkip())
		EndDo
	EndIf
	
	aEval(aRecnos, { | _nRec | SX3->(DbGoTo(_nRec)), SX3->(RecLock('SX3',.F.)),SX3->(DbDelete()),SX3->(MsUnlock()) } )
	
	__DbPack()
	
ElseIf cAlias == 'SX7'

	aRecnos := {}

	If SX7->(DbSeek('FT1_CONTRA'))
		While !SX7->(Eof()) .And. SX7->X7_CAMPO == 'FT1_CONTRA'
			aAdd(aRecnos,SX7->(Recno()))
			SX7->(DbSkip())
		EndDo
	EndIf
	
	aEval(aRecnos, { | _nRec | SX7->(DbGoTo(_nRec)), SX7->(RecLock('SX7',.F.)),SX7->(DbDelete()),SX7->(MsUnlock()) } )
	
	__DbPack()

EndIf

If cAlias == 'SX3'
	SX3->(DbSetOrder(2))
EndIf

For nIndDic := 1 To nLen

	If cAlias == 'SX3'
		cSeek := aStruDic[nIndDic][3]
	Else
		cSeek := If(cAlias=='SX2',aStruDic[nIndDic][1],aStruDic[nIndDic][1] + aStruDic[nIndDic][2])
		cSeek += If(cAlias=='SXB',aStruDic[nIndDic][3] + aStruDic[nIndDic][4],'')
	EndIf
	
	lAchou := (cAlias)->(DbSeek(cSeek))
	
	(cAlias)->(RecLock(cAlias,!lAchou))

	For nIndLin := 1 To Len(aStruDic[nIndDic])
		(cAlias)->(FieldPut(nIndLin,aStruDic[nIndDic][nIndLin]))
	Next nIndLin
	
	(cAlias)->(MsUnlock())
		
Next nIndDic

//Ajuste de campos de usuário - SX3
If cAlias == 'SX3'

	SX3->(DbSetOrder(1))
	
	For nIndDic := 1 To Len(aSx2)
	
		aRecnos := {}

		SX3->(DbSeek(aSx2[nIndDic][1]))
		
		While !SX3->(Eof()) .And. SX3->X3_ARQUIVO == aSx2[nIndDic][1]
		
			If aScan(aStruDic,{ | _x | _x[3] == SX3->X3_CAMPO } ) == 0
				aAdd(aRecnos,SX3->(Recno()))
			EndIf
			
			cUltSeq := SX3->X3_ORDEM

			SX3->(DbSkip())
			
		EndDo
		
		aEval(aRecnos, { | _nRec | ;
								cUltSeq := Soma1(cUltSeq,2), ;
								SX3->(DbGoTo(_nRec)),;
								SX3->(RecLock('SX3',.F.)),;
								SX3->X3_ORDEM := cUltSeq,;
								SX3->(MsUnlock()) } )
	
	Next nIndDic

EndIf

//Ajuste de indices de usuário - SIX
If cAlias == 'SIX'

	For nIndDic := 1 To Len(aSx2)

		aRecnos := {}

		SIX->(DbSeek(aSx2[nIndDic][1]))

		While !SIX->(Eof()) .And. SIX->INDICE == aSx2[nIndDic][1]
		
			If aScan(aStruDic,{ | _x | AllTrim(_x[3]) == AllTrim(SIX->CHAVE) } ) == 0
				aAdd(aRecnos,SIX->(Recno()))
			EndIf
			
			cUltSeq := SIX->ORDEM

			SIX->(DbSkip())
			
		EndDo

		aEval(aRecnos, { | _nRec | ;
								cUltSeq := Soma1(cUltSeq,1), ;
								SIX->(DbGoTo(_nRec)),;
								SIX->(RecLock('SIX',.F.)),;
								SIX->ORDEM := cUltSeq,;
								SIX->(MsUnlock()) } )

	Next nIndDic

EndIf

(cAlias)->(DbCloseArea())

Return Nil
//------------------------------------------------------------------------------------------
Static Function CriaStru(cAlias,cEmpUpd)

Local aRet := {}
Local cExtArq	:= GetDbExtension()
Local cArqSx := ''
Local cIndSx := ''

If Select('SX3') > 0
	SX3->(DbCloseArea())
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Abre o SX3 para criacao de estrutura
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArqSx := 'SX3' + cEmpUpd + "0"
cIndSx := cArqSx
If ( MsFile(cArqSX+cExtArq,,__LocalDriver) )
	MsOpEndbf(.T.,__LocalDriver,cArqSX,'SX3',.F.,.F.)
	MsOpenIdx(cIndSx+'1','X3_ARQUIVO+X3_ORDEM' ,.T.,,,cIndSx)
	dbSetIndex(cIndSx)  
EndIf

If SX3->(DbSeek(cAlias))

	SX3->(DbEval(	{ || aAdd(aRet,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL}) }, ;
						{ || SX3->X3_CONTEXT != "V" }, ;
						{ || SX3->X3_ARQUIVO == cAlias }, Nil, Nil, .T. ) )

EndIf

SX3->(DbCloseArea())

Return aRet
//------------------------------------------------------------------------------------------
Static Function CETOpenSM0(lShare)

Local cMsg		 := ""
Local lOpenedEmp := .T.

DEFAULT lShare := .F.

//Aguarda Liberacao de Arquivos por outras estacoes para abrir SM0 Exclusivo
      
If Type("__LocalDriver") == "U"
	#IFDEF TOP
		#IFDEF WNTX
			Private __LocalDriver := "DBFNTX"
		#ELSE
			Private __LocalDriver := "DBFCDX"
		#ENDIF
	#ELSE
		#IFDEF BTV
			Private __LocalDriver    := "DBFCDX"
		#ELSE
			#IFDEF CTREE
				Private __LocalDriver    := "DBFCDX"
			#ELSE
				#IFDEF CDX
					Private __LocalDriver := "DBFCDX"
				#ELSE
					Private __LocalDriver := "DBFNTX"
				#ENDIF
			#ENDIF
		#ENDIF
	#ENDIF
EndIf

If ( lOpenedEmp := MsFile("SIGAMAT.EMP",,__LocalDriver) )
	IF !( lOpenedEmp := MsOpenDbf(.T.,__LocalDriver,"SIGAMAT.EMP", "SM0",lShare,.F.) )
		IF ( lShare )
			cMsg :=  "Nao foi possivel Abrir Sigamat.Emp"
			MsgInfo(  cMsg , "Aviso!!!" )
		Else
			cMsg :=  "Nao foi possivel Abrir Sigamat.Emp em Modo Exclusivo"
			cMsg += ( CRLF + CRLF )
			cMsg +=  "Verifique se existem usuarios no sistema."
			MsgInfo(  cMsg , "Aviso!!!" )
		EndIF
	Endif
Else
   	MsgInfo("Arquivo SIGAMAT.EMP nao encontrado!")
EndIf

IF ( lOpenedEmp )
	If !File("SIGAMAT.IND")
		INDEX ON M0_CODIGO+M0_CODFIL TO SIGAMAT.IND
	Else
		MsOpenIdx("SIGAMAT.IND",'M0_CODIGO+M0_CODFIL',.T.,,,"SIGAMAT.IND")
		DbSetIndex("SIGAMAT.IND")
	EndIf
EndIF

Return( lOpenedEmp  )
