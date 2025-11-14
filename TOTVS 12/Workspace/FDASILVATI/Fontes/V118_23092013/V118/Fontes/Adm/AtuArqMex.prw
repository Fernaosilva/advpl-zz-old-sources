#include "protheus.ch"

#define LAST_UPDATED "13/11/2008"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³AtuArqMex³ Autor ³ Ana Paula             ³ Data ³20/02/2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de atualizacao de ambiente 					      ³±±
±±³          ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Protheus                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function AtuArqMex()

cArqEmp := "SigaMat.Emp"
nModulo		:= 44
__cInterNet := Nil
PRIVATE cMessage
PRIVATE aArqUpd	 := {}
PRIVATE aREOPEN	 := {}
PRIVATE oMainWnd
Private NAME_PROC:= "Correccion Monetaria e Retencion de IVA"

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

	ACTIVATE WINDOW oMainWnd ICONIZED ON INIT (OpenSm0Excl(),lHistorico 	:= MsgYesNo("Sistema en modo exclusivo - Ok !"+CHR(13)+CHR(10)+"Desea continuar con a actualizacion del Diccionario "+NAME_PROC+" Release " + LAST_UPDATED + " ahora ? ", "Atencion"),If(lHistorico,(Processa({|lEnd| UPDRET(@lEnd)},"Procesando Atuaclizacion "+NAME_PROC,"Aguarde, actualizando los archivos",.F.) , oMainWnd:End()),oMainWnd:End()))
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
Function UPDRET(lEnd)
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


				
		// atualiza SX3 - dicionario de dados
		IncProc("[" + AllTrim(SM0->M0_CODIGO) + "/" + AllTrim(SM0->M0_CODFIL) + "] " + ;
		        "Actualizando diccionario de datos...")		        
		cTexto += PMSAtuSX3()
		


		     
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

Aadd(aSX3, 	{"SA2" 	,"D8" 	,"A2_TIPOTER"	,"C" 	,	  2		 	,  0      	,"Tipo de Tercero" ,"Tipo de Tercero" ,"Tipo de Tercero"  ,"Identifica o tipo de tercero" ,"Identifica o tipo de tercero","Identifica o tipo de tercero","@!"  ,"","€€€€€€€€€€€€€€ " ,"" ,""  ,1 ,"–À","","","","S","","","","","04=Proveedor Nacional;05=Proveedor Extranjero;15=Proveedor Global","04=Proveedor Nacional;05=Proveedor Extranjero;15=Proveedor Global","04=Proveedor Nacional;05=Proveedor Extranjero;15=Proveedor Global","","" ,"" ,""}) 
Aadd(aSX3, 	{"SA2" 	,"D9" 	,"A2_TPOPER"	,"C" 	,	  2		 	,  0      	,"Tipo de Operacion","Tipo de Operacion" ,"Tipo de Operacion"    ,"Identifica o Tipo de Operacion" ,"Identifica o Tipo de Operacion"  ,"Identifica o Tipo de Operacion","@!"  ,"","€€€€€€€€€€€€€€ " ,"" ,""  ,1 ,"–À","","","","S","","","","","03=Prestacion de Servicios Profesionales;06=Arremdamiento de Inmuebles;85=Otros","03=Prestacion de Servicios Profesionales;06=Arremdamiento de Inmuebles;85=Otros","03=Prestacion de Servicios Profesionales;06=Arremdamiento de Inmuebles;85=Otros","","" ,"" ,""}) 
Aadd(aSX3,	{"SA2" 	,"DA" 	,"A2_IDFISCAL" 	,"C" 	,     40		,  0		,"ID Fiscal","ID Fiscal" ,"ID Fiscal"    ,"Numero de ID Fiscal" ,"Numero de ID Fiscal"  ,"Numero de ID Fiscal","@!","","€€€€€€€€€€€€€€ " ,"","",1 ,"þÀ","","","S","","","","","","","","","","" ,"","","1","S"})
Aadd(aSX3,	{"SF4" 	,"DB" 	,"F4_PIVADED" 	,"N" 	,     5			,  2		,"Perc. Iva Cred.","Perc. Iva Cred." ,"Perc. Iva Cred." ,"Percentual IVA Creditavel" ,"Percentual IVA Creditavel","Percentual IVA Creditavel","@E999.99","","€€€€€€€€€€€€€€ " ,"","",1 ,"þÀ","","","S","","","","","","","","","","" ,"","","1","S"})

