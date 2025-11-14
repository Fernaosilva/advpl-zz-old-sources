#INCLUDE "ctbaupd.ch"
#Include "PROTHEUS.CH"

#DEFINE D_PRELAN	"9"


// 17/08/2009 -- Filial com mais de 2 caracteres

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CtbUpdate ³ Autor ³ Wagner Mobile Costa   ³ Data ³ 22.02.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Compatibilizador de Versao	                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CtbUpdate - Para execucao a partir do Ap6Rmt               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCtb                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbUpdate()

cArqEmp := "SigaMat.Emp"
nModulo		:= 34
__cInterNet := Nil

Set Dele On

OpenSm0()
DbGoTop()

lAtuMnu		:= MsgYesNo(STR0023, STR0020) //"Atenção" //"Permite a atualizacao do arquivo SigaCtb.Mnu ?"
lHistorico  := .F.
lEmpenho	:= .F.

DEFINE MSDIALOG oMainWnd FROM 0,0 TO 01,30 TITLE STR0013 //"Compatilizador de versao - SigaCtb"
	
//ACTIVATE MSDIALOG oMainWnd CENTERED ON INIT (CtUpdSm0(), Final(STR0018)) //"Termino Normal"
ACTIVATE MSDIALOG oMainWnd CENTERED ON INIT (CtUpdSm0(), oMainWnd:End()) 
																		
Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CtUpdSm0  ³ Autor ³ Wagner Mobile Costa   ³ Data ³ 22.02.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Varre o SM0 e atualiza SXs de todas as empresas            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CtUpdSm0()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Ctbaupd                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtUpdSm0

Local nRecno := 0
Local aRecnoSM0 := {}                     
Local nOrdEmp	:= 0
Local nRecEmp	:= 0  
Local cCodEmpAnt	:= Space(2)

dbSelectArea("SM0")
nOrdEmp	:= IndexOrd()
nRecEmp	:= Recno()
dbSetOrder(1)
dbGotop()
While !Eof()
	Aadd(aRecnoSM0,SM0->(RECNO()))
	dbSkip()
EndDo

For nI := 1 To Len(aRecnoSM0)
			SM0->(dbGoto(aRecnoSM0[nI])) 		
			If cCodEmpAnt	<> SM0->M0_CODIGO					
				cCodEmpAnt	:= SM0->M0_CODIGO			
				RpcSetType(3)
				RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL,,,,, { "CT2", "CT3", "CT4", "CTI" })
				CtbaUpd()
				RpcClearEnv()
				OpenSm0()		 
			EndIf                                       
Next nI 

dbSelectarea("SM0")
dbSetOrder(nOrdEmp)
dbGoto(nRecEmp)

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CtUpdReorg   ³ Autor ³ Wagner Mobile Costa	³ Data ³ 01/03/02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao para reorganizacao de grupo de perguntas                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AjustaSXB( cAlias )                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ CTBA120                                                    	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = String inicial X1_VARIAVL                          	  ³±±
±±³          ³ ExpN1 = Numero para compor a variavel mv_par??             	  ³±±
±±³          ³ ExpA1 = Matriz a ser reordenada                            	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtUpdReorg(cPerg, nPerg, aPergs)

Local nPergs

For nPergs := 1 To Len(aPergs)
	aPergs[nPergs][4] := "mv_ch" + cPerg
	aPergs[nPergs][11] := "mv_par" + StrZero(nPerg ++, 2)
	cPerg := Soma1(cPerg)
Next

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustaSX3    ³ Autor ³ Wagner Mobile Costa	³ Data ³ 21/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta campos do SX3 caso a condicao seja estabelecida         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AjustaCBOX( cCampo, cCombPor, cCombSpa, cCombEng, cCondicao )	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ CTBA160                                                    	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Campo para correcao do combo                       	  ³±±
±±³          ³ ExpA1 = Novo conteudo do combo em portugues                	  ³±±
±±³          ³ ExpA2 = Novo conteudo do combo em espanhol                 	  ³±±
±±³          ³ ExpA3 = Novo conteudo do combo em ingles                   	  ³±±
±±³          ³ ExpC2 = String que deve conter para atualizacao ser executada  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AjustaSx3(cCampo, aCpoPor, aCpoSpa, aCpoEng, cCondicao)

Local aArea := GetArea(), nIndice, lCondicao

If ValType(aCpoPor) = "C"		// A variavel pode ser passada tambem como string
	aCpoPor := { { "X3_CBOX", aCpoPor } }		// Pois eh convertida para matriz
	aCpoSpa := { { "X3_CBOXSPA", aCpoSpa } }
	aCpoEng := { { "X3_CBOXENG", aCpoEng } }
Endif

DbSelectArea("SX3")
DbSetOrder(2)
MsSeek(cCampo)

If ValType(cCondicao) = "B"
	lCondicao := Eval(cCondicao)
Else
	lCondicao := ! cCondicao $ AllTrim(&(aCpoPor[1][1]))
Endif
If Found() .And. lCondicao
	RecLock("SX3", .F.)
	For nIndice := 1 To Len(aCpoPor)
		Replace &(aCpoPor[nIndice][1]) With aCpoPor[nIndice][2]
	Next
	For nIndice := 1 To Len(aCpoSpa)
		Replace &(aCpoSpa[nIndice][1]) With aCpoSpa[nIndice][2]
	Next
	For nIndice := 1 To Len(aCpoEng)
		Replace &(aCpoEng[nIndice][1]) With aCpoEng[nIndice][2]
	Next
	MsUnLock()
Endif

RestArea(aArea)

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ AjustaSXB    ³ Autor ³ Wagner Mobile Costa	³ Data ³ 23/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Ajusta a funcao chamada para inclusao/visualizacao             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³AjustaSXB( cAlias )                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      	   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³ CTBA120                                                    	   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ ExpC1 = Alias a ser ajustado SXB                           	   ³±±
±±³          ³ ExpC2 = Funcao a ser executada via F3                      	   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function AjustaSXB(cAlias, cTrocar, cTipoReg)

Local aArea := GetArea()

DEFAULT cTipoReg := "30101"

DbSelectArea("SXB")
DbSetOrder(1)
MsSeek(cAlias + cTipoReg)

If XB_CONTEM # cTrocar
	RecLock("SXB", .F.)
	Replace XB_CONTEM With cTrocar
	MsUnLock()
Endif

RestArea(aArea)

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CtbUpdSX6    ³ Autor ³ Wagner Mobile Costa	³ Data ³ 23/11/01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Atualiza arquivo de parâmetros.                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CtbUpdSX6                                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³Nenhum                                                      	  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso		 ³                                                            	  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbUpdSX6()

Local aArea 	:= GetArea()
Local aParam	:= {"MV_NUMLIN","MV_NUMMAN"}
Local nCont		:= 0

//Alteração dos parâmetro MV_NUMLIN e MV_NUMMAN de 99 => 999
DbSelectArea("SX6")
DbSetOrder(1)
For nCont	:= 1 to Len(aParam)
	If MsSeek(xFilial()+aParam[nCont],.F.)
		If Alltrim(SX6->X6_CONTEUD) == "99"
			Reclock("SX6",.F.)
			SX6->X6_CONTEUD := "999"
			MsUnlock()
		EndIf
		If Alltrim(SX6->X6_CONTSPA) == "99"
			Reclock("SX6",.F.)
			SX6->X6_CONTSPA := "999"
			MsUnlock()
		EndIf
		If Alltrim(SX6->X6_CONTENG) == "99"
			Reclock("SX6",.F.)
			SX6->X6_CONTENG := "999"
			MsUnlock()
		EndIf		
	EndIf
Next

RestArea(aArea)

Return .T.
										
/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CTBAUPD   ³ Autor ³ Simone Mie Sato       ³ Data ³ 14.12.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Compatibilizador de Versao	                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CtbaUpd()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Ctbaupd                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CTBAUPD

Processa({|lEnd| CtbUpdProc()}, STR0014 + SM0->M0_NOME  ) //"Atualizando Sx's - Empresa "

Return

