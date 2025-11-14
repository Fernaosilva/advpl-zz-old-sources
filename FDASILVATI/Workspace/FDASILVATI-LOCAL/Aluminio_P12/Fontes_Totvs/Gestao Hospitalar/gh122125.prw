#INCLUDE "protheus.ch"
#INCLUDE "TOPCONN.CH"

/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒ-ƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥GH122125  ≥ Autor ≥ MICROSIGA             ≥ Data ≥ 11/04/07 ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒ-¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Funcao Principal                                           ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ-ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ Gestao Hospitalar                                          ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ-ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Function GH122125()

cArqEmp 					:= "SigaMat.Emp"
__cInterNet 	:= Nil

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd
Private nModulo 	:= 51 // modulo SIGAHSP

Set Dele On

lEmpenho				:= .F.
lAtuMnu					:= .F.

Processa({|| ProcATU()},"Processando [GH122125]","Aguarde , processando preparaÁ„o dos arquivos")

Return()


/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥ProcATU   ≥ Autor ≥                       ≥ Data ≥  /  /    ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Funcao de processamento da gravacao dos arquivos           ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Baseado na funcao criada por Eduardo Riera em 01/02/2002   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function ProcATU()
Local cTexto    	:= ""
Local cFile     	:= ""
Local cMask     	:= "Arquivos Texto (*.TXT) |*.txt|"
Local nRecno    	:= 0
Local nI        	:= 0
Local nX        	:= 0
Local aRecnoSM0 	:= {}
Local lOpen     	:= .F.

ProcRegua(1)
IncProc("Verificando integridade dos dicion·rios....")
If (lOpen := IIF(Alias() <> "SM0", MyOpenSm0Ex(), .T. ))

	dbSelectArea("SM0")
	dbGotop()
	While !Eof()
  		If Ascan(aRecnoSM0,{ |x| x[2] == M0_CODIGO}) == 0
			Aadd(aRecnoSM0,{Recno(),M0_CODIGO})
		EndIf			
		dbSkip()
	EndDo	

	If lOpen
		For nI := 1 To Len(aRecnoSM0)
			SM0->(dbGoto(aRecnoSM0[nI,1]))
			RpcSetType(2)
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
 		nModulo := 51 // modulo SIGAHSP
			lMsFinalAuto := .F.
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += "Empresa : "+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)

			ProcRegua(8)
			
			DbSelectArea("SX3")
	 	DbSetOrder(2)
	 	If DbSeek("GBH_PROFIS") .AND. SX3->X3_TAMANHO <> 3
	 		FS_Dados("GBH")
  		FS_Dados("GHL")
  		FS_Dados("GFD")
 	 EndIf

			Begin Transaction

			 IncProc("Analisando Dicionario de Arquivos...")
			 cTexto += GeraSX2()
			 
 			IncProc("Analisando arquivos de Ìndices. "+"Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME)
 			cTexto += GeraSIX()
						
		 	IncProc("Analisando Dicionario de Perguntas...")
			 cTexto += GeraSX1()
			 
				IncProc("Analisando Dicionario de Dados...")
		 	cTexto += GeraSX3()
			
				IncProc("Analisando Consulta Padr„o...")
 		 cTexto += GeraSXB()

			End Transaction
	 
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]")
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso("Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : "+ aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela.",{"Continuar"},2)
					cTexto += "Ocorreu um erro desconhecido durante a atualizacao da estrutura da tabela : "+aArqUpd[nx] +CHR(13)+CHR(10)
				EndIf
				dbSelectArea(aArqUpd[nx])
			Next nX		

			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit
		 EndIf
		Next nI
		
		If lOpen
			
			cTexto 				:= "Log da atualizacao " + CHR(13) + CHR(10) + cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.) + ".LOG", cTexto)
			
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
			DEFINE MSDIALOG oDlg TITLE "Atualizador [GH122125] - Atualizacao concluida." From 3,0 to 340,417 PIXEL
				@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
				oMemo:bRClicked := {||AllwaysTrue()}
				oMemo:oFont:=oFont
				DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
				DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
	
		EndIf
		
	EndIf
		
EndIf 	

Return(Nil)


/*‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥FunáÖo    ≥MyOpenSM0Ex≥ Autor ≥Sergio Silveira       ≥ Data ≥07/01/2003≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥DescriáÖo ≥ Efetua a abertura do SM0 exclusivo                         ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥ Uso      ≥ Atualizacao FIS                                            ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ*/
Static Function MyOpenSM0Ex()

Local lOpen := .F.
Local nLoop := 0

For nLoop := 1 To 20
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. )
	If !Empty( Select( "SM0" ) )
		lOpen := .T.
		dbSetIndex("SIGAMAT.IND")
		Exit	
	EndIf
	Sleep( 500 )
Next nLoop

If !lOpen
	Aviso( "Atencao !", "Nao foi possivel a abertura da tabela de empresas de forma exclusiva !", { "Ok" }, 2 )
EndIf

Return( lOpen )




/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥ GeraSX2  ≥ Autor ≥ MICROSIGA             ≥ Data ≥   /  /   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Funcao generica para copia de dicionarios                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ Generico                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function GeraSX2()
Local aArea 			:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.

aRegs  := {}
AADD(aRegs,{"GHN","                                        ","GHN010  ","FUNCOES ANAMNESE              ","                              ","                              ","                                        ","E",00," ","                                                                                                                                                                                                                                                          ","N"})
AADD(aRegs,{"GHO","                                        ","GHO010  ","FUNCOES ANAMNESE X CAMPOS     ","                              ","                              ","                                        ","E",00," ","                                                                                                                                                                                                                                                          ","N"})
AADD(aRegs,{"GHP","                                        ","GHP010  ","QUEST. ANAM. X FUNCOES ANAM.  ","                              ","                              ","                                        ","E",00," ","                                                                                                                                                                                                                                                          ","N"})


dbSelectArea("SX2")
dbSetOrder(1)

