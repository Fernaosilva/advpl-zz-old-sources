#include "Protheus.ch"


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMS       ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de atualizacao de ambiente para o SIGAPMS         ³±±
±±³          ³ configurando o SX2,SX3 e SX6.                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function CriaEnt()
Local nOpca      := 0
Local aAreaSIX   := SIX->(GetArea())
Local aAreaSX1   := SX1->(GetArea())
Local aAreaSX2   := SX2->(GetArea())
Local aAreaSX3   := SX3->(GetArea())
Local aAreaSX5   := SX5->(GetArea())
Local aAreaSX6   := SX6->(GetArea())
Local aAreaSX7   := SX7->(GetArea())
Local aAreaSXA   := SXA->(GetArea())
Local aAreaSXB   := SXB->(GetArea())
Local cArqSx2    := "SX2" + SM0->M0_CODIGO + "0"
Local cIndSx2    := cArqSx2

PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}

#IFDEF TOP
	TCInternal(5,'*OFF') //-- Desliga Refresh no Lock do Top
#ENDIF

cMens := "Atencao !" + Chr(13) +; //
		 "Esta rotina ira atualizar os dicionarios de dados" + Chr(13) +; //
		 "para a utilizacao das novas funcionalidades da Lei 10925." + Chr(13) +; //
		 "Nao deve existir usuarios utilizando o sistema durante a atualizacao!" //

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ So continua se conseguir abrir o SX2 como exclusivo          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Aviso("Atualizacao de Dados  v. ", cMens,{"OK","Cancela"},3) == 1 .And. OpenSX2Excl(cArqSx2,cIndSx2) //
	cMens := "Os novos campos serao criados no dicionario de dados" + chr(13)+; //
			 "e nos arquivos do sistema."+chr(13)+; 
			 "Confirma a operacao ?"
		 
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ So continua se usuario autorizar criacao no SX3              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	Processa({|lEnd| CriaProc(@lEnd)},"Processando","Aguarde , processando preparacao dos arquivos",.F.)
EndIf


RestArea(aAreaSIX)
RestArea(aAreaSX1)
RestArea(aAreaSX2)
RestArea(aAreaSX3)
RestArea(aAreaSX5)
RestArea(aAreaSX6)
RestArea(aAreaSX7)
RestArea(aAreaSXA)
RestArea(aAreaSXB)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CriaProc  ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CriaProc(lEnd)
Local cTexto	:= ''
Local cFile    :=""
Local cMask    := "Arquivos Texto (*.TXT) |*.txt|"
Local cCodigo  := "DM"
Local nRecno   := 0
Local nX       := 0

ProcRegua(1)
IncProc("Verificando integridade dos dicionarios....")

cTexto += Replicate("-",128)+CHR(13)+CHR(10)
cTexto += "Empresa : "+SM0->M0_CODIGO+" Filial : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME+CHR(13)+CHR(10)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza o dicionario de arquivos.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc("Analisando Dicionario de Arquivos...") //
cTexto += DicAtuSX2()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza o dicionario de dados.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IncProc("Analisando Dicionario de Dados...") //
cTexto += DicAtuSX3()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Atualiza os indices.³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
ProcRegua(2)
IncProc("Analisando Indices...") //
cTexto += DicAtuSIX()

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
Next nX		

cTexto := "Log da atualizacao "+CHR(13)+CHR(10)+cTexto
__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
DEFINE MSDIALOG oDlg TITLE "Atualizacao concluida." From 3,0 to 340,417 PIXEL
@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL 
oMemo:bRClicked := {||AllwaysTrue()}
oMemo:oFont:=oFont

DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."


ACTIVATE MSDIALOG oDlg CENTER


Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³DicAtuSIX ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function DicAtuSIX()
//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME
Local cTexto := ''
Local lSIX	 := .F.
Local lNew	 := .F.
Local aSIX   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cAlias := ''

aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME"}
Aadd(aSIX,{"SFQ","1","FQ_FILIAL+FQ_ENTORI+FQ_PREFORI+FQ_NUMORI+FQ_PARCORI+FQ_TIPOORI+FQ_CFORI+FQ_LOJAORI","FILIAL+ENTIDADE+PREFIXO+NUMERO+PARCELA+TIPO+CLIENTE+LOJA","FILIAL+ENTIDADE+PREFIXO+NUMERO+PARCELA+TIPO+CLIENTE+LOJA","FILIAL+ENTIDADE+PREFIXO+NUMERO+PARCELA+TIPO+CLIENTE+LOJA","S","",""})
Aadd(aSIX,{"SFQ","2","FQ_FILIAL+FQ_ENTDES+FQ_PREFDES+FQ_NUMDES+FQ_PARCDES+FQ_TIPODES+FQ_CFDES+FQ_LOJADES","FILIAL+ENTIDADE+PREFIXO+NUMERO+PARCELA+TIPO+CLIENTE+LOJA","FILIAL+ENTIDADE+PREFIXO+NUMERO+PARCELA+TIPO+CLIENTE+LOJA","FILIAL+ENTIDADE+PREFIXO+NUMERO+PARCELA+TIPO+CLIENTE+LOJA","S","",""})
	
ProcRegua(Len(aSIX))

dbSelectArea("SIX")
dbSetOrder(1)

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If !dbSeek(aSIX[i,1]+aSIX[i,2])
			lNew:= .T.
		Else
			lNew:= .F.
		EndIf
		
		If lNew.Or.UPPER(Alltrim(aSIX[i,3]))!=UPPER(AllTrim(CHAVE))
			aAdd(aArqUpd,aSIX[i,1])		
			lSIX := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias += aSIX[i,1]+"/"
			EndIf
	
			RecLock("SIX",lNew)
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
		EndIf
		IncProc("Atualizando Indices...") //
	EndIf
Next i

If lSIX
	cTexto += "Indices atualizados  : "+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³DicAtuSX2 ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function DicAtuSX2()
//X2_CHAVE X2_PATH X2_ARQUIVOC,X2_NOME,X2_NOMESPAC X2_NOMEENGC X2_DELET X2_MODO X2_TTS X2_ROTINA
Local aSX2   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cTexto := ''
Local lSX2	 := .F.
Local cAlias := ''
Local cPath
Local cNome


If (cPaisLoc == "BRA")
	aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPAC","X2_NOMEENGC","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA"}
Else
	aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA"}
EndIf