/*/      	
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CtbUpdSX1 ³ Autor ³ Simone Mie Sato       ³ Data ³ 15.08.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualiza SX1               	                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CtbUpdSX1()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CtbUpdSX1                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbUpdSX1(nTamCta, nTamCC, nTamItem, nTamClVl)

Local aSaveArea		:= GetArea()
Local aHelpPor		:= {}
Local aHelpEng		:= {}
Local aHelpSpa		:= {}
Local aPergs		:= {}

//Grupo de perguntas do relatorio Razao Conta/Doc.Fiscal(CTR420)

aPergs 		:= {}    

Aadd(aPergs,{  	"Da Conta           ?","¨De Cuenta         ?","From Account       ?","mv_ch1","C",nTamCta,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","CT1","003","S",".CTR40001."})
Aadd(aPergs,{  	"Ate Conta          ?","¨A  Cuenta         ?","To Account         ?","mv_ch2","C",nTamCta,0,0,"G","","mv_par02","","","",Repl("Z", 20),"","","","","","","","","","","","","","","","","","","","","CT1","003","S",".CTR40002."})
Aadd(aPergs,{  "Data Inicial       ?","¨Fecha Inicial     ?","Initial Date       ?","mv_ch3","D",8,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","","","S",".CTR40003."})
Aadd(aPergs,{  "Data Final         ?","¨Fecha Final       ?","Final Date         ?","mv_ch4","D",8,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","","","S",".CTR40004."})
Aadd(aPergs,{	"Moeda              ?","¨Moneda            ?","Currency           ?","mv_ch5","C",2,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","CTO","","S",".CTR40005."})                    
Aadd(aPergs,{	"Imprime Saldos     ?","¨Imprime Saldos    ?","Print Balances     ?","mv_ch6","C",1,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","SLD","","S",".CTR40006."})
Aadd(aPergs,{	"Cod. Config. Livros?","¨Cod. Config.Libros?","Books Conf. Cod    ?","mv_ch7","C",3,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","CTN","","S",".CTR40007."})                    
Aadd(aPergs,{	"Imp.Conta sem Mov..?","¨Impr.Cta S/ Movim.?","Print Acc.w/o Mov. ?","mv_ch8","N",1,0,0,"C","","mv_par08","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","","S",".CTR40009."})                    
aAdd(aPergs,{   "Imprime Codigo     ?","¨Imprime Codigo    ?","Imprime Codigo     ?","mv_ch9","N",1,0,1,"C","","mv_par09","Normal","Normal","Normal","","","Reduzido","Reduzido","Reduzido","","","","","","","","","","","","","","","","","","","S",".CTR40011."})
Aadd(aPergs,{	"Salta Folha por Cta?","¨Salta Pag.por Cta.?","Break Page by Acc. ?","mv_cha","N",1,0,0,"C","","mv_par10","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","","S",".CTR40021."})                    
Aadd(aPergs,{	"Folha Inicial      ?","¨Pagina Inicial    ?","Initial Page       ?","mv_chb","N",3,0,0,"G","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","","","S",".CTR40022."})
Aadd(aPergs,{  	"Folha Final        ?","¨Pagina Final      ?","Final Page         ?","mv_chc","N",6,0,0,"G","","mv_par12","","","","99999","","","","","","","","","","","","","","","","","","","","","","","S",".CTR40023."})
Aadd(aPergs,{  	"Folha ao Reiniciar ?","¨Pag. al Reiniciar ?","Br.Pg.when Restart.?","mv_chd","N",6,0,0,"G","","mv_par13","","","","2","","","","","","","","","","","","","","","","","","","","","","","S",".CTR40024."})

aHelpPor	:= {} 
aHelpEng	:= {}	
aHelpSpa	:= {}

AADD(aHelpPor,"Informe se deseja imprimir o total ")
AADD(aHelpPor,"geral")
AADD(aHelpSpa,"Informe si desea imprimir el total ")
AADD(aHelpSpa,"geral")
AADD(aHelpEng,"Inform if you wish to print grand  ")
AADD(aHelpEng,"total")

Aadd(aPergs,{  	"Imprime Total Geral?","¨Imprime Total Gral?","Print Grand Total  ?","mv_che","N",1,0,2,"C","","mv_par14","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","","S","", aHelpPor,aHelpEng,aHelpSpa})
Aadd(aPergs,{  	"Imprime            ?","¨Imprime           ?","Print              ?","mv_chf","N",1,0,1,"C","","mv_par15","So Livro","Solo Libro","Book Only","","","Livro e Termos","Libros y Actas","Book and Terms","","","So Termos","Solo Actas","Terms Only","","","","","","","","","","","","","","S",".CTR40028."})

aHelpPor	:= {} 
aHelpEng	:= {}	
aHelpSpa	:= {}

AADD(aHelpPor,"Indique se deseja imprimir documento")
AADD(aHelpPor,"fiscal em branco.")
AADD(aHelpSpa,"Informe si desea imprimir documento ")
AADD(aHelpSpa,"fiscal en blanco.")
AADD(aHelpEng,"Inform if you wish to print empty   ")
AADD(aHelpEng,"fiscal document.")
Aadd(aPergs,{  	"Imp. Doc em Branco ?","¨Imp. Doc en Blanco?","Print Empty Docum. ?","mv_chg","N",1,0,2,"C","","mv_par16","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","","S","",aHelpPor,aHelpEng,aHelpSpa})
AjustaSx1("CTR420", aPergs)

//Grupo de perguntas do relatorio Conf. Digitacao Conta/Doc.Fiscal(CTR075)
aPergs := {}    

Aadd(aPergs,{  "Data Inicial       ?","¨Fecha Inicial     ?","Initial Date       ?","mv_ch1","D",8,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","","S",".CTR07001."})
Aadd(aPergs,{  "Data Final         ?","¨Fecha Final       ?","Final Date         ?","mv_ch2","D",8,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","","S",".CTR07002."})                       
Aadd(aPergs,{  "Lote Inicial       ?","¨De Lote           ?","Initial Lot        ?","mv_ch3","C",6,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","","","S",".CTR07003."})
Aadd(aPergs,{  "Lote Final         ?","¨A Lote            ?","Final Lote         ?","mv_ch4","C",6,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","","","S",".CTR07004."})
Aadd(aPergs,{  "Documento Inicial  ?","¨De Documento      ?","Initial Document   ?","mv_ch5","C",6,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","","","S",".CTR07005."})
Aadd(aPergs,{  "Documento Final    ?","¨A Documento       ?","Final Document     ?","mv_ch6","C",6,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","","","S",".CTR07006."})
Aadd(aPergs,{  "Moeda              ?","¨Moneda            ?","Currency           ?","mv_ch7","C",2,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","CTO","","S",".CTR07007."})                    
Aadd(aPergs,{  "Imprime Lancamento ?","¨Imprime Asiento   ?","Print Acc.Entry    ?","mv_ch8","C",1,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","SLD","","S",".CTR07011."})                    
Aadd(aPergs,{  "Quebra Pagina Por  ?","¨Salto Pagina Por  ?","Break Page By      ?","mv_ch9","N",1,0,1,"C","","mv_par09","Lote","Lote","Lot","","","Documento","Documento","Document","","","Nao Quebra","No Salta","No Break","","","","","","","","","","","","","","S",".CTR07012."})
Aadd(aPergs,{  "Totaliza           ?","¨Totaliza          ?","Totalize           ?","mv_cha","N",1,0,2,"C","","mv_par10","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","","S",".CTR07013."})
Aadd(aPergs,{  "SubLote Inicial    ?","¨De SubLote        ?","Initial Sublot     ?","mv_chb","C",3,0,0,"G","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","","","S",".CTR07015."})
Aadd(aPergs,{  "SubLote Final      ?","¨A SubLote         ?","Final SubLot       ?","mv_chc","C",3,0,0,"G","","mv_par12","","","","","","","","","","","","","","","","","","","","","","","","","","","S",".CTR07016."})
Aadd(aPergs,{  	"Imp. Doc em Branco ?","¨Imp. Doc en Blanco?","Print Empty Docum. ?","mv_chd","N",1,0,2,"C","","mv_par13","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","","S",".CTR42016."})
Aadd(aPergs,{  	"Tipo Relatorio     ?","¨Tipo Informe      ?","Report Type        ?","mv_che","N",1,0,1,"C","","mv_par14","Analitico","Analitico","Detailed","","","Resumido","Resumido","Summarized","","","","","","","","","","","","","","","","","","","S",".CTR44008."})
Aadd(aPergs,{  	"Da Conta           ?","¨De Cuenta         ?","From Account       ?","mv_chf","C",nTamCta,0,0,"G","","mv_par15","","","","","","","","","","","","","","","","","","","","","","","","","CT1","003","S",".CTR40001."})
Aadd(aPergs,{  	"Ate Conta          ?","¨A  Cuenta         ?","To Account         ?","mv_chg","C",nTamCta,0,0,"G","","mv_par16","","","",Repl("Z", 20),"","","","","","","","","","","","","","","","","","","","","CT1","003","S",".CTR40002."})
Aadd(aPergs,{  	"Impr Cod Conta     ?","¨Impr Cod Cuenta   ?","Print Account Code ?","mv_chh","N",1,0,1,"C","","mv_par17","Normal","Normal","Normal","","","Reduzido","Reducido","Reduced","","","","","","","","","","","","","","","","","","","S",".CTR04019."})

AjustaSx1("CTR075",aPergs)

//Grupo de perguntas do relatorio Razao Conta/Doc.Fiscal(CTR540)
aPergs 		:= {}    

aHelpPor	:= {} 
aHelpEng	:= {}	
aHelpSpa	:= {}

Aadd(aHelpPor,"Tipo de checagem dos resultados.")			
Aadd(aHelpPor,"Checagem por data de referencia ")
Aadd(aHelpPor,"ou por periodo")

Aadd(aHelpEng,"Results mode check.")
Aadd(aHelpEng,"Check by referency date or period.")

Aadd(aHelpSpa,"Tipo de verificacion de los resultados.")
Aadd(aHelpSpa,"Verificacion por fecha de referencia")
Aadd(aHelpspa,"o periodo.")                             

Aadd(aPergs,{  "Considera          ?","¨Considera         ?","Consider           ?","mv_ch4","N",1,0,0,"C","","mv_par04","Data Referencia","Fecha Referencia","Referency Date","","","Perido","Periodo","Periodo","","","","","","","","","","","","","","","","","","","S","",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:= {} 
aHelpEng	:= {}	
aHelpSpa	:= {}
Aadd(aHelpPor,"Data do inicio do periodo.")				//Portugues
Aadd(aHelpEng,"Initial period date.")					//Ingles
Aadd(aHelpSpa,"Fecha inicio del perido.")				//Espanhol
Aadd(aPergs,{  "Periodo De         ?","¨De Periodo        ?","From Period        ?","mv_ch5","D",8,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","","","S","",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:= {} 
aHelpEng	:= {}	
aHelpSpa	:= {}
Aadd(aHelpPor,"Data final do periodo.")					//Portugues
Aadd(aHelpEng,"Final Period date.")						//Ingles
Aadd(aHelpSpa,"Fecha final del periodo.")				//Espanhol
Aadd(aPergs,{  "Periodo Ate        ?","¨Ate Periodo       ?","To Period          ?","mv_ch6","D",8,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","","","S","",aHelpPor,aHelpEng,aHelpSpa})

AjustaSx1("CTR540",aPergs)

//Cria as Perguntas do Relatorio CTBR550.
CTR550SX1()

//Grupo de perguntas do relatorio CTR085.(Relatorio SubLote/Doc.Fiscais)
aPergs := {}    

aHelpPor	:= {} 
aHelpEng	:= {}	
aHelpSpa	:= {}

Aadd(aPergs,{	"Data Inicial       ?","¨Fecha Inicial     ?","Initial Date       ?","mv_ch1","D",8,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","","","S",".CTR07001."})
Aadd(aPergs,{	"Data Final         ?","¨Fecha Final       ?","Final Date         ?","mv_ch2","D",8,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","","","S",".CTR07002."})
Aadd(aPergs,{  "Lote Inicial       ?","¨De Lote           ?","Initial Lot        ?","mv_ch3","C",6,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","","","S",".CTR07003."})
Aadd(aPergs,{  "Lote Final         ?","¨A Lote            ?","Final Lote         ?","mv_ch4","C",6,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","","","S",".CTR07004."})
Aadd(aPergs,{  "SubLote Inicial    ?","¨De SubLote        ?","Initial Sublot     ?","mv_ch5","C",3,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","","","S",".CTR07015."})
Aadd(aPergs,{  "SubLote Final      ?","¨A SubLote         ?","Final SubLot       ?","mv_ch6","C",3,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","","","S",".CTR07016."})
Aadd(aPergs,{  "Documento Inicial  ?","¨De Documento      ?","Initial Document   ?","mv_ch7","C",6,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","","","S",".CTR07005."})
Aadd(aPergs,{  "Documento Final    ?","¨A Documento       ?","Final Document     ?","mv_ch8","C",6,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","","","S",".CTR07006."})
Aadd(aPergs,{  "Moeda              ?","¨Moneda            ?","Currency           ?","mv_ch9","C",2,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","CTO","","S",".CTR07007."})                    
Aadd(aPergs,{  	"Impr Cod Conta     ?","¨Impr Cod Cuenta   ?","Print Account Code ?","mv_cha","N",1,0,1,"C","","mv_par10","Normal","Normal","Normal","","","Reduzido","Reducido","Reduced","","","","","","","","","","","","","","","","","","","S",".CTR04019."})
Aadd(aPergs,{  "Imprime Lancamento ?","¨Imprime Asiento   ?","Print Acc.Entry    ?","mv_chb","C",1,0,0,"G","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","SLW","","S",".CTR07011."})

Aadd(aHelpPor,"Informe se deseja pular pagina")			
Aadd(aHelpPor,"quando mudar o sublote. ")
Aadd(aHelpSpa,"Informe si desea saltar pagina")			
Aadd(aHelpSpa,"cuando mudar el sublote. ")
Aadd(aHelpEng,"Inform if you wish to skip page")			
Aadd(aHelpEng,"when the sublote changes. ")
Aadd(aPergs,{  "Quebra Pagina       ?","¨Salto Pagina      ?","Skip  Page         ?","mv_chc","N",1,0,1,"C","","mv_par12","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","","S",,"",aHelpPor,aHelpEng,aHelpSpa})

Aadd(aPergs,{  	"Imp. Doc em Branco ?","¨Imp. Doc en Blanco?","Print Empty Docum. ?","mv_chd","N",1,0,2,"C","","mv_par13","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","","S",".CTR42016."})

aHelpPor	:= {} 
aHelpEng	:= {}	
aHelpSpa	:= {}
Aadd(aHelpPor,"Informe se deseja imprimir o ")			
Aadd(aHelpPor,"total por lote.")
Aadd(aHelpSpa,"Informe si desea imprimir el ")			
Aadd(aHelpSpa,"total por lote.")
Aadd(aHelpEng,"Inform if you wish to print the ")			
Aadd(aHelpEng,"total by lot.")
Aadd(aPergs,{  "Totaliza Lote       ?","¨Totaliza Lote     ?","Totalize Lot       ?","mv_che","N",1,0,2,"C","","mv_par14","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","","S",,"",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:= {} 
aHelpEng	:= {}	
aHelpSpa	:= {}                
Aadd(aHelpPor,"Informe se deseja imprimir o ")			
Aadd(aHelpPor,"total por documento.")
Aadd(aHelpSpa,"Informe si desea imprimir el  ")
Aadd(aHelpSpa,"total por documento. ")
Aadd(aHelpEng,"Inform if you wish to print the ")
Aadd(aHelpEng,"total by  document.")
Aadd(aPergs,{  "Totaliza Doc.       ?","¨Totaliza Doc.     ?","Totalize Doc.      ?","mv_chf","N",1,0,2,"C","","mv_par15","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","","S",,"",aHelpPor,aHelpEng,aHelpSpa})

AjustaSx1("CTR085", aPergs)

//Eliminar as perguntas ref. filial no CTBR080
If SX1->(DbSeek("CTR08013")) .And. Subs(SX1->X1_PERGUNT,1,16)  == "Considera Filial"
	DbSelectArea("SX1")		// Caso a primeira tenha essa descricao eh o grupo antigo
	While SX1->X1_GRUPO == "CTR080" .And. SX1->X1_ORDEM >= "13" .And. SX1->X1_ORDEM <= "16"
		RecLock("SX1", .F.)
		DbDelete()
		MsUnLock()        
		SX1->(dbSkip())
	EndDo
Endif

//Cria as Perguntas do Relatorio CTBR265
CTR265SX1()

aPergs := {}
aAdd(aPergs,{  STRPOR0001,STRSPA0001,STRENG0001,;
				"mv_ch2","N",1,0,2,"C","","mv_par02","Sim","Si","Yes","","","Nao",;
				"No","No","","","","","","","","","","","","","","","","","","","","","",;
				{ 	STRPOR0002, STRPOR0003, STRPOR0004, STRPOR0005 },;
				{ 	STRSPA0002, STRSPA0003, STRSPA0004, STRSPA0005 },;
				{ 	STRENG0002, STRENG0003, STRENG0004, STRENG0005 } })
aAdd(aPergs,{  STRPOR0006,STRSPA0006,STRENG0006,;
				"mv_ch3","N",1,0,2,"C","","mv_par03","Sim","Si","Yes","","","Nao",;
				"No","No","","","","","","","","","","","","","","","","","","","","",;
				{ 	STRPOR0007, STRPOR0008, STRPOR0009 },;
				{ 	STRSPA0007, STRSPA0008, STRSPA0009 },;
				{ 	STRENG0007, STRENG0008, STRENG0009 } })
AjustaSx1("CTB390", aPergs)

aPergs := {}
Aadd(aPergs,{  	"Orcamento De       ?","¨De Presupuesto    ?","From Budget        ?",;
				"MV_CH1","C",4,0,0,"G","","mv_par01","","","","    ","","","","","",;
				"","","","","","","","","","","","","","","","CV1","","S",".CTB39001."})
Aadd(aPergs,{  	"Orcamento Ate      ?","¨A  Presupuesto    ?","To   Budget        ?","MV_CH2","C",4,0,0,"G","","mv_par02","","","","ZZZZ","","","","","","","","","","","","","","","","","","","","","CV1","","S",".CTB39002."})
Aadd(aPergs,{  	"Calendario De      ?","¨De Calendario     ?","From Calendar      ?","MV_CH3","C",3,0,0,"G","","mv_par03","","","","   ","","","","","","","","","","","","","","","","","","","","","CTG","","S",".CTB39003."})
Aadd(aPergs,{  	"Calendario Ate     ?","¨A  Calendario     ?","To   Calendar      ?","MV_CH4","C",3,0,0,"G","","mv_par04","","","","ZZZ","","","","","","","","","","","","","","","","","","","","","CTG","","S",".CTB39004."})
Aadd(aPergs,{  	"Moeda de           ?","¨De Moneda         ?","From Current       ?","MV_CH5","C",2,0,0,"G","","mv_par05","","","","  ","","","","","","","","","","","","","","","","","","","","","CTO","","S",".CTB39005."})
Aadd(aPergs,{  	"Moeda Ate          ?","¨A  Moneda         ?","To   Current       ?","MV_CH6","C",2,0,0,"G","","mv_par06","","","","ZZ","","","","","","","","","","","","","","","","","","","","","CTO","","S",".CTB39006."})
Aadd(aPergs,{  	"Revisao De         ?","¨De Revision       ?","From Revision      ?","MV_CH7","C",3,0,0,"G","","mv_par07","","","","    ","","","","","","","","","","","","","","","","","","","","","","","S",".CTB39007."})
Aadd(aPergs,{  	"Revisao Ate        ?","¨A  Revision       ?","To   Revision      ?","MV_CH8","C",3,0,0,"G","","mv_par08","","","","ZZZZ","","","","","","","","","","","","","","","","","","","","","","","S",".CTB39008."})
Aadd(aPergs,{  	"Filtra Por         ?","¨Filtra Por        ?","Filter By          ?","MV_CH9","N",1,0,4,"C","","mv_par09","Data","Fecha","Date","","","Periodo","Periodo","Periodo","","","Ambas","Ambas","Ambas","","","Nenhum","Nenhum","Nenhum","","","","","","","","S","",".CTB39010."})
Aadd(aPergs,{  	"Periodo de         ?","¨De Periodo        ?","From Period        ?","MV_CHA","C",2,0,0,"G","","mv_par10","","","","  ","","","","","","","","","","","","","","","","","","","","","","S","",".CTB39011."})
Aadd(aPergs,{  	"Periodo Ate        ?","¨A  Periodo        ?","To   Period        ?","MV_CHB","C",2,0,0,"G","","mv_par11","","","","ZZ","","","","","","","","","","","","","","","","","","","","","","S","",".CTB39012."})
Aadd(aPergs,{  "Data Inicial        ?","¨Fecha Inicial     ?","Initial Date       ?","MV_CHC","D",8,0,0,"G","","mv_par12","","","","","","","","","","","","","","","","","","","","","","","","","","","S","",".CTB39013."})
Aadd(aPergs,{  "Data Final          ?","¨Fecha Final       ?","Final Date         ?","MV_CHD","D",8,0,0,"G","","mv_par13","","","","","","","","","","","","","","","","","","","","","","","","","","","S","",".CTB39014."})
Aadd(aPergs,{	"Filtra entidades   ?","¨Filtra entidades  ?","Filtra entidades   ?",;
				"mv_che","N",1,0,2,"C","","mv_par14","Sim","Si","Yes","","","Nao",;
				"No","No","","","","","","","","","","","","","","","","","","", "S",;
				"",;
				{ 	STRPOR0010, STRPOR0011, STRPOR0012, STRPOR0013 },;
				{ 	STRSPA0010, STRSPA0011, STRSPA0012, STRSPA0013 },;
				{ 	STRENG0010, STRENG0011, STRENG0012, STRENG0013 } })
Aadd(aPergs,{  	"Da Conta           ?","¨De Cuenta         ?","From Account       ?",;
				"mv_chF","C",nTamCta,0,0,"G","","mv_par15","","","","","","","","",;
				"","","","","","","","","","","","","","","","","CT1","003","S",".CTR18003."})
Aadd(aPergs,{  "Ate Conta          ?","¨A  Cuenta         ?","To Account         ?",;
				"mv_chG","C",nTamCta,0,0,"G","","mv_par16","","","",;
				"ZZZZZZZZZZZZZZZZZZZZ","","","","","","","","","","","","","","",;
				"","","","","","","CT1","003","S",".CTR18004."})
Aadd(aPergs,{	"Do Centro de Custo ?","¨De Centro de Costo?","From Cost Center   ?",;
				"mv_chH","C",nTamCC,0,0,"G","","mv_par17","","","","","","","","","",;
				"","","","","","","","","","","","","","","","CTT","004",, ".CTR18005."})
Aadd(aPergs,{	"Ate Centro de Custo?","¨A Centro de Costo ?","To Cost Center     ?",;
				"mv_chI","C",nTamCC,0,0,"G","","mv_par18","","","","","","","","","",;
				"","","","","","","","","","","","","","","","CTT","004",, ".CTR18006."})
Aadd(aPergs,{	"Do Item Contabil   ?","¨De Item Contable  ?","From Accounting It.?",;
				"mv_chJ","C",nTamItem,0,0,"G","","mv_par19","","","","","","","","",;
				"","","","","","","","","","","","","","","","","CTD","005",, ".CTR22003."})
Aadd(aPergs,{	"Ate o Item Contabil?","¨A Item Contable   ?","To Accounting Item ?",;
				"mv_chL","C",nTamItem,0,0,"G","","mv_par20","","","","","","","","",;
				"","","","","","","","","","","","","","","","","CTD","005",, ".CTR22004."})
Aadd(aPergs,{	"Da Classe de Valor ?","¨De Clase de Valor ?","From Value Clas    ?",;
				"mv_chM","C",nTamClVl,0,0,"G","","mv_par21","","","","","","","","",;
				"","","","","","","","","","","","","","","","","CTH","006",, ".CTR22005."})
Aadd(aPergs,{	"Ate Classe de Valor?","¨A Clase de Valor  ?","To Value Clas      ?",;
				"mv_chN","C",nTamClVl,0,0,"G","","mv_par22","","","","","","","","",;
				"","","","","","","","","","","","","","","","","CTH","006",, ".CTR22006."})
AjustaSx1("CTB391", aPergs)

aPergs	:= {	{ 	"Considera criterio ?","¨Considera criterio?","Consider criteria  ?",;
					"mv_chc","N",1,0,1,"C","","mv_par06","Plano de Contas","Plan de Cuentas","Chart Accounts","","",;
					"Lancamento","Asientos","Entries","","","","","","","","","","",;
					"","","","","","","","","",,;
				{ 	STRPOR0014, STRPOR0015, STRPOR0016, STRPOR0017, STRPOR0018 },;
				{ 	STRSPA0014, STRSPA0015, STRSPA0016, STRSPA0017, STRSPA0018 },;
				{ 	STRENG0014, STRENG0015, STRENG0016, STRENG0017, STRENG0018 } }}
AjustaSx1("CTB370", aPergs)

aPergs := { {	"Aglutina Contas Lalur?","Aglomera Cuentas Lalur?",;
				"Group Lalur Accts.?","mv_ch6","N",1,0,2,"C","",;
				"mv_par06","Sim","Si","Yes","","","Nao","No","No",;
				"","","","","","","","","","","","","","","","","","S","","",;
				{"Informe se deseja aglutinar os saldos", "das contas informadas no campo", "CT1_CTLALU"},;
				{"Informe si desea aglomerar los saldos", "de las cuentas informadas en el campo", "CT1_CTLALU"},;
				{"Inform if you wish to group the informed", "accounts balances in the field", "CT1_CTLALU"}}}

AjustaSx1("CTB998", aPergs)



//Grupo de perguntas do relatorio Relação de Sublote(CTBR080)
aPergs 	:= {}    

aHelpPor	:= {} 
aHelpEng	:= {}	
aHelpSpa	:= {}
Aadd(aHelpPor,"Informe se deseja pular pagina")			
Aadd(aHelpPor,"quando mudar o sublote. ")
Aadd(aHelpSpa,"Informe si desea saltar pagina")			
Aadd(aHelpSpa,"cuando mudar el sublote. ")
Aadd(aHelpEng,"Inform if you wish to skip page")			
Aadd(aHelpEng,"when the sublote changes. ")
Aadd(aPergs,{  "Quebra Pagina       ?","¨Salto Pagina      ?","Skip  Page         ?","mv_chC","N",1,0,0,"C","","mv_par12","Quebra Pagina","Salta Pagina","Break Page","","","Perido","Periodo","Periodo","","","","","","","","","","","","","","","","","","","S","",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:= {} 
aHelpEng	:= {}	
aHelpSpa	:= {}
Aadd(aHelpPor,"Informe se deseja imprimir o ")			
Aadd(aHelpPor,"total por documento.")
Aadd(aHelpSpa,"Informe si desea imprimir el  ")
Aadd(aHelpSpa,"total por documento. ")
Aadd(aHelpEng,"Inform if you wish to print the ")
Aadd(aHelpEng,"total by  document.")
Aadd(aPergs,{  "Totaliza Doc.       ?","¨Totaliza Doc.     ?","Totalize Doc.      ?","mv_chD","N",1,0,0,"C","","mv_par13","Sim","Si","Yes","","","Não","No","No","","","","","","","","","","","","","","","","","","","S","",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:= {} 
aHelpEng	:= {}	
aHelpSpa	:= {}
Aadd(aHelpPor,"Informe se deseja imprimir o ")			
Aadd(aHelpPor,"total por lote.")
Aadd(aHelpSpa,"Informe si desea imprimir el ")			
Aadd(aHelpSpa,"total por lote.")
Aadd(aHelpEng,"Inform if you wish to print the ")			
Aadd(aHelpEng,"total by lot.")
Aadd(aPergs,{  "Totaliza Lote       ?","¨Totaliza Lote     ?","Totalize Lot       ?","mv_chE","N",1,0,0,"C","","mv_par14","Sim","Si","Yes","","","Não","No","No","","","","","","","","","","","","","","","","","","","S","",aHelpPor,aHelpEng,aHelpSpa})

aHelpPor	:= {} 
aHelpEng	:= {}	
aHelpSpa	:= {}
Aadd(aHelpPor,"Informe se deseja imprimir o ")			
Aadd(aHelpPor,"total por sublote.")
Aadd(aHelpSpa,"Informe si desea imprimir el ")			
Aadd(aHelpSpa,"total por sublote.")
Aadd(aHelpEng,"Inform if you wish to print the ")			
Aadd(aHelpEng,"total by sublot.")
Aadd(aPergs,{ "Totaliza Sublote        ?","¨Totaliza Sublote       ?","Totalize Sublot          ?","mv_chF","N",1,0,0,"C","","mv_par15","Sim","Si","Yes","","","Não","No","No","","","","","","","","","","","","","","","","","","","S","",aHelpPor,aHelpEng,aHelpSpa})

AjustaSx1("CTR080",aPergs)

aPergs	:= { { 	"Quanto lancamento ?","¨Cuanto al Asiento ?","How about Entry ?",;
				"mv_chs","N",1,0,1,"C","","mv_par27","Valor Moeda","Valor Moneda","Currency Value","",;
				"","Valor Corrente","Valor Corriente","Current Value","","",;
				"Todos","Todos","All","","","","","","","","","","","", "", "","","",;
				{ 	STRPOR0019, STRPOR0020, STRPOR0021, STRPOR0022, STRPOR0023,;
					STRPOR0024, STRPOR0025, STRPOR0026, STRPOR0027, STRPOR0028 },;
				{ 	STRSPA0019, STRSPA0020, STRSPA0021, STRSPA0022, STRSPA0023,;
					STRSPA0024, STRSPA0025, STRSPA0026, STRSPA0027, STRSPA0028 },;
				{ 	STRENG0019, STRENG0020, STRENG0021, STRENG0022, STRENG0023,;
					STRENG0024, STRENG0025, STRENG0026, STRENG0027, STRENG0028 } } }

AjustaSX1("CTR410", aPergs)


//Grupo de perguntas do relatorio Comparativo de Saldo por CCusto, Item ou CLVL(CTR370)

aPergs := {}  

Aadd(aPergs,{  "Data Inicial       ?","¨Fecha Inicial     ?","Initial Date       ?","mv_ch1","D",8,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPergs,{  "Data Final         ?","¨Fecha Final       ?","Final Date         ?","mv_ch2","D",8,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPergs,{  "Considera          ?","¨Considera         ?","Considera          ?","mv_ch3","N",1,0,0,"C","CTBSX1Opc('CTR240',03,04,05,2)","mv_par03","Centro de Custo","Centro de Costo","Centro de Custo","","","Item","Item","Item","","","Classe de Valor","Classe de Valor","Classe de Valor","","","","","","","","","","","","","" })
Aadd(aPergs,{  "Da Entidade        ?","¨Da Entidade       ?","Da Entidade        ?","mv_ch4","C",9,0,0,"G","","mv_par04","","","","","","","","","","","","","","","","","","","","","","","","","","" }) 
Aadd(aPergs,{  "Até Entidade       ?","¨A Entidade        ?","Até Entidade       ?","mv_ch5","C",9,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","","" })
Aadd(aPergs,{	"Imprime Entidade   ?","¨Imprime Entidade  ?","Print Entidade     ?","mv_ch6","N",1,0,0,"C","","mv_par06","Sinteticas","Sinteticas","Summarized","","","Analiticas","Analiticas","Detailed","","","Ambas","Ambas","Both","","","","","","","","","","","","",""})
Aadd(aPergs,{	"Cod. Config. Livros?","¨Cod. Config.Libros?","Books Conf. Cod    ?","mv_ch7","C",3,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","CTN",""})                    
Aadd(aPergs,{	"Consid. Variacao 0 ?","¨Considera Variac.O?","Consider O Variat. ?","mv_ch8","N",1,0,0,"C","","mv_par08","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","",""})                    
Aadd(aPergs,{	"Moeda              ?","¨Moneda            ?","Currency           ?","mv_ch9","C",2,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","CTO",""})                    
Aadd(aPergs,{	"Folha Inicial      ?","¨Pagina Inicial    ?","Initial Page       ?","mv_cha","N",3,0,0,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPergs,{	"Tipo Saldo 1       ?","¨Tipo Saldo 1      ?","Type Balance 1     ?","mv_chb","C",1,0,0,"G","","mv_par11","","","","","","","","","","","","","","","","","","","","","","","","","SLD",""})
Aadd(aPergs,{	"Tipo Saldo 2       ?","¨Tipo Saldo 2      ?","Type Balance 2     ?","mv_chc","C",1,0,0,"G","","mv_par12","","","","","","","","","","","","","","","","","","","","","","","","","SLD",""})
Aadd(aPergs,{	"Imprime ate o seg. ?","¨Imprim. hasta sig.?","Print Until Segment?","mv_chd","C",2,0,0,"G","","mv_par13","","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPergs,{	"Filtra segmento No.?","¨Filtra Segmento No?","Filter Segment Nr. ?","mv_che","C",2,0,0,"G","","mv_par14","","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPergs,{	"Conteudo Ini Segmen?","¨Conten.Ini Segment?","Segm.Init.Contents ?","mv_chf","C",20,0,0,"G","","mv_par15","","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPergs,{	"Conteudo Fim Segmen?","¨Conten.Fin Segment?","Segm.Final Contents?","mv_chg","C",20,0,0,"G","","mv_par16","","","","","","","","","","","","","","","","","","","","","","","","","",""})
Aadd(aPergs,{	"Conteudo Contido em?","¨Contenido de      ?","Enclosed In        ?","mv_chh","C",30,0,0,"G","","mv_par17","","","","","","","","","","","","","","","","","","","","","","","","","",""})
aAdd(aPergs,{  "Salta Linha Sintet.?","¨Salta Linea Sintet?","Skip Line Summary  ?","mv_chi","N",1,0,1,"C","","mv_par18","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","",""})                    
aAdd(aPergs,{  "Imprime Valor O,OO ?","¨Imprime Valor O,OO?","Print Value   O,OO ?","mv_chj","N",1,0,1,"C","","mv_par19","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","",""})                    
aAdd(aPergs,{  "Divide Por         ?","¨Divide Por        ?","Divide By          ?","mv_chk","N",1,0,1,"C","","mv_par20","Nao Aplica","No Aplica","Do not Apply","","","Cem     ","Cien    ","One Hundred","","",	"Mil     ",	"Mil    ","Thousand","","","Milhao  ","Millon ","Million ","",""})
Aadd(aPergs,{	"Imp. Cod. Entidade ?","¨Imp. Cod.Entidade ?","Print Code Entidade?","mv_chl","N",1,0,0,"C","","mv_par21","Normal","Normal","Normal","","","Reduzido","Reducido","Reduced","","","","","","","","","","","","","","","","","",""})                    
Aadd(aPergs,{	"Quebra por Grupo   ?","¨Salto por Grupo   ?","Skip  by Group     ?","mv_chm","N",1,0,0,"C","","mv_par22","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","",""})                    
AjustaSx1("CTR370", aPergs)

//Grupo de perguntas do relatorio Conferencia de Digitação(CTR070)

aPergs := {}  

aHelpPor	:= {} 
aHelpEng	:= {}	
aHelpSpa	:= {}
Aadd(aHelpPor,"Informe se deseja imprimir o complemento de histórico")			
Aadd(aHelpPor,"após a impressão do débito e após a impressão do crédito.")
Aadd(aHelpSpa,"Informe si desea imprimir el complemento del historico")			
Aadd(aHelpSpa,"después de la impresión del debito y después de la") 
Aadd(aHelpSpa," impresión del credito.")
Aadd(aHelpEng,"Inform if you wish to print the debit and the credit")			
Aadd(aHelpEng,"followed by the historic.")

Aadd(aPergs,{  "Imp.Comp.Part.Dobr?","¨Imp.Comp.Part.Dobl?","Print.D.Entry Historic?","mv_ch21","N",1,0,0,"C","","mv_par21","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","","","",aHelpPor,aHelpEng,aHelpSpa})                    
AjustaSx1("CTR070", aPergs)

aPergs := {}  
Aadd(aPergs,{	"Item ate o segmento?","¨Item hasta segment?","Item Until Segment ?",;
				"mv_chu","C",2,0,0,"G","","mv_par29","","","","","","","","","","",;
				"","","","","","","","","","","","","","","","","","","",;
				{ 	"Indique ate qual segmento da mascara do",;
					"item contabil deseja incluir no relato-",;
					"rio. Esta pergunta só sera  considerada",;
					"se a pergunta  'Cod Conf Livros ?'  for",;
					"preenchida e as perguntas abaixo, refe-",;
					"rem-se ao item contabil." },;
				{ 	"Indique  hasta cual  segmento   de   la",;
					"mascara de la item contable deseja  que",;
					"se imprima el  informe.  Esta  pregunta",;
					"solo sera considerada si  se  llena  la",;
					"pregunta '¨Cod Verif Libros?." },;
				{ 	"Indicate the item accounting mask  seg-",;
					"ment until wich yoy want the report  to",;
					"be printed. This question  'Cod  config",;
					"livros' is filled in." } })
Aadd(aPergs,{	"Filtra segmento No.?","¨Filtra Segmento No?","Filter Segment Nr. ?",;
				"mv_chv","C",2,0,0,"G","","mv_par30","","","","","","","","","","",;
				"","","","","","","","","","","","","","","","","",".CTR18015."})
Aadd(aPergs,{	"Conteudo Ini Segmen?","¨Conten.Ini Segment?","Segm.Init.Contents ?",;
				"mv_chx","C",20,0,0,"G","","mv_par31","","","","","","","","","","",;
				"","","","","","","","","","","","","","","","","",".CTR18016."})
Aadd(aPergs,{	"Conteudo Fim Segmen?","¨Conten.Fin Segment?","Segm.Final Contents?",;
				"mv_chz","C",20,0,0,"G","","mv_par32","","","","","","","","","",;
				"","","","","","","","","","","","","","","","","","",".CTR18017."})
Aadd(aPergs,{	"Conteudo Contido em?","¨Contenido de      ?","Enclosed In        ?",;
				"mv_chw","C",30,0,0,"G","","mv_par33","","","","","","","","","","",;
				"","","","","","","","","","","","","","","","","",".CTR18018."})
AjustaSx1("CTR100", aPergs)

aPergs := {}  
Aadd(aPergs,{	"Centro Custo ate o segmento?","¨Centro Costo hasta segment?","Cost Center Until Segment ?",;
				"mv_chu","C",2,0,0,"G","","mv_par29","","","","","","","","","","",;
				"","","","","","","","","","","","","","","","","","","",;
				{ 	"Indique ate qual segmento da mascara do",;
					"centro de custo deseja incluir no  rela-",;
					"torio. Esta pergunta só sera considerada",;
					"se a pergunta  'Cod Conf Livros ?'  for",;
					"preenchida e as perguntas abaixo, refe-",;
					"rem-se ao centro de custo." },;
				{ 	"Indique  hasta cual  segmento   de   la",;
					"mascara de la centrro costo deseja  que",;
					"se imprima el  informe.  Esta  pregunta",;
					"solo sera considerada si  se  llena  la",;
					"pregunta '¨Cod Verif Libros?." },;
				{ 	"Indicate the cost center  mask  segment",;
					"until wich yoy want the  report  to  be",;
					"printed.  This  question  'Cod   config",;
					"livros' is filled in." } })
Aadd(aPergs,{	"Filtra segmento No.?","¨Filtra Segmento No?","Filter Segment Nr. ?",;
				"mv_chv","C",2,0,0,"G","","mv_par30","","","","","","","","","","",;
				"","","","","","","","","","","","","","","","","",".CTR18015."})
Aadd(aPergs,{	"Conteudo Ini Segmen?","¨Conten.Ini Segment?","Segm.Init.Contents ?",;
				"mv_chx","C",20,0,0,"G","","mv_par31","","","","","","","","","","",;
				"","","","","","","","","","","","","","","","","",".CTR18016."})
Aadd(aPergs,{	"Conteudo Fim Segmen?","¨Conten.Fin Segment?","Segm.Final Contents?",;
				"mv_chz","C",20,0,0,"G","","mv_par32","","","","","","","","","",;
				"","","","","","","","","","","","","","","","","","",".CTR18017."})
Aadd(aPergs,{	"Conteudo Contido em?","¨Contenido de      ?","Enclosed In        ?",;
				"mv_chw","C",30,0,0,"G","","mv_par33","","","","","","","","","","",;
				"","","","","","","","","","","","","","","","","",".CTR18018."})
AjustaSx1("CTR180", aPergs)

aPergs := {}  
Aadd(aPergs,{	"Classe Valor ate o segmento?","¨Clase Valor hasta segment?","Value Class Until Segment ?",;
				"mv_chu","C",2,0,0,"G","","mv_par29","","","","","","","","","","",;
				"","","","","","","","","","","","","","","","","","","",;
				{ 	"Indique ate qual segmento da mascara da",;
					"classe valor deseja incluir no  relato-",;
					"rio. Esta pergunta só sera  considerada",;
					"se a pergunta  'Cod Conf Livros ?'  for",;
					"preenchida e as perguntas abaixo, refe-",;
					"rem-se a classe de valor." },;
				{ 	"Indique  hasta cual  segmento   de   la",;
					"mascara de la clase de valor deseja que",;
					"se imprima el  informe.  Esta  pregunta",;
					"solo sera considerada si  se  llena  la",;
					"pregunta '¨Cod Verif Libros?." },;
				{ 	"Indicate the value class  mask  segment",;
					"until wich yoy want the  report  to  be",;
					"printed. This  question   'Cod   config",;
					"livros' is filled in." } })
Aadd(aPergs,{	"Filtra segmento No.?","¨Filtra Segmento No?","Filter Segment Nr. ?",;
				"mv_chv","C",2,0,0,"G","","mv_par30","","","","","","","","","","",;
				"","","","","","","","","","","","","","","","","",".CTR18015."})
Aadd(aPergs,{	"Conteudo Ini Segmen?","¨Conten.Ini Segment?","Segm.Init.Contents ?",;
				"mv_chx","C",20,0,0,"G","","mv_par31","","","","","","","","","","",;
				"","","","","","","","","","","","","","","","","",".CTR18016."})
Aadd(aPergs,{	"Conteudo Fim Segmen?","¨Conten.Fin Segment?","Segm.Final Contents?",;
				"mv_chz","C",20,0,0,"G","","mv_par32","","","","","","","","","",;
				"","","","","","","","","","","","","","","","","","",".CTR18017."})
Aadd(aPergs,{	"Conteudo Contido em?","¨Contenido de      ?","Enclosed In        ?",;
				"mv_chw","C",30,0,0,"G","","mv_par33","","","","","","","","","","",;
				"","","","","","","","","","","","","","","","","",".CTR18018."})
AjustaSx1("CTR190", aPergs)

//Grupo de perguntas do relatorio Balancete Modelo 1(CTR040)

aPergs 		:= {}    

aHelpPor	:= {} 
aHelpEng	:= {}	
aHelpSpa	:= {}

Aadd(aHelpPor,"Informe se deseja imprimir os")			
Aadd(aHelpPor,"Quadros contábeis, ao final do ")
Aadd(aHelpPor,"Relatorio")

Aadd(aHelpEng,"Inform if you wish to print")
Aadd(aHelpEng,"the Statement table at the end of")
Aadd(aHelpEng,"the report.")

Aadd(aHelpSpa,"Informe se desea imprimir los")
Aadd(aHelpSpa,"cuadros contabiles, después")
Aadd(aHelpspa,"del informe.")                             

Aadd(aPergs,{"Imp Quadros Contabeis?","Imp Cuadros Contabiles?","Print Statement?","mv_chp","N",1,0,0,"C","CTBOpQuad(mv_par24==1)","mv_par24","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","",""})                    

AjustaSx1("CTR040",aPergs)   


//Grupo de perguntas do relatorio Balancete Modelo 2(CTR050)

aPergs	:= {}    

aHelpPor	:= {} 
aHelpEng	:= {}	
aHelpSpa	:= {}

Aadd(aHelpPor,"Informe se deseja imprimir os")			
Aadd(aHelpPor,"Quadros contábeis, ao final do ")
Aadd(aHelpPor,"Relatorio")

Aadd(aHelpEng,"Inform if you wish to print")
Aadd(aHelpEng,"the Statement table at the end of")
Aadd(aHelpEng,"the report.")

Aadd(aHelpSpa,"Informe se desea imprimir los")
Aadd(aHelpSpa,"cuadros contabiles, despues")
Aadd(aHelpspa,"del informe.")                             

Aadd(aPergs,{"Imp Quadros Contabeis?","Imp Cuadros Contabiles?","Print Statement Table?","mv_chp","N",1,0,0,"C","CTBOpQuad(mv_par24==1)","mv_par24","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","",""})                    

AjustaSx1("CTR050",aPergs)   


//Grupo de perguntas do relatorio Balancete Modelo 3(CTR060)

aPergs 		:= {}    

aHelpPor	:= {} 
aHelpEng	:= {}	
aHelpSpa	:= {}

Aadd(aHelpPor,"Informe se deseja imprimir os")			
Aadd(aHelpPor,"Quadros contábeis, ao final do ")
Aadd(aHelpPor,"Relatorio")

Aadd(aHelpEng,"Inform if you wish to print")
Aadd(aHelpEng,"the Statement table at the end of")
Aadd(aHelpEng,"the report.")

Aadd(aHelpSpa,"Informe se desea imprimir los")
Aadd(aHelpSpa,"cuadros contabiles, después")
Aadd(aHelpspa,"del informe.")                             

Aadd(aPergs,{"Imp Quadros Contabeis?","Imp Cuadros Contabiles?","Print Statement?","mv_ch2p","N",1,0,0,"C","CTBOpQuad(mv_par25==1)","mv_par25","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","",""})                    

AjustaSx1("CTR060",aPergs)   


//Grupo de perguntas da consulta Razao em Tela (CTC400)

aPergs := {	{ 	"Da Data            ?","¨De Fecha          ?","From Date          ?","mv_ch1","D",8,0,0,"G","","mv_par01","","","","'24/12/02'","","","","","","","","","","","","","","","","","","","","","","","",".CTR40003." },;
			{	"Ate a Data         ?","¨A  Fecha          ?","To Date            ?","mv_ch2","D",8,0,0,"G","","mv_par02","","","","'31/12/02'","","","","","","","","","","","","","","","","","","","","","","","",".CTR40004." },;
			{	"Moeda              ?","¨Moneda            ?","Currency           ?","mv_ch3","C",2,0,0,"G","","mv_par03","","","","01","","","","","","","","","","","","","","","","","","","","","CTO","","",".CTR40005." },;
			{	"Qual Tipo Saldo    ?","¨Que Tipo Saldo    ?","Which Balance Type ?","mv_ch4","C",1,0,0,"G","","mv_par04","","","","1","","","","","","","","","","","","","","","","","","","","","SLW","","",".CTR40006." },;
			{	"Cod. Config. Livros?","¨Cod. Config.Libros?","Books Conf.Code    ?","mv_ch5","C",3,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","CTN","","",".CTR40007." },;
			{	"Imprime C.C. Extra ?","¨Imprime C.C. Extra?","Print Extra C.Cent.?","mv_ch6","N",1,0,1,"C","","mv_par06","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","","",".CTR40012." },;
			{ 	"Do Centro de Custo ?","¨De Centro de Costo?","From Cost Center   ?","mv_ch7","C",9,0,0,"G","","mv_par07","","","","","","","","","","","","","","","","","","","","","","","","","CTT","004","",".CTR40013." },;
			{ 	"Ate Centro de Custo?","¨A  Centro de Costo?","To Cost Center     ?","mv_ch8","C",9,0,0,"G","","mv_par08","","","","ZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","CTT","004","",".CTR40014." },;
			{ 	"Imprime Item Contab?","¨Imprim.Item Contab?","Print Account Item ?","mv_ch9","N",1,0,1,"C","","mv_par09","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","","",".CTR40015." },;
			{	"Do Item Contabil   ?","¨De Item Contable  ?","From Accounting It.?","mv_cha","C",9,0,0,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","CTD","005","",".CTR40016." },;
			{	"Ate Item Contabil  ?","¨A  Item Contable  ?","To Accounting Item ?","mv_chb","C",9,0,0,"G","","mv_par11","","","","ZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","CTD","005","",".CTR40017." },;
			{	"Imprime Classe Vlr ?","¨Imprime Clase Vlr ?","Print Value Class  ?","mv_chc","N",1,0,1,"C","","mv_par12","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","","",".CTR40018." } }
Aadd(aPergs, {	"Da Classe de Valor ?","¨De Clase de Valor ?","From Value Class   ?","mv_chd","C",9,0,0,"G","","mv_par13","","","","","","","","","","","","","","","","","","","","","","","","","CTH","006","",".CTR40019." })
Aadd(aPergs, { 	"Ate Classe de Valor?","¨A  Clase de Valor ?","To Value Class     ?","mv_che","C",9,0,0,"G","","mv_par14","","","","ZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","CTH","006","",".CTR40020." })
Aadd(aPergs,{  	"Imp. Doc em Branco ?","¨Imp. Doc en Blanco?","Imp. Empty Doc     ?","mv_chf","N",1,0,2,"C","","mv_par15","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","S","",".CTR42016." })

AjustaSx1("CTC400", aPergs)


//Grupo de perguntas da consulta Razao por Centro de Custo em Tela (CTC440)

aPergs	:= { 	{ 	"Da Data            ?","¨De Fecha          ?","From Date          ?","mv_ch1","D",8,0,0,"G","","mv_par01","","","","'24/12/02'","","","","","","","","","","","","","","","","","","","","","","","",".CTR44003." },;
				{	"Ate a Data         ?","¨A  Fecha          ?","To Date            ?","mv_ch2","D",8,0,0,"G","","mv_par02","","","","'31/12/02'","","","","","","","","","","","","","","","","","","","","","","","",".CTR44004." },;
				{	"Moeda              ?","¨Moneda            ?","Currency           ?","mv_ch3","C",2,0,0,"G","","mv_par03","","","","01","","","","","","","","","","","","","","","","","","","","","CTO","","",".CTR44005." },;
				{	"Qual Tipo Saldo    ?","¨Que Tipo Saldo    ?","Which Balance Type ?","mv_ch4","C",1,0,0,"G","","mv_par04","","","","1","","","","","","","","","","","","","","","","","","","","","SLW","","",".CTR44006." },;
				{	"Cod. Config. Livros?","¨Cod. Config.Libros?","Books Conf.Code    ?","mv_ch5","C",3,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","CTN","","",".CTR44007." },;
				{	"Da Conta           ?","¨De Cuenta         ?","From Account       ?","mv_ch6","C",20,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","CT1","003","",".CTR44012." },;
				{	"Ate Conta          ?","¨A  Cuenta         ?","To Account         ?","mv_ch7","C",20,0,0,"G","","mv_par07","","","","ZZZZZZZZZZZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","CT1","003","",".CTR44013." },;
				{	"Imprime Item Contab?","¨Imprim.Item Contab?","Print Account Item ?","mv_ch8","N",1,0,1,"C","","mv_par08","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","","",".CTR44014." },;
				{	"Do Item Contabil   ?","¨De Item Contable  ?","From Accounting It.?","mv_ch9","C",9,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","CTD","005","",".CTR44015." },;
				{	"Ate Item Contabil  ?","¨A  Item Contable  ?","To Accounting Item ?","mv_cha","C",9,0,0,"G","","mv_par10","","","","ZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","CTD","005","",".CTR44016." },;
				{	"Imprime Classe Vlr ?","¨Imprime Clase Vlr ?","Print Value Class  ?","mv_chb","N",1,0,1,"C","","mv_par11","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","","",".CTR44017." } }
Aadd(aPergs, {	"Da Classe de Valor ?","¨De Clase de Valor ?","From Value Class   ?","mv_chc","C",9,0,0,"G","","mv_par12","","","","","","","","","","","","","","","","","","","","","","","","","CTH","006","",".CTR44018." })
Aadd(aPergs, {	"Ate Classe de Valor?","¨A  Clase de Valor ?","To Value Class     ?","mv_chd","C",9,0,0,"G","","mv_par13","","","","ZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","CTH","006","",".CTR44019." })
					
AjustaSx1("CTC440", aPergs)


//Grupo de perguntas da consulta Razao por Item em Tela (CTC480)

aPergs	:= { 	{	"Da Data            ?","¨De Fecha          ?","From Date          ?","mv_ch1","D",8,0,0,"G","","mv_par01","","","","'24/12/02'","","","","","","","","","","","","","","","","","","","","","","","",".CTR48003." },;
				{	"Ate a Data         ?","¨A  Fecha          ?","To Date            ?","mv_ch2","D",8,0,0,"G","","mv_par02","","","","'31/12/02'","","","","","","","","","","","","","","","","","","","","","","","",".CTR48004." },;
				{	"Moeda              ?","¨Moneda            ?","Currency           ?","mv_ch3","C",2,0,0,"G","","mv_par03","","","","01","","","","","","","","","","","","","","","","","","","","","CTO","","",".CTR48005." },;
				{	"Qual Tipo Saldo    ?","¨Que Tipo Saldo    ?","Which Balance Type ?","mv_ch4","C",1,0,0,"G","","mv_par04","","","","1","","","","","","","","","","","","","","","","","","","","","SLW","","",".CTR48006." },;
				{	"Cod. Config. Livros?","¨Cod. Config.Libros?","Books Conf.Code    ?","mv_ch5","C",3,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","CTN","","",".CTR48007." },;
				{	"Da Conta           ?","¨De Cuenta         ?","From Account       ?","mv_ch6","C",20,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","CT1","003","",".CTR48012." },;
				{	"Ate Conta          ?","¨A  Cuenta         ?","To Account         ?","mv_ch7","C",20,0,0,"G","","mv_par07","","","","ZZZZZZZZZZZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","CT1","003","",".CTR48013." },;
				{	"Imprime C.C. Extra ?","¨Imprime C.C. Extra?","Print Extra C.Cent.?","mv_ch8","N",1,0,1,"C","","mv_par08","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","","",".CTR48014." },;
				{	"Do Centro de Custo ?","¨De Centro de Costo?","From Cost Center   ?","mv_ch9","C",9,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","CTT","004","",".CTR48015." },;
				{	"Ate Centro de Custo?","¨A  Centro de Costo?","To Cost Center     ?","mv_cha","C",9,0,0,"G","","mv_par10","","","","ZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","CTT","004","",".CTR48016." },;
				{	"Imprime Classe Vlr ?","¨Imprime Clase Vlr ?","Print Value Class  ?","mv_chb","N",1,0,1,"C","","mv_par11","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","","",".CTR48017." },;
				{	"Da Classe de Valor ?","¨De Clase de Valor ?","From Value Class   ?","mv_chc","C",9,0,0,"G","","mv_par12","","","","","","","","","","","","","","","","","","","","","","","","","CTH","006","",".CTR48018." } }
Aadd(aPergs, {	"Ate Classe de Valor?","¨A  Clase de Valor ?","To Value Class     ?","mv_chd","C",9,0,0,"G","","mv_par13","","","","ZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","CTH","006","",".CTR48019." })

AjustaSx1("CTC480", aPergs)


//Grupo de perguntas da consulta Razao por Classe de Valor em Tela (CTC490)

aPergs := {		{	"Da Data            ?","¨De Fecha          ?","From Date          ?","mv_ch1","D",8,0,0,"G","","mv_par01","","","","'24/12/02'","","","","","","","","","","","","","","","","","","","","","","","",".CTR49003." },;
				{	"Ate a Data         ?","¨A  Fecha          ?","To Date            ?","mv_ch2","D",8,0,0,"G","","mv_par02","","","","'31/12/02'","","","","","","","","","","","","","","","","","","","","","","","",".CTR49004." },;
				{	"Moeda              ?","¨Moneda            ?","Currency           ?","mv_ch3","C",2,0,0,"G","","mv_par03","","","","01","","","","","","","","","","","","","","","","","","","","","CTO","","",".CTR49005." },;
				{	"Qual Tipo Saldo    ?","¨Que Tipo Saldo    ?","Which Balance Type ?","mv_ch4","C",1,0,0,"G","","mv_par04","","","","1","","","","","","","","","","","","","","","","","","","","","SLW","","",".CTR49006." },;
				{	"Cod. Config. Livros?","¨Cod. Config.Libros?","Books Conf.Code    ?","mv_ch5","C",3,0,0,"G","","mv_par05","","","","","","","","","","","","","","","","","","","","","","","","","CTN","","",".CTR49007." },;
				{	"Da Conta           ?","¨De Cuenta         ?","From Account       ?","mv_ch6","C",20,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","CT1","003","",".CTR49012." },;
				{	"Ate Conta          ?","¨A  Cuenta         ?","To Account         ?","mv_ch7","C",20,0,0,"G","","mv_par07","","","","ZZZZZZZZZZZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","CT1","003","",".CTR49013." },;
				{	"Imprime C.C. Extra ?","¨Imprime C.C. Extra?","Print Extra C.Cent.?","mv_ch8","N",1,0,1,"C","","mv_par08","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","","",".CTR49014." },;
				{	"Do Centro de Custo ?","¨De Centro de Costo?","From Cost Center   ?","mv_ch9","C",9,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","CTT","004","",".CTR49015." },;
				{	"Ate Centro de Custo?","¨A  Centro de Costo?","To Cost Center     ?","mv_cha","C",9,0,0,"G","","mv_par10","","","","ZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","CTT","004","",".CTR49016." },;
				{	"Imprime Item Contab?","¨Imprim.Item Contab?","Print Account Item ?","mv_chb","N",1,0,1,"C","","mv_par11","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","","","",".CTR49017." },;
				{	"Do Item Contabil   ?","¨De Item Contable  ?","From Accounting It.?","mv_chc","C",9,0,0,"G","","mv_par12","","","","","","","","","","","","","","","","","","","","","","","","","CTD","005","",".CTR49018." } }
Aadd(aPergs, {	"Ate Item Contabil  ?","¨A  Item Contable  ?","To Accounting Item ?","mv_chd","C",9,0,0,"G","","mv_par13","","","","ZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","CTD","005","",".CTR49019." })

AjustaSx1("CTC490", aPergs) 



//Grupo de perguntas do relatorio Demonstrativo de Resultados(CTR520)

aPergs 		:= {}    

aHelpPor	:= {} 
aHelpEng	:= {}	
aHelpSpa	:= {}

Aadd(aHelpPor,"Informe se deseja imprimir o")			
Aadd(aHelpPor,"saldo do periodo anterior ao ")
Aadd(aHelpPor,"solicitado")

Aadd(aHelpEng,"Inform here whether you want")
Aadd(aHelpEng,"the balance of the previous")
Aadd(aHelpEng,"period to be printed.")

Aadd(aHelpSpa,"Informe se desea imprimir el")
Aadd(aHelpSpa,"saldo del periodo anterior.")

Aadd(aPergs,{"Dem. Periodo Anterior?","Previous Period?","Dem. Periodo Anterior?","mv_ch6","N",1,0,0,"C",,"mv_par6","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","",""})                    

AjustaSx1("CTR520",aPergs)



//Grupo de perguntas do relatorio Demonstrativo de Resultados(CTR510)

aPergs 		:= {}    

aHelpPor	:= {} 
aHelpEng	:= {}	
aHelpSpa	:= {}

Aadd(aHelpPor,"Informe se deseja imprimir o")			
Aadd(aHelpPor,"saldo do periodo anterior ao ")
Aadd(aHelpPor,"solicitado")

Aadd(aHelpEng,"Inform here whether you want")
Aadd(aHelpEng,"the balance of the previous")
Aadd(aHelpEng,"period to be printed.")

Aadd(aHelpSpa,"Informe se desea imprimir el")
Aadd(aHelpSpa,"saldo del periodo anterior.")

Aadd(aPergs,{"Dem. Periodo Anterior?","Previous Period?","Dem. Periodo Anterior?","mv_ch6","N",1,0,0,"C",,"mv_par6","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","",""})                    

AjustaSx1("CTR510",aPergs) 


//Preenche o X1_F3 da rotina CTBA500 com "DIR"=> mostrar tela para escolha do arquivo
dbSelectArea("SX1")
dbSetOrder(1)
If MsSeek("CTB50003")
	Reclock("SX1",.F.)
	SX1->X1_F3	:= "DIR"		
    MsUnlock()
EndIf

RestArea(aSaveArea)

Return

/*/      	
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CtbUpdSX1A³ Autor ³ Lucimara Soares       ³ Data ³ 11.03.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualiza SX1	              	                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CtbUpdSX1A()                                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CtbUpdSX1A                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbUpdSX1A(nTamCta, nTamCC, nTamItem, nTamClVl)

