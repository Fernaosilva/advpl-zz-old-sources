#INCLUDE "rwmake.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³NOVO2     º Autor ³ AP6 IDE            º Data ³  25/06/02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Codigo gerado pelo AP6 IDE.                                º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6 IDE                                                    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function AtuTemplate()
cArqEmp := "SigaMat.Emp"
nModulo		:= 44
__cInterNet := Nil
PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

Set Dele On

OpenSm0()
DbGoTop()


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
NewDlg()

Return

Static Function NewDlg()
/*
A tag abaixo define a criação e ativação do novo diálogo. Você pode colocar esta tag
onde quer que deseje em seu código fonte. A linha exata onde esta tag se encontra, definirá
quando o diálogo será exibido ao usuário.
Nota: Todos os objetos definidos no diálogo serão declarados como Local no escopo da
função onde a tag se encontra no código fonte.
*/
Local cDP:= Space(50)
Local cDT:= Space(50)
Local oDlg,oGrp1,oSay2,oSay3,oGet4,oGet5,oSBtn7,oSBtn8,oSBtn

oDlg := MSDIALOG():Create()
oDlg:cName := "oDlg"
oDlg:cCaption := "Atualizacao do SX's do Template de Construção Civil e Terraplenagem"
oDlg:nLeft := 0
oDlg:nTop := 0
oDlg:nWidth := 475
oDlg:nHeight := 174
oDlg:lShowHint := .F.
oDlg:lCentered := .T.

oGrp1 := TGROUP():Create(oDlg)
oGrp1:cName := "oGrp1"
oGrp1:cCaption := "Informe os diretorios"
oGrp1:nLeft := 9
oGrp1:nTop := 8
oGrp1:nWidth := 439
oGrp1:nHeight := 91
oGrp1:lShowHint := .F.
oGrp1:lReadOnly := .F.
oGrp1:Align := 0
oGrp1:lVisibleControl := .T.

oSay2 := TSAY():Create(oDlg)
oSay2:cName := "oSay2"
oSay2:cCaption := "Diretório dos SX's Padrão"
oSay2:nLeft := 16
oSay2:nTop := 31
oSay2:nWidth := 140
oSay2:nHeight := 17
oSay2:lShowHint := .F.
oSay2:lReadOnly := .F.
oSay2:Align := 0
oSay2:lVisibleControl := .T.
oSay2:lWordWrap := .F.
oSay2:lTransparent := .F.

oSay3 := TSAY():Create(oDlg)
oSay3:cName := "oSay3"
oSay3:cCaption := "Diretório dos SX's Template"
oSay3:nLeft := 16
oSay3:nTop := 61
oSay3:nWidth := 140
oSay3:nHeight := 17
oSay3:lShowHint := .F.
oSay3:lReadOnly := .F.
oSay3:Align := 0
oSay3:lVisibleControl := .T.
oSay3:lWordWrap := .F.
oSay3:lTransparent := .F.