For i := 1 To Len(aRegs)

 dbSetOrder(1)
 lInclui := !MsSeek(aRegs[i, 1])

 cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

 RecLock("SX2", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
   	If allTrim(Field(j)) == "X2_ARQUIVO"
   		aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
   	EndIf
    FieldPut(j,aRegs[i,j])
   Endif
  Next
 MsUnlock()
Next i


RestArea(aArea)
Return('SX2 : ' + cTexto  + CHR(13) + CHR(10))


/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥ GeraSX1  ≥ Autor ≥ MICROSIGA             ≥ Data ≥   /  /   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Verifica as perguntas incluindo-as caso nao existam        ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ Uso Generico.                                              ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function GeraSX1()
Local aArea 			:= GetArea()
Local aRegs 			:= {}
Local i	  					:= 0
Local j     			:= 0
Local lInclui		:= .F.
Local aHelpPor	:= {}
Local aHelpSpa	:= {}
Local aHelpEng	:= {}
Local cTexto      := ''

// Cria grupo de perguntas HSM29C
cPerg 									:= PADR("HSM29C", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Consultas ?                   ","øConsultas ?                  ","Appointments ?                ","mv_ch1","C",01,00,03,"C","HS_VLDFALT('A')                                             ","mv_par01       ","Agendados      ","Agendadas      ","Scheduled      ","                                                            ","               ","Cancelados     ","Anuladas       ","Cancelled      ","                                                            ","               ","Transferidos   ","Transferidas   ","Transferred    ","                                                            ","               ","Faltosos       ","               ","               ","                                                            ","               ","Livres         ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Do Prontuario ?               ","øDe Paciente ?                ","From patient ?                ","MV_CH2","C",06,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","199618                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GBH   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Ate o Prontuario ?            ","øA Paciente ?                 ","To patient ?                  ","MV_CH3","C",06,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","195756                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GBH   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Data inicial de Agendamento ? ","øFecha Inicial Agendamiento ? ","Scheduling initial date ?     ","MV_CH4","D",08,00,00,"G","HS_VLDFALT('A')                                             ","mv_par04       ","               ","               ","               ","'01/01/07'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Data final de Agendamento ?   ","øFecha Final Agendamiento ?   ","Scheduling final date ?       ","MV_CH5","D",08,00,00,"G","HS_VLDFALT('A')                                             ","mv_par05       ","               ","               ","               ","'30/01/07'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","De Data de Digitacao ?        ","øDe Fecha de Digitacion ?     ","From typing date ?            ","MV_CH6","D",08,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","'01/02/07'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Ate Data de Digitacao ?       ","øA Fecha de Digitacion ?      ","To typing date ?              ","MV_CH7","D",08,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","'02/02/07'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","CRM do Medico ?               ","øCRM del Medico ?             ","Doctor's CRM ?                ","MV_CH8","C",06,00,00,"G","                                                            ","mv_par08       ","               ","               ","               ","90662                                                       ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Procedimento ?                ","øProcedimiento ?              ","Procedure ?                   ","MV_CH9","C",09,00,00,"G","                                                            ","mv_par09       ","               ","               ","               ","812.89.12                                                   ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA7   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"10","Plano ?                       ","øPlan ?                       ","Plan ?                        ","MV_CHA","C",06,00,00,"G","                                                            ","mv_par10       ","               ","               ","               ","000001                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"11","Usuario ?                     ","øUsuario ?                    ","User ?                        ","MV_CHB","C",15,00,00,"G","HS_VlM29Co()                                                ","mv_par11       ","               ","               ","               ","MARCELO                                                     ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","US3   ","N","   ","          ","                                        "})

dbSelectArea("SX1")
dbSetOrder(1)
For i := 1 To Len(aRegs)
 lInclui := !dbSeek(cPerg + aRegs[i,2])
 RecLock("SX1", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
    FieldPut(j,aRegs[i,j])
   Endif
  Next
 MsUnlock()

  aHelpPor := {} ; aHelpSpa := {} ; 	aHelpEng := {}
  IF i == 1
    AADD(aHelpPor,"Informe a situaÁ„o da consulta.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o prontu·rio inicial.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o prontu·rio final.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a data inicial do agendamento.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe a data final do agendamento.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe a data inicial de digitaÁ„o.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe a data final de digitaÁ„o.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe o cÛdigo do mÈdico.")
  ELSEIF i==9
    AADD(aHelpPor,"Informe o cÛdigo do procedimento.")
  ELSEIF i==10
    AADD(aHelpPor,"Informe o plano do paciente.")
  ELSEIF i==11
    AADD(aHelpPor,"Informe o usu·rio")
    ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSM34G
cPerg 									:= PADR("HSM34G", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do convenio ?                 ","ø De convenio ?               ","From Heath Care ?             ","mv_ch1","C",03,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Ate o convenio ?              ","ø Al convenio ?               ","To health care ?              ","MV_CH2","C",03,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Da data atendim. ?            ","ø De fecha atendim. ?         ","From service date ?           ","MV_CH3","D",08,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Ate data atendim. ?           ","ø A fecha atendim. ?          ","To service date ?             ","MV_CH4","D",08,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Do prestador ?                ","øDe prestador ?               ","From service renderer ?       ","MV_CH5","C",06,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAZ   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Ate o prestador ?             ","ø Al prestador ?              ","To service renderer ?         ","MV_CH6","C",06,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAZ   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Do medico ?                   ","øDe medico ?                  ","From Physician ?              ","MV_CH7","C",06,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Ate o Medico ?                ","øA Medico ?                   ","To Physician ?                ","MV_CH8","C",06,00,00,"G","                                                            ","mv_par08       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Do extr. convenio ?           ","ø De extr. convenio ?         ","From h. care statement ?      ","MV_CH9","C",10,00,00,"G","                                                            ","mv_par09       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GE0   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"10","Ate o extrato ?               ","ø Al extracto ?               ","To statement ?                ","MV_CHA","C",10,00,00,"G","                                                            ","mv_par10       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GE0   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"11","Prontuario ?                  ","ø Paciente ?                  ","Patient ?                     ","MV_CHB","C",06,00,00,"G","                                                            ","mv_par11       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GBH   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"12","Titulo ?                      ","ø Titulo ?                    ","Bill ?                        ","MV_CHC","C",06,00,00,"G","                                                            ","mv_par12       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","HCR   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"13","Do setor ?                    ","øDe sector ?                  ","From sector ?                 ","MV_CHD","C",02,00,00,"G","                                                            ","mv_par13       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"14","Ate o setor ?                 ","øA sector ?                   ","To sector ?                   ","MV_CHE","C",02,00,00,"G","                                                            ","mv_par14       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})

dbSelectArea("SX1")
dbSetOrder(1)
For i := 1 To Len(aRegs)
 lInclui := !dbSeek(cPerg + aRegs[i,2])
 RecLock("SX1", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
    FieldPut(j,aRegs[i,j])
   Endif
  Next
 MsUnlock()

  aHelpPor := {} ; aHelpSpa := {} ; 	aHelpEng := {}
  IF i == 1
    AADD(aHelpPor,"Informe o convÍnio inicial.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o convÍnio final.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a data de atendimento inicial.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a data de atendimento final.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o cÛdigo inicial do prestador.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o cÛdigo final do prestador.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe o cÛdigo inicial do mÈdico.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe o cÛdigo final do mÈdico.")
  ELSEIF i==9
    AADD(aHelpPor,"Informe o cÛdigo do extrato inicial.")
  ELSEIF i==10
    AADD(aHelpPor,"Informe o cÛdigo do extrato final.")
  ELSEIF i==11
    AADD(aHelpPor,"Informe o prontu·rio.")
  ELSEIF i==12
    AADD(aHelpPor,"Informe o n˙mero do tÌtulo.")
  ELSEIF i==13
    AADD(aHelpPor,"Informe o cÛdigo inicial do setor.")
  ELSEIF i==14
    AADD(aHelpPor,"Informe o cÛdigo final do setor.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSM38A
cPerg 									:= PADR("HSM38A", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Prefixo ?                     ","øPrefijo ?                    ","Prefix ?                      ","MV_CH1","C",03,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","HSP002","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Titulo ?                      ","øTitulo ?                     ","Bill ?                        ","MV_CH2","C",06,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","HCR   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Lote ?                        ","øLote ?                       ","Lot ?                         ","MV_CH3","C",06,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GAT   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Prontuario ?                  ","øPaciente ?                   ","Patient ?                     ","MV_CH4","C",06,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GBH   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Exibir ?                      ","øExhibir ?                    ","Display ?                     ","MV_CH5","N",01,00,00,"C","                                                            ","mv_par05       ","Fatura         ","Factura        ","Invoice        ","                                                            ","               ","Recurso        ","Recurso        ","Resource       ","                                                            ","               ","Ambos          ","Ambos          ","Both           ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})

dbSelectArea("SX1")
dbSetOrder(1)
For i := 1 To Len(aRegs)
 lInclui := !dbSeek(cPerg + aRegs[i,2])
 RecLock("SX1", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
    FieldPut(j,aRegs[i,j])
   Endif
  Next
 MsUnlock()

  aHelpPor := {} ; aHelpSpa := {} ; 	aHelpEng := {}
  IF i == 1
    AADD(aHelpPor,"Informe o prefixo para identificaÁ„o do tÌtulo.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o n˙mero do tÌtulo.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o n˙mero do lote.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o prontu·rio.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe que deseja que seja apresentado.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSM39C
cPerg 									:= PADR("HSM39C", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Setor ?                       ","øSector ?                     ","Sector ?                      ","MV_CH1","C",02,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","20                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Do Prontuario ?               ","øDe Paciente ?                ","From patient ?                ","MV_CH2","C",06,00,00,"G","HS_VlM39Co()                                                ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GBH   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Ate o Prontuario ?            ","øA Paciente ?                 ","To patient ?                  ","MV_CH3","C",06,00,00,"G","HS_VlM39Co()                                                ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GBH   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Cirurgias ?                   ","øCirugias ?                   ","Surgeries ?                   ","MV_CH4","C",01,00,05,"C","HS_VldFalt('C')                                             ","mv_par04       ","Agendados      ","Agendados      ","Scheduled      ","                                                            ","               ","Cancelados     ","Anulados       ","Cancelled      ","                                                            ","               ","Transferidos   ","Transferidos   ","Transferred    ","                                                            ","               ","Faltosos       ","               ","               ","                                                            ","               ","Livres         ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Data inicial de Agendamento ? ","øFecha inicial Agendamiento ? ","Initial scheduling date ?     ","MV_CH5","D",08,00,00,"G","HS_VldFalt('C')                                             ","mv_par05       ","               ","               ","               ","'01/01/07'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Data final de Agendamento ?   ","øFecha final de Agendamiento ?","Final scheduling date ?       ","MV_CH6","D",08,00,00,"G","HS_VldFalt('C')                                             ","mv_par06       ","               ","               ","               ","'15/01/07'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","De Data de Digitacao ?        ","øDe Fecha de Digitacion ?     ","From typing date ?            ","MV_CH7","D",08,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","'  /  /  '                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Ate Data de Digitacao ?       ","øA Fecha de Digitacion ?      ","To typing date ?              ","MV_CH8","D",08,00,00,"G","                                                            ","mv_par08       ","               ","               ","               ","'  /  /  '                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","CRM do Medico ?               ","øCRM del Medico ?             ","Doctor's CRM ?                ","MV_CH9","C",06,00,00,"G","HS_VlM39Co()                                                ","mv_par09       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"10","Procedimento ?                ","øProcedimiento ?              ","Procedure ?                   ","MV_CHA","C",09,00,00,"G","HS_VlM39Co()                                                ","mv_par10       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA7   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"11","Plano ?                       ","øPlan ?                       ","Plan ?                        ","MV_CHB","C",06,00,00,"G","HS_VlM39Co()                                                ","mv_par11       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"12","Usuario ?                     ","øUsuario ?                    ","User ?                        ","MV_CHC","C",15,00,00,"G","HS_VlM39Co()                                                ","mv_par12       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","US3   ","N","   ","          ","                                        "})

dbSelectArea("SX1")
dbSetOrder(1)
For i := 1 To Len(aRegs)
 lInclui := !dbSeek(cPerg + aRegs[i,2])
 RecLock("SX1", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
    FieldPut(j,aRegs[i,j])
   Endif
  Next
 MsUnlock()

  aHelpPor := {} ; aHelpSpa := {} ; 	aHelpEng := {}
  IF i == 1
    AADD(aHelpPor,"Informe o setor de marcaÁ„o.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o prontu·rio inicial.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o prontu·rio final.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe a situaÁ„o da cirurgia.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe a data inicial do agendamento.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe a data final do agendamento.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe a data incial de inclus„o do agendamento.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe a data final de inclus„o do agendamento.")
  ELSEIF i==9
    AADD(aHelpPor,"Informe o CRM do mÈdico.")
  ELSEIF i==10
    AADD(aHelpPor,"Informe o cÛdigo do procedimento.")
  ELSEIF i==11
    AADD(aHelpPor,"Informe o plano do paciente.")
  ELSEIF i==12
    AADD(aHelpPor,"Informe o usu·rio do sistema.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSP35A
cPerg 									:= PADR("HSP35A", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Setor ?                       ","øSector ?                     ","Sector ?                      ","mv_ch1","C",02,00,00,"G","HS_VldM24(MV_PAR01, 1, .T.)                                 ","mv_par01       ","               ","               ","               ","05                                                          ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCS   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Data ?                        ","øFecha ?                      ","Date ?                        ","mv_ch2","D",08,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","'  /  /  '                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Medico ?                      ","øMedico ?                     ","Physician ?                   ","mv_ch3","C",06,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","000003                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","MED   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Prontuario ?                  ","øPaciente ?                   ","Patient ?                     ","mv_ch4","C",06,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GBH   ","N","   ","          ","                                        "})

dbSelectArea("SX1")
dbSetOrder(1)
For i := 1 To Len(aRegs)
 lInclui := !dbSeek(cPerg + aRegs[i,2])
 RecLock("SX1", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
    FieldPut(j,aRegs[i,j])
   Endif
  Next
 MsUnlock()

  aHelpPor := {} ; aHelpSpa := {} ; 	aHelpEng := {}
  IF i == 1
    AADD(aHelpPor,"")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o setor para admiss„o.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe uma data para movimentaÁ„o.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o mÈdico para movimentaÁ„o.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o prontu·rio para movimentaÁ„o.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next


// Cria grupo de perguntas HSPR43
cPerg 									:= PADR("HSPR43", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do Convenio ?                 ","øDe Convenio ?                ","From Health Care ?            ","mv_ch1","C",03,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Ate o Convenio ?              ","øDe Atencion[ ?               ","To Health Care ?              ","mv_ch2","C",03,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","ZZZ                                                         ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do Atendimento ?              ","øDe Atencion ?                ","From Service ?                ","mv_ch3","C",06,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCY   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Ate o Atendimento ?           ","øA la Atencion ?              ","To Service ?                  ","mv_ch4","C",06,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","ZZZZZZ                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCY   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Da Data do Atendimento ?      ","øDe fecha de Atencion ?       ","From Service Date ?           ","MV_CH5","D",08,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","'01/01/05'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Ate a Data do Atendimento ?   ","øA la fecha de Atencion ?     ","To Service Date ?             ","MV_CH6","D",08,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","'01/01/06'                                                  ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Do Prontuario ?               ","øDel Paciente ?               ","From Patient ?                ","MV_CH7","C",06,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","009244                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GBH   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Ate o Prontuario ?            ","øAl Paciente ?                ","To Patient ?                  ","MV_CH8","C",06,00,00,"G","                                                            ","mv_par08       ","               ","               ","               ","009244                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GBH   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Impressora ?                  ","øImpresora ?                  ","Printer ?                     ","MV_CH9","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par09       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

dbSelectArea("SX1")
dbSetOrder(1)
For i := 1 To Len(aRegs)
 lInclui := !dbSeek(cPerg + aRegs[i,2])
 RecLock("SX1", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
    FieldPut(j,aRegs[i,j])
   Endif
  Next
 MsUnlock()

  aHelpPor := {} ; aHelpSpa := {} ; 	aHelpEng := {}
  IF i == 1
    AADD(aHelpPor,"Informe o cÛdigo inicial do convÍnio.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o cÛdigo final do convÍnio.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o registro de atendimento inicial.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o registro de atendimento final.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe a data inicial do atendimento.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe a data final do atendimento.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe o prontu·rio inicial do paciente.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe o prontu·rio final do paciente.")
  ELSEIF i==9
    AADD(aHelpPor,"Informe a impressora.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next


// Cria grupo de perguntas HSPRB7
cPerg 									:= PADR("HSPRB7", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do Prontuario ?               ","øDe Paciente ?                ","From patient ?                ","MV_CH1","C",06,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GBH   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Ate o Prontuario ?            ","øA Paciente ?                 ","To patient ?                  ","MV_CH2","C",06,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GBH   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Do Endereco ?                 ","øDe direccion ?               ","From address ?                ","MV_CH3","C",12,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GSD   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Ate o Endereco ?              ","øA direccion ?                ","To address ?                  ","MV_CH4","C",12,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GSD   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Classificacao ?               ","øClasificacion ?              ","Classification ?              ","MV_CH5","N",01,00,01,"C","                                                            ","mv_par05       ","Paciente       ","Paciente       ","Patient        ","                                                            ","               ","Endereco       ","direccion      ","Address        ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Impressora ?                  ","øImpresora ?                  ","Printer ?                     ","MV_CH6","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

dbSelectArea("SX1")
dbSetOrder(1)
For i := 1 To Len(aRegs)
 lInclui := !dbSeek(cPerg + aRegs[i,2])
 RecLock("SX1", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
    FieldPut(j,aRegs[i,j])
   Endif
  Next
 MsUnlock()

  aHelpPor := {} ; aHelpSpa := {} ; 	aHelpEng := {}
  IF i == 1
    AADD(aHelpPor,"Informe o prontu·rio inicial.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o prontu·rio final.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o endereÁo inicial do prontu·rio.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o endereÁo final do prontu·rio.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe a ordem de apresentaÁ„o das informaÁıes.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe a impressora.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPRC7
cPerg 									:= PADR("HSPRC7", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Guia Inicial ?                ","øFormulario Inicial ?         ","Initial Guide ?               ","mv_ch1","C",20,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Guia Final ?                  ","øFormulario Final ?           ","Final Guide ?                 ","mv_ch2","C",20,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Convenio Inicial ?            ","øConvenio Inicial ?           ","Initial H.Care ?              ","mv_ch3","C",03,00,00,"G","                                                            ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"04","Convenio Final ?              ","øConvenio Final ?             ","Final H.Care ?                ","mv_ch4","C",03,00,00,"G","                                                            ","mv_par04       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GA9   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"05","Plano Inicial ?               ","øPlan Inicial ?               ","Initial H.Care ?              ","mv_ch5","C",06,00,00,"G","                                                            ","mv_par05       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"06","Plano Final ?                 ","øPlan Final ?                 ","Final H.Care ?                ","mv_ch6","C",06,00,00,"G","                                                            ","mv_par06       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCM   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"07","Faturado de ?                 ","øDe Facturado ?               ","From Invoiced ?               ","mv_ch7","D",08,00,00,"G","                                                            ","mv_par07       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"08","Faturado ate ?                ","øA Facturado ?                ","To Patient ?                  ","mv_ch8","D",08,00,00,"G","                                                            ","mv_par08       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"09","Do Prontuario ?               ","øDe Paciente ?                ","From Patient ?                ","mv_ch9","C",06,00,00,"G","                                                            ","mv_par09       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GBH   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"10","Ate o Prontuario ?            ","øPaciente Final ?             ","Final Patient ?               ","mv_cha","C",06,00,00,"G","                                                            ","mv_par10       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GBH   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"11","Reg. Atendimento de ?         ","øDe Reg. Atencion ?           ","From Service Reg. ?           ","mv_chb","C",06,00,00,"G","                                                            ","mv_par11       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCY   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"12","Reg. Atendimento ate ?        ","øA Reg. Atencion ?            ","To Service Regist. ?          ","mv_chc","C",06,00,00,"G","                                                            ","mv_par12       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GCY   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"13","Reemissao ?                   ","øReemision ?                  ","Reissue ?                     ","mv_chd","N",01,00,02,"C","                                                            ","mv_par13       ","Sim            ","Si             ","Yes            ","                                                            ","               ","Nao            ","No             ","No             ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","S","   ","          ","                                        "})
AADD(aRegs,{cPerg,"14","Documento de ?                ","øDe Documento ?               ","From Document ?               ","mv_che","C",07,00,00,"G","                                                            ","mv_par14       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","S","   ","          ","                                        "})
AADD(aRegs,{cPerg,"15","Documento ate ?               ","øA Documento ?                ","To Document ?                 ","mv_chf","C",07,00,00,"G","                                                            ","mv_par15       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","S","   ","          ","                                        "})
AADD(aRegs,{cPerg,"16","Emissao de ?                  ","øDe Emision ?                 ","From Issue ?                  ","mv_chg","D",08,00,00,"G","                                                            ","mv_par16       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","S","   ","          ","                                        "})
AADD(aRegs,{cPerg,"17","Emissao ate ?                 ","øA Emision ?                  ","To Issue ?                    ","mv_chh","D",08,00,00,"G","                                                            ","mv_par17       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","      ","S","   ","          ","                                        "})
AADD(aRegs,{cPerg,"18","Impressora ?                  ","øImpresora ?                  ","Printer ?                     ","MV_CHI","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par18       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

dbSelectArea("SX1")
dbSetOrder(1)
For i := 1 To Len(aRegs)
 lInclui := !dbSeek(cPerg + aRegs[i,2])
 RecLock("SX1", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
    FieldPut(j,aRegs[i,j])
   Endif
  Next
 MsUnlock()

  aHelpPor := {} ; aHelpSpa := {} ; 	aHelpEng := {}
  IF i == 1
    AADD(aHelpPor,"Informe a guia inicial para a seleÁ„o.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe a guia final para a seleÁ„o.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe o cÛdigo inicial do convÍnio.")
  ELSEIF i==4
    AADD(aHelpPor,"Informe o cÛdigo final do convÍnio.")
  ELSEIF i==5
    AADD(aHelpPor,"Informe o cÛdigo inicial do plano.")
  ELSEIF i==6
    AADD(aHelpPor,"Informe o cÛdigo final do plano.")
  ELSEIF i==7
    AADD(aHelpPor,"Informe a data incial de faturamento.")
  ELSEIF i==8
    AADD(aHelpPor,"Informe a data final de faturamento.")
  ELSEIF i==9
    AADD(aHelpPor,"Informe o prontu·rio inicial.")
  ELSEIF i==10
    AADD(aHelpPor,"Informe o prontu·rio final.")
  ELSEIF i==11
    AADD(aHelpPor,"Informe o registro inicial do atendimento.")
  ELSEIF i==12
    AADD(aHelpPor,"Informe o registro final do atendimento.")
  ELSEIF i==13
    AADD(aHelpPor,"Informe se deseja efetuar reemiss„o.")
  ELSEIF i==14
    AADD(aHelpPor,"Informe o n˙mero inicial do documento.")
  ELSEIF i==15
    AADD(aHelpPor,"Informe o n˙mero final do documento.")
  ELSEIF i==16
    AADD(aHelpPor,"Informe a data inicial de emiss„o.")
  ELSEIF i==17
    AADD(aHelpPor,"Informe a data final de emiss„o.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

// Cria grupo de perguntas HSPRDD
cPerg 									:= PADR("HSPRDD", Len(SX1->X1_GRUPO))
aRegs 									:= {}
AADD(aRegs,{cPerg,"01","Do Prontuario ?               ","øDe paciente ?                ","From patient ?                ","mv_ch1","C",06,00,00,"G","                                                            ","mv_par01       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GBH   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"02","Ate o Prontuario ?            ","øA paciente ?                 ","To patient ?                  ","mv_ch2","C",06,00,00,"G","                                                            ","mv_par02       ","               ","               ","               ","ZZZZZZ                                                      ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GBH   ","N","   ","          ","                                        "})
AADD(aRegs,{cPerg,"03","Impressora ?                  ","øImpresora ?                  ","Printer ?                     ","MV_CH3","C",06,00,00,"G","HS_ValidaImp()                                              ","mv_par03       ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","               ","                                                            ","               ","               ","               ","          ","                                                            ","GFJ001","N","   ","          ","@!                                      "})

dbSelectArea("SX1")
dbSetOrder(1)
For i := 1 To Len(aRegs)
 lInclui := !dbSeek(cPerg + aRegs[i,2])
 RecLock("SX1", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
    FieldPut(j,aRegs[i,j])
   Endif
  Next
 MsUnlock()

  aHelpPor := {} ; aHelpSpa := {} ; 	aHelpEng := {}
  IF i == 1
    AADD(aHelpPor,"Informe o prontu·rio inicial.")
  ELSEIF i==2
    AADD(aHelpPor,"Informe o prontu·rio final.")
  ELSEIF i==3
    AADD(aHelpPor,"Informe a impressora.")
  ENDIF
    PutSX1Help("P."+cPerg+strzero(i,2)+".",aHelpPor,aHelpEng,aHelpSpa)

 cTexto += IIf( aRegs[i,1] + aRegs[i,2] $ cTexto, "", aRegs[i,1] + aRegs[i,2] + "\")

Next

RestArea(aArea)
Return('SX1: ' + cTexto  + CHR(13) + CHR(10))


/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥ GeraSX3  ≥ Autor ≥ MICROSIGA             ≥ Data ≥   /  /   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Funcao generica para copia de dicionarios                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ Generico                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function GeraSX3()
Local aArea 			:= GetArea()
Local aRegs  		:= {}
Local cTexto 		:= ''


 DbSelectArea("SX3")
 DbSetOrder(2)
 If !DbSeek("GHN_CODFUN")
  aRegs  := {}
  AADD(aRegs,{"GHN","01","GHN_FILIAL","C", 02,00,"Filial      ","            ","            ","Filial do Sistema        ","                         ","                         ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"˛¿"," "," ","S","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
  AADD(aRegs,{"GHN","02","GHN_CODFUN","C", 06,00,"Codigo      ","            ","            ","Codigo Sequencial        ","                         ","                         ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","GetSx8Num('GHN', 'GHN_CODFUN',,1)                                                                                               ","      ",01,"˛¿"," "," ","S","S","V","R","Ä","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
  AADD(aRegs,{"GHN","03","GHN_DESFUN","C", 30,00,"Descricao   ","            ","            ","Descicao                 ","                         ","                         ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," ","S","S","A","R","Ä","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
  AADD(aRegs,{"GHN","04","GHN_ALIASP","C", 03,00,"Alias       ","            ","            ","Alias de Posicionamento  ","                         ","                         ","@!                                           ","HS_VldABT()                                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","HSPSX2",01,"˛¿"," "," ","S","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
  AADD(aRegs,{"GHN","05","GHN_ORDEMP","C", 01,00,"Ordem       ","            ","            ","Ordem de Posicionamento  ","                         ","                         ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," ","S","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
  AADD(aRegs,{"GHN","06","GHN_CHAVEP","C",100,00,"Chave       ","            ","            ","Chave de Posicionamento  ","                         ","                         ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," ","S","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
  HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"})
  
  aRegs  := {}
  AADD(aRegs,{"GHO","01","GHO_FILIAL","C", 02,00,"Filial      ","            ","            ","Filial do Sistema        ","                         ","                         ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"˛¿"," "," ","S","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
  AADD(aRegs,{"GHO","02","GHO_CODFUN","C", 06,00,"Codigo      ","            ","            ","Codigo Sequencial        ","                         ","                         ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," ","S","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
  AADD(aRegs,{"GHO","03","GHO_ITEM  ","C", 03,00,"Item        ","            ","            ","Item Sequencial          ","                         ","                         ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," ","S","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
  AADD(aRegs,{"GHO","04","GHO_CPODES","C", 10,00,"Campo Dest. ","            ","            ","Campo Destino            ","                         ","                         ","@!                                           ","HS_VldABT()                                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","HSPSX3",01,"˛¿"," "," ","S","S","A","R","Ä","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
  AADD(aRegs,{"GHO","05","GHO_CPOORI","C",100,00,"Origem      ","            ","            ","Origem                   ","                         ","                         ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," ","S","S","A","R","Ä","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
  AADD(aRegs,{"GHO","06","GHO_ORDCAM","C", 03,00,"Ordem Exec. ","            ","            ","Ordem de Execucao        ","                         ","                         ","@!                                           ","HS_VldABT()                                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," ","S","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
  HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"})
  
  aRegs  := {}
  AADD(aRegs,{"GHP","01","GHP_FILIAL","C",02,00,"Filial      ","            ","            ","Filial do Sistema        ","                         ","                         ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"˛¿"," "," ","S","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
  AADD(aRegs,{"GHP","02","GHP_CDQUES","C",06,00,"Cod. Quest. ","            ","            ","Codigo do Questionario   ","                         ","                         ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," ","S","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
  AADD(aRegs,{"GHP","03","GHP_ITEM  ","C",03,00,"Item        ","            ","            ","Item                     ","                         ","                         ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," ","S","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
  AADD(aRegs,{"GHP","04","GHP_CODFUN","C",06,00,"Codigo Fun. ","            ","            ","Codigo Sequencial        ","                         ","                         ","@!                                           ","HS_VldA47()                                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","GHN001",01,"˛¿"," "," ","S","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
  AADD(aRegs,{"GHP","05","GHP_DESFUN","C",30,00,"Desc. Func. ","            ","            ","Descricao Funcao         ","                         ","                         ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","HS_IniPadr('GHN', 1, GHP->GHP_CODFUN, 'GHN_DESFUN')                                                                             ","      ",01,"˛¿"," "," ","S","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
  HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"})
 EndIf
 
//*********************************
 aRegs := {}
 AADD(aRegs,{"GCH","16","GCH_OBRIGA","C",01,00,"Obrigatorio ","Obligatorio ","Compulsory  ","Obrigatorio              ","Obligatorio              ","Compulsory               ","@!                                           ","Pertence('012')                                                                                                                 ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","'1'                                                                                                                             ","      ",01,"∆Ä"," "," "," ","N","A","R"," ","                                                                                                                                ","0=Nao;1=Sim;2=Condicional                                                                                                       ","0=No;1=Si                                                                                                                       ","0=No;1=Yes                                                                                                                      ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
 HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"})
 
 DbSelectArea("SX3")
 DbSetOrder(2)
 If !DbSeek("GCH_CNDOBR")
  aRegs := {}
  AADD(aRegs,{"GCH","17","GCH_CNDOBR","C",100,00,"Cond. Obrig.","            ","            ","Condicao Obrigatoriedade ","                         ","                         ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","M->GCH_OBRIGA == '2'                                        ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})

  aCReord  := {{"GCH_CNDOBR", "GCH_OBRIGA"}}
 
  HS_Reorden("GCH", aCReord, , @aRegs)
  HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"})
  
 EndIf
 
//*********************************
 aRegs := {}
 AADD(aRegs,{"GBH","29","GBH_PROFIS","C",03,00,"Cod. Profis.","Profesion   ","Profession  ","Cod. da Profissao        ","Profesion                ","Profession               ","@!                                           ","HS_VldA58()                                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","GH2001",01,"˛¿"," "," ","S","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   ","1","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
 HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"})
 
 DbSelectArea("SX3")
 DbSetOrder(2)
 If !DbSeek("GBH_DSPROF")
  
  aRegs := {}
  AADD(aRegs,{"GBH","30","GBH_DSPROF","C",50,00,"Desc. Prof. ","            ","            ","Descricao da Profissao   ","                         ","                         ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","HS_IniPadr('GH2', 1, GBH->GBH_PROFIS, 'GH2_DSCBOR')                                                                             ","      ",01,"˛¿"," "," ","S","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_IniPadr('GH2', 1, GBH->GBH_PROFIS, 'GH2_DSCBOR')                             ","   ","1","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})

  aCReord  := {{"GBH_DSPROF", "GBH_PROFIS"}}
 
  HS_Reorden("GBH", aCReord, , @aRegs)
  HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"})
  
 EndIf

 aRegs := {}
 AADD(aRegs,{"GFD","16","GFD_PROFIS","C",03,00,"Profissao   ","Profesion   ","Profession  ","Profissao                ","Profesion                ","Profession               ","@!                                           ","HS_VldA58()                                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","GH2001",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
 HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"})

 DbSelectArea("SX3")
 DbSetOrder(2)
 If !DbSeek("GFD_DSPROF")
  
  aRegs := {}
  AADD(aRegs,{"GFD","17","GFD_DSPROF","C",50,00,"Desc. Prof. ","            ","            ","Descricao da Profissao   ","                         ","                         ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","HS_IniPadr('GH2', 1, GFD->GFD_PROFIS, 'GH2_DSCBOR')                                                                             ","      ",01,"˛¿"," "," ","S","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_IniPadr('GH2', 1, GFD->GFD_PROFIS, 'GH2_DSCBOR')                             ","   ","1","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
                
  aCReord  := {{"GFD_DSPROF", "GFD_PROFIS"}}
  
  HS_Reorden("GFD", aCReord, , @aRegs)
  HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"})
              
 EndIf
 
 aRegs := {}
 AADD(aRegs,{"GHL","06","GHL_PROFIS","C",03,00,"Profissao   ","            ","            ","Profissao                ","                         ","                         ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," ","S","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
 
 DbSelectArea("SX3")
 DbSetOrder(2)
 If !DbSeek("GHL_DSPROF")
 
  aRegs := {}
  
  AADD(aRegs,{"GHL","07","GHL_DSPROF","C",50,00,"Desc. Prof. ","            ","            ","Descricao da Profissao   ","                         ","                         ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","HS_IniPadr('GH2', 1, GHL->GHL_PROFIS, 'GH2_DSCBOR',,.F.)                                                                        ","      ",01,"˛¿"," "," ","S","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_IniPadr('GH2', 1, GHL->GHL_PROFIS, 'GH2_DSCBOR',,.F.)                        ","   ","1","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
 
  aCReord  := {{"GHL_DSPROF", "GHL_PROFIS"}}
 
  HS_Reorden("GHL", aCReord, , @aRegs)
  HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"})
  
 EndIf


//*********************************
DbSelectArea("SX2")
DbSetOrder(1)
If DbSeek("GB5")
 aRegs  := {}
 AADD(aRegs,{"GB5","03","GB5_NOME  ","C",45,00,"Nome        ","Paciente    ","Patient     ","Nome do Paciente         ","Nombre del Paciente      ","Patient's Name           ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
                                                                
 HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"}, {"X3_TITULO"})
EndIf


//*********************************
DbSelectArea("SX2")
DbSetOrder(1)
If DbSeek("GBH")
 aRegs  := {}
 AADD(aRegs,{"GBH","02","GBH_CODPAC","C",06,00,"Prontuario  ","Cod Paciente","Pat.Code    ","Codigo do Paciente       ","Codigo del Paciente      ","Patient Code             ","                                             ","existchav('GBH',M->GBH_CODPAC)                                                                                                  ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ∏","getSxeNum('GBH','GBH_CODPAC')                                                                                                   ","      ",01,"ÖÄ"," "," "," ","S","V"," "," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   ","1","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
 AADD(aRegs,{"GBH","04","GBH_NOME  ","C",45,00,"Nome        ","Paciente    ","Patient     ","Nome do Paciente         ","Nombre del Paciente      ","Patient Name             ","@!                                           ","NaoVazio() .And. HS_VerDigi(M->GBH_NOME)                                                                                        ","ÄÄÄÄÄÄÄ†ÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"ÖÄ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   ","1","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})

 HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"}, {"X3_TITULO"})
EndIf

//*********************************
DbSelectArea("SX2")
DbSetOrder(1)
If DbSeek("GD4")
 aRegs  := {}
 AADD(aRegs,{"GD4","04","GD4_REGGER","C",06,00,"Prontuario  ","Paciente    ","Patient     ","Paciente                 ","Paciente                 ","Patient                  ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","N","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})

 HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"}, {"X3_TITULO"})
EndIf

//*********************************
DbSelectArea("SX2")
DbSetOrder(1)
If DbSeek("GF5")
 aRegs  := {}
 AADD(aRegs,{"GF5","21","GF5_NOME  ","C",45,00,"Nome        ","Paciente    ","Patient     ","Paciente                 ","Paciente                 ","Patient                  ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","HS_M38PAC(GF5->GF5_NRSEQG)                                                                                                      ","      ",01,"ñ¿"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_M38PAC(GF5->GF5_NRSEQG)                                                      ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})

 HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"}, {"X3_TITULO"})
EndIf


//*********************************
DbSelectArea("SX2")
DbSetOrder(1)
If DbSeek("GF6")
 aRegs  := {}
 AADD(aRegs,{"GF6","21","GF6_NOME  ","C",45,00,"Nome        ","Paciente    ","Patient     ","Paciente                 ","Paciente                 ","Patient                  ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","HS_M38PAC( GF6->GF6_NRSEQG )                                                                                                    ","      ",01,"ñ¿"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_M38PAC( GF6->GF6_NRSEQG )                                                    ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})

 HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"}, {"X3_TITULO"})
EndIf 

//*********************************
DbSelectArea("SX2")
DbSetOrder(1)
If DbSeek("GF7")
 aRegs  := {}
 AADD(aRegs,{"GF7","24","GF7_NOME  ","C",45,00,"Nome        ","Paciente    ","Patient     ","Paciente                 ","Paciente                 ","Patient                  ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","HS_M38PAC( GF7->GF7_NRSEQG )                                                                                                    ","      ",01,"ñ¿"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_M38PAC( GF7->GF7_NRSEQG )                                                    ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})

 HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"}, {"X3_TITULO"})
EndIf


//*********************************
DbSelectArea("SX2")
DbSetOrder(1)
If DbSeek("GFD")
 aRegs  := {}
 AADD(aRegs,{"GFD","24","GFD_REGGER","C",06,00,"Prontuario  ","Cod.Paciente","Cod.Pacient ","codigo do paciente       ","codigo do paciente       ","Code of the Patient      ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"˛¿"," "," "," ","N","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})

 HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"}, {"X3_TITULO"})
EndIf


//*********************************
DbSelectArea("SX2")
DbSetOrder(1)
If DbSeek("GO0")
 aRegs  := {}
 AADD(aRegs,{"GO0","10","GO0_REGGER","C",06,00,"Prontuario  ","Prontuario  ","Med. report ","Registro geral paciente  ","Registro general paciente","Patient Medical Report   ","@!                                           ","HS_VldM19()                                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","GBH   ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
 AADD(aRegs,{"GO0","11","GO0_NOMPAC","C",45,00,"Nome        ","Nom Paciente","Patient Name","Nome do paciente         ","Nombre del paciente      ","Patient Name             ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"ˇ¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})

 HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"}, {"X3_TITULO"})
EndIf


//*********************************
DbSelectArea("SX2")
DbSetOrder(1)
If DbSeek("GSA")
 aRegs  := {}
 AADD(aRegs,{"GSA","05","GSA_REGGER","C",06,00,"Prontuario  ","Ficha       ","Med. record ","Registro geral paciente  ","Registro general paciente","Patient general record   ","@!                                           ","HS_VLDRGER('M->GSA_REGGER','GSA_NOMPAC','GBH_NOME') .And. HS_VldP39()                                                           ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","GH1   ",01,"ˇ¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","INCLUI                                                      ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
 AADD(aRegs,{"GSA","06","GSA_NOMPAC","C",45,00,"Nome        ","Paciente    ","Patient     ","Nome paciente            ","Nombre paciente          ","Name of Patient          ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","INCLUI                                                      ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})

 HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"}, {"X3_TITULO"}) 
EndIf

//*********************************
DbSelectArea("SX2")
DbSetOrder(1)
If DbSeek("GSB")
 aRegs  := {}
 AADD(aRegs,{"GSB","03","GSB_REGGER","C",06,00,"Prontuario  ","Prontuario  ","Med. Report ","Reg.Geral do Paciente    ","Reg.General del Paciente ","Patient Medical Report   ","@!                                           ","HS_VLDA95()                                                                                                                     ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","GBH   ",01,"ˇ¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","INCLUI                                                      ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
 AADD(aRegs,{"GSB","04","GSB_NOMPAC","C",45,00,"Nome        ","Paciente    ","Patient     ","Nome do paciente         ","Nombre del paciente      ","Patient name             ","                                             ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","HS_IniPadr('GBH', 1, GSB->GSB_REGGER, 'GBH_NOME')                                                                               ","      ",01,"˛¿"," "," "," ","S","V","V"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_IniPadr('GBH', 1, GSB->GSB_REGGER, 'GBH_NOME')                               ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})

 HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"}, {"X3_TITULO"})
EndIf


//*********************************
DbSelectArea("SX2")
DbSetOrder(1)
If DbSeek("GSE")
 aRegs  := {}
 AADD(aRegs,{"GSE","03","GSE_REGGER","C",06,00,"Prontuario  ","Prontuario  ","Med. Report ","No.Prontuario (regger)   ","N∞ Prontuario (regger)   ","Med. Report nbr. (regger)","@!                                           ","HS_VLDRGER('M->GSE_REGGER','M->GSE_NOMPAC','GBH_NOME')                                                                          ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","GBH   ",01,"ˇ¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","INCLUI                                                      ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
 AADD(aRegs,{"GSE","04","GSE_NOMPAC","C",45,00,"Nome        ","Paciente    ","Patient     ","Nome do Paciente         ","Nombre del Paciente      ","Patient name             ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"ˇ¿"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})

 HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"}, {"X3_TITULO"})
EndIf 


//*********************************             

DbSelectArea("SX2")
DbSetOrder(1)
If DbSeek("GGP")
 aRegs  := {}
 AADD(aRegs,{"GGP","22","GGP_REGGER","C",06,00,"Prontuario","            ","            ","Codigo do Paciente       ","                         ","                         ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," ","S","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
 AADD(aRegs,{"GGP","10","GGP_NOME  ","C",40,00,"Nome      ","            ","            ","Nome do doador           ","                         ","                         ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ","                                                                                                                                ","      ",01,"ÄÄ"," "," ","S","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","HS_IniPadr('GCY', 1, GGP->GGP_REGATE, 'GCY_NOME')                               ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})

 HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"}, {"X3_TITULO"})
EndIf 
 
//*********************************

DbSelectArea("SX2")
DbSetOrder(1)
If DbSeek("GM8")
 aRegs  := {}
 AADD(aRegs,{"GM8","06","GM8_NOMPAC","C",45,00,"Nome        ","Nombre Pac. ","Patient Name","Nome do Paciente         ","Nombre Paciente          ","Patient Name             ","@!                                           ","HSPM29ConsFil()                                                                                                                 ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","GH4   ",01,"ïÄ"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","Empty(M->GM8_REGGER)                                        ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})

 HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"}, {"X3_TITULO"})
EndIf


//*********************************   

DbSelectArea("SX2")
DbSetOrder(1)
If DbSeek("GM9")
 aRegs  := {}
 AADD(aRegs,{"GM9","05","GM9_NOMPAC","C",45,00,"Nome       ","Nomb Pacient","Patient Name","Nome do Paciente         ","Nombre del Paciente      ","Patient Name             ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})

 HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"}, {"X3_TITULO"})
EndIf

//*********************************

DbSelectArea("SX2")
DbSetOrder(1)
If DbSeek("GMA")
 aRegs  := {}
 AADD(aRegs,{"GMA","05","GMA_NOMPAC","C",45,00,"Nome        ","Nomb Pacien.","Patient Name","Nome do Paciente         ","Nombre del Paciente      ","Patient Name             ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})

 HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"}, {"X3_TITULO"})
EndIf

//*********************************


DbSelectArea("SX2")
DbSetOrder(1)
If DbSeek("GML")
 aRegs  := {}
 AADD(aRegs,{"GML","05","GML_NOMPAC","C",45,00,"Nome        ","Nom. Pacien.","Patient Name","Nome do Paciente         ","Nombre del Paciente      ","Patient Name             ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})

 HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"}, {"X3_TITULO"})
EndIf    


//*********************************

DbSelectArea("SX2")
DbSetOrder(1)
If DbSeek("GMM")
 aRegs  := {}
 AADD(aRegs,{"GMM","05","GMM_NOMPAC","C",45,00,"Nome Pacien.","Nombre Pac. ","Patient Name","Nome do Paciente         ","Nombre del Paciente      ","Patient Name             ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","                                                                                                                                ","      ",01,"˛¿"," "," "," ","S","A","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","                                                                                ","   "," ","S","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})

 HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"}, {"X3_TITULO"})
EndIf    

//*********************************


DbSelectArea("SX2")
DbSetOrder(1)
If DbSeek("GBY")
 aRegs  := {}
 AADD(aRegs,{"GBY","06","GBY_NOMPAC","C",45,00,"Nome        ","Nombre Pacie","Patient Name","Nome do Paciente         ","Nombre del Paciente      ","Patient Name             ","@!                                           ","                                                                                                                                ","ÄÄÄÄÄÄÄÄÄÄÄÄÄÄ†","If(!Inclui,Posicione('GCY',1,xFilial('GCY')+GBY->GBY_REGATE,'GCY_NOME'),'')                                                     ","      ",01,"˛¿"," "," "," ","S","V","R"," ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                                                                                                                                ","                    ","                                                            ","Posicione('GCY',1,xFilial('GCY')+GBY->GBY_REGATE,'GCY_NOME')                    ","   "," ","N","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})

 HS_Ajusta(aRegs, @aArqUpd, @cTexto, {"X3_ORDEM"}, {"X3_TITULO"})
EndIf    


RestArea(aArea)
Return('SX3 : ' + cTexto  + CHR(13) + CHR(10))





/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥ GeraSXB  ≥ Autor ≥ MICROSIGA             ≥ Data ≥   /  /   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Funcao generica para copia de dicionarios                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ Generico                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function GeraSXB()
Local aArea 			:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.

aRegs  := {}
AADD(aRegs,{"GBH   ","1","01","DB","Prontuario          ","Doc. Id. Paciente   ","Patient ID Number   ","GBH                                                                                                                                                                                                                                                       ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GBH   ","2","01","03","Nome                ","Nombre del Paciente ","Patient Name        ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GBH   ","4","01","02","Nome                ","Nombre del Paciente ","Patient Name        ","substr(GBH->GBH_NOME,1,30)                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GBH   ","4","02","07","Nome                ","Nombre del Paciente ","Patient Name        ","substr(GBH->GBH_NOME,1,30)                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GCY   ","2","02","02","Nome                ","Nombre del Paciente ","Patient Name        ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GCY   ","2","03","03","Prontuario          ","Codigo del Paciente ","Patient Code        ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GCY   ","4","01","02","Nome                ","Nome del Paciente   ","Patient Name        ","GCY_NOME                                                                                                                                                                                                                                                  ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GCY   ","4","02","05","Nome                ","Nome del Paciente   ","Patient Name        ","GCY_NOME                                                                                                                                                                                                                                                  ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GCY   ","4","03","08","Nome                ","Nome del Paciente   ","Patient Name        ","GCY_NOME                                                                                                                                                                                                                                                  ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GO0   ","2","01","04","Nome                ","Nom Paciente        ","Patient Name        ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GO0   ","4","01","01","Nome                ","Paciente            ","Patient             ","GO0->GO0_NOMPAC                                                                                                                                                                                                                                           ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GO0   ","4","02","03","Nome                ","Nom Paciente        ","Patient Name        ","GO0_NOMPAC                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GO0   ","4","02","09","Nome                ","Nombre Paciente     ","Patient name        ","GO0_NOMPAC                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GSB   ","2","01","01","Prontuario + Ender. ","Reg.Gener.+Direcc.  ","General reg.+Address","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GSB   ","4","01","02","Nome                ","Nombre Paciente     ","Patient name        ","HS_INIPADR('GBH', 1, GSB->GSB_REGGER, 'GBH_NOME',,.F.)                                                                                                                                                                                                    ","                                                                                                                                                                                                                                                          "})


dbSelectArea("SXB")
dbSetOrder(1)

For i := 1 To Len(aRegs)

 dbSetOrder(1)
 lInclui := !MsSeek(aRegs[i, 1] + aRegs[i, 2] + aRegs[i, 3] + aRegs[i, 4])

 cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

 RecLock("SXB", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
   	If allTrim(Field(j)) == "X2_ARQUIVO"
   		aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
   	EndIf
    If !lInclui .AND. AllTrim(Field(j)) == "XB_SEQ"
     Loop
    ElseIf AllTrim(Field(j)) == "XB_DESCRI"
     FieldPut(j,aRegs[i,j])
    EndIf
   Endif
  Next
 MsUnlock()
Next i                

//*********************************

aRegs  := {}
AADD(aRegs,{"GHN001","1","01","DB","Funcoes Anamnese    ","Funcoes Anamnese    ","Funcoes Anamnese    ","GHN                                                                                                                                                                                                                                                       ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GHN001","2","01","01","Codigo              ","Codigo              ","Codigo              ","                                                                                                                                                                                                                                                          ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GHN001","4","01","01","Codigo              ","Codigo              ","Codigo              ","GHN_CODFUN                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GHN001","4","01","02","Descricao           ","Descricao           ","Descricao           ","GHN_DESFUN                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GHN001","4","01","03","Alias               ","Alias               ","Alias               ","GHN_ALIASP                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GHN001","4","01","04","Ordem               ","Ordem               ","Ordem               ","GHN_ORDEMP                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GHN001","4","01","05","Chave               ","Chave               ","Chave               ","GHN_CHAVEP                                                                                                                                                                                                                                                ","                                                                                                                                                                                                                                                          "})
AADD(aRegs,{"GHN001","5","01","  ","                    ","                    ","                    ","GHN->GHN_CODFUN                                                                                                                                                                                                                                           ","                                                                                                                                                                                                                                                          "})

dbSelectArea("SXB")
dbSetOrder(1)

For i := 1 To Len(aRegs)

 dbSetOrder(1)
 lInclui := !MsSeek(aRegs[i, 1] + aRegs[i, 2] + aRegs[i, 3] + aRegs[i, 4])

 cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

 RecLock("SXB", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
   	If allTrim(Field(j)) == "X2_ARQUIVO"
   		aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
   	EndIf
    FieldPut(j,aRegs[i,j])
   Endif
  Next
 MsUnlock()
Next i

RestArea(aArea)
Return('SXB : ' + cTexto  + CHR(13) + CHR(10))


/*/
‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹‹
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±⁄ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¬ƒƒƒƒƒƒ¬ƒƒƒƒƒƒƒƒƒƒø±±
±±≥Funáao    ≥ GeraSIX  ≥ Autor ≥ MICROSIGA             ≥ Data ≥   /  /   ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Descriáao ≥ Funcao generica para copia de dicionarios                  ≥±±
±±√ƒƒƒƒƒƒƒƒƒƒ≈ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒ¥±±
±±≥Uso       ≥ Generico                                                   ≥±±
±±¿ƒƒƒƒƒƒƒƒƒƒ¡ƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒƒŸ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂﬂ
/*/
Static Function GeraSIX()
Local aArea 			:= GetArea()
Local i      		:= 0
Local j      		:= 0
Local aRegs  		:= {}
Local cTexto 		:= ''
Local lInclui		:= .F.

aRegs  := {}
AADD(aRegs,{"GHN","1","GHN_FILIAL+GHN_CODFUN                                                                                                                                           ","Codigo                                                                ","                                                                      ","                                                                      ","S","                                                                                                                                                                ","          ","S"})
AADD(aRegs,{"GHO","1","GHO_FILIAL+GHO_CODFUN+GHO_ITEM                                                                                                                                  ","Codigo + Item                                                         ","                                                                      ","                                                                      ","S","                                                                                                                                                                ","          ","S"})
AADD(aRegs,{"GHO","2","GHO_FILIAL+GHO_CODFUN+GHO_ORDCAM                                                                                                                                ","Codigo+Ordem Exec.                                                    ","Codigo+Ordem Exec.                                                    ","Codigo+Ordem Exec.                                                    ","U","                                                                                                                                                                ","          "," "})
AADD(aRegs,{"GHP","1","GHP_FILIAL+GHP_CDQUES+GHP_ITEM                                                                                                                                  ","Cod. Quest.  + Item                                                   ","                                                                      ","                                                                      ","S","                                                                                                                                                                ","          ","S"})

dbSelectArea("SIX")
dbSetOrder(1)

For i := 1 To Len(aRegs)

 If(Ascan(aArqUpd, aRegs[i,1]) == 0)
 	aAdd(aArqUpd, aRegs[i,1])
 EndIf

 dbSetOrder(1)
 lInclui := !MsSeek(aRegs[i, 1] + aRegs[i, 2])
 If !lInclui
  TcInternal(60,RetSqlName(aRegs[i, 1]) + "|" + RetSqlName(aRegs[i, 1]) + aRegs[i, 2])
 Endif

 cTexto += IIf( aRegs[i,1] $ cTexto, "", aRegs[i,1] + "\")

 RecLock("SIX", lInclui)
  For j := 1 to FCount()
   If j <= Len(aRegs[i])
   	If allTrim(Field(j)) == "X2_ARQUIVO"
   		aRegs[i,j] := SubStr(aRegs[i,j], 1, 3) + SM0->M0_CODIGO + "0"
   	EndIf
    FieldPut(j,aRegs[i,j])
   Endif
  Next
 MsUnlock()
Next i

RestArea(aArea)
Return('SIX : ' + cTexto  + CHR(13) + CHR(10))

Static Function FS_Dados(cAlias)

 Local cCampo     := cAlias + "->" + cAlias + "_PROFIS"
 Local cSql       := ""
 Local aArea      := GetArea()
 
 DbSelectArea("GH2")
 DbSelectArea(cAlias)
 
 Begin Transaction
  
  cSql := "SELECT DISTINCT " + cAlias + "." + cAlias + "_PROFIS PROFIS "
  cSql += "FROM " + RetSqlName(cAlias) + " " + cAlias + " "
  cSql += "WHERE " + cAlias + "." + cAlias + "_PROFIS <> '" + Space(Len(&(cCampo))) + "' AND "
  cSql +=  "NOT EXISTS(SELECT GH2.GH2_DSCBOR "
 	cSql +=             "FROM " + RetSqlName("GH2") +" GH2 "
  cSql +=             "WHERE GH2.GH2_FILIAL = '" + xFilial("GH2") + "' AND GH2.D_E_L_E_T_ <> '*' AND "
  If "MSSQL" $ TcGetDb()
   cSql +=                  " SUBSTRING(GH2.GH2_DSCBOR,1," + Str(Len(&(cCampo))) + ") = " + cAlias + "." + cAlias + "_PROFIS) AND "
  Else
   cSql +=                  " SUBSTR(GH2.GH2_DSCBOR,1," + Str(Len(&(cCampo))) + ") = " + cAlias + "." + cAlias + "_PROFIS) AND "
  EndIf
  cSql +=   cAlias + "." + cAlias + "_FILIAL = '" + xFilial(cAlias) + "' AND " + cAlias + ".D_E_L_E_T_ <> '*' "
  
  cSql := ChangeQuery(cSql)
  
  TcQuery cSql NEW ALIAS "TMP"
  
  DbSelectArea("TMP")
  DbGotop()

  While !TMP->(Eof())
   
   DbSelectArea("GH2")
   RecLock("GH2", .T.)
    GH2->GH2_FILIAL := xFilial("GH2")
    GH2->GH2_CDCBOR := HS_VSXENUM("GH2", "M->GH2_CDCBOR", 1)
 			GH2->GH2_DSCBOR := TMP->PROFIS
   MsUnlock()
  
   TMP->(DbSkip())
  End
   
  DbSelectArea("TMP")
  DbCloseArea()
 
 End Transaction
 
 Begin Transaction
 
  cSql := "UPDATE " + RetSqlName(cAlias) + " "
  cSql += "SET " + cAlias + "_PROFIS  = (SELECT DISTINCT GH2.GH2_CDCBOR "
  cSql +=                               "FROM " + RetSqlName("GH2") + " GH2 "
  If "MSSQL" $ TcGetDb()
   cSql +=                               "WHERE SUBSTRING(GH2.GH2_DSCBOR,1," + Str(Len(&(cCampo))) + ") = " + cAlias + "_PROFIS AND GH2.GH2_FILIAL = '" + xFilial("GH2") + "' AND "
  Else
   cSql +=                               "WHERE SUBSTR(GH2.GH2_DSCBOR,1," + Str(Len(&(cCampo))) + ") = " + cAlias + "_PROFIS AND GH2.GH2_FILIAL = '" + xFilial("GH2") + "' AND "
  EndIf 
  cSql +=                               "GH2.D_E_L_E_T_ <> '*') "
  cSql += "WHERE " + cAlias + "_FILIAL = '" + xFilial(cAlias) +  "' AND D_E_L_E_T_ <> '*' AND " + cAlias + "_PROFIS <> '" + Space(Len(&(cCampo))) + "'"
  
  TcSqlExec(cSql)
 
 End Transaction
 
 RestArea(aArea)
Return()