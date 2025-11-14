#include "protheus.ch"

#define NAME_PROC    "Correccion Monetaria"
#define LAST_UPDATED "11/02/2014"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuArqIPC³ Autor ³ Paulo Augusto         ³ Data ³27/03/2006 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de atualizacao de ambiente para a correcao        ³±±
±±³          ³ monetaria                                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Protheus                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AtuArqCOR()

cArqEmp := "SigaMat.Emp"
nModulo		:= 44
__cInterNet := Nil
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

If Aviso("Actualizacion del  Diccionario. " + LAST_UPDATED  ,"Esta rutina tiene como objetivo hacer la actualizacion del diccionario de datos de acuerdo con las necesidades de la "+NAME_PROC+" Release "+LAST_UPDATED+"."+CHR(13)+CHR(10)+"Para mayor seguridad, debe hacer un backup de los diccionarios y de la  base de datos del sistema antes da ejecutar la rutina. Esta rutina debe ser ejecutada en  modo exclusivo.",{"Continuar","Salir"})==1
	lEmpenho	:= .F.
	lAtuMnu		:= .F.

	DEFINE WINDOW oMainWnd FROM 0, 0 TO 1, 1 TITLE "Efectuando la actualizacion del  Diccionario"+NAME_PROC

	ACTIVATE WINDOW oMainWnd ICONIZED ON INIT (OpenSm0Excl(),lHistorico 	:= MsgYesNo("Sistema en modo exclusivo - Ok !"+CHR(13)+CHR(10)+"Desea continuar con a actualizacion del Diccionario "+NAME_PROC+" Release " + LAST_UPDATED + " ahora ? ", "Atencion"),If(lHistorico,(Processa({|lEnd| UPDSFR(@lEnd)},"Procesando Atuaclizacion "+NAME_PROC,"Aguarde, actualizando los archivos",.F.) , oMainWnd:End()),oMainWnd:End()))
EndIf																		

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³Proc      ³ Autor ³Paulo Augusto          ³ Data ³27/03/06  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao dos arquivos           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function UpdSFR(lEnd)
Local cTexto   := ''
Local cFile    :=""
Local nRecno   := 0
Local nX       :=0
Local cMask    := "Archivos Texto (*.txt) |*.txt|"

ProcRegua(1)
IncProc("Verificando la integridade de los diccionarios....")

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
EndDo
IncProc("Verificando integridade de los diccionarios....")

dbSelectArea("SM0")
dbGotop()
While !Eof()
		RpcSetType(2)
		RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += "Empresa : "+SM0->M0_CODIGO+" Sucursal : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME+CHR(13)+CHR(10)

		// atualiza SX2 - dicionario de arquivos
		IncProc("[" + AllTrim(SM0->M0_CODIGO) + "/" + AllTrim(SM0->M0_CODFIL) + "] " + ;
		        "Actualizando diccionario de archivo...")		        
		cTexto += PMSAtuSX2()
				
		// atualiza SX3 - dicionario de dados
		IncProc("[" + AllTrim(SM0->M0_CODIGO) + "/" + AllTrim(SM0->M0_CODFIL) + "] " + ;
		        "Actualizando diccionario de datos...")		        
		cTexto += PMSAtuSX3()
		

		// atualiza SIX - indices
		IncProc("[" + AllTrim(SM0->M0_CODIGO) + "/" + AllTrim(SM0->M0_CODFIL) + "] " + ;
		        "Actualizando archivo de indices...")		        
		cTexto += PMSAtuSIX()
		     
		ProcRegua(Len(aArqUpd))
		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc("Actualizando estruturas. Aguarde... ["+aArqUpd[nx]+"]"+"Empresa : "+SM0->M0_CODIGO+" Sucursal : "+SM0->M0_CODFIL+"-"+SM0->M0_NOME)
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso("Atencao!","Ocorreu um error  desconocido durante la actualizacion da tabla : "+ aArqUpd[nx] + ". Verifique la integridade del diccionario e de la tabla.",{"Continuar"},2)
				cTexto += "Ocorreu un error desconhecido durante la atualizacion de la estrutura da tabla : "+aArqUpd[nx] +CHR(13)+CHR(10)
			EndIf
		Next nX		
	
		SM0->(dbSkip())
		nRecno := SM0->(Recno())
		SM0->(dbSkip(-1))
		RpcClearEnv()
		OpenSm0Excl()
		SM0->(DbGoTo(nRecno))