Local aSaveArea	:= GetArea()
Local aHelpPor		:= {}
Local aHelpEng		:= {}
Local aHelpSpa		:= {}
Local aPergs		:= {}

//Grupo de perguntas do relatorio Balancete Conversao Moedas(CTR045)

aPergs 		:= {} 

aAdd(aPergs,{	"Data Inicial       ?", "Fecha Inicial	   ?","Initial Date		  ?","mv_ch1", "D",	8 ,	0,	0,"G", "","mv_par01", "","","","01/01/02","", "","","","","","","","","","","","","","","","","","","","",""})

aAdd(aPergs,{	"Data Final		    ?", "Fecha Final	   ?","Final Date		  ?","mv_ch2", "D",	8 ,	0,	0,"G", "","mv_par02", "","","","31/12/02","", "","","","","","","","","","","","","","","","","","","","",""})

aAdd(aPergs,{ 	"Da Conta           ?","¨De Cuenta         ?","From Account       ?","mv_ch3","C",nTamCta,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","CT1","","003" })

aAdd(aPergs,{	"Ate Conta          ?","¨A  Cuenta         ?","To Account         ?","mv_ch4","C",nTamCta,0,0,"G","","mv_par04","","","","ZZZZZZZZZZZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","CT1","","003" })
				
aAdd(aPergs,{	"Imprime Contas     ?","¨Imprime Cuentas   ?","Print Accounts     ?","mv_ch5","N",1,0,0,"C","","mv_par05","Sinteticas","Sinteticas","Summarized","","","Analiticas","Analiticas","Detailed","","","Ambas","Ambas","Both","","","","","","","","","","","","",""})

aAdd(aPergs,{	"Cod. Config. Livros?","¨Cod. Config.Libros?","Books Conf. Cod    ?","mv_ch6","C",3,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","CTN",""})                    

aAdd(aPergs,{	"Saldos Zerados     ?","¨Saldos en Cero    ?","Zeroed Balances    ?","mv_ch7","N",1,0,0,"C","","mv_par07","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","",""})                    

aAdd(aPergs,{	"Moeda Origem		?","¨Moneda Origen	   ?","Origen Currency	   ?",	"mv_ch8","C",2,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","CTO","","" })				

aAdd(aPergs,{	"Moeda Destino		?","¨Moneda Destino	   ?","Target Currency	   ?","mv_ch9","C",2,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","CTO","","" })				

aAdd(aPergs,{	"Folha Inicial      ?","¨Pagina Inicial    ?","Initial Page        ?","mv_cha","N",3,0,0,"G","","mv_par10","","","","","","","","","","","","","","","","","","","","","","","","","",""})

aAdd(aPergs,{	"Qual Tipo de Saldo ?","Que Tipo de Saldo  ?","Which Balance Type  ?","mv_chb","C",1,0,	0,"G","","mv_par11","","","","1","","","","","","","","","","","","","","","","","","","","","SLD",""})

aAdd(aPergs,{	"Quebra por Grupo Contabil  ?","¨Salto por Grupo   ?","Break by Group     ?","mv_chc","N",1,0,0,"C","","mv_par12","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","",""})                    				

aAdd(aPergs,{	"Filtra segmento No.?","¨Filtra Segmento No?","Filter Segment Nr. ?","mv_chd","C",2,0,0,"G","","mv_par13","","","","","","","","","","","","","","","","","","","","","","","","","",""})

aAdd(aPergs,{	"Conteudo Ini Segmen?","¨Conten.Ini Segment?","Segm.Init.Contents ?","mv_che","C",20,0,0,"G","","mv_par14","","","","","","","","","","","","","","","","","","","","","","","","","",""})

aAdd(aPergs,{	"Conteudo Fim Segmen?","¨Conten.Fin Segment?","Segm.Final Contents?","mv_chf","C",20,0,0,"G","","mv_par15","","","","","","","","","","","","","","","","","","","","","","","","","",""})

aAdd(aPergs,{	"Conteudo Contido em?","¨Contenido de      ?","Enclosed In        ?","mv_chg","C",30,0,0,"G","","mv_par16","","","","","","","","","","","","","","","","","","","","","","","","","",""})

aAdd(aPergs,{	"Imprime Coluna Mov ?","¨Imprime Columna Mov?","Print Mov Column  ?","mv_chh","N",1,0,1,"C","","mv_par17", "Sim", "Si", "Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","",""})

aAdd(aPergs,{	"Salta Linha Sintet.?","¨Salta Linea Sintet.?","Skip Line Summary ?","mv_chi","N",1,0,1,"C","","mv_par18", "Sim", "Si", "Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","",""})

aAdd(aPergs,{	"Imprime Valor O,OO ?","¨Imprime Valor O,OO?","Print Value   O,OO ?","mv_chj","N",1,0,1,"C","","mv_par19", "Sim", "Si", "Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","",""})

aAdd(aPergs,{	"Imprime Codigo     ?","¨Imprime Codigo    ?","Print Code         ?","mv_chl","N",1,0,1,"C","","mv_par20", "Normal", "Normal", "Normal","","", "Reduzido","Reducido","Reduced","","","","","","","","","","","","","","","","","",""})

aAdd(aPergs,{	"Divide Por         ?","¨Divide Por        ?","Divide by          ?","mv_chm","N",1,0,1,"C","","mv_par21", "Nao Aplica", "No Aplica", "Do not apply","","","Cem     ","Cien    ","One Hundred","","","Mil     ","Mil    ","Thousand","","","Milhao  ","Millon ","Million  ","","","","","","","",""})

aAdd(aPergs,{ 	"Imprimir ate o seg.?","¨Imprim. hasta sig. ?","Print Until Segment?","mv_chn","C",1,0,0,"G","","mv_par22" })
			 	
aAdd(aPergs,{ 	"Posicao Ant. L/P   ?","¨Posicao Ant. L/P   ?","P/L Last Position  ?","mv_cho","N",1,0,2,"C","","mv_par23","Sim","Si","Yes","","","Nao","No","No"})

aAdd(aPergs,{ 	"Data Lucros/Perdas ?","¨Fecha Gananc/Perdid?","Profit/Losses Date ?","mv_chp","D",8,0,0,"G","","mv_par24" })

Aadd(aPergs,{	"Imp Quadros Contabeis?","¨Imp Cuadros Contabiles?","Print Statement?","mv_chq","N",1,0,0,"C","CTBOpQuad(mv_par25==1)","mv_par25","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","",""})                    

Aadd(aPergs,{	"Considera Criterio?","¨Considera Criterio?","Consider Criter?","mv_chr","N",1,0,0,"C","","mv_par26","Diario","Diario","Daily","","","Medio","Promedio","Average","","","Mensal","Mensual","Monthly","","","Informada","Informada","Informed","","","Plano de Contas","Plan de Cuentas","Chart Accounts","","",""})                    

aAdd(aPergs,{	"Data Conversao     ?","¨Fecha Conversao  ?","Informed Date      ?","mv_chs","D",8,0,0,"G","","mv_par27","","","","","","","","","","","","","","","","","","","","","","","","","",""})

aAdd(aPergs,{	"Taxa Informada     ?","¨Tasa Informada   ?","Informed Rate      ?","mv_cht","N",6,2,0,"G","","mv_par28","","","","","","","","","","","","","","","","","","","","","","","","","",""})

AjustaSx1("CTR045",aPergs)

//Grupo de perguntas do relatorio Balancete Grafico(CTR041)

aPergs 		:= {} 

aAdd(aPergs,{	"Data Inicial       ?", "Fecha Inicial	   ?","Initial Date		  ?","mv_ch1", "D",	8 ,	0,	0,"G", "","mv_par01", "","","","01/01/02","", "","","","","","","","","","","","","","","","","","","","",""})

aAdd(aPergs,{	"Data Final		     ?", "Fecha Final	   ?","Final Date		  ?","mv_ch2", "D",	8 ,	0,	0,"G", "","mv_par02", "","","","31/12/02","", "","","","","","","","","","","","","","","","","","","","",""})

aAdd(aPergs,{ 	"Da Conta           ?","¨De Cuenta         ?","From Account       ?","mv_ch3","C",nTamCta,0,0,"G","","mv_par03","","","","","","","","","","","","","","","","","","","","","","","","","CT1","","003" })

aAdd(aPergs,{	"Ate Conta          ?","¨A  Cuenta         ?","To Account         ?","mv_ch4","C",nTamCta,0,0,"G","","mv_par04","","","","ZZZZZZZZZZZZZZZZZZZZ","","","","","","","","","","","","","","","","","","","","","CT1","","003" })
				
aAdd(aPergs,{	"Imprime Contas     ?","¨Imprime Cuentas   ?","Print Accounts     ?","mv_ch5","N",1,0,0,"C","","mv_par05","Sinteticas","Sinteticas","Summarized","","","Analiticas","Analiticas","Detailed","","","Ambas","Ambas","Both","","","","","","","","","","","","",""})

aAdd(aPergs,{	"Cod. Config. Livros?","¨Cod. Config.Libros?","Books Conf. Cod    ?","mv_ch6","C",3,0,0,"G","","mv_par06","","","","","","","","","","","","","","","","","","","","","","","","","CTN",""})                    

aAdd(aPergs,{	"Saldos Zerados     ?","¨Saldos en Cero    ?","Zeroed Balances    ?","mv_ch7","N",1,0,0,"C","","mv_par07","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","",""})                    

aAdd(aPergs,{	"Moeda     			  ?","¨Moneda 		       ?","Currency	     		?","mv_ch8","C",2,0,0,"G","","mv_par08","","","","","","","","","","","","","","","","","","","","","","","","","CTO","","" })				

aAdd(aPergs,{	"Folha Inicial      ?","¨Pagina Inicial    ?","Initial Page        ?","mv_ch9","N",3,0,0,"G","","mv_par09","","","","","","","","","","","","","","","","","","","","","","","","","",""})

aAdd(aPergs,{	"Qual Tipo de Saldo ?","Que Tipo de Saldo  ?","Which Balance Type  ?","mv_cha","C",1,0,	0,"G","","mv_par10","","","","1","","","","","","","","","","","","","","","","","","","","","SLD",""})

aAdd(aPergs,{	"Quebra por Grupo Contabil  ?","¨Salto por Grupo   ?","Break by Group     ?","mv_chb","N",1,0,0,"C","","mv_par11","Sim","Si","Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","",""})                    				

aAdd(aPergs,{	"Filtra segmento No.?","¨Filtra Segmento No?","Filter Segment Nr. ?","mv_chc","C",2,0,0,"G","","mv_par12","","","","","","","","","","","","","","","","","","","","","","","","","",""})

aAdd(aPergs,{	"Conteudo Ini Segmen?","¨Conten.Ini Segment?","Segm.Init.Contents ?","mv_chd","C",20,0,0,"G","","mv_par13","","","","","","","","","","","","","","","","","","","","","","","","","",""})

aAdd(aPergs,{	"Conteudo Fim Segmen?","¨Conten.Fin Segment?","Segm.Final Contents?","mv_che","C",20,0,0,"G","","mv_par14","","","","","","","","","","","","","","","","","","","","","","","","","",""})

aAdd(aPergs,{	"Conteudo Contido em?","¨Contenido de      ?","Enclosed In        ?","mv_chf","C",30,0,0,"G","","mv_par15","","","","","","","","","","","","","","","","","","","","","","","","","",""})

aAdd(aPergs,{	"Imprime Coluna Mov ?","¨Imprime Columna Mov?","Print Mov Column  ?","mv_chg","N",1,0,1,"C","","mv_par16", "Sim", "Si", "Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","",""})

aAdd(aPergs,{	"Salta Linha Sintet.?","¨Salta Linea Sintet.?","Skip Line Summary ?","mv_chh","N",1,0,1,"C","","mv_par17", "Sim", "Si", "Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","",""})

aAdd(aPergs,{	"Imprime Valor O,OO ?","¨Imprime Valor O,OO?","Print Value   O,OO ?","mv_chi","N",1,0,1,"C","","mv_par18", "Sim", "Si", "Yes","","","Nao","No","No","","","","","","","","","","","","","","","","","",""})

aAdd(aPergs,{	"Imprime Codigo     ?","¨Imprime Codigo    ?","Print Code         ?","mv_chj","N",1,0,1,"C","","mv_par19", "Normal", "Normal", "Normal","","", "Reduzido","Reducido","Reduced","","","","","","","","","","","","","","","","","",""})

aAdd(aPergs,{	"Divide Por         ?","¨Divide Por        ?","Divide by          ?","mv_chk","N",1,0,1,"C","","mv_par20", "Nao Aplica", "No Aplica", "Do not apply","","","Cem     ","Cien    ","One Hundred","","","Mil     ","Mil    ","Thousand","","","Milhao  ","Millon ","Million  ","","","","","","","",""})

aAdd(aPergs,{ 	"Imprimir ate o seg.?","¨Imprim. hasta sig. ?","Print Until Segment?","mv_chl","C",1,0,0,"G","","mv_par21" })
			 	
aAdd(aPergs,{ 	"Posicao Ant. L/P   ?","¨Posicao Ant. L/P   ?","P/L Last Position  ?","mv_chm","N",1,0,2,"C","","mv_par22","Sim","Si","Yes","","","Nao","No","No"})

aAdd(aPergs,{ 	"Data Lucros/Perdas ?","¨Fecha Gananc/Perdid?","Profit/Losses Date ?","mv_chn","D",8,0,0,"G","","mv_par23" })


AjustaSx1("CTR041",aPergs)
RestArea(aSaveArea)

Return
/*/      	
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CtbUpdSX3 ³ Autor ³ Simone Mie Sato       ³ Data ³ 18.12.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualiza SX3               	                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CtbUpdSX3()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CtbaUpd()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbUpdSX3

AjustaSx3("CV1_APROVA",	{ 	{ "X3_RESERV", "€À" },;  
							{ "X3_USADO", 	Repl(Chr(128), 15) } }, {}, {}, "€À" )
AjustaSx3("CTS_DESCCG",	{ 	{ "X3_RESERV", "’À" } }, {}, {}, "’À" )
AjustaSx3("CV1_ORCMTO", 	{ { "X3_VALID", "" } }, { }, { }, { || "ExistChav" $ SX3->X3_VALID } )
AjustaSx3("CV1_CALEND", 	{ { "X3_VALID", 'ExistCpo("CTG")' } }, { }, { }, { || "ExistChav" $ SX3->X3_VALID } )
AjustaSx3("CV1_MOEDA",	 	{ { "X3_VALID", 'ExistCpo("CTO")' } }, { }, { }, { || "ExistChav" $ SX3->X3_VALID } )
AjustaSx3("CV1_REVISA", 	{ { "X3_VALID", "" } }, { }, { }, { || "ExistChav" $ SX3->X3_VALID })

AjustaSx3("CTS_CT1INI", 	{ { "X3_VALID", "" } }, { }, { }, { || "ExistCpo" $ SX3->X3_VALID } )
AjustaSx3("CTS_CT1FIM", 	{ { "X3_VALID", "" } }, { }, { }, { || "ExistCpo" $ SX3->X3_VALID } )
AjustaSx3("CTS_CTTINI", 	{ { "X3_VALID", "" } }, { }, { }, { || "ExistCpo" $ SX3->X3_VALID } )
AjustaSx3("CTS_CTTFIM", 	{ { "X3_VALID", "" } }, { }, { }, { || "ExistCpo" $ SX3->X3_VALID } )
AjustaSx3("CTS_CTDINI", 	{ { "X3_VALID", "" } }, { }, { }, { || "ExistCpo" $ SX3->X3_VALID } )
AjustaSx3("CTS_CTDFIM", 	{ { "X3_VALID", "" } }, { }, { }, { || "ExistCpo" $ SX3->X3_VALID } )
AjustaSx3("CTS_CTHINI", 	{ { "X3_VALID", "" } }, { }, { }, { || "ExistCpo" $ SX3->X3_VALID } )
AjustaSx3("CTS_CTHFIM", 	{ { "X3_VALID", "" } }, { }, { }, { || "ExistCpo" $ SX3->X3_VALID } )

AjustaSx3("CTT_NORMAL", 	{ { "X3_CBOX", "0=Nenhum;1=Despesa;2=Receita" } },;
							{ { "X3_CBOXSPA", "0=Ninguno;1=Gastos;2=Ingresso" } },;
							{ { "X3_CBOXENG", "0=None;1=Expense;2=Income" } }, "Titulo")

AjustaSx3("CTT_NORMAL", 	{ { "X3_VALID", "Pertence('012')" } }, { }, { },"")

Return .T.          

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CtbUpdProc³ Autor ³ Simone Mie Sato       ³ Data ³ 14.12.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Compatibilizador de Versao	                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CtbaUpdProc()                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CtbaUpd()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbUpdProc

Local nPassos 	:= 	If((lDelSld := CT2->(FieldPos("CT2_SLBASE")) > 0), 13, 10) 
Local nTamCta	:= Len(CriaVar("CT1_CONTA"))
Local nTamCC	:= Len(CriaVar("CTT_CUSTO"))
Local nTamItem	:= Len(CriaVar("CTD_ITEM"))
Local nTamClVl	:= Len(CriavAr("CTH_CLVL"))
Local nHdl		:= nMnu := 0
Local aMenu		:= {}

ProcRegua(nPassos)

IncProc(STR0003) //"Compatibilizando o SX1 ..."

//Atualiza SX1
CtbUpdSX1(nTamCta, nTamCC, nTamItem, nTamClVl)  
//Foi necessario criar outra funcao porque estava ocorrendo Memory Overbooked
CtbUpdSX1A(nTamCta, nTamCC, nTamItem, nTamClVl)

IncProc(STR0004) //"Compatibilizando o SX3 ..."

//Atualiza SX3
CtbUpdSX3()

IncProc(STR0006) //"Compatibilizando o SX7 ..."
//Atualiza SX6
CtbUpdSX6()

//Atualiza SX7
CtbUpdSX7()

IncProc(STR0007) //"Compatibilizando o SX7 ..."

//Atualiza SXB
CtbUpdSXB()


If lAtuMnu .And. (nHdl := MsFCreate("SigaCtb.Xnu")) > 0
	IncProc(STR0017) //"Atualizando o menu [SigaCtb.Mnu] ..."
	//Atualiza Menu 
	CtbUpdMnu1(@aMenu)  

	//Atualiza Menu 
	CtbUpdMnu2(@aMenu)  

	For nMnu := 1 To Len(aMenu)
		FWrite(nHdl, aMenu[nMnu] + Chr(13) + Chr(10))
	Next
	FClose(nHdl)
Endif

IncProc("Atualizando controle acessos [SigaMat.Acs] ...")

aMenu := {}
Aadd(aMenu, "Excluir Produtos          S" )
Aadd(aMenu, "Alterar Produtos          S" )
Aadd(aMenu, "Excluir Cadastros         S" )
Aadd(aMenu, "Alterar Solicit Compras   S" )
Aadd(aMenu, "Excluir Solicit Compras   S" )
Aadd(aMenu, "Alterar Pedidos Compras   S" )
Aadd(aMenu, "Excluir Pedidos Compras   S" )
Aadd(aMenu, "Analisar Cota‡oes         S" )
Aadd(aMenu, "Relat Ficha Cadastral     S" )
Aadd(aMenu, "Relat Bancos              S" )
Aadd(aMenu, "Relacao Solicit Compras   S" )
Aadd(aMenu, "Relacao de Pedidos Compra S" )
Aadd(aMenu, "Alterar Estruturas        S" )
Aadd(aMenu, "Excluir Estruturas        S" )
Aadd(aMenu, "Alterar TES               S" )
Aadd(aMenu, "Excluir TES               S" )
Aadd(aMenu, "Inventario                S" )
Aadd(aMenu, "Fechamento Mensal         S" )
Aadd(aMenu, "Proc Diferenca Inventario S" )
Aadd(aMenu, "Alterar Pedidos de Venda  S" )
Aadd(aMenu, "Excluir Pedidos de Venda  S" )
Aadd(aMenu, "Alterar Help`s            S" )
Aadd(aMenu, "Substitui‡„o de Ttulos   S" )
Aadd(aMenu, "Inclus„o do Dados Via F3  S" )
Aadd(aMenu, "Rotina de Atendimento     S" )
Aadd(aMenu, "Proc. Troco               S" )
Aadd(aMenu, "Proc. Sangria             S" )
Aadd(aMenu, "Border“ Cheques Pr‚-Dat.  S" )
Aadd(aMenu, "Rotina de Pagamento       S" )
Aadd(aMenu, "Rotina de Recebimento     S" )
Aadd(aMenu, "Troca de Mercadorias      S" )
Aadd(aMenu, "Acesso Tabela de Precos   S" )
Aadd(aMenu, "Abortar c/ Alt-C/Ctrl-Brk S" )
Aadd(aMenu, "Retorno Tempor rio p/o DOSS" )
Aadd(aMenu, "Acesso Condicao Negociada S" )
Aadd(aMenu, "Alterar Database do Sist. S" )
Aadd(aMenu, "Alterar Empenhos de OPs.  N" )
Aadd(aMenu, "Pode Utilizar Debug       S" )
Aadd(aMenu, "Form.Pre‡os Todos N¡veis  S" )
Aadd(aMenu, "Configura Venda Rapida    S" )
Aadd(aMenu, "Abrir/Fechar Caixa        S" )
Aadd(aMenu, "Excluir Nota/Or‡. LOJA    S" )
Aadd(aMenu, "Alterar Bem Ativo Fixo    S" )
Aadd(aMenu, "Excluir Bem Ativo Fixo    S" )
Aadd(aMenu, "Incluir Bem via Copia     S" )
Aadd(aMenu, "Tx Juros Condic Negociada S" )
Aadd(aMenu, "Liberacao Venda Forcad TEFS" )
Aadd(aMenu, "Cancelamento Venda TEF    S" )
Aadd(aMenu, "Cadastra Moeda na AberturaS" )
Aadd(aMenu, "Alterar Num. da NF        S" )
Aadd(aMenu, "Emitir NF Retroativa      S" )
Aadd(aMenu, "Excluir Baixa - Receber   S" )
Aadd(aMenu, "Excluir Baixa - Pagar     S" )
Aadd(aMenu, "Incluir Tabelas           S" )
Aadd(aMenu, "Alterar Tabelas           S" )
Aadd(aMenu, "Excluir Tabelas           S" )
Aadd(aMenu, "Incluir Contratos         S" )
Aadd(aMenu, "Alterar Contratos         S" )
Aadd(aMenu, "Excluir Contratos         S" )
Aadd(aMenu, "Uso Integra‡„o SIGAEIC    S" )
Aadd(aMenu, "Incluir Emprestimo        S" )
Aadd(aMenu, "Alterar Emprestimo        S" )
Aadd(aMenu, "Excluir Emprestimo        S" )
Aadd(aMenu, "Incluir Leasing           S" )
Aadd(aMenu, "Alterar Leasing           S" )
Aadd(aMenu, "Excluir Leasing           S" )
Aadd(aMenu, "Incluir Imp.Nao Financ.   S" )
Aadd(aMenu, "Alterar Imp.Nao Financ.   S" )
Aadd(aMenu, "Excluir Imp.Nao Financ.   S" )
Aadd(aMenu, "Incluir Imp.Financiada    S" )
Aadd(aMenu, "Alterar Imp.Financiada    S" )
Aadd(aMenu, "Excluir Imp.Financiada    S" )
Aadd(aMenu, "Incluir Imp.Fin.Export.   S" )
Aadd(aMenu, "Alterar Imp.Fin.Export.   S" )
Aadd(aMenu, "Excluir Imp.Fin.Export.   S" )
Aadd(aMenu, "Incluir Contrato          S" )
Aadd(aMenu, "Alterar Contrato          S" )
Aadd(aMenu, "Excluir Contrato          S" )
Aadd(aMenu, "Lancar Taxa Libor         S" )
Aadd(aMenu, "Consolidar Empresas       S" )
Aadd(aMenu, "Incluir Cadastros         S" )
Aadd(aMenu, "Alterar Cadastros         S" )
Aadd(aMenu, "Incluir Cotacao Moedas    S" )
Aadd(aMenu, "Alterar Cotacao Moedas    S" )
Aadd(aMenu, "Excluir Cotacao Moedas    S" )
Aadd(aMenu, "Incluir Corretoras        S" )
Aadd(aMenu, "Alterar Corretoras        S" )
Aadd(aMenu, "Excluir Corretoras        S" )
Aadd(aMenu, "Incluir Imp./Exp./Cons    S" )
Aadd(aMenu, "Alterar Imp./Exp./Cons    S" )
Aadd(aMenu, "Excluir Imp./Exp./Cons    S" )
Aadd(aMenu, "Baixa Solicitacoes        N" )
Aadd(aMenu, "Visualiza Arquivo Limite  S" )
Aadd(aMenu, "Imprime  Doctos.CanceladosN" )
Aadd(aMenu, "Reativa  Doctos.CanceladosN" )
Aadd(aMenu, "Consulta Doctos.Obsoletos N" )
Aadd(aMenu, "Imprime  Doctos.Obsoletos N" )
Aadd(aMenu, "Consulta Doctos.Vencidos  N" )
Aadd(aMenu, "Imprime  Doctos.Vencidos  N" )
Aadd(aMenu, "Def. Laudo final Entrega  N" )
Aadd(aMenu, "Imprime Param Relatorios  N" )
Aadd(aMenu, "Transfere Pendencias      S" )
Aadd(aMenu, "Usa relatorio por e-mail  N" )
Aadd(aMenu, "Consulta posicao cliente  S" )
Aadd(aMenu, "Manuten. Aus Temp. Todos  N" )
Aadd(aMenu, "Manuten. Aus. Temp UsuarioN" )
Aadd(aMenu, "Altera Orcamento Aprovado N" )
Aadd(aMenu, "Revisao Orcamento AprovadoN" )

If (nHdl := MsFCreate("SigaMat.Acs")) > 0
	For nMnu := 1 To Len(aMenu)
		FWrite(nHdl, aMenu[nMnu] + Chr(13) + Chr(10))
	Next
	FClose(nHdl)
Endif

IncProc("Atualizando controle acessos [SigaMat.Aci] ...")

aMenu := {}

Aadd(aMenu, "Delete Products           Y" )
Aadd(aMenu, "Edit Products             Y" )
Aadd(aMenu, "Delete Registers          Y" )
Aadd(aMenu, "Edit Purchase RequisitionsY" )
Aadd(aMenu, "Delete Purchase Requisit  Y" )
Aadd(aMenu, "Edit Purchase Orders      Y" )
Aadd(aMenu, "Delete Purchase Orders    Y" )
Aadd(aMenu, "Analyze Quotations        Y" )
Aadd(aMenu, "File Card Report          Y" )
Aadd(aMenu, "Banks Report              Y" )
Aadd(aMenu, "Purchase Requisitions ListY" )
Aadd(aMenu, "Purchase Orders List      Y" )
Aadd(aMenu, "Edit Structures           Y" )
Aadd(aMenu, "Delete Structures         Y" )
Aadd(aMenu, "Edit TIO                  Y" )
Aadd(aMenu, "Delete TIO                Y" )
Aadd(aMenu, "Inventory                 Y" )
Aadd(aMenu, "Monthly Closing           Y" )
Aadd(aMenu, "Invent Difference Proc    Y" )
Aadd(aMenu, "Edit Sales Order          Y" )
Aadd(aMenu, "Delete Sales Order        Y" )
Aadd(aMenu, "Edit Helps                Y" )
Aadd(aMenu, "Bills Substitution        Y" )
Aadd(aMenu, "Insert Data Via F3        Y" )
Aadd(aMenu, "Attendance Routine        Y" )
Aadd(aMenu, "Proc. Cash Change         Y" )
Aadd(aMenu, "Proc. Cash Exhaust        Y" )
Aadd(aMenu, "Bordero Predated Checks   Y" )
Aadd(aMenu, "Payment Routine           Y" )
Aadd(aMenu, "Receipt Routine           Y" )
Aadd(aMenu, "Exchange of Goods         Y" )
Aadd(aMenu, "Acess Price Table         Y" )
Aadd(aMenu, "Alt-C/Ctrl-Brk to Abort   Y" )
Aadd(aMenu, "Temporary detour to DOS   Y" )
Aadd(aMenu, "Acess to Negotiated Cond  Y" )
Aadd(aMenu, "Edit System`s Database    Y" )
Aadd(aMenu, "Edit POs Allocation       N" )
Aadd(aMenu, "May use Debug             Y" )
Aadd(aMenu, "Make Prices - All Levels  Y" )
Aadd(aMenu, "Configure Speed Sale      Y" )
Aadd(aMenu, "Open/Close Cash           Y" )
Aadd(aMenu, "Delete Invoice/Ord. SHOP  Y" )
Aadd(aMenu, "Edit Fixed Assets` Good   Y" )
Aadd(aMenu, "Delete Fixed Assets` Good Y" )
Aadd(aMenu, "Delete Good via Copy      Y" )
Aadd(aMenu, "Inter.Rate of Negoti.Term Y" )
Aadd(aMenu, "Forcad TEF Sales Approval Y" )
Aadd(aMenu, "Sales Cancellation - TEF  Y" )
Aadd(aMenu, "Regist.Currency at OpeningY" )
Aadd(aMenu, "Edit Invoice Number       Y" )
Aadd(aMenu, "Issue Retroactive Invoice Y" )
Aadd(aMenu, "Delete Write-Off - Receiv Y" )
Aadd(aMenu, "Delete Write-Off - Payabl Y" )
Aadd(aMenu, "Insert Tables             Y" )
Aadd(aMenu, "Edit Tables               Y" )
Aadd(aMenu, "Delete Tables             Y" )
Aadd(aMenu, "Insert Contracts          Y" )
Aadd(aMenu, "Edit Contracts            Y" )
Aadd(aMenu, "Delete Contracts          Y" )
Aadd(aMenu, "Use SIGAEIC Integration   Y" )
Aadd(aMenu, "Insert Loan               Y" )
Aadd(aMenu, "Edit Loan                 Y" )
Aadd(aMenu, "Delete Loan               Y" )
Aadd(aMenu, "Insert Leasing            Y" )
Aadd(aMenu, "Edit Leasing              Y" )
Aadd(aMenu, "Delete Leasing            Y" )
Aadd(aMenu, "Insert Imp.Not Financed   Y" )
Aadd(aMenu, "Edit Imp.Not Financed     Y" )
Aadd(aMenu, "Delete Imp.Not Financed   Y" )
Aadd(aMenu, "Insert Imp.Financed       Y" )
Aadd(aMenu, "Edit Imp.Financed         Y" )
Aadd(aMenu, "Delete Imp.Financed       Y" )
Aadd(aMenu, "Insert Imp.Fin.Export     Y" )
Aadd(aMenu, "Edit Imp.Fin.Export       Y" )
Aadd(aMenu, "Delete Imp.Fin.Export     Y" )
Aadd(aMenu, "Insert Contract           Y" )
Aadd(aMenu, "Edit Contract             Y" )
Aadd(aMenu, "Delete Contract           Y" )
Aadd(aMenu, "Entry LIBOR               Y" )
Aadd(aMenu, "Consolidate Companies     Y" )
Aadd(aMenu, "Insert Files              Y" )
Aadd(aMenu, "Edit Files                Y" )
Aadd(aMenu, "Insert Currency Quotation Y" )
Aadd(aMenu, "Edit Currency Quotation   Y" )
Aadd(aMenu, "Delete Currency Quotation Y" )
Aadd(aMenu, "Insert Brokers            Y" )
Aadd(aMenu, "Edit Brokers              Y" )
Aadd(aMenu, "Delete Brokers            Y" )
Aadd(aMenu, "Insert Imp./Exp./Cons     Y" )
Aadd(aMenu, "Edit Imp./Exp./Cons       Y" )
Aadd(aMenu, "Delete Imp./Exp./Cons     Y" )
Aadd(aMenu, "Write Off Requisitions    N" )
Aadd(aMenu, "View Limit File           Y" )
Aadd(aMenu, "Print Cancelled Documents N" )
Aadd(aMenu, "Re-activate Cancelled DocsN" )
Aadd(aMenu, "Search Obsolete Docs      N" )
Aadd(aMenu, "Print Obsolete Docs       N" )
Aadd(aMenu, "Search Overdue Docs       N" )
Aadd(aMenu, "Print Overdue Docs        N" )
Aadd(aMenu, "Def. Final Delivery ReportN" )
Aadd(aMenu, "Print Reports Parameters  N" )
Aadd(aMenu, "Transfer Pendings         Y" )
Aadd(aMenu, "Use report via e-mail     N" )
Aadd(aMenu, "Consulta posicao cliente  S" )
Aadd(aMenu, "Manuten. Aus Temp. Todos  N" )
Aadd(aMenu, "Manuten. Aus. Temp UsuarioN" )
Aadd(aMenu, "Alter BudGet Aproved      N" )
Aadd(aMenu, "Revision BudGet Aproved   N" )

If (nHdl := MsFCreate("SigaMat.Aci")) > 0
	For nMnu := 1 To Len(aMenu)
		FWrite(nHdl, aMenu[nMnu] + Chr(13) + Chr(10))
	Next
	FClose(nHdl)
Endif

IncProc("Atualizando controle acessos [SigaMat.Ace] ...")

aMenu := {}

aMenu := {}
Aadd(aMenu, "Borrar Productos          S" )
Aadd(aMenu, "Modificar Productos       S" )
Aadd(aMenu, "Borrar Archivos           S" )
Aadd(aMenu, "Modificar Solic.Compras   S" )
Aadd(aMenu, "Borrar    Solic.Compras   S" )
Aadd(aMenu, "Modific.Pedidos Compras   S" )
Aadd(aMenu, "Borrar  Pedidos Compras   S" )
Aadd(aMenu, "Analizar Cotizaciones     S" )
Aadd(aMenu, "Inform.Ficha de Registro  S" )
Aadd(aMenu, "Inform.Bancos             S" )
Aadd(aMenu, "Relacion Solic.Compras    S" )
Aadd(aMenu, "Relacion Pedidos Compras  S" )
Aadd(aMenu, "Modificar Estructuras     S" )
Aadd(aMenu, "Borrar    Estructuras     S" )
Aadd(aMenu, "Modificar TES             S" )
Aadd(aMenu, "Borrar    TES             S" )
Aadd(aMenu, "Inventario                S" )
Aadd(aMenu, "Cierre Mensual            S" )
Aadd(aMenu, "Proc Diferenc. Inventario S" )
Aadd(aMenu, "Modif.  Pedidos de Venta  S" )
Aadd(aMenu, "Borrar  Pedidos de Venta  S" )
Aadd(aMenu, "Modificar Help's          S" )
Aadd(aMenu, "Substitucion de Titulos   S" )
Aadd(aMenu, "Inclusion de Datos Via F3 S" )
Aadd(aMenu, "Rutina de Atencion        S" )
Aadd(aMenu, "Proc. Vuelto              S" )
Aadd(aMenu, "Proc. Sangria             S" )
Aadd(aMenu, "Bordero Cheques Diferidos S" )
Aadd(aMenu, "Rutina de Pago            S" )
Aadd(aMenu, "Rutina de Recibimiento    S" )
Aadd(aMenu, "Cambio de Mercaderias     S" )
Aadd(aMenu, "Acceso Tablas de Precios  S" )
Aadd(aMenu, "Abortar c/ Alt-C/Ctrl-Brk S" )
Aadd(aMenu, "Retorno Temporal para DOS S" )
Aadd(aMenu, "Acceso Condicion NegociadaS" )
Aadd(aMenu, "Modific.Database de Sist. S" )
Aadd(aMenu, "Modific.Reservas de OPs.  N" )
Aadd(aMenu, "Puede Utilizar Debug      S" )
Aadd(aMenu, "Form.Precios Todos NivelesS" )
Aadd(aMenu, "Configura Venta Rapida    S" )
Aadd(aMenu, "Abrir/Cerrar Caja         S" )
Aadd(aMenu, "Borrar Fact./Pers.Negocio S" )
Aadd(aMenu, "Modific.Bien Act.Inmov.   S" )
Aadd(aMenu, "Borrar  Bien Act.Inmov.   S" )
Aadd(aMenu, "Incluir Bien via Copia    S" )
Aadd(aMenu, "Ts Inter.Condic Negociada S" )
Aadd(aMenu, "Aprobac. Venta Forzada TEFS" )
Aadd(aMenu, "Anulacion Venta TEF       S" )
Aadd(aMenu, "Archiva Moneda en AperturaS" )
Aadd(aMenu, "Modific.Num. de Fact.     S" )
Aadd(aMenu, "Emitir Fact.retroactiva   S" )
Aadd(aMenu, "Borrar  Canc. - Cobrar    S" )
Aadd(aMenu, "Borrar  Canc. - Pagar     S" )
Aadd(aMenu, "Incluir Tablas            S" )
Aadd(aMenu, "Modific.Tablas            S" )
Aadd(aMenu, "Borrar  Tablas            S" )
Aadd(aMenu, "Incluir Contratos         S" )
Aadd(aMenu, "Modific.Contratos         S" )
Aadd(aMenu, "Borrar  Contratos         S" )
Aadd(aMenu, "Uso Integracion SIGAEIC   S" )
Aadd(aMenu, "Incluir Prestamo          S" )
Aadd(aMenu, "Modific.Prestamo          S" )
Aadd(aMenu, "Borrar  Prestamo          S" )
Aadd(aMenu, "Incluir Leasing           S" )
Aadd(aMenu, "Modific.Leasing           S" )
Aadd(aMenu, "Borrar  Leasing           S" )
Aadd(aMenu, "Incluir Imp.No Financ.    S" )
Aadd(aMenu, "Modific.Imp.No Financ.    S" )
Aadd(aMenu, "Borrar  Imp.No Financ.    S" )
Aadd(aMenu, "Incluir Imp.Financiada    S" )
Aadd(aMenu, "Modific.Imp.Financiada    S" )
Aadd(aMenu, "Borrar  Imp.Financiada    S" )
Aadd(aMenu, "Incluir Imp.Fin.Export.   S" )
Aadd(aMenu, "Modific.Imp.Fin.Export.   S" )
Aadd(aMenu, "Borrar  Imp.Fin.Export.   S" )
Aadd(aMenu, "Incluir Contrato          S" )
Aadd(aMenu, "Modific.Contrato          S" )
Aadd(aMenu, "Borrar  Contrato          S" )
Aadd(aMenu, "Registr. Tasa Libor       S" )
Aadd(aMenu, "Consolidar Empresas       S" )
Aadd(aMenu, "Incluir Archivos          S" )
Aadd(aMenu, "Modific.Archivos          S" )
Aadd(aMenu, "Incluir Cotizac.Monedas   S" )
Aadd(aMenu, "Modific.Cotizac.Monedas   S" )
Aadd(aMenu, "Borrar  Cotizac.Monedas   S" )
Aadd(aMenu, "Incluir Correctoras       S" )
Aadd(aMenu, "Modific.Correctoras       S" )
Aadd(aMenu, "Borrar  Correctoras       S" )
Aadd(aMenu, "Incluir Imp./Exp./Cons    S" )
Aadd(aMenu, "Modific.Imp./Exp./Cons    S" )
Aadd(aMenu, "Borrar  Imp./Exp./Cons    S" )
Aadd(aMenu, "Cancela solicitaciones    N" )
Aadd(aMenu, "Visualiza Archivo Limite  S" )
Aadd(aMenu, "Imprime  Doctos.Anulados  N" )
Aadd(aMenu, "Reactiva Doctos.Anulados  N" )
Aadd(aMenu, "Consulta Doctos.Obsoletos N" )
Aadd(aMenu, "Imprime  Doctos.Obsoletos N" )
Aadd(aMenu, "Consulta Doctos.Vencidos  N" )
Aadd(aMenu, "Imprime  Doctos.Vencidos  N" )
Aadd(aMenu, "Def. Laudo final Entrega  N" )
Aadd(aMenu, "Imprime Param Informes    N" )
Aadd(aMenu, "Transfiere Pendencias     S" )
Aadd(aMenu, "Usa relatorio por e-mail  N" )
Aadd(aMenu, "Consulta posicao cliente  S" )
Aadd(aMenu, "Manuten. Aus Temp. Todos  N" )
Aadd(aMenu, "Manuten. Aus. Temp UsuarioN" )
Aadd(aMenu, "Altera Orcamento Aprovado N" )
Aadd(aMenu, "Revisao Orcamento AprovadoN" )

If (nHdl := MsFCreate("SigaMat.Ace")) > 0
	For nMnu := 1 To Len(aMenu)
		FWrite(nHdl, aMenu[nMnu] + Chr(13) + Chr(10))
	Next
	FClose(nHdl)
Endif

Return

/*/      	
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CtbUpdMnu1³ Autor ³ Simone Mie Sato       ³ Data ³ 15.08.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualiza SIGACTB.XNU       	                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CtbUpdMnu1(aMenu)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CtbUpdMNU1                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbUpdMNU1(aMenu)

Local aSaveArea	:= GetArea()

Aadd(aMenu, '<ApMenu>                                                      ' )
Aadd(aMenu, '    <DocumentProperties>                                      ' )
Aadd(aMenu, '        <Module>SIGACTB</Module>                              ' )
Aadd(aMenu, '        <Version>7.10</Version>                               ' )
Aadd(aMenu, '    </DocumentProperties>                                     ' )
Aadd(aMenu, '    <Menu Status="Enable">                                    ' )
Aadd(aMenu, '        <Title lang="pt">Atualizacoes</Title>                 ' )
Aadd(aMenu, '        <Title lang="es">Actualizaciones</Title>              ' )
Aadd(aMenu, '        <Title lang="en">Updates</Title>                      ' )
Aadd(aMenu, '        <Menu Status="Enable">                                ' )
Aadd(aMenu, '            <Title lang="pt">Cadastros</Title>                ' )
Aadd(aMenu, '            <Title lang="es">Archivos</Title>                 ' )
Aadd(aMenu, '            <Title lang="en">Files</Title>                    ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Calendario Contab</Title>    ' )
Aadd(aMenu, '                <Title lang="es">Calendario Contab</Title>    ' )
Aadd(aMenu, '                <Title lang="en">Accounting Calend.</Title>   ' )
Aadd(aMenu, '                <Function>ctba010</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CTG</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Moedas Contabeis</Title>     ' )
Aadd(aMenu, '                <Title lang="es">Monedas Contables</Title>    ' )
Aadd(aMenu, '                <Title lang="en">Acctng. Currencies</Title>   ' )
Aadd(aMenu, '                <Function>ctba140</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CTO</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Moeda X Calendario</Title>   ' )
Aadd(aMenu, '                <Title lang="es">Moneda Vs Calend.</Title>    ' )
Aadd(aMenu, '                <Title lang="en">Curr. X Calendar</Title>     ' )
Aadd(aMenu, '                <Function>ctba200</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CTE</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Cambio</Title>               ' )
Aadd(aMenu, '                <Title lang="es">Cambio</Title>               ' )
Aadd(aMenu, '                <Title lang="en">Exchange</Title>             ' )
Aadd(aMenu, '                <Function>ctba150</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CTP</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Config. Contabeis</Title>    ' )
Aadd(aMenu, '                <Title lang="es">Config. Contables</Title>    ' )
Aadd(aMenu, '                <Title lang="en">Acc.configurations</Title>   ' )
Aadd(aMenu, '                <Function>ctba130</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CTM</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTO</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTR</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTP</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTS</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Plano de Contas</Title>      ' )
Aadd(aMenu, '                <Title lang="es">Plan de Cuentas</Title>      ' )
Aadd(aMenu, '                <Title lang="en">Chart Of Accounts</Title>    ' )
Aadd(aMenu, '                <Function>ctba020</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Plano Gerencial</Title>      ' )
Aadd(aMenu, '                <Title lang="es">Plan de Gestion</Title>      ' )
Aadd(aMenu, '                <Title lang="en">Managerial Plan</Title>      ' )
Aadd(aMenu, '                <Function>ctba160</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CTS</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Cadastros Custos</Title>     ' )
Aadd(aMenu, '                <Title lang="es">Archivos Costos</Title>      ' )
Aadd(aMenu, '                <Title lang="en">Costs Files</Title>          ' )
Aadd(aMenu, '                <Function>ctba180</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CTT</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTD</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Cadastro Amarracao</Title>   ' )
Aadd(aMenu, '                <Title lang="es">Archivo de Vinculo</Title>   ' )
Aadd(aMenu, '                <Title lang="en">Link File</Title>            ' )
Aadd(aMenu, '                <Function>ctba250</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CTA</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Hist Inteligente</Title>     ' )
Aadd(aMenu, '                <Title lang="es">Hist Inteligente</Title>     ' )
Aadd(aMenu, '                <Title lang="en">Intelligent Hist.</Title>    ' )
Aadd(aMenu, '                <Function>ctba070</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CT8</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Lancamento Padrao</Title>    ' )
Aadd(aMenu, '                <Title lang="es">Asiento Estandar</Title>     ' )
Aadd(aMenu, '                <Title lang="en">Standard Entry</Title>       ' )
Aadd(aMenu, '                <Function>ctba080</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CT5</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Relacionamentos</Title>      ' )
Aadd(aMenu, '                <Title lang="es">Relaciones</Title>           ' )
Aadd(aMenu, '                <Title lang="en">Relationships</Title>        ' )
Aadd(aMenu, '                <Function>ctba090</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CTL</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Rateio On-line</Title>       ' )
Aadd(aMenu, '                <Title lang="es">Prorrateo On-line</Title>    ' )
Aadd(aMenu, '                <Title lang="en">Online Prorate</Title>       ' )
Aadd(aMenu, '                <Function>ctba100</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CT9</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Rateio Externos</Title>      ' )
Aadd(aMenu, '                <Title lang="es">Prorrateo Externo</Title>    ' )
Aadd(aMenu, '                <Title lang="en">External Prorate</Title>     ' )
Aadd(aMenu, '                <Function>ctba120</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CTJ</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Rateio Off-line</Title>      ' )
Aadd(aMenu, '                <Title lang="es">Prorrateo Off-line</Title>   ' )
Aadd(aMenu, '                <Title lang="en">Offline Prorate</Title>      ' )
Aadd(aMenu, '                <Function>ctba270</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CTQ</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Roteiro Consolid.</Title>    ' )
Aadd(aMenu, '                <Title lang="es">Itinerar.consolid.</Title>   ' )
Aadd(aMenu, '                <Title lang="en">Consolid.route</Title>       ' )
Aadd(aMenu, '                <Function>ctba240</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTD</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTT</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTB</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Orcamentos</Title>           ' )
Aadd(aMenu, '                <Title lang="es">Presupuestos</Title>         ' )
Aadd(aMenu, '                <Title lang="en">Budgets</Title>              ' )
Aadd(aMenu, '                <Function>ctba390</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CV1</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Fórmulas</Title>             ' )
Aadd(aMenu, '                <Title lang="es">Formulas</Title>             ' )
Aadd(aMenu, '                <Title lang="en">Formulas</Title>             ' )
Aadd(aMenu, '                <Function>cfgx019</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>SM2</Tables>                          ' )
Aadd(aMenu, '                <Tables>SM4</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '        </Menu>                                               ' )
Aadd(aMenu, '        <Menu Status="Enable">                                ' )
Aadd(aMenu, '            <Title lang="pt">Movimentos</Title>               ' )
Aadd(aMenu, '            <Title lang="es">Movimientos</Title>              ' )
Aadd(aMenu, '            <Title lang="en">Movements</Title>                ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Lancam Contabeis</Title>     ' )
Aadd(aMenu, '                <Title lang="es">Asientos Contables</Title>   ' )
Aadd(aMenu, '                <Title lang="en">Accounting Entries</Title>   ' )
Aadd(aMenu, '                <Function>ctba101</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT2</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT5</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT6</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT8</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTF</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTD</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTE</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTC</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Lan Contab Automat</Title>   ' )
Aadd(aMenu, '                <Title lang="es">Asiento Automatico</Title>   ' )
Aadd(aMenu, '                <Title lang="en">Autom.acc. Entries</Title>   ' )
Aadd(aMenu, '                <Function>ctba102</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT2</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT5</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT6</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT8</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTF</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTD</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTE</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTC</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '        </Menu>                                               ' )
Aadd(aMenu, '    </Menu>                                                   ' )
Aadd(aMenu, '    <Menu Status="Enable">                                    ' )
Aadd(aMenu, '        <Title lang="pt">Consultas</Title>                    ' )
Aadd(aMenu, '        <Title lang="es">Consultas</Title>                    ' )
Aadd(aMenu, '        <Title lang="en">Queries</Title>                      ' )
Aadd(aMenu, '        <Menu Status="Enable">                                ' )
Aadd(aMenu, '            <Title lang="pt">Cadastros</Title>                ' )
Aadd(aMenu, '            <Title lang="es">Archivos</Title>                 ' )
Aadd(aMenu, '            <Title lang="en">Files</Title>                    ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Genericos</Title>            ' )
Aadd(aMenu, '                <Title lang="es">Genericos</Title>            ' )
Aadd(aMenu, '                <Title lang="en">Generic</Title>              ' )
Aadd(aMenu, '                <Function>lerda</Function>                    ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Rastrear Lancament</Title>   ' )
Aadd(aMenu, '                <Title lang="es">Rastrear Asiento</Title>     ' )
Aadd(aMenu, '                <Title lang="en">Track Entries</Title>        ' )
Aadd(aMenu, '                <Function>ctbc010</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CTK</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Consultar Saldos</Title>     ' )
Aadd(aMenu, '                <Title lang="es">Consultar Saldos</Title>     ' )
Aadd(aMenu, '                <Title lang="en">Search Balances</Title>      ' )
Aadd(aMenu, '                <Function>ctbc020</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTD</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT2</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Estatistica Saldos</Title>   ' )
Aadd(aMenu, '                <Title lang="es">Estadistica Saldos</Title>   ' )
Aadd(aMenu, '                <Title lang="en">Bal.Statistics</Title>       ' )
Aadd(aMenu, '                <Function>ctbc030</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTD</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT2</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Estatistica Grupos</Title>   ' )
Aadd(aMenu, '                <Title lang="es">Estadistica Grupos</Title>   ' )
Aadd(aMenu, '                <Title lang="en">Group Statistics</Title>     ' )
Aadd(aMenu, '                <Function>ctbc040</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTD</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT2</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Razao Contabil</Title>       ' )
Aadd(aMenu, '                <Title lang="es">Mayor Contable</Title>       ' )
Aadd(aMenu, '                <Title lang="en">Accounting Ledger</Title>    ' )
Aadd(aMenu, '                <Function>ctbc400</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT2</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Razao Cta/Doc.fisc</Title>   ' )
Aadd(aMenu, '                <Title lang="es">Mayor Cta/Doc.fisc</Title>   ' )
Aadd(aMenu, '                <Title lang="en">Ledger Acc/Fisc.Doc</Title>  ' )
Aadd(aMenu, '                <Function>CTBC420</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT2</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Razao Por C.custo</Title>    ' )
Aadd(aMenu, '                <Title lang="es">Mayor Por C.costo</Title>    ' )
Aadd(aMenu, '                <Title lang="en">Ledger By C.center</Title>   ' )
Aadd(aMenu, '                <Function>ctbc440</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTT</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTO</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Razao Por Item</Title>       ' )
Aadd(aMenu, '                <Title lang="es">Mayor Por Item</Title>       ' )
Aadd(aMenu, '                <Title lang="en">Ledger By Item</Title>       ' )
Aadd(aMenu, '                <Function>ctbc480</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTT</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTO</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Razao Por Cl.valor</Title>   ' )
Aadd(aMenu, '                <Title lang="es">Mayor Por Cl.valor</Title>   ' )
Aadd(aMenu, '                <Title lang="en">Ledger By Vl.class</Title>   ' )
Aadd(aMenu, '                <Function>ctbc490</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTO</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '        </Menu>                                               ' )
Aadd(aMenu, '    </Menu>                                                   ' )
Aadd(aMenu, '    <Menu Status="Enable">                                    ' )
Aadd(aMenu, '        <Title lang="pt">Relatorios</Title>                   ' )
Aadd(aMenu, '        <Title lang="es">Informes</Title>                     ' )
Aadd(aMenu, '        <Title lang="en">Reports</Title>                      ' )
Aadd(aMenu, '        <Menu Status="Enable">                                ' )
Aadd(aMenu, '            <Title lang="pt">Cadastros</Title>                ' )
Aadd(aMenu, '            <Title lang="es">Archivos</Title>                 ' )
Aadd(aMenu, '            <Title lang="en">Files</Title>                    ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Plano de Contas</Title>      ' )
Aadd(aMenu, '                <Title lang="es">Plan de Cuentas</Title>      ' )
Aadd(aMenu, '                <Title lang="en">Chart Of Accounts</Title>    ' )
Aadd(aMenu, '                <Function>ctbr010</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Centro de Custo</Title>      ' )
Aadd(aMenu, '                <Title lang="es">Centro de Costo</Title>      ' )
Aadd(aMenu, '                <Title lang="en">Cost Center</Title>          ' )
Aadd(aMenu, '                <Function>ctbr020</Function>                  ')
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CTT</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Item Contabil</Title>        ' )
Aadd(aMenu, '                <Title lang="es">Item Contable</Title>        ' )
Aadd(aMenu, '                <Title lang="en">Accounting Item</Title>      ' )
Aadd(aMenu, '                <Function>ctbr030</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CTD</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Classe de Valor</Title>      ' )
Aadd(aMenu, '                <Title lang="es">Clase de Valor</Title>       ' )
Aadd(aMenu, '                <Title lang="en">Value Class</Title>          ' )
Aadd(aMenu, '                <Function>ctbr090</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Orcamentos</Title>           ' )
Aadd(aMenu, '                <Title lang="es">Presupuesto</Title>          ' )
Aadd(aMenu, '                <Title lang="en">Budget</Title>               ' )
Aadd(aMenu, '                <Function>ctbr390</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CV1</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Historico</Title>            ' )
Aadd(aMenu, '                <Title lang="es">Historial</Title>      	   ' )
Aadd(aMenu, '                <Title lang="en">Historic</Title>             ' )
Aadd(aMenu, '                <Function>ctbr650</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CV1</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Plano Gerencial</Title>      ' )
Aadd(aMenu, '                <Title lang="es">Plan de Gestion</Title>      ' )
Aadd(aMenu, '                <Title lang="en">Managerial Plan</Title>      ' )
Aadd(aMenu, '                <Function>ctbr065</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CTS</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '        </Menu>                                               ' )
Aadd(aMenu, '        <Menu Status="Enable">                                ' )
Aadd(aMenu, '            <Title lang="pt">Operacionais</Title>             ' )
Aadd(aMenu, '            <Title lang="es">Operacionales</Title>            ' )
Aadd(aMenu, '            <Title lang="en">Operational</Title>              ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Conf. Digitacao</Title>      ' )
Aadd(aMenu, '                <Title lang="es">Verif. Digitacion</Title>    ' )
Aadd(aMenu, '                <Title lang="en">Typing Checking</Title>      ' )
Aadd(aMenu, '                <Function>ctbr070</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CT2</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Conf. Dig.doc.fisc</Title>   ' )
Aadd(aMenu, '                <Title lang="es">Verif.Dig.doc.fisc</Title>   ' )
Aadd(aMenu, '                <Title lang="en">Fisc.Doc.Typing Ck</Title>   ' )
Aadd(aMenu, '                <Function>CTBR075</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CT2</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Relacao Sublote</Title>      ' )
Aadd(aMenu, '                <Title lang="es">Relacion Sublote</Title>     ' )
Aadd(aMenu, '                <Title lang="en">Sublot Relation</Title>      ' )
Aadd(aMenu, '                <Function>ctbr080</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT2</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Rel.SubLt/Doc.Fisc</Title>   ' )
Aadd(aMenu, '                <Title lang="es">Rel.SubLt/Doc.Fisc</Title>   ' )
Aadd(aMenu, '                <Title lang="en">Sublt Rel./Fisc.Doc</Title>  ' )
Aadd(aMenu, '                <Function>ctbr085</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT2</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '        </Menu>                                               ' )
Aadd(aMenu, '        <Menu Status="Enable">                                ' )
Aadd(aMenu, '            <Title lang="pt">Balancetes</Title>               ' )
Aadd(aMenu, '            <Title lang="es">Balance Comprobac.</Title>       ' )
Aadd(aMenu, '            <Title lang="en">Trial Balances</Title>           ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Balancete Modelo 1</Title>   ' )
Aadd(aMenu, '                <Title lang="es">Bal.compr.modelo 1</Title>   ' )
Aadd(aMenu, '                <Title lang="en">Tr.Bal. Model 1</Title>      ' )
Aadd(aMenu, '                <Function>ctbr040</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Balancete Modelo2</Title>    ' )
Aadd(aMenu, '                <Title lang="es">Bal.compr.modelo 2</Title>   ' )
Aadd(aMenu, '                <Title lang="en">Tr.Bal. Model 2</Title>      ' )
Aadd(aMenu, '                <Function>ctbr050</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Balancete Modelo3</Title>    ' )
Aadd(aMenu, '                <Title lang="es">Bal.compr.modelo 3</Title>   ' )
Aadd(aMenu, '                <Title lang="en">Tr.Bal. Model 3</Title>      ' )
Aadd(aMenu, '                <Function>ctbr060</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Balancete Grafico</Title>    ' )
Aadd(aMenu, '                <Title lang="es">Bal.compr.grafico</Title>    ' )
Aadd(aMenu, '                <Title lang="en">Graphic Tr.Bal.</Title>      ' )
Aadd(aMenu, '                <Function>ctbr041</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Balancete 6 Cols.</Title>    ' )
Aadd(aMenu, '                <Title lang="es">Bal.compr.6 Cols.</Title>    ' )
Aadd(aMenu, '                <Title lang="en">Trial Bal. 6 Col.</Title>    ' )
Aadd(aMenu, '                <Function>ctbr170</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Bal. Conv. Moedas </Title>   ' )
Aadd(aMenu, '                <Title lang="es">Balance Monedas   </Title>   ' )
Aadd(aMenu, '                <Title lang="en">Tran.Bal.Currency </Title>   ' )
Aadd(aMenu, '                <Function>ctbr045</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Balancete Por Cc</Title>     ' )
Aadd(aMenu, '                <Title lang="es">Bal.compr.por Cc</Title>     ' )
Aadd(aMenu, '                <Title lang="en">Tr.bal.by C.center</Title>   ' )
Aadd(aMenu, '                <Function>ctbr200</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTO</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTT</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Balancete Por Item</Title>   ' )
Aadd(aMenu, '                <Title lang="es">Bal.compr.por Item</Title>   ' )
Aadd(aMenu, '                <Title lang="en">Trial Bal.by Item</Title>    ' )
Aadd(aMenu, '                <Function>ctbr120</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTO</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTD</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Balancete Por Clvl</Title>   ' )
Aadd(aMenu, '                <Title lang="es">Bal.compr.por Clvl</Title>   ' )
Aadd(aMenu, '                <Title lang="en">Tr.bal.by Vl.class</Title>   ' )
Aadd(aMenu, '                <Function>ctbr210</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTO</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Balanc. Cc X Cta</Title>     ' )
Aadd(aMenu, '                <Title lang="es">Balanc. Cc Vs Cta</Title>    ' )
Aadd(aMenu, '                <Title lang="en">Tr.bal. Ccentxacc.</Title>   ' )
Aadd(aMenu, '                <Function>ctbr180</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTO</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTT</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Balanc. Cc X Item</Title>    ' )
Aadd(aMenu, '                <Title lang="es">Balanc. Cc Vs Item</Title>   ' )
Aadd(aMenu, '                <Title lang="en">Tr.bal. Ccentxitem</Title>   ' )
Aadd(aMenu, '                <Function>ctbr130</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTO</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTT</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                       ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                        ' )
Aadd(aMenu, '                <Title lang="pt">Balanc. Cc X Clvl</Title>    ' )
Aadd(aMenu, '                <Title lang="es">Balanc. Cc X Clvl</Title>    ' )
Aadd(aMenu, '                <Title lang="en">Tr.Bal. CcentxClvl</Title>   ' )
Aadd(aMenu, '                <Function>ctbr320</Function>                  ' )
Aadd(aMenu, '                <Type>1</Type>                                ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                          ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTO</Tables>                          ' )
Aadd(aMenu, '                <Tables>CTT</Tables>                          ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                   ' )
Aadd(aMenu, '                <Module>34</Module>                           ' )
Aadd(aMenu, '            </MenuItem>                                         ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                          ' )
Aadd(aMenu, '                <Title lang="pt">Balanc. Item X Cta</Title>     ' )
Aadd(aMenu, '                <Title lang="es">Balanc.item Vs Cta</Title>     ' )
Aadd(aMenu, '                <Title lang="en">Tr.Bal. Itemxacc.</Title>      ' )
Aadd(aMenu, '                <Function>ctbr100</Function>                    ' )
Aadd(aMenu, '                <Type>1</Type>                                  ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                            ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                            ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                            ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                            ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                            ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                            ' )
Aadd(aMenu, '                <Tables>CTO</Tables>                            ' )
Aadd(aMenu, '                <Tables>CTD</Tables>                            ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                     ' )
Aadd(aMenu, '                <Module>34</Module>                             ' )
Aadd(aMenu, '            </MenuItem>                                         ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                          ' )
Aadd(aMenu, '                <Title lang="pt">Balanc. Item X Cc</Title>      ' )
Aadd(aMenu, '                <Title lang="es">Balanc. Item Vs Cc</Title>     ' )
Aadd(aMenu, '                <Title lang="en">Tr.Bal. ItemxCcent</Title>     ' )
Aadd(aMenu, '                <Function>ctbr330</Function>                    ' )
Aadd(aMenu, '                <Type>1</Type>                                  ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                            ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                            ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                            ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                            ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                            ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                            ' )
Aadd(aMenu, '                <Tables>CTO</Tables>                            ' )
Aadd(aMenu, '                <Tables>CTD</Tables>                            ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                     ' )
Aadd(aMenu, '                <Module>34</Module>                             ' )
Aadd(aMenu, '            </MenuItem>                                         ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                          ' )
Aadd(aMenu, '                <Title lang="pt">Balanc. Itemxclvl</Title>      ' )
Aadd(aMenu, '                <Title lang="es">Balan.item Vs Clvl</Title>     ' )
Aadd(aMenu, '                <Title lang="en">Tr.Bal. Itemxclvl</Title>      ' )
Aadd(aMenu, '                <Function>ctbr220</Function>                    ' )
Aadd(aMenu, '                <Type>1</Type>                                  ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                            ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                            ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                            ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                            ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                            ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                            ' )
Aadd(aMenu, '                <Tables>CTO</Tables>                            ' )
Aadd(aMenu, '                <Tables>CTD</Tables>                            ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                     ' )
Aadd(aMenu, '                <Module>34</Module>                             ' )
Aadd(aMenu, '            </MenuItem>                                         ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                          ' )
Aadd(aMenu, '                <Title lang="pt">Balanc. Clvl X Cta</Title>     ' )
Aadd(aMenu, '                <Title lang="es">Balanc.clvl Vs Cta</Title>     ' )
Aadd(aMenu, '                <Title lang="en">Tr.bal. Vl.clxacc.</Title>     ' )
Aadd(aMenu, '                <Function>ctbr190</Function>                    ' )
Aadd(aMenu, '                <Type>1</Type>                                  ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                            ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                            ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                            ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                            ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                            ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                            ' )
Aadd(aMenu, '                <Tables>CTO</Tables>                            ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                     ' )
Aadd(aMenu, '                <Module>34</Module>                             ' )
Aadd(aMenu, '            </MenuItem>                                         ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                          ' )
Aadd(aMenu, '                <Title lang="pt">Balanc. Clvl X Cc</Title>      ' )
Aadd(aMenu, '                <Title lang="es">Balanc. Clvl Vs Cc</Title>     ' )
Aadd(aMenu, '                <Title lang="en">Tr.Bal. VlClxCcent</Title>     ' )
Aadd(aMenu, '                <Function>ctbr340</Function>                    ' )
Aadd(aMenu, '                <Type>1</Type>                                  ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                            ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                            ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                            ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                            ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                            ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                            ' )
Aadd(aMenu, '                <Tables>CTO</Tables>                            ' )
Aadd(aMenu, '                <Tables>CTD</Tables>                            ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                     ' )
Aadd(aMenu, '                <Module>34</Module>                             ' )
Aadd(aMenu, '            </MenuItem>                                         ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                          ' )
Aadd(aMenu, '                <Title lang="pt">Balanc. Clvlxitem</Title>      ' )
Aadd(aMenu, '                <Title lang="es">Balan.clvl Vs Item</Title>     ' )
Aadd(aMenu, '                <Title lang="en">Clvl Balancexitem</Title>      ' )
Aadd(aMenu, '                <Function>ctbr230</Function>                    ' )
Aadd(aMenu, '                <Type>1</Type>                                  ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                            ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                            ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                            ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                            ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                            ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                            ' )
Aadd(aMenu, '                <Tables>CTO</Tables>                            ' )
Aadd(aMenu, '                <Tables>CTD</Tables>                            ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                     ' )
Aadd(aMenu, '                <Module>34</Module>                             ' )

RestArea(aSaveArea)

Return

/*/      	
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CtbUpdMnu2³ Autor ³ Simone Mie Sato       ³ Data ³ 15.08.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualiza SIGACTB.XNU       	                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CtbUpdMnu1(aMenu)                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CtbUpdMNU1                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbUpdMNU2(aMenu)

Local aSaveArea	:= GetArea()

Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Balanco Modelo 1</Title>    ' )
Aadd(aMenu, '                <Title lang="es">Balance Modelo 1</Title>    ' )
Aadd(aMenu, '                <Title lang="en">Balance Model 1</Title>     ' )
Aadd(aMenu, '                <Function>ctbr150</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Balanco Modelo 2</Title>    ' )
Aadd(aMenu, '                <Title lang="es">Balance Modelo 2</Title>    ' )
Aadd(aMenu, '                <Title lang="en">Balance Model 2</Title>     ' )
Aadd(aMenu, '                <Function>ctbr160</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '        </Menu>                                              ' )
Aadd(aMenu, '        <Menu Status="Enable">                               ' )
Aadd(aMenu, '            <Title lang="pt">Razoes/Diarios</Title>          ' )
Aadd(aMenu, '            <Title lang="es">Mayores/Diarios</Title>         ' )
Aadd(aMenu, '            <Title lang="en">Managerial</Title>              ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Razao Contabil</Title>      ' )
Aadd(aMenu, '                <Title lang="es">Mayor Contable</Title>      ' )
Aadd(aMenu, '                <Title lang="en">Accounting Ledger</Title>   ' )
Aadd(aMenu, '                <Function>ctbr400</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT2</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Razao Em 2 Moedas</Title>   ' )
Aadd(aMenu, '                <Title lang="es">Mayor En 2 Monedas</Title>  ' )
Aadd(aMenu, '                <Title lang="en">Ledger 2 Currenc.</Title>   ' )
Aadd(aMenu, '                <Function>ctbr410</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT2</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Razao Cta/Doc.fisc</Title>  ' )
Aadd(aMenu, '                <Title lang="es">Mayor Cta/Doc.fisc</Title>  ' )
Aadd(aMenu, '                <Title lang="en">Ledger Acc/Fisc.Doc</Title> ' )
Aadd(aMenu, '                <Function>CTBR420</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT2</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Razao Por C.custo</Title>   ' )
Aadd(aMenu, '                <Title lang="es">Mayor Por C.costo</Title>   ' )
Aadd(aMenu, '                <Title lang="en">Ledger By C.center</Title>  ' )
Aadd(aMenu, '                <Function>ctbr440</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTT</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTO</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Razao Por Item</Title>      ' )
Aadd(aMenu, '                <Title lang="es">Mayor Por Item</Title>      ' )
Aadd(aMenu, '                <Title lang="en">Ledger By Item</Title>      ' )
Aadd(aMenu, '                <Function>ctbr480</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTT</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTO</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Razao Por Cl.valor</Title>  ' )
Aadd(aMenu, '                <Title lang="es">Mayor Por Cl.valor</Title>  ' )
Aadd(aMenu, '                <Title lang="en">Ledger By Vl.class</Title>  ' )
Aadd(aMenu, '                <Function>ctbr490</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTO</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Fluxo de Contas</Title>     ' )
Aadd(aMenu, '                <Title lang="es">Flujo de Efectivo</Title>   ' )
Aadd(aMenu, '                <Title lang="en">Accounts Flow</Title> 	  ' )
Aadd(aMenu, '                <Function>ctbr550</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT2</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTO</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Diario Contabil</Title>     ' )
Aadd(aMenu, '                <Title lang="es">Diario Contable</Title>     ' )
Aadd(aMenu, '                <Title lang="en">Accounting Journal</Title>  ' )
Aadd(aMenu, '                <Function>ctbr110</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT2</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '        </Menu>                                              ' )
Aadd(aMenu, '        <Menu Status="Enable">                               ' )
Aadd(aMenu, '            <Title lang="pt">Comparativos</Title>            ' )
Aadd(aMenu, '            <Title lang="es">Comparativos</Title>            ' )
Aadd(aMenu, '            <Title lang="en">Comparative</Title>             ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Conta X 6 Filiais</Title>   ' )
Aadd(aMenu, '                <Title lang="es">Cuenta X 6 Sucurs.</Title>  ' )
Aadd(aMenu, '                <Title lang="en">Acct. X 6 Branches</Title>  ' )
Aadd(aMenu, '                <Function>ctbr250</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTO</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTD</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Conta X 6 Meses</Title>     ' )
Aadd(aMenu, '                <Title lang="es">Cuenta X 6 Meses</Title>    ' )
Aadd(aMenu, '                <Title lang="en">Acct. X 6 Months</Title>    ' )
Aadd(aMenu, '                <Function>ctbr260</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTO</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTD</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Conta X12 Meses</Title>     ' )
Aadd(aMenu, '                <Title lang="es">Cuenta X12 Meses</Title>    ' )
Aadd(aMenu, '                <Title lang="en">Acct. X12 Months</Title>    ' )
Aadd(aMenu, '                <Function>ctbr265</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTO</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTD</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Tp Saldo X Cta</Title>      ' )
Aadd(aMenu, '                <Title lang="es">Tp Saldo Vs Cta</Title>     ' )
Aadd(aMenu, '                <Title lang="en">Bal.Type X Acct.</Title>    ' )
Aadd(aMenu, '                <Function>ctbr350</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">TpSld X CC/Item/CLVL</Title>' )
Aadd(aMenu, '                <Title lang="es">TpSld Vs CC/Item/CLVL</Title>' )
Aadd(aMenu, '                <Title lang="en">Bal.Type X Acct.</Title>    ' )
Aadd(aMenu, '                <Function>ctbr370</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Cc X 6 Meses</Title>        ' )
Aadd(aMenu, '                <Title lang="es">Cc X 6 Meses</Title>        ' )
Aadd(aMenu, '                <Title lang="en">Accum.movem.c.c.</Title>    ' )
Aadd(aMenu, '                <Function>ctbr280</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTT</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTO</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Cc X Item X 6meses</Title>  ' )
Aadd(aMenu, '                <Title lang="es">Cc X Item X 6meses</Title>  ' )
Aadd(aMenu, '                <Title lang="en">CC X Item X 6 Mnts</Title>  ' )
Aadd(aMenu, '                <Function>ctbr270</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTO</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTD</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Var.sld X Cc X Cta</Title>  ' )
Aadd(aMenu, '                <Title lang="es">Var.sld X Cc X Cta</Title>  ' )
Aadd(aMenu, '                <Title lang="en">Bal.Vr. X Cc X Acc</Title>  ' )
Aadd(aMenu, '                <Function>ctbr360</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTO</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTD</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Item X 6 Cc</Title>         ' )
Aadd(aMenu, '                <Title lang="es">Item X 6 Cc</Title>         ' )
Aadd(aMenu, '                <Title lang="en">Item X 6 Cc</Title>         ' )
Aadd(aMenu, '                <Function>ctbr290</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTO</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTD</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTV</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTT</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Item X 6 Cl.valor</Title>   ' )
Aadd(aMenu, '                <Title lang="es">Item X 6 Cl.valor</Title>   ' )
Aadd(aMenu, '                <Title lang="en">Item X 6 Vl.class</Title>   ' )
Aadd(aMenu, '                <Function>ctbr300</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTO</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTD</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTV</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTT</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTX</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Cl.vlr X It X 6mes</Title>  ' )
Aadd(aMenu, '                <Title lang="es">Cl.vlr X It X 6mes</Title>  ' )
Aadd(aMenu, '                <Title lang="en">Vlcls X It X 6mnts</Title>  ' )
Aadd(aMenu, '                <Function>ctbr310</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTO</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTD</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTV</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTT</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTX</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '        </Menu>                                              ' )
Aadd(aMenu, '        <Menu Status="Enable">                               ' )
Aadd(aMenu, '            <Title lang="pt">Demonstrativos</Title>          ' )
Aadd(aMenu, '            <Title lang="es">Estados Contables</Title>       ' )
Aadd(aMenu, '            <Title lang="en">Statements</Title>              ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Demonst.variacao</Title>    ' )
Aadd(aMenu, '                <Title lang="es">Est.cont.variacion</Title>  ' )
Aadd(aMenu, '                <Title lang="en">Variation Statemen</Title>  ' )
Aadd(aMenu, '                <Function>ctbr380</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT2</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Bal. Patrimonial</Title>    ' )
Aadd(aMenu, '                <Title lang="es">Balance General</Title>     ' )
Aadd(aMenu, '                <Title lang="en">Balance Sheet</Title>       ' )
Aadd(aMenu, '                <Function>ctbr500</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTO</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Demons. Resultados</Title>  ' )
Aadd(aMenu, '                <Title lang="es">Estado Resultados</Title>   ' )
Aadd(aMenu, '                <Title lang="en">Results Statement</Title>   ' )
Aadd(aMenu, '                <Function>ctbr510</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTO</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Origens/Aplic.rec.</Title>  ' )
Aadd(aMenu, '                <Title lang="es">Origenes/Aplic.rec</Title>  ' )
Aadd(aMenu, '                <Title lang="en">Orig./Rec. Applic.</Title>  ' )
Aadd(aMenu, '                <Function>ctbr520</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTO</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Mutacoes Pat.liq.</Title>   ' )
Aadd(aMenu, '                <Title lang="es">Evolucion Pat.net.</Title>  ' )
Aadd(aMenu, '                <Title lang="en">Net Equity Mutat.</Title>   ' )
Aadd(aMenu, '                <Function>ctbr530</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTO</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Analise Vertical</Title>    ' )
Aadd(aMenu, '                <Title lang="es">Analisis Vertical</Title>   ' )
Aadd(aMenu, '                <Title lang="en">Vertical Analysis</Title>   ' )
Aadd(aMenu, '                <Function>ctbr540</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTO</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '        </Menu>                                              ' )
Aadd(aMenu, '    </Menu>                                                  ' )
Aadd(aMenu, '    <Menu Status="Enable">                                   ' )
Aadd(aMenu, '        <Title lang="pt">Miscelanea</Title>                  ' )
Aadd(aMenu, '        <Title lang="es">Miscelanea</Title>                  ' )
Aadd(aMenu, '        <Title lang="en">Miscellaneous</Title>               ' )
Aadd(aMenu, '        <Menu Status="Enable">                               ' )
Aadd(aMenu, '            <Title lang="pt">Atualizacoes</Title>            ' )
Aadd(aMenu, '            <Title lang="es">Actualizaciones</Title>         ' )
Aadd(aMenu, '            <Title lang="en">Updates</Title>                 ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Valida Pl Contas</Title>    ' )
Aadd(aMenu, '                <Title lang="es">Valida Pl Cuentas</Title>   ' )
Aadd(aMenu, '                <Title lang="en">Validate Ch.of Acc</Title>  ' )
Aadd(aMenu, '                <Function>ctba170</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Reprocessamento</Title>     ' )
Aadd(aMenu, '                <Title lang="es">Reprocesamiento</Title>     ' )
Aadd(aMenu, '                <Title lang="en">Reprocessing</Title>        ' )
Aadd(aMenu, '                <Function>ctba190</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT2</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT6</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTC</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Efetivacao</Title>          ' )
Aadd(aMenu, '                <Title lang="es">Concrecion</Title>          ' )
Aadd(aMenu, '                <Title lang="en">Accomplishment</Title>      ' )
Aadd(aMenu, '                <Function>ctba350</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT2</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT6</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTC</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Saldos Compostos</Title>    ' )
Aadd(aMenu, '                <Title lang="es">Saldos Compuestos</Title>   ' )
Aadd(aMenu, '                <Title lang="en">Compound Balances</Title>   ' )
Aadd(aMenu, '                <Function>ctba360</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT2</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT6</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTC</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTU</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTV</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTW</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTX</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTY</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Contabilizacao Txt</Title>  ' )
Aadd(aMenu, '                <Title lang="es">Contabilizac. Txt</Title>   ' )
Aadd(aMenu, '                <Title lang="en">Txt Posting</Title>         ' )
Aadd(aMenu, '                <Function>ctba500</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT2</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT5</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Rateio Off-line</Title>     ' )
Aadd(aMenu, '                <Title lang="es">Prorrateo Off-line</Title>  ' )
Aadd(aMenu, '                <Title lang="en">Offline Prorate</Title>     ' )
Aadd(aMenu, '                <Function>ctba280</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CTQ</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Atualizacao Moedas</Title>  ' )
Aadd(aMenu, '                <Title lang="es">Actualiza Monedas</Title>   ' )
Aadd(aMenu, '                <Title lang="en">Currency Updating</Title>   ' )
Aadd(aMenu, '                <Function>ctba370</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT2</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Variacao Monetaria</Title>  ' )
Aadd(aMenu, '                <Title lang="es">Variac. Monetaria</Title>   ' )
Aadd(aMenu, '                <Title lang="en">Monetary Variation</Title>  ' )
Aadd(aMenu, '                <Function>ctba380</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT2</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Translation Effect</Title>  ' )
Aadd(aMenu, '                <Title lang="es">Translation Effect</Title>  ' )
Aadd(aMenu, '                <Title lang="en">Translation Effect</Title>  ' )
Aadd(aMenu, '                <Function>ctba340</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT2</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )

Aadd(aMenu, '    </Menu>                                                  ' )
Aadd(aMenu, '    <Menu Status="Enable">                                   ' )
Aadd(aMenu, '            <Title lang="pt">Encerramentos</Title>           ' )
Aadd(aMenu, '            <Title lang="es">Cierres</Title>                 ' )
Aadd(aMenu, '            <Title lang="en">Closing</Title>                 ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Apuracao Resultado</Title>  ' )
Aadd(aMenu, '                <Title lang="es">Computo Resultado</Title>   ' )
Aadd(aMenu, '                <Title lang="en">Prof.&l. Statement</Title>  ' )
Aadd(aMenu, '                <Function>ctba210</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT2</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT6</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTC</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTD</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTT</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Encerram.exercicio</Title>  ' )
Aadd(aMenu, '                <Title lang="es">Cierre Ejercicio</Title>    ' )
Aadd(aMenu, '                <Title lang="en">Period Closing</Title>      ' )
Aadd(aMenu, '                <Function>ctba400</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT2</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT6</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTC</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTD</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTT</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Consolid. Geral</Title>     ' )
Aadd(aMenu, '                <Title lang="es">Consolid. General</Title>   ' )
Aadd(aMenu, '                <Title lang="en">General Consolid.</Title>   ' )
Aadd(aMenu, '                <Function>ctba220</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT2</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT6</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTC</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTD</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTF</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '                <MenuItem Status="Enable">                   ' )
Aadd(aMenu, '                <Title lang="pt">Consolid. Config.</Title>   ' )
Aadd(aMenu, '                <Title lang="es">Consolid. Config.</Title>   ' )
Aadd(aMenu, '                <Title lang="en">Consolid. Setup</Title>     ' )
Aadd(aMenu, '                <Function>ctba230</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT2</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT6</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTC</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTB</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTD</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTF</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTH</Tables>                         ' )
Aadd(aMenu, '                <Tables>CTI</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '                </Menu>                                      ' )
Aadd(aMenu, '                <Menu Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Outros</Title>              ' )
Aadd(aMenu, '                <Title lang="es">Otros</Title>               ' )
Aadd(aMenu, '                <Title lang="en">Other</Title>               ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Integracao Lalur</Title>    ' )
Aadd(aMenu, '                <Title lang="es">Integracion Lalur</Title>   ' )
Aadd(aMenu, '                <Title lang="en">Lalur Integration</Title>   ' )
Aadd(aMenu, '                   <Function>ctba998</Function>              ' )
Aadd(aMenu, '                   <Type>1</Type>                            ' )
Aadd(aMenu, '                   <Tables>CT1</Tables>                      ' )
Aadd(aMenu, '                   <Tables>CT7</Tables>                      ' )
Aadd(aMenu, '                   <Access>xxxxxxxxxx</Access>               ' )
Aadd(aMenu, '                   <Module>34</Module>                       ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            <MenuItem Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Conversor Sigacon</Title>   ' )
Aadd(aMenu, '                <Title lang="es">Convertid. Sigacon</Title>  ' )
Aadd(aMenu, '                <Title lang="en">Sigacon Converter</Title>   ' )
Aadd(aMenu, '                <Function>ctba999</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Tables>CT1</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT2</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT3</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT4</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT5</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT6</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT7</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT8</Tables>                         ' )
Aadd(aMenu, '                <Tables>CT9</Tables>                         ' )
Aadd(aMenu, '                <Tables>SI1</Tables>                         ' )
Aadd(aMenu, '                <Tables>SI2</Tables>                         ' )
Aadd(aMenu, '                <Tables>SI3</Tables>                         ' )
Aadd(aMenu, '                <Tables>SI4</Tables>                         ' )
Aadd(aMenu, '                <Tables>SI5</Tables>                         ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '            </MenuItem>                                      ' )
Aadd(aMenu, '            </Menu>                                          ' )
Aadd(aMenu, '                <Menu Status="Enable">                       ' )
Aadd(aMenu, '                <Title lang="pt">Arquivos</Title>            ' )
Aadd(aMenu, '                <Title lang="es">Archivos</Title>            ' )
Aadd(aMenu, '                <Title lang="en">Files</Title>               ' )
Aadd(aMenu, '                <MenuItem Status="Enable">                   ' )
Aadd(aMenu, '                <Title lang="pt">Planilha Excel</Title>      ' )
Aadd(aMenu, '                <Title lang="es">Planilla Excel</Title>      ' )
Aadd(aMenu, '                <Title lang="en">Excel Worksheet</Title>     ' )
Aadd(aMenu, '                <Function>apexcel</Function>                 ' )
Aadd(aMenu, '                <Type>1</Type>                               ' )
Aadd(aMenu, '                <Access>xxxxxxxxxx</Access>                  ' )
Aadd(aMenu, '                <Module>34</Module>                          ' )
Aadd(aMenu, '                </MenuItem>                                  ' )
Aadd(aMenu, '             </Menu>                                         ' )
Aadd(aMenu, '         </Menu>                                             ' )
Aadd(aMenu, '    </ApMenu>                                                ' )
                                                                          ' )

RestArea(aSaveArea)


Return

/*/      	
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ctr550Sx1 ³ Autor ³ Julio Cesar           ³ Data ³ 16.10.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Ajusta perguntas do SX1    	                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CTR550SX1()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CTBUPDATE                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Ctr550SX1()

Local aArea 	:= GetArea()
Local cOrdem1	:= Space(02)
Local cOrdem2 	:= Space(01)
Local nRegSX1 	:= 0

dbSelectArea("SX1")
dbSetOrder(1)
dbSeek("CTR400"+"01")
While !Eof() .And. X1_GRUPO == "CTR400"
	nRegSX1 := RecNo()                 

	If 	X1_ORDEM <> "28"
		cOrdem1 := Soma1(cOrdem1,2)	
		cOrdem2 := Soma1(cOrdem2,1)	
	
		PutSx1("CTR550",cOrdem1,X1_PERGUNT,X1_PERSPA,X1_PERENG,"mv_ch"+cOrdem2,X1_TIPO,;
	    	   X1_TAMANHO,X1_DECIMAL,X1_PRESEL,X1_GSC,X1_VALID,X1_F3,X1_GRPSXG,;
	       	   X1_PYME,X1_VAR01,X1_DEF01,X1_DEFSPA1,X1_DEFENG1,X1_CNT01,;
	       	   X1_DEF02,X1_DEFSPA2,X1_DEFENG2,;
	       	   X1_DEF03,X1_DEFSPA3,X1_DEFENG3,;
	           X1_DEF04,X1_DEFSPA4,X1_DEFENG4,;
	           X1_DEF05,X1_DEFSPA5,X1_DEFENG5,;
	           {},{},{})
	EndIf
	   
	dbGoTo(nRegSX1)	       
	dbSkip()
End

dbSeek("CTR550"+"01")
While !Eof() .And. X1_GRUPO == "CTR550"
	RecLock("SX1",.F.)
	Replace X1_HELP With ".CTR400"+AllTrim(X1_ORDEM)+"."
	MsUnlock()
	dbSkip()
End

RestArea(aArea)

Return


/*/      	
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Ctr265Sx1 ³ Autor ³ Simone Mie Sato       ³ Data ³ 30.10.02 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Ajusta perguntas do SX1 ref. o relatorio CTBR265.           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³CTR265SX1()                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CTBUPDATE                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function Ctr265SX1()

Local aArea 	:= GetArea()
Local cOrdem1	:= Space(02)
Local cOrdem2 	:= Space(01)
Local nRegSX1 	:= 0

dbSelectArea("SX1")
dbSetOrder(1)
MsSeek("CTR260"+"01")
While !Eof() .And. X1_GRUPO == "CTR260"
	nRegSX1 := RecNo()                 

	If 	X1_ORDEM < "23"
		cOrdem1 := Soma1(cOrdem1,2)	
		cOrdem2 := Soma1(cOrdem2,1)	
	
		PutSx1("CTR265",cOrdem1,X1_PERGUNT,X1_PERSPA,X1_PERENG,"mv_ch"+cOrdem2,X1_TIPO,;
	    	   X1_TAMANHO,X1_DECIMAL,X1_PRESEL,X1_GSC,X1_VALID,X1_F3,X1_GRPSXG,;
	       	   X1_PYME,X1_VAR01,X1_DEF01,X1_DEFSPA1,X1_DEFENG1,X1_CNT01,;
	       	   X1_DEF02,X1_DEFSPA2,X1_DEFENG2,;
	       	   X1_DEF03,X1_DEFSPA3,X1_DEFENG3,;
	           X1_DEF04,X1_DEFSPA4,X1_DEFENG4,;
	           X1_DEF05,X1_DEFSPA5,X1_DEFENG5,;
	           {},{},{})
	EndIf
	   
	dbGoTo(nRegSX1)	       
	dbSkip()
End

dbSeek("CTR265"+"01")
While !Eof() .And. X1_GRUPO == "CTR265"
	RecLock("SX1",.F.)
	Replace X1_HELP With ".CTR260"+AllTrim(X1_ORDEM)+"."
	MsUnlock()
	dbSkip()
End

RestArea(aArea)

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CtbUpdSX7 ³ Autor ³ Simone Mie Sato       ³ Data ³ 18.12.01 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualiza SX7               	                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CtbUpdSX7()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CtbaUpd()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbUpdSX7

Local aSaveArea	:= GetArea()
Local aCposSx7		:= {{"CT1_CONTA","001","M->CT1_CONTA","CT1_CTLALU","P","N","",0,"","S",""}}
Local nX

#DEFINE SX7CAMPO		1
#DEFINE SX7SEQUENC	2
#DEFINE SX7REGRA		3
#DEFINE SX7CDOMIN		4
#DEFINE SX7TIPO		5
#DEFINE SX7SEEK		6
#DEFINE SX7ALIAS		7
#DEFINE SX7ORDEM		8
#DEFINE SX7CHAVE		9
#DEFINE SX7PROPRI	  10	
#DEFINE SX7CONDIC	  11

// Inclusao da regra para preencher o campo CT1_CTLALU com o mesmo numero da conta,
// pois se o usuario quiser aglutinar os saldos das contas Lalur, sera utilizado o 
// campo CT1_CTLALU e nao mais o CT1_CONTA no processamento
SX3->(DbSetOrder(2))
dbSelectArea("SX7")             
For nX := 1 To Len(aCposSx7)
	If SX3->(DbSeek(aCposSx7[nX][SX7CDOMIN])) .And. ! MsSeek(aCposSx7[nx][SX7CAMPO]+aCposSx7[nx][SX7SEQUENC])
		Reclock("SX7",.T.)
		X7_CAMPO	:= aCposSx7[nX][SX7CAMPO]
		X7_SEQUENC	:= aCposSx7[nX][SX7SEQUENC]
		X7_REGRA	:= aCposSx7[nX][SX7REGRA]
		X7_CDOMIN	:= aCposSx7[nX][SX7CDOMIN]
		X7_TIPO		:= aCposSx7[nX][SX7TIPO]
		X7_SEEK		:= aCposSx7[nX][SX7SEEK]
		X7_ALIAS	:= aCposSx7[nX][SX7ALIAS]
		X7_ORDEM	:= aCposSx7[nX][SX7ORDEM]
		X7_CHAVE	:= aCposSx7[nX][SX7CHAVE]
		X7_PROPRI	:= aCposSx7[nX][SX7PROPRI]
		X7_CONDIC	:= aCposSx7[nX][SX7CONDIC]
		MsUnlock()
		
		If SX3->(DbSeek(SX7->X7_CAMPO))
			SX3->(RecLock("SX3", .F.))
			SX3->X3_TRIGGER := "S"
			SX3->(MsUnLock())
		Endif
	Endif	
Next

RestArea(aSaveArea)

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CtbUpdSXB ³ Autor ³ Simone Mie Sato       ³ Data ³ 04.02.03 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³Atualiza SXB               	                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ CtbUpdSXB()                                                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ Nenhum                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ CtbaUpd()                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ Nenhum                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function CtbUpdSXB

Local aSaveArea	:= GetArea()                                           
Local aGrava	:= {}, nGrava
Local aCpoGrava := { 	"XB_TIPO", "XB_SEQ", "XB_COLUNA", "XB_DESCRI",;
						"XB_DESCSPA", "XB_DESCENG", "XB_CONTEM" }, nCpoGrava


//CONSULTA PADRAO PARA MOSTRAR TELA PARA ESCOLHA DE UM DET. ARQUIVO;
dbSelectArea("SXB")
dbSetOrder(1)
If !MsSeek('DIR'+'1'+'01'+'RE')
	aGrava := { 	{ "1", "01", "RE", "Selecione o arquivo", "", "", "SX5" },;
						{ "2", "01", "01","" ,"" , "" ,"AdmPath()"},;
						{ "5", "01", "01", "", "", "", "AdmArq()" }}
					
	For nGrava := 1 To Len(aGrava)
		Reclock("SXB",.T.)
		SXB->XB_ALIAS := 'DIR'
		For nCpoGrava := 1 To Len(aCpoGrava)
			If Len(aGrava[nGrava]) >= nCpoGrava		// Nao precisa descrever todos os itens na matriz
				Replace &(aCpoGrava[nCpoGrava]) With aGrava[nGrava][nCpoGrava]
			Endif
		Next
	    MsUnlock()
	 Next
EndIf	

RestArea(aSaveArea)

Return