oGet4 := TGET():New(,,{|u| If(PCount()>0,cDP:=u,cDP) },oDlg,257)
oGet4:cName := "oGet4"
oGet4:nLeft := 165
oGet4:nTop := 29
oGet4:nWidth := 267
oGet4:nHeight := 21
oGet4:lShowHint := .T.
oGet4:lReadOnly := .F.
oGet4:Align := 0
oGet4:cVariable := "cDP"
oGet4:lVisibleControl := .T.
oGet4:lPassword := .F.
oGet4:lHasButton := .F.
oGet4:cToolTip:= "Informe um diretorio que esta dentro do ROOTPATH"
oGet4:bSetGet := {|u| If(PCount()>0,cDP:=u,cDP) }
oGet4:bF3 := {|| cDP:=cGetFile("Todos Arquivos (*.*)     | *.* | ","Escolha o diretorio",0,"SERVIDOR\",.F.,GETF_RETDIRECTORY)}

oGet5 := TGET():New(,,{|u| If(PCount()>0,cDT:=u,cDT) },oDlg,257)
oGet5:cName := "oGet5"
oGet5:nLeft := 165
oGet5:nTop := 58
oGet5:nWidth := 267
oGet5:nHeight := 21
oGet5:lShowHint := .T.
oGet5:lReadOnly := .F.
oGet5:Align := 0
oGet5:cVariable := "cDT"
oGet5:lVisibleControl := .T.
oGet5:lPassword := .F.
oGet5:lHasButton := .F.
oGet5:cToolTip:= "Informe um diretorio que esta dentro do ROOTPATH"
oGet5:bF3 := {|| cDT:=cGetFile("Todos Arquivos (*.*)     | *.* | ","Escolha o diretorio",0,"SERVIDOR\",.F.,GETF_RETDIRECTORY)}
oGet5:bSetGet := {|u| If(PCount()>0,cDT:=u,cDT) }

oSBtn7 := SBUTTON():Create(oDlg)
oSBtn7:cName := "oSBtn7"
oSBtn7:cCaption := "oSBtn7"
oSBtn7:nLeft := 321
oSBtn7:nTop := 104
oSBtn7:nWidth := 52
oSBtn7:nHeight := 22
oSBtn7:lShowHint := .F.
oSBtn7:lReadOnly := .F.
oSBtn7:Align := 0
oSBtn7:lVisibleControl := .T.
oSBtn7:nType := 1
oSBtn7:bAction := {|| Processa({|| AtuSXTemplate(AllTrim(cDP),AllTrim(cDT))},"Atualizando dados"),oDlg:End() }

oSBtn8 := SBUTTON():Create(oDlg)
oSBtn8:cName := "oSBtn8"
oSBtn8:cCaption := "oSBtn8"
oSBtn8:nLeft := 385
oSBtn8:nTop := 104
oSBtn8:nWidth := 52
oSBtn8:nHeight := 22
oSBtn8:lShowHint := .F.
oSBtn8:lReadOnly := .F.
oSBtn8:Align := 0
oSBtn8:lVisibleControl := .T.
oSBtn8:nType := 2
oSBtn8:bAction := {|| oDlg:End() }

oDlg:Activate()

Return

Static Function AtuSXTemplate(cDP,cDT)
Local nOpca  := 0
Local cArqSx2:= "SX2" + SM0->M0_CODIGO + "0"
Local cIndSx2:= cArqSx2
Local cIndex1:= ""
Local cIndex2:= ""
Local cCampo := ""
Local nI     := 0
Local nIndex1:= 0
Local nIndex2:= 0
Local nStru  := 0 
Local nX     := 0
Local aStru  := {}
Local aArq   := {{"SIX990.DBF","SIXP","SIXT","INDICE+ORDEM+CHAVE"},;
				 {"SX1990.DBF","SX1P","SX1T","X1_GRUPO+X1_ORDEM+X1_PERGUNT"},;
				 {"SX2990.DBF","SX2P","SX2T","X2_CHAVE+X2_ARQUIVO"},;
				 {"SX3990.DBF","SX3P","SX3T","X3_ARQUIVO+X3_CAMPO"},;
				 {"SX5990.DBF","SX5P","SX5T","X5_FILIAL+X5_TABELA+X5_CHAVE"},;
				 {"SX6990.DBF","SX6P","SX6T","X6_FIL+X6_VAR"},;
				 {"SX7990.DBF","SX7P","SX7T","X7_CAMPO+X7_SEQUENC+X7_CDOMIN"},;
			  	 {"SX8.DBF"   ,"SX8P","SX8T","X8_FILIAL"},;
			  	 {"SX9990.DBF","SX9P","SX9T","X9_SEQUENC+X9_IDENT"},;
			  	 {"SXA990.DBF","SXAP","SXAT","XA_ALIAS+XA_ORDEM+XA_DESCRIC"},;
			  	 {"SXB990.DBF","SXBP","SXBT","XB_ALIAS+XB_TIPO+XB_SEQ"},;
			  	 {"SXE990.DBF","SXEP","SXET","XE_FILIAL",},;
			  	 {"SXF990.DBF","SXFP","SXFT","XF_FILIAL"},;
			  	 {"SXG990.DBF","SXGP","SXGT","XG_GRUPO"},;
			  	 {"SXN990.DBF","SXNP","SXNT","XN_CODPROC"}}
			  	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Definiciao array aArq     ³
//³                          ³
//³aArq[X,1] = ARQUIVO       ³
//³aArq[X,2] = ALIAS PADRAO  ³
//³aArq[X,3] = ALIAS TEMPLATE³
//³aArq[X,4] = EXP. INDICE   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ So continua se conseguir abrir o SX2 como exclusivo          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If !MsgYesNo("Este processo ira atualizar os dicionarios de dados e as tabelas "+;
			"para o funcionamento do Template de Construção Civil e Terraplenagem."+Chr(10)+Chr(13)+;
			"Confirma a atualizacao dos dados do Template CCT ?","Atualizacao de Dados") .And. OpenSX2Excl(cArqSx2,cIndSx2) //
	Return
EndIf

ProcRegua(1)
IncProc("Verificando integridade dos dicionarios....")

OpenSm0Excl()
dbSelectArea("SM0")
dbGotop()
While !Eof()
	RpcSetType(2)
	RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
	SM0->(dbSkip())
	nRecno := SM0->(Recno())
	SM0->(dbSkip(-1))
	RpcClearEnv()
	OpenSm0Excl()
	SM0->(DbGoTo(nRecno))
End

dbSelectArea("SM0")
dbGotop()
While !Eof()
	RpcSetType(2)
	RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)

	ProcRegua(Len(aArq))			  
	
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³Verifica se o diretorio esta correto.³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	cDP:= IIf(SubStr(cDP,Len(cDP),1) <> "\",cDP+"\",cDP)
	cDT:= IIf(SubStr(cDT,Len(cDT),1) <> "\",cDT+"\",cDT)
	
	For nI:= 1 To Len(aArq)
		If File(cDP+aArq[nI,1]) .And. File(cDT+aArq[nI,1])	
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se o arquivo padrao esta aberto.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (Select(aArq[nI,2]) == 0)
				cIndex1:= aArq[nI,2]+"I"
				dbUseArea(.T.,,cDP+aArq[nI,1],aArq[nI,2])
				dbCreateIndex(cIndex1,aArq[nI,4],{||aArq[nI,4]})
				dbSetIndex(cIndex1)
				dbGoTop()
			Else
				dbSelectArea(aArq[nI,2])    
				dbSetIndex(cIndex1)
				dbGoTop()
			EndIf
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Verifica se o arquivo template esta aberto.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			If (Select(aArq[nI,3]) == 0)
				cIndex2:= aArq[nI,3]+"I"
				dbUseArea(.T.,,cDT+aArq[nI,1],aArq[nI,3])
				dbCreateIndex(cIndex2,aArq[nI,4],{||aArq[nI,4]})
				dbSetIndex(cIndex2)
				dbGoTop()
			Else
				dbSelectArea(aArq[nI,3])    
				dbSetIndex(cIndex2)
				dbGoTop()
			EndIf
	
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Armazena a estrutura do arquivo a ser gravado.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			aStru:= &(aArq[nI,2]+"->(dbStruct())")
	
			While !Eof()
				
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ8¿
				//³Pesquisa no arquivo padrao se existe o registro do template.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ8Ù
				dbSelectArea(aArq[nI,2])
				dbSetIndex(cIndex1)
	
				If MsSeek(&(aArq[nI,3]+"->("+aArq[nI,4]+")"))
					RLock()
				Else
					Append Blank
				EndIf
	
				//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
				//³Grava os registros dos templates no arquivo padrao.³
				//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
				For nStru:= 1 To Len(aStru)			
					cCampo:= aStru[nStru,1]
					Replace &(aArq[nI,2]+"->"+cCampo) With &(aArq[nI,3]+"->(FieldGet(FieldPos('"+cCampo+"')))")
				Next nStru
	
				If (aArq[nI,2] == "SX3P")                  
					Replace &(aArq[nI,2]+"->X3_ORDEM") With "ZZ"
				EndIf
				
				If (aArq[nI,3] == "SX3T") .And. (aScan(aArqUpd,&(aArq[nI,3]+"->X3_ARQUIVO")) == 0)
					aAdd(aArqUpd,&(aArq[nI,3]+"->X3_ARQUIVO"))
				EndIf
				dbCommit()
	
				dbSelectArea(aArq[nI,3])    
				dbSkip()
			End
		EndIf
	
		&(aArq[nI,2]+"->dbCloseArea()")
		&(aArq[nI,3]+"->dbCloseArea()")
		FErase(cIndex1)
		FErase(cIndex2)
		
		IncProc("Atualizando " + aArq[nI,1])
	Next nI

	__SetX31Mode(.F.)
	For nX := 1 To Len(aArqUpd)
		IncProc("Atualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]")
		If Select(aArqUpd[nx])>0
			dbSelecTArea(aArqUpd[nx])
			dbCloseArea()
		EndIf
		X31UpdTable(aArqUpd[nx])
		If __GetX31Error()
			MsgAlert(__GetX31Trace())
			MsgAlert("Atencao!","Ocorreu um erro desconhecido durante a atualizacao da tabela : "+ aArqUpd[nx] + ". Verifique a integridade do dicionario e da tabela.")
		EndIf
	Next nX		
	
	SM0->(dbSkip())
	nRecno := SM0->(Recno())
	SM0->(dbSkip(-1))
	RpcClearEnv()
	OpenSm0Excl()
	SM0->(DbGoTo(nRecno))
	
	MsgInfo("Atualização realizada com sucesso !!!")
End	

Return