EndDo

dbSelectArea("SM0")
dbGotop()
RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL,,,,, { "AE1" })

cTexto := "Log de actualizacion "+CHR(13)+CHR(10)+cTexto
__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
DEFINE FONT oFont NAME "Mono AS" SIZE 5,12   //6,15
DEFINE MSDIALOG oDlg TITLE "Atualizacion concluyda." From 3,0 to 340,417 PIXEL
@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL 
oMemo:bRClicked := {||AllwaysTrue()}
oMemo:oFont:=oFont

DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.T.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL 


ACTIVATE MSDIALOG oDlg CENTER


Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSAtuSIX ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSAtuSIX()
//INDICE ORDEM CHAVE DESCRICAO DESCSPA DESCENG PROPRI F3 NICKNAME
Local cTexto := ''
Local lSIX   := .F.
Local lNew   := .F.
Local aSIX   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local cAlias := ''

aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME"}
//Aadd(aSIX,{"SNF","1","NF_FILIAL+NF_AMAQUIS+NF_MCALC","Filial+ Ano/Mes Aquisicao+ Mes de calculo","Sucursal+ Ano/Mes Aquisicion + Mes de depreciacion","Filial+ Ano/Mes + Mes de calculo","S","",""})

Aadd(aSIX,{"SIE","1","IE_FILIAL+IE_EXERCIC+IE_MES","Exercicio + Mes","Ejercicio + Mes"," Fiscal Year + Month","S","",""})
Aadd(aSIX,{"SIE","2","IE_FILIAL+IE_SEQ","Sequencia","Secuencia","Sequence" ,"S","",""})
Aadd(aSIX,{"SFR","1","FR_FILIAL+FR_CARTEI+FR_CHAVOR+DTOS(FR_DATADI)","  Carteira + Chave Origem + Data Ajuste","Cartera + LLave origen + Fecha Ajuste","        ","S","",""})
Aadd(aSIX,{"SFR","2","FR_FILIAL+FR_CARTEI+FR_CHAVDE+DTOS(FR_DATADI)", "Carteira + Chave Dest. + Data Ajuste"," Cartera + LLave Dest. + Fecha Ajuste","          ","S","",""})
Aadd(aSIX,{"SFR","3","FR_FILIAL+FR_CARTEI+FR_TIPODI+FR_SEQUEN+FR_CHAVOR+DTOS(FR_DATADI)" ," Carteira + Data Ajuste + Seq de baixa + Chave Origem + Data Ajuste ","  Cartera + Fecha Ajuste + Seq de baja + LLave origen + Fecha Ajuste","        ","S","",""})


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
	
			cTexto  += (aSix[i][1] + " - " + aSix[i][3] + Chr(13) + Chr(10))
				
			RecLock("SIX",lNew)
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
		EndIf
	EndIf
Next i

If lSIX
	cTexto := "Indices actualizados  : " + cAlias + CHR(13) + CHR(10) + cTexto
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³PMSAtuSX2 ³ Autor ³Fabio Rogerio Pereira  ³ Data ³19/02/02  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Implantacao PMS                                            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function PMSAtuSX2()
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
Local cArquivo:=""


aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA"}