aAdd(aSX2,{"SFQ","\DADOSADV\","SFQ990","AMARRACAO DE PARCELAS","AMARRACAO DE PARCELAS","AMARRACAO DE PARCELAS",0,"E","N",""})	

ProcRegua(Len(aSX2))

dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("SE1")
cPath := SX2->X2_PATH
cNome := Substr(SX2->X2_ARQUIVO,4,5)
cModo	:= SX2->X2_MODO

For i:= 1 To Len(aSX2)
	If !Empty(aSX2[i][1])
		If !dbSeek(aSX2[i,1])	
			lSX2	:= .T.
			If !(aSX2[i,1]$cAlias)
				cAlias += aSX2[i,1]+"/"
			EndIf
			RecLock("SX2",.T.)
			For j:=1 To Len(aSX2[i])
				If FieldPos(aEstrut[j]) > 0
					FieldPut(FieldPos(aEstrut[j]),aSX2[i,j])
				EndIf
			Next j
			SX2->X2_PATH := cPath
			SX2->X2_ARQUIVO := aSX2[i,1]+cNome
			SX2->X2_MODO		:= cModo
			dbCommit()
			MsUnLock()
			IncProc("Atualizando Dicionario de Arquivos...") //
		EndIf
	EndIf
Next i

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSAtuSX3 ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX3                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function DicAtuSX3()
//	X3_ARQUIVO X3_ORDEM   X3_CAMPO   X3_TIPO    X3_TAMANHO X3_DECIMAL X3_TITULO  X3_TITSPA  X3_TITENG
//  X3_DESCRIC X3_DESCSPA X3_DESCENG X3_PICTURE X3_VALID   X3_USADO   X3_RELACAO X3_F3      X3_NIVEL
//  X3_RESERV  X3_CHECK   X3_TRIGGER X3_PROPRI  X3_BROWSE  X3_VISUAL  X3_CONTEXT X3_OBRIGAT X3_VLDUSER
//  X3_CBOX    X3_CBOXSPA X3_CBOXENG X3_PICTVAR X3_WHEN    X3_INIBRW  X3_GRPSXG  X3_FOLDER

Local aSX3   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX3	 := .F.
Local cTexto := ''
Local cAlias := ''

aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL","X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
			"X3_DESCRIC","X3_DESCSPA","X3_DESCENG","X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
			"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER","X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
			"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG","X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,"X3_GRPSXG" ,"X3_FOLDER","X3_PYME"}
			
Aadd(aSX3,{"SFQ","01","FQ_FILIAL" ,"C",2                    ,0,"Filial"      ,"Filial"     ,"Filial"	   ,"Filial do Sistema" ,"Filial do Sistema" ,"Filial do Sistema" ,"@!","" ,"€€€€€€€€€€€€€€€",""	,"",1,""	,"",""	,"","N",""	,"","","","","","","","","",""   ,"1"})
Aadd(aSX3,{"SFQ","02","FQ_ENTORI" ,"C",3                    ,0,"Ent. Orig."  ,"Ent. Orig." ,"Ent. Orig." ,"Entidade Destino" ,"Entidade Original" ,"Entidade Original" ,"@!","" ,"€€€€€€€€€€€€€€€",""	,"",1,""	,"",""	,"","N",""	,"","","","","","","","","",""   ,"1"})
Aadd(aSX3,{"SFQ","03","FQ_PREFORI","C",3                    ,0,"Pref.Orig."  ,"Pref.Orig." ,"Pref.Orig." ,"Prefixo Original"  ,"Prefixo Original"  ,"Prefixo Original"  ,"@!","" ,"€€€€€€€€€€€€€€€",""	,"",1,""	,"",""	,"","N",""	,"","","","","","","","","",""   ,"1"})
Aadd(aSX3,{"SFQ","04","FQ_NUMORI" ,"C",6                    ,0,"Num.Orig."   ,"Num.Orig."  ,"Num. Orig." ,"Numero Original"   ,"Numero Original"   ,"Numero Original"   ,"@!","" ,"€€€€€€€€€€€€€€€",""	,"",1,""	,"",""	,"","N",""	,"","","","","","","","","",""   ,"1"})
Aadd(aSX3,{"SFQ","05","FQ_PARCORI","C",Len(SE1->E1_PARCELA),0,"Parc.Orig."  ,"Parc.Orig." ,"Parc.Orig." ,"Parcela Original"  ,"Parcela Original"  ,"Parcela Original"  ,"@!","" ,"€€€€€€€€€€€€€€€",""	,"",1,""	,"",""	,"","N",""	,"","","","","","","","","","011","1"})
Aadd(aSX3,{"SFQ","06","FQ_TIPOORI","C",3                    ,0,"Tipo Orig."  ,"Tipo Orig." ,"Tipo Orig." ,"Tipo Original"     ,"Tipo Original"     ,"Tipo Original"     ,"@!","" ,"€€€€€€€€€€€€€€€",""	,"",1,""	,"",""	,"","N",""	,"","","","","","","","","",""   ,"1"})
Aadd(aSX3,{"SFQ","07","FQ_CFORI"  ,"C",6                    ,0,"Cliente"     ,"Cliente"    ,"Cliente"    ,"Cliente Original"  ,"Cliente Original"  ,"Cliente Original"  ,"@!","" ,"€€€€€€€€€€€€€€€",""	,"",1,""	,"",""	,"","N",""	,"","","","","","","","","","001","1"})
Aadd(aSX3,{"SFQ","08","FQ_LOJAORI","C",2                    ,0,"Loja"        ,"Loja"       ,"Loja"       ,"Loja Original"     ,"Loja Original"     ,"Loja Original"     ,"@!","" ,"€€€€€€€€€€€€€€€",""	,"",1,""	,"",""	,"","N",""	,"","","","","","","","","","002","1"})
Aadd(aSX3,{"SFQ","09","FQ_SEQORI" ,"C",2                    ,0,"Seq.Orig."   ,"Seq.Orig."  ,"Seq.Orig."  ,"Sequencia Original","Sequencia Original","Sequencia Original","@!","" ,"€€€€€€€€€€€€€€€",""	,"",1,""	,"",""	,"","N",""	,"","","","","","","","","",""   ,"1"})

Aadd(aSX3,{"SFQ","10","FQ_ENTDES" ,"C",3                    ,2,"Ent. Dest."  ,"Ent. Dest." ,"Ent. Dest." ,"Entidade Destino"  ,"Entidade Destino"  ,"Entidade Destino"  ,"@!","" ,"€€€€€€€€€€€€€€€",""	,"",1,""	,"",""	,"","N",""	,"","","","","","","","","",""   ,"1"})
Aadd(aSX3,{"SFQ","11","FQ_PREFDES","C",3                    ,0,"Pref.Dest."  ,"Pref.Dest." ,"Pref.Dest." ,"Prefixo Destino"  ,"Prefixo Destino"  ,"Prefixo Destino"    ,"@!","" ,"€€€€€€€€€€€€€€€",""	,"",1,""	,"",""	,"","N",""	,"","","","","","","","","",""   ,"1"})
Aadd(aSX3,{"SFQ","12","FQ_NUMDES" ,"C",6                    ,0,"Num.Dest."   ,"Num.Dest."  ,"Num. Dest." ,"Numero Destino"   ,"Numero Destino"   ,"Numero Destino"     ,"@!","" ,"€€€€€€€€€€€€€€€",""	,"",1,""	,"",""	,"","N",""	,"","","","","","","","","",""   ,"1"})
Aadd(aSX3,{"SFQ","13","FQ_PARCDES","C",Len(SE2->E2_PARCELA),0,"Parc.Dest."  ,"Parc.Dest." ,"Parc.Dest." ,"Parcela Destino"  ,"Parcela Destino"  ,"Parcela Destino"    ,"@!","" ,"€€€€€€€€€€€€€€€",""	,"",1,""	,"",""	,"","N",""	,"","","","","","","","","","011","1"})
Aadd(aSX3,{"SFQ","14","FQ_TIPODES","C",3                    ,0,"Tipo Dest."  ,"Tipo Dest." ,"Tipo Dest." ,"Tipo Destino"     ,"Tipo Destino"     ,"Tipo Destino"       ,"@!","" ,"€€€€€€€€€€€€€€€",""	,"",1,""	,"",""	,"","N",""	,"","","","","","","","","",""   ,"1"})
Aadd(aSX3,{"SFQ","15","FQ_CFDES"  ,"C",6                    ,0,"Cliente"     ,"Cliente"    ,"Cliente"    ,"Cliente Destino"  ,"Cliente Destino"  ,"Cliente Destino"    ,"@!","" ,"€€€€€€€€€€€€€€€",""	,"",1,""	,"",""	,"","N",""	,"","","","","","","","","","001","1"})
Aadd(aSX3,{"SFQ","16","FQ_LOJADES","C",2                    ,0,"Loja"        ,"Loja"       ,"Loja"       ,"Loja Destino"     ,"Loja Destino"     ,"Loja Destino"       ,"@!","" ,"€€€€€€€€€€€€€€€",""	,"",1,""	,"",""	,"","N",""	,"","","","","","","","","","002","1"})


ProcRegua(Len(aSX3))

dbSelectArea("SX3")
dbSetOrder(2)

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(aSX3[i,3])	
			lSX3	:= .T.
			If !(aSX3[i,1]$cAlias)
				cAlias += aSX3[i,1]+"/"
				aAdd(aArqUpd,aSX3[i,1])
			EndIf
			RecLock("SX3",.T.)
			For j:=1 To Len(aSX3[i])		
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSX3[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			IncProc("Atualizando Dicionario de Dados...") //
		EndIf
	EndIf
Next i

If lSX3
	cTexto := 'Tabelas atualizadas : '+cAlias+CHR(13)+CHR(10)
EndIf

Return cTexto