Aadd(aSX3,	{"SYA" 		,"DB" 		,"YA_NASCIO" 	,"C" 	,    40		,  0			,"Nacionalidad","Nacionalidad" ,"Nacionalidad" ,"Nacionalidad" ,"Nacionalidad","Nacionalidad","@!","","€€€€€€€€€€€€€€ " ,"","",1 ,"þÀ","","","S","","","","","","","","","","" ,"","","1","S"})
Aadd(aSX3,	{"SYA" 		,"DB" 		,"YA_SGLMEX" 	,"C" 	,     2		,  0			,"Clave México","Clave México" ,"Clave México" ,"Clave para el DIOT" ,"Clave para el DIOT","Clave para el DIOT","@!","","€€€€€€€€€€€€€€ " ,"","",1 ,"þÀ","","","S","","","","","","","","","","" ,"","","1","S"})


Aadd(aSX3,{"SE2" ,"DB" ,"E2_BASIMP1" ,"N" ,14,2 ,"Base Imp. 1","Base Imp. 1" ,"Tax Base 1" ,"Base de Calculo Imposto 1" ,"Base de Calculo Impuesto 1","Tax Calculation Basis 1","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE2" ,"DB" ,"E2_ALQIMP1" ,"N" ,5,2 ,"Alq. Imp. 1","Alc. Imp. 1" ,"Tx 1 Rate" ,"Aliquota do Imposto 1" ,"Alicuota del Impuesto 1","Tx 1 Rate","@e 999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE2" ,"DB" ,"E2_VALIMP1" ,"N" ,14,2 ,"Val Imp. 1","Val Imp. 1" ,"Tax 1 amount 1" ,"Valor do Imposto 1" ,"Valor del Impuesto 1","Tax 1 amount","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE2" ,"DB" ,"E2_BASIMP2" ,"N" ,14,2 ,"Base Imp. 2","Base Imp. 2" ,"Tax Base 2" ,"Base de Calculo Imposto 2" ,"Base de Calculo Impuesto 2","Tax Calculation Basis 2","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE2" ,"DB" ,"E2_ALQIMP2" ,"N" ,5,2 ,"Alq. Imp. 2","Alc. Imp. 2" ,"Tx 2 Rate" ,"Aliquota do Imposto 2" ,"Alicuota del Impuesto 2","Tx 2 Rate","@e 999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE2" ,"DB" ,"E2_VALIMP2" ,"N" ,14,2 ,"Val Imp. 2","Val Imp. 2" ,"Tax amount 2" ,"Valor do Imposto 2" ,"Valor del Impuesto 2","Tax 2 amount","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE2" ,"DB" ,"E2_BASIMP3" ,"N" ,14,2 ,"Base Imp. 3","Base Imp. 3" ,"Tax Base 3" ,"Base de Calculo Imposto 3" ,"Base de Calculo Impuesto 3","Tax Calculation Basis 3","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE2" ,"DB" ,"E2_ALQIMP3" ,"N" ,5,2 ,"Alq. Imp. 3","Alc. Imp. 3" ,"Tx 3 Rate" ,"Aliquota do Imposto 3" ,"Alicuota del Impuesto 3","Tx 3 Rate","@e 999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE2" ,"DB" ,"E2_VALIMP3" ,"N" ,14,2 ,"Val Imp. 3","Val Imp. 3" ,"Tax 3 amount" ,"Valor do Imposto 3" ,"Valor del Impuesto 3","Tax 3 amount","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE2" ,"DB" ,"E2_BASIMP4" ,"N" ,14,2 ,"Base Imp. 4","Base Imp. 4" ,"Tax Base 4" ,"Base de Calculo Imposto 4" ,"Base de Calculo Impuesto 4","Tax Calculation Basis 4","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE2" ,"DB" ,"E2_ALQIMP4" ,"N" ,5,2 ,"Alq. Imp. 4","Alc. Imp. 4" ,"Tx 4 Rate" ,"Aliquota do Imposto 4" ,"Alicuota del Impuesto 4","Tx 4 Rate","@e 999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE2" ,"DB" ,"E2_VALIMP4" ,"N" ,14,2 ,"Val Imp. 4","Val Imp. 4" ,"Tax 4 amount" ,"Valor do Imposto 4" ,"Valor del Impuesto 4","Tax 4 amount","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE2" ,"DB" ,"E2_BASIMP5" ,"N" ,14,2 ,"Base Imp. 5","Base Imp. 5" ,"Tax Base 5" ,"Base de Calculo Imposto 5" ,"Base de Calculo Impuesto 5","Tax Calculation Basis 5","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE2" ,"DB" ,"E2_ALQIMP5" ,"N" ,5,2 ,"Alq. Imp. 5","Alc. Imp. 5" ,"Tx 5 Rate" ,"Aliquota do Imposto 5" ,"Alicuota del Impuesto 5","Tx 5 Rate","@e 999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE2" ,"DB" ,"E2_VALIMP5" ,"N" ,14,2 ,"Val Imp. 5","Val Imp. 5" ,"Tax 5 amount" ,"Valor do Imposto 5" ,"Valor del Impuesto 5","Tax 5 amount","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE2" ,"DB" ,"E2_BASIMP6" ,"N" ,14,2 ,"Base Imp. 6","Base Imp. 6" ,"Tax Base 6" ,"Base de Calculo Imposto 6" ,"Base de Calculo Impuesto 6","Tax Calculation Basis 6","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE2" ,"DB" ,"E2_ALQIMP6" ,"N" ,5,2 ,"Alq. Imp. 6","Alc. Imp. 6" ,"Tx 6 Rate" ,"Aliquota do Imposto 6" ,"Alicuota del Impuesto 6","Tx 6 Rate","@e 999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE2" ,"DB" ,"E2_VALIMP6" ,"N" ,14,2 ,"Val Imp. 6","Val Imp. 6" ,"Tax 6 amount" ,"Valor do Imposto 6" ,"Valor del Impuesto 6","Tax 6 amount","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"","","","S","S","A","R","","","","","","","" ,"","","1","S"})


Aadd(aSX3,{"SE1" ,"DB" ,"E1_BASIMP1" ,"N" ,14,2 ,"Base Imp. 1","Base Imp. 1" ,"Tax Base 1" ,"Base de Calculo Imposto 1" ,"Base de Calculo Impuesto 1","Tax Calculation Basis 1","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE1" ,"DB" ,"E1_ALQIMP1" ,"N" ,5,2 ,"Alq. Imp. 1","Alc. Imp. 1" ,"Tx 1 Rate" ,"Aliquota do Imposto 1" ,"Alicuota del Impuesto 1","Tax 1 Rate","@e 999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE1" ,"DB" ,"E1_VALIMP1" ,"N" ,14,2 ,"Val Imp. 1","Val Imp. 1" ,"Tax 1 amount 1" ,"Valor do Imposto 1" ,"Valor del Impuesto 1","Tax 1 amount","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE1" ,"DB" ,"E1_BASIMP2" ,"N" ,14,2 ,"Base Imp. 2","Base Imp. 2" ,"Tax Base 2" ,"Base de Calculo Imposto 2" ,"Base de Calculo Impuesto 2","Tax Calculation Basis 2","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE1" ,"DB" ,"E1_ALQIMP2" ,"N" ,5,2 ,"Alq. Imp. 2","Alc. Imp. 2" ,"Tx 2 Rate" ,"Aliquota do Imposto 2" ,"Alicuota del Impuesto 2","Tax 2 Rate","@e 999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE1" ,"DB" ,"E1_VALIMP2" ,"N" ,14,2 ,"Val Imp. 2","Val Imp. 2" ,"Tax amount 2" ,"Valor do Imposto 2" ,"Valor del Impuesto 2","Tax 2 amount","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE1" ,"DB" ,"E1_BASIMP3" ,"N" ,14,2 ,"Base Imp. 3","Base Imp. 3" ,"Tax Base 3" ,"Base de Calculo Imposto 3" ,"Base de Calculo Impuesto 3","Tax Calculation Basis 3","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE1" ,"DB" ,"E1_ALQIMP3" ,"N" ,5,2 ,"Alq. Imp. 3","Alc. Imp. 3" ,"Tx 3 Rate" ,"Aliquota do Imposto 3" ,"Alicuota del Impuesto 3","Tax 3 Rate","@e 999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE1" ,"DB" ,"E1_VALIMP3" ,"N" ,14,2 ,"Val Imp. 3","Val Imp. 3" ,"Tax 3 amount" ,"Valor do Imposto 3" ,"Valor del Impuesto 3","Tax 3 amount","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE1" ,"DB" ,"E1_BASIMP4" ,"N" ,14,2 ,"Base Imp. 4","Base Imp. 4" ,"Tax Base 4" ,"Base de Calculo Imposto 4" ,"Base de Calculo Impuesto 4","Tax Calculation Basis 4","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE1" ,"DB" ,"E1_ALQIMP4" ,"N" ,5,2 ,"Alq. Imp. 4","Alc. Imp. 4" ,"Tx 4 Rate" ,"Aliquota do Imposto 4" ,"Alicuota del Impuesto 4","Tax 4 Rate","@e 999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE1" ,"DB" ,"E1_VALIMP4" ,"N" ,14,2 ,"Val Imp. 4","Val Imp. 4" ,"Tax 4 amount" ,"Valor do Imposto 4" ,"Valor del Impuesto 4","Tax 4 amount","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE1" ,"DB" ,"E1_BASIMP5" ,"N" ,14,2 ,"Base Imp. 5","Base Imp. 5" ,"Tax Base 5" ,"Base de Calculo Imposto 5" ,"Base de Calculo Impuesto 5","Tax Calculation Basis 5","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE1" ,"DB" ,"E1_ALQIMP5" ,"N" ,5,2 ,"Alq. Imp. 5","Alc. Imp. 5" ,"Tx 5 Rate" ,"Aliquota do Imposto 5" ,"Alicuota del Impuesto 5","Tax 5 Rate","@e 999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE1" ,"DB" ,"E1_BASIMP6" ,"N" ,14,2 ,"Base Imp. 6","Base Imp. 6" ,"Tax Base 6" ,"Base de Calculo Imposto 6" ,"Base de Calculo Impuesto 6","Tax Calculation Basis 6","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE1" ,"DB" ,"E1_ALQIMP6" ,"N" ,5,2 ,"Alq. Imp. 6","Alc. Imp. 6" ,"Tx 6 Rate" ,"Aliquota do Imposto 6" ,"Alicuota del Impuesto 6","Tax 6 Rate","@e 999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE1" ,"DB" ,"E1_VALIMP6" ,"N" ,14,2 ,"Val Imp. 6","Val Imp. 6" ,"Tax 6 amount" ,"Valor do Imposto 6" ,"Valor del Impuesto 6","Tax 6 amount","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"","","","S","S","A","R","","","","","","","" ,"","","1","S"})



Aadd(aSX3,{"SEK" ,"DB" ,"EK_BASIMP1" ,"N" ,14,2 ,"Base Imp. 1","Base Imp. 1" ,"Tax Base 1" ,"Base de Calculo Imposto 1" ,"Base de Calculo Impuesto 1","Tax Calculation Basis 1","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SEK" ,"DB" ,"EK_BASIMP2" ,"N" ,14,2 ,"Base Imp. 2","Base Imp. 2" ,"Tax Base 2" ,"Base de Calculo Imposto 2" ,"Base de Calculo Impuesto 2","Tax Calculation Basis 2","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SEK" ,"DB" ,"EK_BASIMP3" ,"N" ,14,2 ,"Base Imp. 3","Base Imp. 3" ,"Tax Base 3" ,"Base de Calculo Imposto 3" ,"Base de Calculo Impuesto 3","Tax Calculation Basis 3","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SEK" ,"DB" ,"EK_BASIMP4" ,"N" ,14,2 ,"Base Imp. 4","Base Imp. 4" ,"Tax Base 4" ,"Base de Calculo Imposto 4" ,"Base de Calculo Impuesto 4","Tax Calculation Basis 4","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SEK" ,"DB" ,"EK_BASIMP5" ,"N" ,14,2 ,"Base Imp. 5","Base Imp. 5" ,"Tax Base 5" ,"Base de Calculo Imposto 5" ,"Base de Calculo Impuesto 5","Tax Calculation Basis 5","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SEK" ,"DB" ,"EK_BASIMP6" ,"N" ,14,2 ,"Base Imp. 6","Base Imp. 6" ,"Tax Base 6" ,"Base de Calculo Imposto 6" ,"Base de Calculo Impuesto 6","Tax Calculation Basis 6","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SEK" ,"DB" ,"EK_ALQIMP1" ,"N" ,5,2 ,"Alq. Imp. 1","Alc Imp. 1" ,"Tx. Rate 1" ,"Aliquota do Imposto 1" ,"Alicuota del Impuesto 1","Tax 1 Rate","@e 999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SEK" ,"DB" ,"EK_ALQIMP2" ,"N" ,5,2 ,"Alq. Imp. 2","Alc Imp. 2" ,"Tx. Rate 2" ,"Aliquota do Imposto 2" ,"Alicuota del Impuesto 2","Tax 2 Rate","@e 999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SEK" ,"DB" ,"EK_ALQIMP3" ,"N" ,5,2 ,"Alq. Imp. 3","Alc Imp. 3" ,"Tx. Rate 3" ,"Aliquota do Imposto3" ,"Alicuota del Impuesto 3","Tax 3 Rate","@e 999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SEK" ,"DB" ,"EK_ALQIMP4" ,"N" ,5,2 ,"Alq. Imp. 4","Alc Imp. 4" ,"Tx. Rate 4" ,"Aliquota do Imposto 4" ,"Alicuota del Impuesto 4","Tax 4 Rate","@e 999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SEK" ,"DB" ,"EK_ALQIMP5" ,"N" ,5,2 ,"Alq. Imp. 5","Alc Imp. 5" ,"Tx. Rate 5" ,"Aliquota do Imposto 5" ,"Alicuota del Impuesto 5","Tax 5 Rate","@e 999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SEK" ,"DB" ,"EK_ALQIMP6" ,"N" ,5,2 ,"Alq. Imp. 6","Alc. Imp. 6" ,"Tx. Rate 6" ,"Aliquota do Imposto 6" ,"Alicuota del Impuesto 6","Tax 6 Rate","@e 999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
  
Aadd(aSX3,{"SEL" ,"DB" ,"EL_BASIMP1" ,"N" ,14,2 ,"Base Imp. 1","Base Imp. 1" ,"Tax Base 1" ,"Base de Calculo Imposto 1" ,"Base de Calculo Impuesto 1","Tax Calculation Basis 1","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","N","A","","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SEL" ,"DB" ,"EL_BASIMP2" ,"N" ,14,2 ,"Base Imp. 2","Base Imp. 2" ,"Tax Base 2" ,"Base de Calculo Imposto 2" ,"Base de Calculo Impuesto 2","Tax Calculation Basis 2","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","N","A","","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SEL" ,"DB" ,"EL_BASIMP3" ,"N" ,14,2 ,"Base Imp. 3","Base Imp. 3" ,"Tax Base 3" ,"Base de Calculo Imposto 3" ,"Base de Calculo Impuesto 3","Tax Calculation Basis 3","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","N","A","","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SEL" ,"DB" ,"EL_BASIMP4" ,"N" ,14,2 ,"Base Imp. 4","Base Imp. 4" ,"Tax Base 4" ,"Base de Calculo Imposto 4" ,"Base de Calculo Impuesto 4","Tax Calculation Basis 4","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","N","A","","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SEL" ,"DB" ,"EL_BASIMP5" ,"N" ,14,2 ,"Base Imp. 5","Base Imp. 5" ,"Tax Base 5" ,"Base de Calculo Imposto 5" ,"Base de Calculo Impuesto 5","Tax Calculation Basis 5","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","N","A","","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SEL" ,"DB" ,"EL_BASIMP6" ,"N" ,14,2 ,"Base Imp. 6","Base Imp. 6" ,"Tax Base 6" ,"Base de Calculo Imposto 6" ,"Base de Calculo Impuesto 6","Tax Calculation Basis 6","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","N","A","","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SEL" ,"DB" ,"EL_ALQIMP1" ,"N" ,5,2 ,"Alq. Imp. 1","Alc Imp. 1" ,"Tx. Rate 1" ,"Aliquota do Imposto 1" ,"Alicuota del Impuesto 1","Tax 1 Rate","@e 999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SEL" ,"DB" ,"EL_ALQIMP2" ,"N" ,5,2 ,"Alq. Imp. 2","Alc Imp. 2" ,"Tx. Rate 2" ,"Aliquota do Imposto 2" ,"Alicuota del Impuesto 2","Tax 2 Rate","@e 999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SEL" ,"DB" ,"EL_ALQIMP3" ,"N" ,5,2 ,"Alq. Imp. 3","Alc Imp. 3" ,"Tx. Rate 3" ,"Aliquota do Imposto3" ,"Alicuota del Impuesto 3","Tax 3 Rate","@e 999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SEL" ,"DB" ,"EL_ALQIMP4" ,"N" ,5,2 ,"Alq. Imp. 4","Alc Imp. 4" ,"Tx. Rate 4" ,"Aliquota do Imposto 4" ,"Alicuota del Impuesto 4","Tax 4 Rate","@e 999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SEL" ,"DB" ,"EL_ALQIMP5" ,"N" ,5,2 ,"Alq. Imp. 5","Alc Imp. 5" ,"Tx. Rate 5" ,"Aliquota do Imposto 5" ,"Alicuota del Impuesto 5","Tax 5 Rate","@e 999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SEL" ,"DB" ,"EL_ALQIMP6" ,"N" ,5,2 ,"Alq. Imp. 6","Alc. Imp. 6" ,"Tx. Rate 6" ,"Aliquota do Imposto 6" ,"Alicuota del Impuesto 6","Tax 6 Rate","@e 999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
                           
Aadd(aSX3,{"SE5" ,"DB" ,"E5_BASIMP1" ,"N" ,14,2 ,"Base Imp. 1","Base Imp. 1" ,"Tax Base 1" ,"Base de Calculo Imposto 1" ,"Base de Calculo Impuesto 1","Tax Calculation Basis 1","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","N","A","","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE5" ,"DB" ,"E5_BASIMP2" ,"N" ,14,2 ,"Base Imp. 2","Base Imp. 2" ,"Tax Base 2" ,"Base de Calculo Imposto 2" ,"Base de Calculo Impuesto 2","Tax Calculation Basis 2","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","N","A","","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE5" ,"DB" ,"E5_BASIMP3" ,"N" ,14,2 ,"Base Imp. 3","Base Imp. 3" ,"Tax Base 3" ,"Base de Calculo Imposto 3" ,"Base de Calculo Impuesto 3","Tax Calculation Basis 3","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","N","A","","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE5" ,"DB" ,"E5_BASIMP4" ,"N" ,14,2 ,"Base Imp. 4","Base Imp. 4" ,"Tax Base 4" ,"Base de Calculo Imposto 4" ,"Base de Calculo Impuesto 4","Tax Calculation Basis 4","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","N","A","","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE5" ,"DB" ,"E5_BASIMP5" ,"N" ,14,2 ,"Base Imp. 5","Base Imp. 5" ,"Tax Base 5" ,"Base de Calculo Imposto 5" ,"Base de Calculo Impuesto 5","Tax Calculation Basis 5","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","N","A","","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE5" ,"DB" ,"E5_BASIMP6" ,"N" ,14,2 ,"Base Imp. 6","Base Imp. 6" ,"Tax Base 6" ,"Base de Calculo Imposto 6" ,"Base de Calculo Impuesto 6","Tax Calculation Basis 6","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","N","A","","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE5" ,"DB" ,"E5_ALQIMP1" ,"N" ,5,2 ,"Alq. Imp. 1","Alc Imp. 1" ,"Tx. Rate 1" ,"Aliquota do Imposto 1" ,"Alicuota del Impuesto 1","Tax 1 Rate","@e 999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE5" ,"DB" ,"E5_ALQIMP2" ,"N" ,5,2 ,"Alq. Imp. 2","Alc Imp. 2" ,"Tx. Rate 2" ,"Aliquota do Imposto 2" ,"Alicuota del Impuesto 2","Tax 2 Rate","@e 999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE5" ,"DB" ,"E5_ALQIMP3" ,"N" ,5,2 ,"Alq. Imp. 3","Alc Imp. 3" ,"Tx. Rate 3" ,"Aliquota do Imposto3" ,"Alicuota del Impuesto 3","Tax 3 Rate","@e 999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE5" ,"DB" ,"E5_ALQIMP4" ,"N" ,5,2 ,"Alq. Imp. 4","Alc Imp. 4" ,"Tx. Rate 4" ,"Aliquota do Imposto 4" ,"Alicuota del Impuesto 4","Tax 4 Rate","@e 999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE5" ,"DB" ,"E5_ALQIMP5" ,"N" ,5,2 ,"Alq. Imp. 5","Alc Imp. 5" ,"Tx. Rate 5" ,"Aliquota do Imposto 5" ,"Alicuota del Impuesto 5","Tax 5 Rate","@e 999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
Aadd(aSX3,{"SE5" ,"DB" ,"E5_ALQIMP6" ,"N" ,5,2 ,"Alq. Imp. 6","Alc. Imp. 6" ,"Tx. Rate 6" ,"Aliquota do Imposto 6" ,"Alicuota del Impuesto 6","Tax 6 Rate","@e 999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"þÀ","","","S","S","A","R","","","","","","","" ,"","","1","S"})
aAdd(aSX3,{"SE5","ZZ","E5_VALIMP1","N",14,2,"Val Imp. 1","Val Imp. 1" ,"Tax 1 amount" ,"Valor do Imposto 1" ,"Valor del Impuesto 1","Tax 1 amount","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"","","","S","N","A","R","","","","","","","" ,"","","1","S"})
aAdd(aSX3,{"SE5","ZZ","E5_VALIMP2","N",14,2,"Val Imp. 2","Val Imp. 2" ,"Tax 2 amount" ,"Valor do Imposto 2" ,"Valor del Impuesto 2","Tax 2 amount","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"","","","S","N","A","R","","","","","","","" ,"","","1","S"})
aAdd(aSX3,{"SE5","ZZ","E5_VALIMP3","N",14,2,"Val Imp. 3","Val Imp. 3" ,"Tax 3 amount" ,"Valor do Imposto 3" ,"Valor del Impuesto 3","Tax 3 amount","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"","","","S","N","A","R","","","","","","","" ,"","","1","S"})
aAdd(aSX3,{"SE5","ZZ","E5_VALIMP4","N",14,2,"Val Imp. 4","Val Imp. 4" ,"Tax 4 amount" ,"Valor do Imposto 4" ,"Valor del Impuesto 4","Tax 4 amount","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"","","","S","N","A","R","","","","","","","" ,"","","1","S"})
aAdd(aSX3,{"SE5","ZZ","E5_VALIMP5","N",14,2,"Val Imp. 5","Val Imp. 5" ,"Tax 5 amount" ,"Valor do Imposto 5" ,"Valor del Impuesto 5","Tax 5 amount","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"","","","S","N","A","R","","","","","","","" ,"","","1","S"})
aAdd(aSX3,{"SE5","ZZ","E5_VALIMP6","N",14,2,"Val Imp. 6","Val Imp. 6" ,"Tax 6 amount" ,"Valor do Imposto 6" ,"Valor del Impuesto 6","Tax 6 amount","@e 99,999,999,999.99"	,"","ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" ,"","",1 ,"","","","S","N","A","R","","","","","","","" ,"","","1","S"})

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
					If SX3->X3_ORDEM == "99"
						cOrdem := "A0"
					Else						            
						cOrdem := Soma1(SX3->X3_ORDEM)
					EndIf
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


If SX3->(Dbseek("E1_VALIMP1") )
	RecLock("SX3")
	Replace  X3_BROWSE	With "S"  
	Replace  X3_VISUAL	With "A"  	
	Replace  X3_RESERV	With "þÀ"
	Replace  X3_FOLDER	With "1"         
	Replace X3_USADO With "ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"
	MsUnlock()
EndIf   

If Dbseek("E1_VALIMP2") 
	RecLock("SX3")
	Replace  X3_BROWSE	With "S"  
	Replace  X3_VISUAL	With "A"  	
	Replace  X3_RESERV	With "þÀ"
	Replace  X3_FOLDER	With "1"     
	Replace X3_USADO With "ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"
	MsUnlock()
EndIf   

If Dbseek("E1_VALIMP3") 
	RecLock("SX3")
	Replace  X3_BROWSE	With "S"  
	Replace  X3_VISUAL	With "A" 
	Replace  X3_RESERV	With "þÀ" 	   
	Replace X3_USADO With "ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"
	MsUnlock()
EndIf   

If Dbseek("E1_VALIMP4") 
	RecLock("SX3")
	Replace  X3_BROWSE	With "S"  
	Replace  X3_VISUAL	With "A"  	
	Replace  X3_RESERV	With "þÀ"
	Replace  X3_FOLDER	With "1"
	Replace X3_USADO With "ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"
	MsUnlock()
EndIf   

If Dbseek("E1_VALIMP5") 
	RecLock("SX3")
	Replace  X3_BROWSE	With "S"  
	Replace  X3_VISUAL	With "A"  	
	Replace  X3_RESERV	With "þÀ"
	Replace  X3_FOLDER	With "1"           
	Replace X3_USADO With "ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"
	MsUnlock()
EndIf   
   
 If Dbseek("E1_VALIMP6") 
	RecLock("SX3")
	Replace  X3_BROWSE	With "S"  
	Replace  X3_VISUAL	With "A"  	
	Replace  X3_RESERV	With "þÀ"
	Replace  X3_FOLDER	With "1"
	Replace X3_USADO With "ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"
	MsUnlock()
EndIf 


If Dbseek("E1_ALQIMP1") 
	RecLock("SX3")
	Replace  X3_BROWSE	With "S"  
	Replace  X3_VISUAL	With "A" 
	Replace  X3_RESERV	With "þÀ"
	Replace  X3_FOLDER	With "1" 	
	Replace X3_USADO With "ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" 
	Replace X3_PICTURE With "@e 999.99"
	MsUnlock()
EndIf   
If Dbseek("E1_ALQIMP2") 
	RecLock("SX3")
	Replace  X3_BROWSE	With "S"  
	Replace  X3_VISUAL	With "A"  	
	Replace  X3_RESERV	With "þÀ"
	Replace  X3_FOLDER	With "1"
	Replace X3_USADO With "ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá" 
	Replace X3_PICTURE With "@e 999.99"
	MsUnlock()
EndIf   

            
//CAMPOS SE2
If Dbseek("E2_VALIMP1") 
	RecLock("SX3")
	Replace  X3_BROWSE	With "S"  
	Replace  X3_VISUAL	With "A"  	
	Replace  X3_RESERV	With "þÀ"
	Replace  X3_FOLDER	With "1"
	Replace X3_USADO With "ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"
	MsUnlock()
EndIf
If Dbseek("E2_VALIMP2") 
	RecLock("SX3")
	Replace  X3_BROWSE	With "S"  
	Replace  X3_VISUAL	With "A"  	
	Replace  X3_RESERV	With "þÀ"
	Replace  X3_FOLDER	With "1"
	Replace X3_USADO With "ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"
	MsUnlock()
EndIf   

If Dbseek("E2_VALIMP3") 
	RecLock("SX3")
	Replace  X3_BROWSE	With "S"  
	Replace  X3_VISUAL	With "A" 
	Replace  X3_RESERV	With "þÀ"
	Replace  X3_FOLDER	With "1" 	
	Replace X3_USADO With "ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"
	MsUnlock()
EndIf
If Dbseek("E2_VALIMP4") 
	RecLock("SX3")
	Replace  X3_BROWSE	With "S"  
	Replace  X3_VISUAL	With "A"  	
	Replace  X3_RESERV	With "þÀ"
	Replace  X3_FOLDER	With "1"
	Replace X3_USADO With "ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"
	MsUnlock()
EndIf                

If Dbseek("E2_VALIMP5") 
	RecLock("SX3")
	Replace  X3_BROWSE	With "S"  
	Replace  X3_VISUAL	With "A"  	
	Replace  X3_RESERV	With "þÀ"
	Replace  X3_FOLDER	With "1"
	Replace X3_USADO With "ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"
	MsUnlock()
EndIf
If Dbseek("E2_VALIMP6") 
	RecLock("SX3")
	Replace  X3_BROWSE	With "S"  
	Replace  X3_VISUAL	With "A"  	
	Replace  X3_RESERV	With "þÀ"
	Replace  X3_FOLDER	With "1"
	Replace X3_USADO With "ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"
	MsUnlock()
EndIf   
                  

If Dbseek("E2_ALQIMP1") 
	RecLock("SX3")
	Replace  X3_BROWSE	With "S"  
	Replace  X3_VISUAL	With "A"  	 
	Replace  X3_RESERV	With "þÀ"
	Replace  X3_FOLDER	With "1"
	Replace X3_USADO With "ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"
	Replace X3_PICTURE With "@e 999.99"
	MsUnlock()
EndIf   
If Dbseek("E2_ALQIMP2") 
	RecLock("SX3")
	Replace  X3_BROWSE	With "S"  
	Replace  X3_VISUAL	With "A"  	
	Replace  X3_RESERV	With "þÀ"
	Replace  X3_FOLDER	With "1"           
	Replace X3_USADO With "ÇÇÇÇÇÇÇÇÇÇÇÇÇÇá"
	Replace X3_PICTURE With "@e 999.99"
	MsUnlock()
EndIf   


cTexto := "Tablas actualizadas : " + cAlias + Chr(13) + Chr(10) + cTexto

Return cTexto