cArquivo:="SFR"+Alltrim(SM0->M0_CODIGO)
aAdd(aSX2,{"SFR","\DADOSADV\",cArquivo,"Valores de Correcao","Valores de Correcao","Valores de Correcao",0,"E","N",""})	
aAdd(aSX2,{"SIE","\DADOSADV\",cArquivo,"Indice de Ajuste por Inflacao","Indice de Ajuste por Inflacion","Adjustment index per inflation",0,"E","N",""})	
ProcRegua(Len(aSX2))

dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("SF1")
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
			SX2->X2_PATH    := cPath
			SX2->X2_ARQUIVO := aSX2[i,1]+cNome
			SX2->X2_MODO    := cModo
			dbCommit()
			MsUnLock()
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
Static Function PMSAtuSX3()
//	X3_ARQUIVO X3_ORDEM   X3_CAMPO   X3_TIPO    X3_TAMANHO X3_DECIMAL X3_TITULO  X3_TITSPA  X3_TITENG
//  X3_DESCRIC X3_DESCSPA X3_DESCENG X3_PICTURE X3_VALID   X3_USADO   X3_RELACAO X3_F3      X3_NIVEL
//  X3_RESERV  X3_CHECK   X3_TRIGGER X3_PROPRI  X3_BROWSE  X3_VISUAL  X3_CONTEXT X3_OBRIGAT X3_VLDUSER
//  X3_CBOX    X3_CBOXSPA X3_CBOXENG X3_PICTVAR X3_WHEN    X3_INIBRW  X3_GRPSXG  X3_FOLDER

Local aSX3   := {}
Local cOrdem
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX3	 := .F.
Local cTexto := ''
Local cAlias := ''

aEstrut := {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"	 ,"X3_TIPO"	,"X3_TAMANHO","X3_DECIMAL","X3_TITULO"		,"X3_TITSPA"	,"X3_TITENG"				,"X3_DESCRIC"			,"X3_DESCSPA"		     	,"X3_DESCENG"				,"X3_PICTURE"	,"X3_VALID"	,"X3_USADO"			,"X3_RELACAO"	,"X3_F3","X3_NIVEL","X3_RESERV"	,"X3_CHECK"	,"X3_TRIGGER"	,"X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT"	,"X3_OBRIGAT"	,"X3_VLDUSER"	,"X3_CBOX"							,"X3_CBOXSPA"						,"X3_CBOXENG"	,"X3_PICTVAR"	,"X3_WHEN"	,"X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL"		}

aAdd(aSX3, {"SE1"		,"19"		,"E1_DTDIFCA","D"		,   8		 ,  0		  ,"Dt. Ult.Dif.Fc.","Ult.Dif. "	,""          			,"Data ultima diferencia" ," Fecha ultima diferencia"	,"  "                       ,"  "			 ,"  "		,"€€€€€€€€€€€€€€€"		," "		,"     ",1, 		"þÀ"		,"  "       ,"  ",			"  "		,"N"		,"V"		,"R"			,"  "			,"  "			,"                               "	,"                                 "," "			," "			," "		," "		," "		," "		,"S"		," "		,""				})
aAdd(aSX3, {"SE2"		,"31"		,"E2_DTDIFCA","D"		,   8		 ,	0		  ,"Dt. Ult.Dif.Fc."," Ult.Dif.    ",""						,"Data ultima diferencia "," Fecha ultima diferencia"	,"  "                       ,"  "			 ,"  "      ,"€€€€€€€€€€€€€€€"		," "		,"     ",1,			"þÀ"        ,"  "       ,"  ",			"  "		,"N"		,"V"		,"R"			,"  "			,"  "			,"                               "	,"                                 "," "			," "			," "		," "		," "		," "		,"S"		," "		,""				})
aAdd(aSX3, {"SIE"		,"01"		,"IE_FILIAL ","C"		,   2		 ,  0		  ,"Filial      "	,"Sucursal   "	,"Branch      "			,"Filial do Sistema      ","Sucursal de Sistema      "	,"System Branch            ","@!"            ,"  "		,"€€€€€€€€€€€€€€€"		," "		,"     ",1,			"„€"		,"  "		,"  ",			"  "      	,"N"		,"A"		,"R"			,"  "			,"  "			,"                               "	,"                                 "," "			," "			," "		," "		," "		," "		,"S"		," "		,""				})
aAdd(aSX3, {"SIE"		,"02"		,"IE_MES    ","C"		,   2		 ,  0		  ,"Mes         "	," Mes       "	,"Month       "			,"Mes                    ","Mes                      "	,"Month                    ","99"            ,"  "		,"€€€€€€€€€€€€€€ "		," "		,"     ",1,			"ÿÀ"		,"  "		,"  ",			"  "      	,"S"		,"A"		,"R"			,"  "			,"  "			,"                               "	,"                                 "," "			," "			," "		," "		," "		," "		,"S"		," "		,""				})
aAdd(aSX3, {"SIE"		,"03"		,"IE_EXERCIC","C"		,   4		 ,  0		  ,"Exercicio   "	," Ejercicio  "	,"Fiscal Year "			,"Exercicio              "," Ejercicio               "	," Fiscal Year             "," 9999"     	 ,"  "		,"€€€€€€€€€€€€€€ "		," "		,"     ",1,			"ÿÀ"		,"  "		,"  ",			"  "      	,"S"		,"A"		,"R"			,"  "			,"  "			,"                               "	,"                                 "," "			," "			," "		," "		," "		," "		,"S"		," "		,""				})
aAdd(aSX3, {"SIE"		,"04"		,"IE_INDICE ","N"		,  10		 ,  4		  ,"Indice acum "	," Indice acum"	,"Accum.Index "			,"Indice acumulado       ","Indice acumulado         "	,"Accum.Index              ","@R 99,999.9999","  "		,"€€€€€€€€€€€€€€ " 		," "		,"     ",1,			"þÀ"		,"  "		,"  ",			"  "      	,"S"		,"A"		,"R"			,"  "			,"  "			,"                               "	,"                                 "," "			," "			," "		," "		," "		," "		,"S"		," "		,""				})
aAdd(aSX3, {"SIE"		,"05"		,"IE_DTAJUS ","D"		,   8		 ,  0		  ,"Data Ult Aju"	,"Fech Ult Aju"	,"Last Adj. Dt"			,"Data do ultimo ajuste  ","Fecha del ultimo ajuste  "	,"Last Adjustment Date     ","  "       	,"  "		," €€€€€€€€€€€€€€ "		," "		,"     ",1,			"þÀ"		,"  "		,"  ",			"  "      	,"S"		,"V"		,"R"			,"  "			,"  "			,"                               "	,"                                 "," "			," "			," "		," "		," "		," "		,"S"		," "		,""				})
aAdd(aSX3, {"SIE"		,"06"		,"IE_SEQ    ","C"		,  10		 ,  0		  ,"Sequencia   "	,"Secuencia   "	,"Sequence    "			,"Sequencia              ","Secuencia                "	,"Sequence                 ","@9"       	,"  "		," €€€€€€€€€€€€€€ "		," "		,"     ",1,			"þÀ"		,"  "		,"  ",			"  "      	,"N"		,"V"		,"R"			,"  "			,"  "			,"                               "	,"                                 "," "			," "			," "		," "		," "		," "		,"S"		," "		,""				})
aAdd(aSX3, {"SIE"		,"07"		,"IE_MOEDA  ","C"		,   5		 ,  0		  ,"Moeda Reaj. "	,"Moneda Reaj."	,"Adj.Currec. "			,"Moeda usada no reajuste","Moneda usada en el reajust"	,"Currency used for adjustm","@!"			,"  "		," €€€€€€€€€€€€€€ "		," "		,"     ",1,         "üÀ"		,"  "		,"  ",			"  "      	,"N"		,"V"		,"R"			,"  "			,"  "			,"                               "	,"                                 "," "			," "			," "		," "		," "		," "		,"S"		," "		,""				})
aAdd(aSX3, {"SFR"		,"01"		,"FR_FILIAL ","C"		,   2		 ,  0		  ,"Filial      "	," Sucursal    "," Branch     "			," Filial do sistema  "	," Sucursal del sistema"		,"System Branch "			,"@!"			,"  "		," €€€€€€€€€€€€€€€"		,"  "		,"     ",1,			"„€"		,"  "		,"  ",			"  "      	,"N"		,"  "		,"R"			,"  "			,"  "			,"                               "	,"                                 "," "			," "			," "		," "		," "		," "		,"S"		," "		,""				})
aAdd(aSX3, {"SFR"		,"02"		,"FR_CHAVOR ","C"		,  21		 ,  0		  ,"Chave Origem"	," Clave origen"," Origin key "			," Chave Origem      "	," LLave Origen   "		,"Origin key   "   					,"  "			,"  "		," €€€€€€€€€€€€€€ "	,"  "			,"     ",1,			"þÀ"		,"  "		,"  ",			"  "		,"S"		,"A"		,"R"			,"  "			,"  "			,"                               "	,"                                 "," "			," "			," "		," "		," "		," "		,"S"		," "		,""				})
aAdd(aSX3, {"SFR"		,"03"		,"FR_DATADI ","D"		,   8		 ,  0		  ,"Data Ajuste "	," Fecha del Ajuste"," Adj. date  "			," Data Ajuste   "		," Fecha Ajuste   "		,"Adjustment date "	,"  "			,"  "		," €€€€€€€€€€€€€€ "	,"  "			,"     ",1,			"þÀ"		,"  "		,"  ",			"  "		,"S"		,"A"		,"R"			,"  "			,"  "			,"                               "	,"                                 "," "			," "			," "		," "		," "		," "		,"S"		," "		,""				})
aAdd(aSX3, {"SFR"		,"04"		,"FR_VALOR  ","N"		,  14		 ,  2		  ,"Valor Ajuste"	," Valor Ajuste"," Adj. amount"			," Valor Ajuste    "	," Valor Ajuste   "		,"Adjustment amount","  "			,"  "		," €€€€€€€€€€€€€€ "	,"  "			,"     ",1,			"þÀ"		,"  "		,"  ",			"  "		,"S"		,"A"		,"R"			,"  "			,"  "			,"                               "	,"                                 "," "			," "			," "		," "		," "		," "		,"S"		," "		,""				})
aAdd(aSX3, {"SFR"		,"05"		,"FR_TXATU  ","N"		,  10		 ,  4		  ,"Taxa Ajuste "	," Tasa Ajuste "," Adj. rate  "			," Taxa Ajuste  "		," Tasa Ajuste    "		,"Adjustment rate "	,"  "			,"  "		," €€€€€€€€€€€€€€ "	,"  "			,"     ",1,			"þÀ"		,"  "		,"  ",			"  "		,"S"		,"A"		,"R"			,"  "			,"  "			,"                               "	,"                                 "," "			," "			," "		," "		," "		," "		,"S"		," "		,""				})
aAdd(aSX3, {"SFR"		,"06"		,"FR_CHAVDE ","C"		,  21		 ,  0		  ,"Chave Dest. "	," Clave Dest. "," Dest. key  "			," Chave Origem  "		," LLave Destino  "		,"Origin key      "	,"  "			,"  "		," €€€€€€€€€€€€€€ "	,"  "			,"     ",1,			"þÀ"		,"  "		,"  ",			"  "		,"S"		,"A"		,"R"			,"  "			,"  "			,"                               "	,"                                 "," "			," "			," "		," "		," "		," "		,"S"		," "		,""				})
aAdd(aSX3, {"SFR"		,"07"		,"FR_CARTEI ","C"		,   1		 ,  0		  ,"Carteira    "	," Cartera     "," Portfolio  "			," Carteira    "		," Cartera        "		,"Portfolio       "	,"  "			,"  "		," €€€€€€€€€€€€€€ "	,"  "			,"     ",1,			"þÀ"		,"  "		,"  ",			"  "		,"S"		,"A"		,"R"			,"  "			,"  "			,"                               "	,"                                 "," "			," "			," "		," "		," "		," "		,"S"		," "		,""				})
aAdd(aSX3, {"SFR"		,"08"		,"FR_TIPODI ","C"		,   1		 ,  0		  ,"Tipo Dif.   "	," Tipo Dif.   "," Diff. type "			," Tipo Dif.     "		," Tipo Dif.      "		,"Difference type "	,"  "			,"  "		," €€€€€€€€€€€€€€ "	,"  "			,"     ",1,			"þÀ"		,"  "		,"  ",			"  "		,"S"		,"A"		,"R"			,"  "			,"  "			,"                               "	,"                                 "," "			," "			," "		," "		," "		," "		,"S"		," "		,""				})
aAdd(aSX3, {"SFR"		,"09"		,"FR_ORDPAG ","C"		,   6		 ,  0		  ,"Ordem de pagto."," Orden de pag"," PaymentOrder"		," Ordem de pagamento"	," Orden de pago  "		,"Payment order   "	,"@!"			,"  "		," €€€€€€€€€€€€€€ "	,"  "			,"     ",1,			"þÀ"		,"  "		,"  ",			"  "		,"S"		,"A"		,"R"			,"  "			,"  "			,"                               " 	,"                                 "," "			," "			," "		," "		," "		," "		,"S"		," "		,""				})
aAdd(aSX3, {"SFR"		,"10"		,"FR_RECIBO ","C"		,   6		 ,  0		  ,"Recibo      "	," Recibo      "," Receipt    "			," Recibo       "		," Recibo         "		,"Receipt         "	,"@!"			,"  "		," €€€€€€€€€€€€€€ "	,"  "			,"     ",1,			"þÀ"		,"  "		,"  ",			"  "		,"S"		,"A"		,"R"			,"  "			,"  "			,"                    			 "	,"                                 "," "			," "			," "		," "		," "		," "		,"S"		," "		,""				})
aAdd(aSX3, {"SFR"		,"11"		,"FR_TXORI  ","N"		,  10		 ,  4		  ,"Taxa Base   "	," Tasa Base   ","            "			," Taxa Base   "		," Tasa Base      "		,"               "	,"  "			,"  "		," €€€€€€€€€€€€€€ "	,"  "			,"     ",1,			"þÀ"		,"  "		,"  ",			"  "		,"S"		,"A"		,"R"			,"  "			,"  "			,"                               "	,"                                 "," "			," "			," "		," "		," "		," "		,"S"		," "		,""				})
aAdd(aSX3, {"SFR"		,"12"		,"FR_CORANT ","N"		,  14		 ,  2		  ,"Ajuste Ant. "	," Ajuste Ant. ","            "			," Ajuste Anterior   "	," Ajuste Anterior "	,"               "	,"  "			,"  "		," €€€€€€€€€€€€€€ "	,"  "			,"     ",1,			"þÀ"		,"  "		,"  ",			"  "		,"S"		,"A"		,"R"			,"  "			,"  "			,"                               "	,"                                 "," "			," "			," "		," "		," "		," "		,"S"		," "		,""				})
aAdd(aSX3, {"SFR"		,"13"		,"FR_VALORI ","N"		,  14		 ,  2		  ,"Valor orig. "	," Valor orig. ","            "			," Valor original    "	," Valor original  "	,"               "	,"  "			,"  "		," €€€€€€€€€€€€€€ "	,"  "			,"     ",1,			"þÀ"		,"  "		,"  ",			"  "		,"S"		,"A"		,"R"			,"  "			,"  "			,"                               "	,"                                 "," "			," "			," "		," "		," "		," "		,"S"		," "		,""				})
aAdd(aSX3, {"SFR"		,"14"		,"FR_GEROU  ","C"		,   1		 ,  0		  ,"Dif. Gerada "	," Dif Generada","            "			," Diferenca gerada "	," Diferencia gerada "	,"               "	,"  "			,"  "		," €€€€€€€€€€€€€€ "	,"  "			,"     ",1,			"þÀ"		,"  "		,"  ",			"  "		,"S"		,"A"		,"R"			,"  "			,"  "			," 1=Financieira;2=Fiscal;3=Ambas"	," 1=Financiera;2=Fiscal;3=Ambas"	," "			," "			," "		," "		," "		," "		,"S"		," "		,""				})
aAdd(aSX3, {"SFR"		,"15"		,"FR_SEQUEN ","C"		,   2		 ,  0		  ,"Seq de baixa"	," Seq de baja ","            "			," Sequencia de baixa"	," Secuencia de baja "	,"               "	,"  "			,"  "		," €€€€€€€€€€€€€€ "	,"  "			,"     ",1,			"þÀ"		,"  "		,"  ",			"  "		,"S"		,"A"		,"R"			,"  "			,"  "			,"                               "	,"                                 "," "			," "			," "		," "		," "		," "		,"S"		," "		,""				})
aAdd(aSX3, {"SE1"		,"ZZ"		,"E1_CONVERT","C"		,   1		 ,  0		  ,"Id. Dif CambId.","Dif Camb "	," Id.diferencia de cambio ","Id. Difer. de cambio"	, "              " 	,"               "	,"  "			,"  "		," €€€€€€€€€€€€€€ "	,"  "			,"     ",1,			"þÀ"		,"  "		,"  ",			"  "		,"N"		,"A"		,"R"           	,"  "			,"  "			,"                               "	,"                                 "," "			," "			," "		," "		,"015"		," "		,"S"		," "		,""				})
aAdd(aSX3, {"SE2"		,"ZZ"		,"E2_CONVERT","C"		,   1		 ,  0		  ,"Id. Dif CambId.","Dif Camb "	," Id.diferencia de cambio ","Id. Difer. de cambio"	, "               "	,"               "	,"  "			,"  "		," €€€€€€€€€€€€€€ "	,"  "			,"     ",1,			"þÀ"		,"  "		,"  ",			"  "		,"N"		,"A"		,"R"           	,"  "			,"  "			,"                               "	,"                                 "," "			," "			," "		," "		,"015"		," "		,"S"		," "		,""				})
If cPaisLoc = "ARG"
	//             01           02        03            04           05          06           07               08               09                 10                      11                         12                             13                  14            15                 16                          17      18          19           20            21           22          23          24          25            26           27            28                                  29                            30           31            32        33          34          35          36        37            38
	//aAdd(aSX3, {"SIE"		  ,"01"		 ,"IE_FILIAL " ,"C"		   ,   2		    ,  0		     ,"Filial      "	 ,"Sucursal   "	,"Branch      "   ,"Filial do Sistema    ","Sucursal de Sistema     ","System Branch           "     ,"@!"               ,"  "		     ,"€€€€€€€€€€€€€€€"	," "		                  ,"     ",1         ,"„€"       ,"  "		   ,"  "        ,"  "       ,"N"	       ,"A"        ,"R"			   ,"  "			 ,"  "			,"                               "	,"                           "," "			 ," "			   ," "		 ," "		    ," "		    ," "	       ,"S"		  ," "		    ,""			})
	//aEstrut := {"X3_ARQUIVO","X3_ORDEM","X3_CAMPO"   ,"X3_TIPO"	,"X3_TAMANHO","X3_DECIMAL","X3_TITULO"		 ,"X3_TITSPA"	   ,"X3_TITENG"	   ,"X3_DESCRIC"			   ,"X3_DESCSPA"		     	   ,"X3_DESCENG"				        ,"X3_PICTURE"       ,"X3_VALID"	  ,"X3_USADO"			,"X3_RELACAO"	            ,"X3_F3","X3_NIVEL","X3_RESERV","X3_CHECK"	,"X3_TRIGGER","X3_PROPRI","X3_BROWSE","X3_VISUAL","X3_CONTEXT"	,"X3_OBRIGAT","X3_VLDUSER"	,"X3_CBOX"							      ,"X3_CBOXSPA"						,"X3_CBOXENG","X3_PICTVAR"	,"X3_WHEN","X3_INIBRW","X3_GRPSXG","X3_FOLDER","X3_PYME","X3_CONDSQL","X3_CHKSQL"}
	  aAdd(aSX3, {"SN3" ,      "88"	    ,"N3_CDPCOMM" ,"C"		   ,20		    ,0		     ,"Cta Dep Cor "  ,"Cta Dep Cor"	,"Cur Dep Acnt"   ,"Conta Deprec Correcao","Cuenta Deprec Correcion"	,"Adjust Depreciation Acnt"     ,"@!"               ,"AFA010CTA()"  ,"€€€€€€€€€€€€€€ "	," ","CT1",  1         ,"þÀ"       ,"  "        ,"  "        ,"S"        ,"S"		    ,""		    ,""			   ,""          ,"  "         ,"                               "	,"                           "," "			 ," "			   ," "      ," "		    ," "		    ," "	       ,"S"		  ," "		   ,""			})
	  aAdd(aSX3, {"SN3" ,      "89"	    ,"N3_CDPCOMA" ,"C"		   ,20		    ,0		     ,"Cta Dep AC Cor","Cta Dep Ac Cor","Cur Ac Dep Acnt","Conta Deprec Correcao","Cuenta Deprec Correcion"	,"Adjust Depreciation Acum Acnt","@!"               ,"AFA010CTA()"  ,"€€€€€€€€€€€€€€ "	," ","CT1",  1         ,"þÀ"       ,"  "        ,"  "        ,"S"        ,"S"		    ,""		    ,""			   ,""          ,"  "         ,"                               "	,"                           "," "			 ," "			   ," "      ," "		    ," "		    ," "	       ,"S"		  ," "		   ,""			})
	  aAdd(aSX3, {"SN3" ,      "90"      ,"N3_VDPCOMM" ,"N"	      ,14          ,2           ,"Vlr Dep Cor Me","Vlr Dep Cor Me",""               ,"Vlr Deprec Cor Mensal","Vlr Deprec Corr Mensual"	," "                            ,"@E 999,999,999.99","  "		     ,"€€€€€€€€€€€€€€ ","  "	                     ,"   ",  1         ,	"þÀ"      ,"  "         ,"  "        ,"S"       ,"S"	       ,"A"        ,"R"	         ,"  "	       ,"  "			,"                               "	,"                           "," "			 ," "	         ," "      ," "	       ," "	       ," "        ,"S"      ," "         ,""         })
	  aAdd(aSX3, {"SN3" ,      "91"      ,"N3_VDPCOMA" ,"N"	      ,14          ,2           ,"Vlr Dep Ac Cor","Vlr Dep Ac Cor",""               ,"Vlr Dep Acum Cor Monet","Vlr Dep Acum Cor Monet"	," "                            ,"@E 999,999,999.99","  "		     ,"€€€€€€€€€€€€€€ ","  "	                     ,"   ",  1         ,	"þÀ"      ,"  "         ,"  "        ,"S"       ,"S"	       ,"A"        ,"R"	         ,"  "	       ,"  "			,"                               "	,"                           "," "			 ," "	         ," "      ," "	       ," "	       ," "        ,"S"      ," "         ,""         })
EndIf
ProcRegua(Len(aSX3))

dbSelectArea("SX3")
dbSetOrder(2)

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(aSX3[i,3])	
			dbSelectArea("SX3")
			dbSetOrder(1)
			dbSeek(aSX3[i,1]+"ZZ",.T.)
			If SX3->X3_ARQUIVO+SX3->X3_ORDEM == aSX3[i,1]+"ZZ"
				cOrdem := "ZZ"
			Else
				dbSkip(-1)
				If SX3->X3_ARQUIVO == aSX3[i,1]
					cOrdem := Soma1(SX3->X3_ORDEM)
				Else
					cOrdem := "01"
				EndIf
			EndIf
			dbSelectArea("SX3")
			dbSetOrder(2)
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
			SX3->X3_ORDEM := cOrdem
			dbCommit()        
			MsUnLock()
			
			cTexto += "Creado " + aSx3[i][1] + " - " + aSx3[i][3] + Chr(13) + Chr(10)
		Else
			cTexto += "O campo "  + aSx3[i][3] + " ya existe em " + aSx3[i][1] + " e no fue cambiado." + Chr(13) + Chr(10)
		EndIf
	EndIf
Next i

cTexto := "Tablas actualizadas : " + cAlias + Chr(13) + Chr(10) + cTexto

Return cTexto

