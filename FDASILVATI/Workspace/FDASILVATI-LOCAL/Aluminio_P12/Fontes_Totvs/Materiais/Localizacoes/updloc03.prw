#INCLUDE "PROTHEUS.CH"

#DEFINE X3_USADO_EMUSO "€€€€€€€€€€€€€€ "
#DEFINE X3_USADO_NAOUSADO "€€€€€€€€€€€€€€€"   
#DEFINE X3_OBRIG "Á€" 
#DEFINE X3_RESER "þÀ"  
#DEFINE X3_RESER_NUMERICO "øÇ"    
#DEFINE X3_USADO_NAOALTERA "€€€€€€€€€€€€€€° "		//Nao permite alteracao do campo

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³UpdLoc03  ³ Autor ³Ricardo Berti          ³ Data ³ 14/04/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Compatibilizador do Dicionario de Dados para paises         ³±±
±±³          ³localizados - criacao da tabela CC2 - Cad.Municipios        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³Atualizacao                                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
User Function UpdLoc03() //Para mais detalhes sobre a utlizacao deste fonte vide boletim "NOVA TABELA CC2 - CADASTRO DE MUNICIPIOS"

cArqEmp 	:= "SigaMat.Emp"
nModulo		:= 2 // SIGACOM
__cInterNet := Nil

PRIVATE aArqUpd	 		:= {}
PRIVATE aREOPEN	 		:= {}

PRIVATE cMessage

PRIVATE oMainWnd 

PRIVATE lMsFinalAuto 	:= .F.
PRIVATE lOpen			:= .F.

Set Dele On

lHistorico 	:= MsgYesNo(OemToAnsi("¿Desea actualizar el diccionario? ¡Esta rutina debe utilizarse en modo exclusivo! !Haga un backup de los diccionarios y de la base de datos antes de la actualizacion, debido a eventuales fallas de actualizacion que puedan ocurrir!"), OemToAnsi("¡Atencion !"))
lEmpenho	:= .F.
lAtuMnu		:= .F.

DEFINE WINDOW oMainWnd FROM 0,0 TO 01,30 TITLE OemToAnsi("Actualizacion del diccionario")

ACTIVATE WINDOW oMainWnd ;
	ON INIT If(lHistorico,(Processa({|lEnd| ColProc(@lEnd,@lOpen)},OemToAnsi("Procesando"),OemToAnsi("Espere, procesando preparacion de los archivos"),.F.) ,If(lOpen,Final(OemToAnsi("¡Actualizacion realizada!")),oMainWnd:End())),oMainWnd:End())

Return Nil

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ColProc   ³ Autor ³Ricardo Berti          ³ Data ³ 14/04/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao de processamento da gravacao dos arquivos            ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function ColProc(lEnd,lOpen)

Local aRecnoSM0 := {}     

Local cTexto    := ""
Local cFile     := ""
Local cMask     := OemToAnsi("Archivos Texto (*.TXT) |*.txt|")
Local cCodigo   := "DM"

Local nRecno    := 0
Local nI        := 0
Local nX		:= 0

ProcRegua(1)
IncProc(OemToAnsi("Verificando integridad de los diccionarios"))

If MyOpenSm0Ex()

	dbSelectArea("SM0")
	dbGotop()
	While !Eof()
		Aadd(aRecnoSM0,SM0->(RECNO()))
		dbSkip()
	EndDo
		
	For nI := 1 To Len(aRecnoSM0)
		SM0->(dbGoto(aRecnoSM0[nI]))
		RpcSetType(2) 
		RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit 
		EndIf 
	Next nI
	         
	If lOpen
	
		For nI := 1 To Len(aRecnoSM0)
			SM0->(dbGoto(aRecnoSM0[nI]))
			RpcSetType(2) 
			RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
			cTexto += Replicate("-",128)+CHR(13)+CHR(10)
			cTexto += OemToAnsi("Empresa: ")+SM0->M0_CODIGO+SM0->M0_NOME+CHR(13)+CHR(10)

			ProcRegua(1)

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de arquivos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Actualizando el diccionario de archivos")
			cTexto += ColAtuSX2()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza o dicionario de dados     ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc(OemToAnsi("Actualizando el diccionario de datos"))
			cTexto += ColAtuSX3()

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza indices                  ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Actualizando el diccionario de indices")
			cTexto += ColAtuSIX()			

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza os gatilhos.³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			ColAtuSX7()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualiza as consultas padroes ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
			IncProc("Actualizando las consultas estandar")
			cTexto += ColAtuSXB()	

			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Realiza a carga da tabela de municipios...       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			IncProc("Creando registros en la tabla de Estados...")
			cTexto += ColAtuSX5()
			
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³ Realiza a carga da tabela de municipios...       ³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			IncProc("Creando registros en la tabla de municipios...")
			cTexto += ColAtuCC2()
			//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
			//³Atualizando o banco de dados³
			//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ		
			__SetX31Mode(.F.)
			For nX := 1 To Len(aArqUpd)
				IncProc(OemToAnsi("Actualizando las estructuras, espere")+"["+aArqUpd[nx]+"]")
				If Select(aArqUpd[nx])>0
					dbSelecTArea(aArqUpd[nx])
					dbCloseArea()
				EndIf
				X31UpdTable(aArqUpd[nx])
				If __GetX31Error()
					Alert(__GetX31Trace())
					Aviso(OemToAnsi("¡Atencion !"),OemToAnsi("Ocurrio un error desconocido durante la actualizacion de la tabla: ")+aArqUpd[nx]+OemToAnsi(". Verifique la integridad del diccionario y de la tabla."),{OemToAnsi("Continuar")},2)
					cTexto += OemToAnsi("Ocurrio un error desconocido durante la actualizacion de la tabla: ")+aArqUpd[nx]+CHR(13)+CHR(10)
				EndIf
			Next nX		
			RpcClearEnv()
			If !( lOpen := MyOpenSm0Ex() )
				Exit 
			EndIf 
		Next nI 
		   
		If lOpen
			
			cTexto := OemToAnsi("Log de la actualizacion")+CHR(13)+CHR(10)+cTexto
			__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
			DEFINE FONT oFont NAME "Mono AS" SIZE 5,12
			DEFINE MSDIALOG oDlg TITLE OemToAnsi("Actualizacion concluida") From 3,0 to 340,417 PIXEL
			@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 200,145 OF oDlg PIXEL
			oMemo:bRClicked := {||AllwaysTrue()}
			oMemo:oFont:=oFont
			DEFINE SBUTTON  FROM 153,175 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
			DEFINE SBUTTON  FROM 153,145 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
			ACTIVATE MSDIALOG oDlg CENTER
			
		EndIf 
		
	EndIf
		
EndIf 	
	
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ColAtuSX3 ³ Autor ³Ricardo Berti          ³ Data ³ 14/04/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Funcao de processamento da gravacao do SX3                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ColAtuSX3()

Local aPHelpPor	:= {}
Local aPHelpSpa	:= {}
Local aPHelpEng	:= {}
Local aSX3		:= {}
Local aEstrut	:= {}

Local cTexto 	:= ""
Local cAlias 	:= ""
Local cOrdem	:= ""

Local i      	:= 0
Local j      	:= 0

Local lSX3	 	:= .F.

aEstrut:= { "X3_ARQUIVO","X3_ORDEM"  ,"X3_CAMPO"  ,;
		"X3_TIPO"   ,"X3_TAMANHO","X3_DECIMAL",;
		"X3_TITULO" ,"X3_TITSPA" ,"X3_TITENG" ,;
		"X3_DESCRIC","X3_DESCSPA","X3_DESCENG",;
		"X3_PICTURE","X3_VALID"  ,"X3_USADO"  ,;
		"X3_RELACAO","X3_F3"     ,"X3_NIVEL"  ,;
		"X3_RESERV" ,"X3_CHECK"  ,"X3_TRIGGER",;
		"X3_PROPRI" ,"X3_BROWSE" ,"X3_VISUAL" ,;
		"X3_CONTEXT","X3_OBRIGAT","X3_VLDUSER",;
		"X3_CBOX"   ,"X3_CBOXSPA","X3_CBOXENG",;
		"X3_PICTVAR","X3_WHEN"   ,"X3_INIBRW" ,;
		"X3_GRPSXG" ,"X3_FOLDER" ,"X3_PYME"}

dbSelectArea("SX3")
dbSetOrder(2)

If DbSeek("A1_EST")
	cOrdem := Soma1(SX3->X3_ORDEM)
	If DbSeek("A1_MUN")
		cFolder := SX3->X3_FOLDER
		RecLock("SX3")
		SX3->X3_ORDEM   := Soma1(cOrdem)
		MsUnLock()		
		If DbSeek("A1_COD_MUN")
			RecLock("SX3")
			SX3->X3_ORDEM   := cOrdem
			SX3->X3_FOLDER  := cFolder
			SX3->X3_VALID 	:= 'ExistCpo("CC2",M->A1_EST+M->A1_COD_MUN)'
			SX3->X3_F3 		:= 'CC2SA1'
			MsUnLock()
		EndIf
	EndIf
EndIf
If DbSeek("A1_COD_MUN")
	cOrdem := SX3->X3_ORDEM
	If DbSeek("A1_ESTADO")
		cTabela := "SA1"			
		cAux    := SX3->X3_ORDEM
		If cOrdem == cAux
			RecLock("SX3")
			SX3->X3_ORDEM   := ProxOrdem(cTabela,cOrdem)
			MsUnLock()
		EndIf
	EndIf 
EndIf 	
dbSelectArea("SX3")
dbSetOrder(1)
cOrdem  := "01"
cTabela := "SA1"
If MsSeek(cTabela)
	Do While SX3->X3_ARQUIVO == cTabela .And. !SX3->(Eof())
		If cOrdem<>SX3->X3_ORDEM
			RecLock("SX3")
			SX3->X3_ORDEM := cOrdem
			MsUnLock()
		EndIf 
	    cOrdem := ProxOrdem(cTabela,cOrdem)
		SX3->(dbSkip())
	Enddo
EndIf
dbSelectArea("SX3")
dbSetOrder(2)
If DbSeek("A2_EST")
	cOrdem := Soma1(SX3->X3_ORDEM)		
	If DbSeek("A2_MUN")
		cFolder := SX3->X3_FOLDER
		RecLock("SX3")
		SX3->X3_ORDEM   := Soma1(cOrdem)
		MsUnLock()
		If DbSeek("A2_COD_MUN")
			RecLock("SX3")
			SX3->X3_ORDEM   := cOrdem
			SX3->X3_FOLDER  := cFolder	
			SX3->X3_VALID 	:= 'ExistCpo("CC2",M->A2_EST+M->A2_COD_MUN)'
			SX3->X3_F3 		:= 'CC2SA2'
			SX3->X3_RESERV	:=	"ŸA"
			MsUnLock()
		EndIf
	EndIf
EndIf
If DbSeek("A2_COD_MUN")
	cOrdem := SX3->X3_ORDEM
	If DbSeek("A2_ESTADO")
		cTabela := "SA2"			
		cAux    := SX3->X3_ORDEM
		If cOrdem == cAux
			RecLock("SX3")
			SX3->X3_ORDEM   := ProxOrdem(cTabela,cOrdem)
			MsUnLock()
		EndIf
	EndIf 
EndIf 	
dbSelectArea("SX3")
dbSetOrder(1)
cOrdem  := "01"
cTabela := "SA2"
If MsSeek(cTabela)
	Do While SX3->X3_ARQUIVO == cTabela .And. !SX3->(Eof())
		If cOrdem<>SX3->X3_ORDEM
			RecLock("SX3")
			SX3->X3_ORDEM := cOrdem
			MsUnLock()
		EndIf 
	    cOrdem := ProxOrdem(cTabela,cOrdem)
		SX3->(dbSkip())
	Enddo
EndIf

cOrdem  := "01"
// CC2_FILIAL
AADD(aSX3,{"CC2",cOrdem,"CC2_FILIAL","C",02,0,;
	"Filial","Sucursal","Branch",;
	"Filial do sistema","Sucursal del sistema","System branch",;
	"@!",'',X3_USADO_NAOUSADO,;
	"","",1,;
	X3_RESER,"","",;
	"S","N","A",;
	"R","","",;
	"","","",;                    
	"","","",;
	"",""})          
aPHelpPor := {"Filial do sistema."}
aPHelpEng := {"System branch."}
aPHelpSpa := {"Sucursal del sistema."}
PutHelp("PCC2_FILIAL",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)	
	
// CC2_EST
AADD(aSX3,{"CC2",cOrdem,"CC2_EST","C",02,0,;
	"Estado","Departamento","City",;
	"Sigla do estado","Cod.de departamento","State Code",;
	"@!",'ExistCpo("SX5","12"+M->CC2_EST).And.ExistChav("CC2",M->CC2_EST+M->CC2_CODMUN)',X3_USADO_EMUSO,;
	"","12",1,;
	X3_OBRIGAT,"","",;
	"S","S","A",;
	"R","","",;
	"","","",;
	"","","",;
	"",""})          
aPHelpPor := {"Informe a sigla do estado"}
aPHelpEng := {"Enter the state acronym."}
aPHelpSpa := {"Informe la sigla del estado de la ","unidad federativa."}
PutHelp("PCC2_EST",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

// CC2_CODMUN
AADD(aSX3,{"CC2",cOrdem,"CC2_CODMUN","C",05,0,;
	"Municipio","Municipio","City",;
	"Cod.de Municipio","Cod.de Municipio","City Code",;
	"@9","ExistChav('CC2',M->CC2_EST+M->CC2_CODMUN)",X3_USADO_EMUSO,;
	"","",1,;
	X3_OBRIGAT,"","",;
	"S","S","A",;
	"R","","",;
	"","","",;                    
	"","","",;
	"",""})          
aPHelpPor := {"Informe o codigo do municipio."}
aPHelpEng := {"Enter the District Code."}
aPHelpSpa := {"Informe el codigo del Municipio."}
PutHelp("PCC2_CODMUN",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)		

// CC2_DESCRI
AADD(aSX3,{"CC2",cOrdem,"CC2_MUN","C",30,0,;
	"Descr.Mun.","Descr.Mun.","City Descr.",;
	"Descricao de Municipio","Descripcion de Municipio","City Description",;
	"","Texto()",X3_USADO_EMUSO,;
	"","",1,;
	X3_OBRIGAT,"","",;
	"S","S","A",;
	"R","","",;
	"","","",;
	"","","",;
	"",""})          
aPHelpPor := {"Informe a descrição do municipio."}
aPHelpEng := {"Enter the name of the city."}
aPHelpSpa := {"Informe la descripcion del municipio."}
PutHelp("PCC2_MUN",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

// CC2_DESCE
AADD(aSX3,{"CC2",cOrdem,"CC2_DESCE","C",30,0,;
	"Descr.Est.","Descr.Dep.","Description",;
	"Descricao do estado","Descripcion de departam.","State description",;
	"","Texto()",X3_USADO_EMUSO,;
	"","",1,;
	X3_OBRIGAT,"","",;
	"S","S","A",;
	"R","","",;
	"","","",;
	"","","",;
	"",""})          
aPHelpPor := {"Descricao do estado."}
aPHelpEng := {"State description."}
aPHelpSpa := {"Descripcion del Estado/Provincia/Region."}
PutHelp("PCC2_DESCE",aPHelpPor,aPHelpEng,aPHelpSpa,.T.)

ProcRegua(Len(aSX3))
	
dbSelectArea("SX3")
dbSetOrder(2)

For i:= 1 To Len(aSX3)
	If !Empty(aSX3[i][1])
		If !dbSeek(aSX3[i,3])
			cOrdem		:= ProxOrdem(aSX3[i,1])
			aSX3[i,2] 	:= cOrdem
			lSX3		:= .T.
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
			IncProc(OemToAnsi("Actualizando el diccionario de datos"))
		EndIf
	EndIf
Next i

If lSX3
	cTexto := OemToAnsi("Se modificaron las estructuras de las siguientes tablas: ")+cAlias+CHR(13)+CHR(10)
EndIf

Return(cTexto)



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ColAtuSX2 ³ Autor ³Ricardo Berti          ³ Data ³ 14/04/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX2                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ColAtuSX2()

Local aSX2   := {}
Local aEstrut:= {}

Local cAlias := ''
Local cPath
Local cNome
Local cTexto := ''

Local i      := 0
Local j      := 0

Local lSX2	 := .F.

aEstrut:= {"X2_CHAVE","X2_PATH","X2_ARQUIVO","X2_NOME","X2_NOMESPA","X2_NOMEENG","X2_DELET","X2_MODO","X2_TTS","X2_ROTINA","X2_UNICO"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Tabela CC2 - Tabela de municipios                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
AADD(aSX2,{"CC2","","","Cadastro de Municipios","Archivo de Municipios","City File",0,"C","","",""})

ProcRegua(Len(aSX2))

dbSelectArea("SX2")
dbSetOrder(1)
dbSeek("AF8")
cPath := SX2->X2_PATH
cNome := cEmpAnt+"0"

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
			dbCommit()
			MsUnLock()
			IncProc(OemToAnsi("Actualizando el diccionario de archivos..."))
		EndIf
	EndIf
Next i

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ColAtuSIX ³ Autor ³Ricardo Berti          ³ Data ³ 14/04/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SIX                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ColAtuSIX()

Local aSix      := {}
Local aEstrut   := {}
Local aOld      := {}

Local cAlias    := ''
Local cTexto    := ''
Local cDelInd   := ''

Local lDelInd   := .F.
Local lSix      := .F.

Local nOld      := 0
Local i         := 0
Local j         := 0

aEstrut:= {"INDICE","ORDEM","CHAVE","DESCRICAO","DESCSPA","DESCENG","PROPRI","F3","NICKNAME","SHOWPESQ"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Indice da Tabela CC2             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ	
Aadd(aSIX,{"CC2",;
	"1",;
	"CC2_FILIAL+CC2_EST+CC2_CODMUN",;
	"Estado+Municipio",;
	"Departamento+Municipio",;
	"State+City Code",;
	"S",;
	"",;
	"",;
	"S"})
	
Aadd(aSIX,{"CC2",;
	"2",;
	"CC2_FILIAL+CC2_MUN",;
	"Municipio",;
	"Municipio",;
	"City",;
	"S",;
	"",;
	"",;
	"S"})	

ProcRegua(Len(aSIX))

dbSelectArea("SIX")
SIX->(DbSetOrder(1))	

For i:= 1 To Len(aSIX)
	If !Empty(aSIX[i,1])
		If MsSeek(aSIX[i,1]+aSIX[i,2])
			If SIX->PROPRI<>"S"
				aOld := {}
				While !Eof() .And. SIX->INDICE==aSIX[i,1]				
					aadd(aOld,SIX->(RecNo()))						
					dbSelectArea("SIX")
					dbSkip()
				EndDo
				For nOld := 1 To Len(aOld)
					SIX->(MsGoto(aOld[nOld]))
					RecLock("SIX")
					SIX->ORDEM := Soma1(SIX->ORDEM,Len(SIX->ORDEM))
					MsUnLock()
				Next nOld
		    EndIf
			lDelInd := .T. //Se for alteracao precisa apagar o indice do banco
		Else
			lDelInd := .F.
	    EndIf
		If !MsSeek(aSIX[i,1]+aSIX[i,2])
			RecLock("SIX",.T.)
		Else
			RecLock("SIX",.F.)
		EndIf		
		If UPPER(AllTrim(CHAVE)) != UPPER(Alltrim(aSIX[i,3]))
			aAdd(aArqUpd,aSIX[i,1])
			lSix := .T.
			If !(aSIX[i,1]$cAlias)
				cAlias += aSIX[i,1]+"/"
			EndIf
			For j:=1 To Len(aSIX[i])
				If FieldPos(aEstrut[j])>0
					FieldPut(FieldPos(aEstrut[j]),aSIX[i,j])
				EndIf
			Next j
			dbCommit()        
			MsUnLock()
			If lDelInd
				#IFDEF TOP
					TcInternal(60,RetSqlName(aSix[i,1]) + "|" + RetSqlName(aSix[i,1]) + aSix[i,2]) //Exclui sem precisar baixar o TOP
				#ELSE
					cDelInd += aSix[i,1]+"/"
				#ENDIF
			Endif	
		EndIf
		IncProc("Actualizando indices")
	EndIf
Next i

If lSix
	cTexto += "Indices actualizados  : "+cAlias+CHR(13)+CHR(10)
EndIf
If !Empty(cDelInd)
	cTexto += "Borrar los indices: "+cDelInd+CHR(13)+CHR(10)
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ColAtuSX7 ³ Autor ³Ricardo Berti          ³ Data ³ 14/04/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SX7                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ColAtuSX7()
Local aSX7   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0

aEstrut:= {"X7_CAMPO","X7_SEQUENC","X7_REGRA","X7_CDOMIN","X7_TIPO","X7_SEEK","X7_ALIAS","X7_ORDEM","X7_CHAVE","X7_PROPRI","X7_CONDIC"}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Corrige gatilho da tabela SFN - Selos³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
SX7->(dbSetOrder(1))
If SX7->(dbSeek("FN_TIPO   002")) .And. Alltrim(SX7->X7_REGRA) == 'IIF(M->FN_TIPO==?N?, " ", M->FN_GUIAORI)'
	RecLock("SX7",.F.)
  	SX7->X7_REGRA := 'IIF(M->FN_TIPO=="N"," ",M->FN_GUIAORI)'
  	MsUnLock()
Endif

If SX7->(dbSeek("A1_EST    001"))
	RecLock("SX7",.F.)
	SX7->X7_REGRA 	:=	"CriaVar('A1_COD_MUN',.F.)"
	SX7->X7_CDOMIN	:=	"A1_COD_MUN"
	SX7->X7_TIPO	:=	"P"
	SX7->X7_SEEK	:=	"N"
	SX7->X7_ALIAS	:=	""
	SX7->X7_ORDEM	:=	0
	SX7->X7_CHAVE	:=	""
	SX7->X7_PROPRI	:=	"S"
	MsUnLock()
Else
	aAdd(aSX7,{"A1_EST    ","001","CriaVar('A1_COD_MUN',.F.)","A1_COD_MUN"	,"P","N","",0,"","S"	,""})
Endif		
If SX7->(dbSeek("A2_EST    001"))
	RecLock("SX7",.F.)	
	SX7->X7_REGRA 	:=	"CriaVar('A2_COD_MUN',.F.)"
	SX7->X7_CDOMIN	:=	"A2_COD_MUN"
	SX7->X7_TIPO	:=	"P"
	SX7->X7_SEEK	:=	"N"
	SX7->X7_ALIAS	:= ""
	SX7->X7_ORDEM	:= 0
	SX7->X7_CHAVE	:= ""
	SX7->X7_PROPRI	:=	"S"	
	MsUnLock()	
Else
	aAdd(aSX7,{"A2_EST    ","001","CriaVar('A2_COD_MUN',.F.)","A2_COD_MUN","P","N","",0,"","S",""})
Endif
If SX7->(dbSeek("A1_COD_MUN001"))
	RecLock("SX7",.F.)	
	SX7->X7_REGRA 	:=	"CC2->CC2_MUN"
	SX7->X7_CDOMIN	:=	"A1_MUN"
	SX7->X7_TIPO	:=	"P"
	SX7->X7_SEEK	:=	"S"
	SX7->X7_ALIAS	:=	"CC2"
	SX7->X7_ORDEM	:=	1
	SX7->X7_CHAVE	:=	"xFilial('CC2')+M->A1_EST+M->A1_COD_MUN"
	SX7->X7_PROPRI	:=	"S"
	MsUnLock()	
Else
	aAdd(aSX7,{"A1_COD_MUN","001","CC2->CC2_MUN","A1_MUN","P","S","CC2",1,"xFilial('CC2')+M->A1_EST+M->A1_COD_MUN","S",""})
Endif
If SX7->(dbSeek("A2_COD_MUN001"))
	RecLock("SX7",.F.)	
	SX7->X7_REGRA 	:=	"CC2->CC2_MUN"
	SX7->X7_CDOMIN	:=	"A2_MUN"
	SX7->X7_TIPO	:= "P"
	SX7->X7_SEEK	:=	"S"
	SX7->X7_ALIAS	:=	"CC2"
	SX7->X7_ORDEM	:=	1
	SX7->X7_CHAVE	:=	"xFilial('CC2')+M->A2_EST+M->A2_COD_MUN"
	SX7->X7_PROPRI	:=	"S"
	MsUnLock()	
Else		
	aAdd(aSX7,{"A2_COD_MUN","001","CC2->CC2_MUN","A2_MUN","P","S","CC2",1,"xFilial('CC2')+M->A2_EST+M->A2_COD_MUN","S",""})
Endif		

//aAddSX7(aSX7)
ProcRegua(Len(aSX7))

dbSelectArea("SX7")
dbSetOrder(1)
For i:= 1 To Len(aSX7)
	If !Empty(aSX7[i][1])
		If !dbSeek(aSX7[i,1]+aSX7[i,2])
			RecLock("SX7",.T.)

			For j:=1 To Len(aSX7[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSX7[i,j])
				EndIf
			Next j
			dbCommit()
			MsUnLock()
			DbSelectArea("SX3")
			dbSetOrder(2)
			If MsSeek(aSX7[i,1])
				RecLock("SX3")
				SX3->X3_TRIGGER := "S"          				
				dbCommit()
			    MsUnLock()
			EndIf
			DbSelectArea("SX3")
			dbSetOrder(1)			
			IncProc("Actualizando Disparadores...")
		EndIf
	EndIf
	dbSelectArea("SX7")
Next i
Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³ColAtuSXB ³ Autor ³Ricardo Berti          ³ Data ³ 14/04/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Funcao de processamento da gravacao do SXB                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Atualizacao                                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ColAtuSXB()

Local aSXB   	:= {}
Local aEstrut	:= {}
Local cAlias	:= "" 
Local cTexto	:= ""
Local i      	:= 0
Local j      	:= 0
Local lSXB		:= .F.

Local aSXBOK    := {"CC2SA1502","CC2SA2502"}

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM"}
// Consulta tabela de Contatos Municipios - CC2
Aadd(aSXB,{"CC2SA1","1","01","DB","Municipios clientes","Municipios clientes","Customer City","CC2"})
Aadd(aSXB,{"CC2SA1","2","01","01","Estado + Municipio","Estado + Municipio","State + City",""}) 
Aadd(aSXB,{"CC2SA1","2","02","02","Municipio","Municipio","City",""})
Aadd(aSXB,{"CC2SA1","4","01","01","Estado","Estado","State","CC2_EST"})
Aadd(aSXB,{"CC2SA1","4","01","02","Municipio","Municipio","City","CC2_CODMUN"})
Aadd(aSXB,{"CC2SA1","4","01","03","Desc. Mun.","Desc. Mun.","City Desc.","CC2_MUN"})
Aadd(aSXB,{"CC2SA1","4","02","04","Estado","Estado","State","CC2_EST"})
Aadd(aSXB,{"CC2SA1","4","02","05","Municipio","Municipio","City","CC2_CODMUN"})
Aadd(aSXB,{"CC2SA1","4","02","06","Desc. Mun.","Desc. Mun.","City Desc.","CC2_MUN"})
Aadd(aSXB,{"CC2SA1","5","01","","","","","CC2->CC2_CODMUN"})
Aadd(aSXB,{"CC2SA1","6","01","","","","","CC2->CC2_EST==M->A1_EST"})   
	
// Consulta tabela de Contatos Municipios - CC2
Aadd(aSXB,{"CC2SA2","1","01","DB","Municipios Forneced.","Municipios Proveedor","Supplier City","CC2"})
Aadd(aSXB,{"CC2SA2","2","01","01","Estado + Municipio","Estado + Municipio","State + City",""}) 
Aadd(aSXB,{"CC2SA2","2","02","02","Municipio","Municipio","City",""})
Aadd(aSXB,{"CC2SA2","4","01","01","Estado","Estado","State","CC2_EST"})
Aadd(aSXB,{"CC2SA2","4","01","02","Municipio","Municipio","City","CC2_CODMUN"})
Aadd(aSXB,{"CC2SA2","4","01","03","Desc. Mun.","Desc. Mun.","City Desc.","CC2_MUN"})
Aadd(aSXB,{"CC2SA2","4","02","04","Estado","Estado","State","CC2_EST"})
Aadd(aSXB,{"CC2SA2","4","02","05","Municipio","Municipio","City","CC2_CODMUN"})
Aadd(aSXB,{"CC2SA2","4","02","06","Desc. Mun.","Desc. Mun.","City Desc.","CC2_MUN"})
Aadd(aSXB,{"CC2SA2","5","01","","","","","CC2->CC2_CODMUN"})
Aadd(aSXB,{"CC2SA2","6","01","","","","","CC2->CC2_EST==M->A2_EST"})   

ProcRegua(Len(aSXB))

dbSelectArea("SXB")
dbSetOrder(1)
For i:= 1 To Len(aSXB)
	If !Empty(aSXB[i][1])
		If !dbSeek(Padr(aSXB[i,1],Len(SXB->XB_ALIAS))+aSXB[i,2]+aSXB[i,3]+aSXB[i,4])
			lSXB := .T.
			RecLock("SXB",.T.)

			If !(aSXB[i,1]$cAlias)
				cAlias += aSXB[i,1]+"/"
			Endif

			For j:=1 To Len(aSXB[i])
				If !Empty(FieldName(FieldPos(aEstrut[j])))
					FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
				EndIf
			Next j

			dbCommit()
			MsUnLock()
			IncProc("Actualizando las consultas estandar")
		EndIf
	EndIf
Next i

// Posiciona SXB nas consultas que deverao ser excluidas
dbselectarea("SXB")
dbSetOrder(1)
For i:= 1 To Len(aSXBOK)

	If (SXB->(DbSeek(aSXBOK[I])))
		RecLock("SXB",.F.)
  		SXB->(dbDelete())		
	 	MsUnLock()				                                                					 
	endif

Next

If lSXB
	cTexto := 'Consultas estandar : '+cAlias+CHR(13)+CHR(10)
EndIf

Return(cTexto)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³MyOpenSM0Ex³ Autor ³Microsiga             ³ Data ³07/01/2003³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³ Efetua a abertura do SM0 exclusivo                         ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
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
	Aviso( OemToAnsi("¡Atencion !"), OemToAnsi("¡No fue posible abrir la tabla de empresas de forma exclusiva!"), { "Ok" }, 2 )
EndIf                                 

Return( lOpen ) 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProxOrdem ºAutor  ³Microsiga           º Data ³  10/07/05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica a proxima ordem no SX3 para criacao de novos camposº±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Atualizacao                                                 º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProxOrdem(cTabela,cOrdem)

Local aOrdem	:= {"0","1","2","3","4","5","6","7","8","9","A","B","C","D","E","F","G","H","I","J","K","L","M","N","O","P","Q","R","S","T","U","V","X","W","Y","Z"}
Local cProxOrdem:= ""
Local nX		:= 0
Local aAreaSX3 := SX3->(GetArea())

Default cOrdem	:= ""

// Verificando a ultima ordem utilizada
If Empty(cOrdem)
	dbSelectArea("SX3")
	dbSetOrder(1)
	If MsSeek(cTabela)
		Do While SX3->X3_ARQUIVO == cTabela .And. !SX3->(Eof())
			cOrdem := SX3->X3_ORDEM
			SX3->(dbSkip())
		Enddo
	Else
		cOrdem := "00"
	EndIf
Endif

// Criando a nova ordem para o cadastro do novo campo
If Val(SubStr(cOrdem,2,1)) < 9
	cProxOrdem 	:= SubStr(cOrdem,1,1) + Str((Val(SubStr(cOrdem,2,1))+1),1)
Else
	For nX := 1 To Len(aOrdem)
		If aOrdem[nX] == SubStr(cOrdem,1,1)
			Exit
		Endif
	Next
	cProxOrdem 	:= aOrdem[nX+1] + "0"
Endif

SX3->(RestArea(aAreaSX3))

Return cProxOrdem
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ColAtuSX5     ºAutor  ³ Jose Lucas     º Data ³  13/12/11  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Realiza a carga de Estados na tabela SX5 conforme requistosº±±
±±º          ³ de localização da Colombia, fonte DANE formulário de Depar-º±±
±±º          ³ tamentos y Municipios de Colombia.                         º±±
±±º          ³ Referencia: www.dian.gov.co e www.dane.gov.co              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Sintaxe   ³ ColAtuCC2()   						                      ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³                                  					      ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ UPDLOC03.prw                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ColAtuSX5()
Local aSavArea := GetArea()
Local aEstados := {}
Local nCount   := 1                                
Local lSX5     := .F.
Local cTexto   := ""
Local cAlias   := "SX5"

If cPaisLoc == "COL"

	SX5->(dbSetOrder(1))
	If ! SX5->(dbSeek(xFilial("SX5")+"12"+"91"))
		If SX5->(dbSeek(xFilial("SX5")+"12"))
			While SX5->(!Eof()) .and. SX5->X5_FILIAL == xFilial("SX5") .and. SX5->X5_TABELA == "12"
				RecLock("SX5",.F.)
				dbDelete()
				MsUnLock()
				SX5->(dbSkip())
			End
		EndIf
	EndIf			

	AADD(aEstados,{"91","Amazonas"})
	AADD(aEstados,{"05","Antioquia"})
	AADD(aEstados,{"81","Arauca"})
	AADD(aEstados,{"08","Atlántico"})
	AADD(aEstados,{"11","DISTRITO CAPITAL Bogotá D. C. "})
	AADD(aEstados,{"13","Bolívar"})
	AADD(aEstados,{"15","Boyacá"})
	AADD(aEstados,{"17","Caldas"})
	AADD(aEstados,{"18","Caquetá"})
	AADD(aEstados,{"85","Casanare"})
	AADD(aEstados,{"19","Cauca"})
	AADD(aEstados,{"20","Cesar"})
	AADD(aEstados,{"27","Chocó"})
	AADD(aEstados,{"23","Córdoba"})
	AADD(aEstados,{"25","Cundinamarca"})
	AADD(aEstados,{"88","Departamento Archipiélago de San Andrés, Providencia y Santa Catalina"})
	AADD(aEstados,{"94","Guainía"})
	AADD(aEstados,{"95","Guaviare"})
	AADD(aEstados,{"41","Huila"})
	AADD(aEstados,{"44","La Guajira"})
	AADD(aEstados,{"47","Magdalena"})
	AADD(aEstados,{"50","Meta"})
	AADD(aEstados,{"52","Nariño"})
	AADD(aEstados,{"54","Norte de Santander"})
	AADD(aEstados,{"86","Putumayo"})
	AADD(aEstados,{"63","Quindio"})
	AADD(aEstados,{"66","Risaralda"})
	AADD(aEstados,{"68","Santander"})
	AADD(aEstados,{"70","Sucre"})
	AADD(aEstados,{"73","Tolima"})
	AADD(aEstados,{"76","Valle del Cauca"})
	AADD(aEstados,{"97","Vaupés"})
	AADD(aEstados,{"99","Vichada"})

	SX5->(dbGoTop())
	SX5->(dbSetOrder(1))
	For nCount := 1 To Len(aEstados)
		If ! SX5->(dbSeek(xFilial("SX5")+"12"+aEstados[nCount][1]))
			RecLock("SX5",.T.)
			X5_FILIAL  := xFilial("SX5")
			X5_TABELA  := "12"
			X5_CHAVE   := aEstados[nCount][1]
			X5_DESCRI  := Upper(aEstados[nCount][2])
			X5_DESCSPA := Upper(aEstados[nCount][2])
			X5_DESCENG := Upper(aEstados[nCount][2])				
			lSX5 := .T.
			MsUnLock()
		EndIf
	Next nCount        
	If lSX5 
		cTexto := 'Cargando tabla de departamentos : '+cAlias+CHR(13)+CHR(10)
	EndIf
EndIf
RestArea(aSavArea)
Return cTexto
                   

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ ColAtuCC2     ºAutor  ³ Jose Lucas     º Data ³  13/12/11  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Realiza a carga de registros na tabela de Municipios CC2   º±±
±±º          ³ conforme requisitos de localização da Colombia, fonte DANE º±±
±±º          ³ formulário de Departamentos y Municipios de Colombia.      º±±
±±º          ³ Referencia: www.dian.gov.co e www.dane.gov.co              º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Sintaxe   ³ ColAtuCC2()   						                      ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³Parametros³                                  					      ³±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ UPDLOC03.prw                                               º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function ColAtuCC2()
Local aSavArea := GetArea()
Local aMunicipios := {}
Local nCount := 1
Local lCC2   := .F.                               
Local cTexto := ""     
Local cAlias := "CC2"

If cPaisLoc == "COL"
	AADD(aMunicipios,{"91263 EL ENCANTO","Amazonas"})
	AADD(aMunicipios,{"91405 LA CHORRERA","Amazonas"})
	AADD(aMunicipios,{"91407 LA PEDRERA","Amazonas"})
	AADD(aMunicipios,{"91430 LA VICTORIA","Amazonas"})
	AADD(aMunicipios,{"91001 LETICIA","Amazonas"})
	AADD(aMunicipios,{"91460 MIRITI - PARANA","Amazonas"})
	AADD(aMunicipios,{"91530 PUERTO ALEGRIA","Amazonas"})
	AADD(aMunicipios,{"91536 PUERTO ARICA","Amazonas"})
	AADD(aMunicipios,{"91540 PUERTO NARIÑO","Amazonas"})
	AADD(aMunicipios,{"91669 PUERTO SANTANDER","Amazonas"})
	AADD(aMunicipios,{"91798 TARAPACA","Amazonas"})
	AADD(aMunicipios,{"05002 ABEJORRAL","Antioquia"})
	AADD(aMunicipios,{"05004 ABRIAQUI","Antioquia"})
	AADD(aMunicipios,{"05021 ALEJANDRIA","Antioquia"})
	AADD(aMunicipios,{"05030 AMAGA","Antioquia"})
	AADD(aMunicipios,{"05031 AMALFI","Antioquia"})
	AADD(aMunicipios,{"05034 ANDES","Antioquia"})
	AADD(aMunicipios,{"05036 ANGELOPOLIS","Antioquia"})
	AADD(aMunicipios,{"05038 ANGOSTURA","Antioquia"})
	AADD(aMunicipios,{"05040 ANORI","Antioquia"})
	AADD(aMunicipios,{"05044 ANZA","Antioquia"})
	AADD(aMunicipios,{"05045 APARTADO","Antioquia"})
	AADD(aMunicipios,{"05051 ARBOLETES","Antioquia"})
	AADD(aMunicipios,{"05055 ARGELIA","Antioquia"})
	AADD(aMunicipios,{"05059 ARMENIA","Antioquia"})
	AADD(aMunicipios,{"05079 BARBOSA","Antioquia"})
	AADD(aMunicipios,{"05088 BELLO","Antioquia"})
	AADD(aMunicipios,{"05086 BELMIRA","Antioquia"})
	AADD(aMunicipios,{"05091 BETANIA","Antioquia"})
	AADD(aMunicipios,{"05093 BETULIA","Antioquia"})
	AADD(aMunicipios,{"05107 BRICEÑO","Antioquia"})
	AADD(aMunicipios,{"05113 BURITICA","Antioquia"})
	AADD(aMunicipios,{"05120 CACERES","Antioquia"})
	AADD(aMunicipios,{"05125 CAICEDO","Antioquia"})
	AADD(aMunicipios,{"05129 CALDAS","Antioquia"})
	AADD(aMunicipios,{"05134 CAMPAMENTO","Antioquia"})
	AADD(aMunicipios,{"05138 CAÑASGORDAS","Antioquia"})
	AADD(aMunicipios,{"05142 CARACOLI","Antioquia"})
	AADD(aMunicipios,{"05145 CARAMANTA","Antioquia"})
	AADD(aMunicipios,{"05147 CAREPA","Antioquia"})
	AADD(aMunicipios,{"05150 CAROLINA","Antioquia"})
	AADD(aMunicipios,{"05154 CAUCASIA","Antioquia"})
	AADD(aMunicipios,{"05172 CHIGORODO","Antioquia"})
	AADD(aMunicipios,{"05190 CISNEROS","Antioquia"})
	AADD(aMunicipios,{"05101 CIUDAD BOLIVAR","Antioquia"})
	AADD(aMunicipios,{"05197 COCORNA","Antioquia"})
	AADD(aMunicipios,{"05206 CONCEPCION","Antioquia"})
	AADD(aMunicipios,{"05209 CONCORDIA","Antioquia"})
	AADD(aMunicipios,{"05212 COPACABANA","Antioquia"})
	AADD(aMunicipios,{"05234 DABEIBA","Antioquia"})
	AADD(aMunicipios,{"05237 DON MATIAS","Antioquia"})
	AADD(aMunicipios,{"05240 EBEJICO","Antioquia"})
	AADD(aMunicipios,{"05250 EL BAGRE","Antioquia"})
	AADD(aMunicipios,{"05148 EL CARMEN DE VIBORAL","Antioquia"})
	AADD(aMunicipios,{"05697 EL SANTUARIO","Antioquia"})
	AADD(aMunicipios,{"05264 ENTRERRIOS","Antioquia"})
	AADD(aMunicipios,{"05266 ENVIGADO","Antioquia"})
	AADD(aMunicipios,{"05282 FREDONIA","Antioquia"})
	AADD(aMunicipios,{"05284 FRONTINO","Antioquia"})
	AADD(aMunicipios,{"05306 GIRALDO","Antioquia"})
	AADD(aMunicipios,{"05308 GIRARDOTA","Antioquia"})
	AADD(aMunicipios,{"05310 GOMEZ PLATA","Antioquia"})
	AADD(aMunicipios,{"05313 GRANADA","Antioquia"})
	AADD(aMunicipios,{"05315 GUADALUPE","Antioquia"})
	AADD(aMunicipios,{"05318 GUARNE","Antioquia"})
	AADD(aMunicipios,{"05321 GUATAPE","Antioquia"})
	AADD(aMunicipios,{"05347 HELICONIA","Antioquia"})
	AADD(aMunicipios,{"05353 HISPANIA","Antioquia"})
	AADD(aMunicipios,{"05360 ITAGÜI","Antioquia"})
	AADD(aMunicipios,{"05361 ITUANGO","Antioquia"})
	AADD(aMunicipios,{"05364 JARDIN","Antioquia"})
	AADD(aMunicipios,{"05368 JERICO","Antioquia"})
	AADD(aMunicipios,{"05376 LA CEJA","Antioquia"})
	AADD(aMunicipios,{"05380 LA ESTRELLA","Antioquia"})
	AADD(aMunicipios,{"05390 LA PINTADA","Antioquia"})
	AADD(aMunicipios,{"05400 LA UNION","Antioquia"})
	AADD(aMunicipios,{"05411 LIBORINA","Antioquia"})
	AADD(aMunicipios,{"05425 MACEO","Antioquia"})
	AADD(aMunicipios,{"05440 MARINILLA","Antioquia"})
	AADD(aMunicipios,{"05001 MEDELLIN","Antioquia"})
	AADD(aMunicipios,{"05467 MONTEBELLO","Antioquia"})
	AADD(aMunicipios,{"05475 MURINDO","Antioquia"})
	AADD(aMunicipios,{"05480 MUTATA","Antioquia"})
	AADD(aMunicipios,{"05483 NARIÑO","Antioquia"})
	AADD(aMunicipios,{"05495 NECHI","Antioquia"})
	AADD(aMunicipios,{"05490 NECOCLI","Antioquia"})
	AADD(aMunicipios,{"05501 OLAYA","Antioquia"})
	AADD(aMunicipios,{"05541 PEÑOL","Antioquia"})
	AADD(aMunicipios,{"05543 PEQUE","Antioquia"})
	AADD(aMunicipios,{"05576 PUEBLORRICO","Antioquia"})
	AADD(aMunicipios,{"05579 PUERTO BERRIO","Antioquia"})
	AADD(aMunicipios,{"05585 PUERTO NARE","Antioquia"})
	AADD(aMunicipios,{"05591 PUERTO TRIUNFO","Antioquia"})
	AADD(aMunicipios,{"05604 REMEDIOS","Antioquia"})
	AADD(aMunicipios,{"05607 RETIRO","Antioquia"})
	AADD(aMunicipios,{"05615 RIONEGRO","Antioquia"})
	AADD(aMunicipios,{"05628 SABANALARGA","Antioquia"})
	AADD(aMunicipios,{"05631 SABANETA","Antioquia"})
	AADD(aMunicipios,{"05642 SALGAR","Antioquia"})
	AADD(aMunicipios,{"05647 SAN ANDRES","Antioquia"})
	AADD(aMunicipios,{"05649 SAN CARLOS","Antioquia"})
	AADD(aMunicipios,{"05652 SAN FRANCISCO","Antioquia"})
	AADD(aMunicipios,{"05656 SAN JERONIMO","Antioquia"})
	AADD(aMunicipios,{"05658 SAN JOSE DE LA MONTAÑA","Antioquia"})
	AADD(aMunicipios,{"05659 SAN JUAN DE URABA","Antioquia"})
	AADD(aMunicipios,{"05660 SAN LUIS","Antioquia"})
	AADD(aMunicipios,{"05664 SAN PEDRO","Antioquia"})
	AADD(aMunicipios,{"05665 SAN PEDRO DE URABA","Antioquia"})
	AADD(aMunicipios,{"05667 SAN RAFAEL","Antioquia"})
	AADD(aMunicipios,{"05670 SAN ROQUE","Antioquia"})
	AADD(aMunicipios,{"05674 SAN VICENTE","Antioquia"})
	AADD(aMunicipios,{"05679 SANTA BARBARA","Antioquia"})
	AADD(aMunicipios,{"05686 SANTA ROSA DE OSOS","Antioquia"})
	AADD(aMunicipios,{"05042 SANTAFE DE","Antioquia","Antioquia"})
	AADD(aMunicipios,{"05690 SANTO DOMINGO","Antioquia"})
	AADD(aMunicipios,{"05736 SEGOVIA","Antioquia"})
	AADD(aMunicipios,{"05756 SONSON","Antioquia"})
	AADD(aMunicipios,{"05761 SOPETRAN","Antioquia"})
	AADD(aMunicipios,{"05789 TAMESIS","Antioquia"})
	AADD(aMunicipios,{"05790 TARAZA","Antioquia"})
	AADD(aMunicipios,{"05792 TARSO","Antioquia"})
	AADD(aMunicipios,{"05809 TITIRIBI","Antioquia"})
	AADD(aMunicipios,{"05819 TOLEDO","Antioquia"})
	AADD(aMunicipios,{"05837 TURBO","Antioquia"})
	AADD(aMunicipios,{"05842 URAMITA","Antioquia"})
	AADD(aMunicipios,{"05847 URRAO","Antioquia"})
	AADD(aMunicipios,{"05854 VALDIVIA","Antioquia"})
	AADD(aMunicipios,{"05856 VALPARAISO","Antioquia"})
	AADD(aMunicipios,{"05858 VEGACHI","Antioquia"})
	AADD(aMunicipios,{"05861 VENECIA","Antioquia"})
	AADD(aMunicipios,{"05873 VIGIA DEL FUERTE","Antioquia"})
	AADD(aMunicipios,{"05885 YALI","Antioquia"})
	AADD(aMunicipios,{"05887 YARUMAL","Antioquia"})
	AADD(aMunicipios,{"05890 YOLOMBO","Antioquia"})
	AADD(aMunicipios,{"05893 YONDO","Antioquia"})
	AADD(aMunicipios,{"05895 ZARAGOZA","Antioquia"})
	AADD(aMunicipios,{"81001 ARAUCA","Arauca"})
	AADD(aMunicipios,{"81065 ARAUQUITA","Arauca"})
	AADD(aMunicipios,{"81220 CRAVO NORTE","Arauca"})
	AADD(aMunicipios,{"81300 FORTUL","Arauca"})
	AADD(aMunicipios,{"81591 PUERTO RONDON","Arauca"})
	AADD(aMunicipios,{"81736 SARAVENA","Arauca"})
	AADD(aMunicipios,{"81794 TAME","Arauca"})
	AADD(aMunicipios,{"08078 BARANOA","Atlántico"})
	AADD(aMunicipios,{"08001 BARRANQUILLA","Atlántico"})
	AADD(aMunicipios,{"08137 CAMPO DE LA CRUZ","Atlántico"})
	AADD(aMunicipios,{"08141 CANDELARIA","Atlántico"})
	AADD(aMunicipios,{"08296 GALAPA","Atlántico"})
	AADD(aMunicipios,{"08372 JUAN DE ACOSTA","Atlántico"})
	AADD(aMunicipios,{"08421 LURUACO","Atlántico"})
	AADD(aMunicipios,{"08433 MALAMBO","Atlántico"})
	AADD(aMunicipios,{"08436 MANATI","Atlántico"})
	AADD(aMunicipios,{"08520 PALMAR DE VARELA","Atlántico"})
	AADD(aMunicipios,{"08549 PIOJO","Atlántico"})
	AADD(aMunicipios,{"08558 POLONUEVO","Atlántico"})
	AADD(aMunicipios,{"08560 PONEDERA","Atlántico"})
	AADD(aMunicipios,{"08573 PUERTO COLOMBIA","Atlántico"})
	AADD(aMunicipios,{"08606 REPELON","Atlántico"})
	AADD(aMunicipios,{"08634 SABANAGRANDE","Atlántico"})
	AADD(aMunicipios,{"08638 SABANALARGA","Atlántico"})
	AADD(aMunicipios,{"08675 SANTA LUCIA","Atlántico"})
	AADD(aMunicipios,{"08685 SANTO TOMAS","Atlántico"})
	AADD(aMunicipios,{"08758 SOLEDAD","Atlántico"})
	AADD(aMunicipios,{"08770 SUAN","Atlántico"})
	AADD(aMunicipios,{"08832 TUBARA","Atlántico"})
	AADD(aMunicipios,{"08849 USIACURI","Atlántico"})
	AADD(aMunicipios,{"11001 BOGOTA","DISTRITO CAPITAL Bogotá D. C. "})
	AADD(aMunicipios,{"13006 ACHI","Bolívar"})
	AADD(aMunicipios,{"13030 ALTOS DEL ROSARIO","Bolívar"})
	AADD(aMunicipios,{"13042 ARENAL","Bolívar"})
	AADD(aMunicipios,{"01352 ARJONA","Bolívar"})
	AADD(aMunicipios,{"13062 ARROYOHONDO","Bolívar"})
	AADD(aMunicipios,{"13074 BARRANCO DE LOBA","Bolívar"})
	AADD(aMunicipios,{"13140 CALAMAR","Bolívar"})
	AADD(aMunicipios,{"13160 CANTAGALLO","Bolívar"})
	AADD(aMunicipios,{"13001 CARTAGENA","Bolívar"})
	AADD(aMunicipios,{"13188 CICUCO","Bolívar"})
	AADD(aMunicipios,{"13222 CLEMENCIA","Bolívar"})
	AADD(aMunicipios,{"13212 CORDOBA","Bolívar"})
	AADD(aMunicipios,{"13244 EL CARMEN DE BOLIVAR","Bolívar"})
	AADD(aMunicipios,{"13248 EL GUAMO","Bolívar"})
	AADD(aMunicipios,{"13268 EL PEÑON","Bolívar"})
	AADD(aMunicipios,{"13300 HATILLO DE LOBA","Bolívar"})
	AADD(aMunicipios,{"13430 MAGANGUE","Bolívar"})
	AADD(aMunicipios,{"13433 MAHATES","Bolívar"})
	AADD(aMunicipios,{"13440 MARGARITA","Bolívar"})
	AADD(aMunicipios,{"13442 MARIA LA BAJA","Bolívar"})
	AADD(aMunicipios,{"13468 MOMPOS","Bolívar"})
	AADD(aMunicipios,{"13458 MONTECRISTO","Bolívar"})
	AADD(aMunicipios,{"13473 MORALES","Bolívar"})
	AADD(aMunicipios,{"13549 PINILLOS","Bolívar"})
	AADD(aMunicipios,{"13580 REGIDOR","Bolívar"})
	AADD(aMunicipios,{"13600 RIO VIEJO","Bolívar"})
	AADD(aMunicipios,{"13620 SAN CRISTOBAL","Bolívar"})
	AADD(aMunicipios,{"13647 SAN ESTANISLAO","Bolívar"})
	AADD(aMunicipios,{"13650 SAN FERNANDO","Bolívar"})
	AADD(aMunicipios,{"13654 SAN JACINTO","Bolívar"})
	AADD(aMunicipios,{"13655 SAN JACINTO DEL CAUCA","Bolívar"})
	AADD(aMunicipios,{"13657 SAN JUAN NEPOMUCENO","Bolívar"})
	AADD(aMunicipios,{"13667 SAN MARTIN DE LOBA","Bolívar"})
	AADD(aMunicipios,{"13670 SAN PABLO","Bolívar"})
	AADD(aMunicipios,{"13673 SANTA CATALINA","Bolívar"})
	AADD(aMunicipios,{"13683 SANTA ROSA","Bolívar"})
	AADD(aMunicipios,{"13688 SANTA ROSA DEL SUR","Bolívar"})
	AADD(aMunicipios,{"13744 SIMITI","Bolívar"})
	AADD(aMunicipios,{"13760 SOPLAVIENTO","Bolívar"})
	AADD(aMunicipios,{"13780 TALAIGUA NUEVO","Bolívar"})
	AADD(aMunicipios,{"13810 TIQUISIO","Bolívar"})
	AADD(aMunicipios,{"13836 TURBACO","Bolívar"})
	AADD(aMunicipios,{"13838 TURBANA","Bolívar"})
	AADD(aMunicipios,{"13873 VILLANUEVA","Bolívar"})
	AADD(aMunicipios,{"13894 ZAMBRANO","Bolívar"})
	AADD(aMunicipios,{"15022 ALMEIDA","Boyacá"})
	AADD(aMunicipios,{"15047 AQUITANIA","Boyacá"})
	AADD(aMunicipios,{"05051 ARCABUCO","Boyacá"})
	AADD(aMunicipios,{"15087 BELEN","Boyacá"})
	AADD(aMunicipios,{"15090 BERBEO","Boyacá"})
	AADD(aMunicipios,{"15092 BETEITIVA","Boyacá"})
	AADD(aMunicipios,{"15097 BOAVITA","Boyacá"})
	AADD(aMunicipios,{"15104 BOYACA","Boyacá"})
	AADD(aMunicipios,{"15106 BRICEÑO","Boyacá"})
	AADD(aMunicipios,{"15109 BUENAVISTA","Boyacá"})
	AADD(aMunicipios,{"15114 BUSBANZA","Boyacá"})
	AADD(aMunicipios,{"15131 CALDAS","Boyacá"})
	AADD(aMunicipios,{"15135 CAMPOHERMOSO","Boyacá"})
	AADD(aMunicipios,{"15162 CERINZA","Boyacá"})
	AADD(aMunicipios,{"15172 CHINAVITA","Boyacá"})
	AADD(aMunicipios,{"15176 CHIQUINQUIRA","Boyacá"})
	AADD(aMunicipios,{"15232 CHIQUIZA","Boyacá"})
	AADD(aMunicipios,{"15180 CHISCAS","Boyacá"})
	AADD(aMunicipios,{"15183 CHITA","Boyacá"})
	AADD(aMunicipios,{"15185 CHITARAQUE","Boyacá"})
	AADD(aMunicipios,{"15187 CHIVATA","Boyacá"})
	AADD(aMunicipios,{"15236 CHIVOR","Boyacá"})
	AADD(aMunicipios,{"15189 CIENEGA","Boyacá"})
	AADD(aMunicipios,{"15204 COMBITA","Boyacá"})
	AADD(aMunicipios,{"15212 COPER","Boyacá"})
	AADD(aMunicipios,{"15215 CORRALES","Boyacá"})
	AADD(aMunicipios,{"15218 COVARACHIA","Boyacá"})
	AADD(aMunicipios,{"15223 CUBARA","Boyacá"})
	AADD(aMunicipios,{"15224 CUCAITA","Boyacá"})
	AADD(aMunicipios,{"15226 CUITIVA","Boyacá"})
	AADD(aMunicipios,{"15238 DUITAMA","Boyacá"})
	AADD(aMunicipios,{"15244 EL COCUY","Boyacá"})
	AADD(aMunicipios,{"15248 EL ESPINO","Boyacá"})
	AADD(aMunicipios,{"15272 FIRAVITOBA","Boyacá"})
	AADD(aMunicipios,{"15276 FLORESTA","Boyacá"})
	AADD(aMunicipios,{"15293 GACHANTIVA","Boyacá"})
	AADD(aMunicipios,{"15296 GAMEZA","Boyacá"})
	AADD(aMunicipios,{"15299 GARAGOA","Boyacá"})
	AADD(aMunicipios,{"15317 GUACAMAYAS","Boyacá"})
	AADD(aMunicipios,{"15322 GUATEQUE","Boyacá"})
	AADD(aMunicipios,{"15325 GUAYATA","Boyacá"})
	AADD(aMunicipios,{"15332 GÜICAN","Boyacá"})
	AADD(aMunicipios,{"15362 IZA","Boyacá"})
	AADD(aMunicipios,{"15367 JENESANO","Boyacá"})
	AADD(aMunicipios,{"15368 JERICO","Boyacá"})
	AADD(aMunicipios,{"15380 LA CAPILLA","Boyacá"})
	AADD(aMunicipios,{"15403 LA UVITA","Boyacá"})
	AADD(aMunicipios,{"15401 LA VICTORIA","Boyacá"})
	AADD(aMunicipios,{"15377 LABRANZAGRANDE","Boyacá"})
	AADD(aMunicipios,{"15425 MACANAL","Boyacá"})
	AADD(aMunicipios,{"15442 MARIPI","Boyacá"})
	AADD(aMunicipios,{"15455 MIRAFLORES","Boyacá"})
	AADD(aMunicipios,{"15464 MONGUA","Boyacá"})
	AADD(aMunicipios,{"15466 MONGUI","Boyacá"})
	AADD(aMunicipios,{"15469 MONIQUIRA","Boyacá"})
	AADD(aMunicipios,{"15476 MOTAVITA","Boyacá"})
	AADD(aMunicipios,{"15480 MUZO","Boyacá"})
	AADD(aMunicipios,{"15491 NOBSA","Boyacá"})
	AADD(aMunicipios,{"15494 NUEVO COLON","Boyacá"})
	AADD(aMunicipios,{"15500 OICATA","Boyacá"})
	AADD(aMunicipios,{"15507 OTANCHE","Boyacá"})
	AADD(aMunicipios,{"15511 PACHAVITA","Boyacá"})
	AADD(aMunicipios,{"15514 PAEZ","Boyacá"})
	AADD(aMunicipios,{"15516 PAIPA","Boyacá"})
	AADD(aMunicipios,{"15518 PAJARITO","Boyacá"})
	AADD(aMunicipios,{"15522 PANQUEBA","Boyacá"})
	AADD(aMunicipios,{"15531 PAUNA","Boyacá"})
	AADD(aMunicipios,{"15533 PAYA","Boyacá"})
	AADD(aMunicipios,{"15537 PAZ DE RIO","Boyacá"})
	AADD(aMunicipios,{"15542 PESCA","Boyacá"})
	AADD(aMunicipios,{"15550 PISBA","Boyacá"})
	AADD(aMunicipios,{"15572 PUERTO BOYACA","Boyacá"})
	AADD(aMunicipios,{"15580 QUIPAMA","Boyacá"})
	AADD(aMunicipios,{"15599 RAMIRIQUI","Boyacá"})
	AADD(aMunicipios,{"15600 RAQUIRA","Boyacá"})
	AADD(aMunicipios,{"15621 RONDON","Boyacá"})
	AADD(aMunicipios,{"15632 SABOYA","Boyacá"})
	AADD(aMunicipios,{"15638 SACHICA","Boyacá"})
	AADD(aMunicipios,{"15646 SAMACA","Boyacá"})
	AADD(aMunicipios,{"15660 SAN EDUARDO","Boyacá"})
	AADD(aMunicipios,{"15664 SAN JOSE DE PARE","Boyacá"})
	AADD(aMunicipios,{"15667 SAN LUIS DE GACENO","Boyacá"})
	AADD(aMunicipios,{"15673 SAN MATEO","Boyacá"})
	AADD(aMunicipios,{"15676 SAN MIGUEL DE SEMA","Boyacá"})
	AADD(aMunicipios,{"15681 SAN PABLO DE BORBUR","Boyacá"})
	AADD(aMunicipios,{"15690 SANTA MARIA","Boyacá"})
	AADD(aMunicipios,{"15693 SANTA ROSA DE VITERBO","Boyacá"})
	AADD(aMunicipios,{"15696 SANTA SOFIA","Boyacá"})
	AADD(aMunicipios,{"15686 SANTANA","Boyacá"})
	AADD(aMunicipios,{"15720 SATIVANORTE","Boyacá"})
	AADD(aMunicipios,{"15723 SATIVASUR","Boyacá"})
	AADD(aMunicipios,{"15740 SIACHOQUE","Boyacá"})
	AADD(aMunicipios,{"15753 SOATA","Boyacá"})
	AADD(aMunicipios,{"15757 SOCHA","Boyacá"})
	AADD(aMunicipios,{"15755 SOCOTA","Boyacá"})
	AADD(aMunicipios,{"15759 SOGAMOSO","Boyacá"})
	AADD(aMunicipios,{"15761 SOMONDOCO","Boyacá"})
	AADD(aMunicipios,{"15762 SORA","Boyacá"})
	AADD(aMunicipios,{"15764 SORACA","Boyacá"})
	AADD(aMunicipios,{"15763 SOTAQUIRA","Boyacá"})
	AADD(aMunicipios,{"15774 SUSACON","Boyacá"})
	AADD(aMunicipios,{"15776 SUTAMARCHAN","Boyacá"})
	AADD(aMunicipios,{"15778 SUTATENZA","Boyacá"})
	AADD(aMunicipios,{"15790 TASCO","Boyacá"})
	AADD(aMunicipios,{"15798 TENZA","Boyacá"})
	AADD(aMunicipios,{"15804 TIBANA","Boyacá"})
	AADD(aMunicipios,{"15806 TIBASOSA","Boyacá"})
	AADD(aMunicipios,{"15808 TINJACA","Boyacá"})
	AADD(aMunicipios,{"15810 TIPACOQUE","Boyacá"})
	AADD(aMunicipios,{"15814 TOCA","Boyacá"})
	AADD(aMunicipios,{"15816 TOGÜI","Boyacá"})
	AADD(aMunicipios,{"15820 TOPAGA","Boyacá"})
	AADD(aMunicipios,{"15822 TOTA","Boyacá"})
	AADD(aMunicipios,{"15001 TUNJA","Boyacá"})
	AADD(aMunicipios,{"15832 TUNUNGUA","Boyacá"})
	AADD(aMunicipios,{"15835 TURMEQUE","Boyacá"})
	AADD(aMunicipios,{"15837 TUTA","Boyacá"})
	AADD(aMunicipios,{"15839 TUTAZA","Boyacá"})
	AADD(aMunicipios,{"15842 UMBITA","Boyacá"})
	AADD(aMunicipios,{"15861 VENTAQUEMADA","Boyacá"})
	AADD(aMunicipios,{"15407 VILLA DE LEYVA","Boyacá"})
	AADD(aMunicipios,{"15879 VIRACACHA","Boyacá"})
	AADD(aMunicipios,{"15897 ZETAQUIRA","Boyacá"})
	AADD(aMunicipios,{"17013 AGUADAS","Caldas"})
	AADD(aMunicipios,{"17042 ANSERMA","Caldas"})
	AADD(aMunicipios,{"17050 ARANZAZU","Caldas"})
	AADD(aMunicipios,{"17088 BELALCAZAR","Caldas"})
	AADD(aMunicipios,{"17174 CHINCHINA","Caldas"})
	AADD(aMunicipios,{"17272 FILADELFIA","Caldas"})
	AADD(aMunicipios,{"17380 LA DORADA","Caldas"})
	AADD(aMunicipios,{"17388 LA MERCED","Caldas"})
	AADD(aMunicipios,{"17001 MANIZALES","Caldas"})
	AADD(aMunicipios,{"17433 MANZANARES","Caldas"})
	AADD(aMunicipios,{"17442 MARMATO","Caldas"})
	AADD(aMunicipios,{"17444 MARQUETALIA","Caldas"})
	AADD(aMunicipios,{"17446 MARULANDA","Caldas"})
	AADD(aMunicipios,{"17486 NEIRA","Caldas"})
	AADD(aMunicipios,{"17495 NORCASIA","Caldas"})
	AADD(aMunicipios,{"17513 PACORA","Caldas"})
	AADD(aMunicipios,{"17524 PALESTINA","Caldas"})
	AADD(aMunicipios,{"17541 PENSILVANIA","Caldas"})
	AADD(aMunicipios,{"17614 RIOSUCIO","Caldas"})
	AADD(aMunicipios,{"17616 RISARALDA","Caldas"})
	AADD(aMunicipios,{"17653 SALAMINA","Caldas"})
	AADD(aMunicipios,{"17662 SAMANA","Caldas"})
	AADD(aMunicipios,{"17665 SAN JOSE","Caldas"})
	AADD(aMunicipios,{"17777 SUPIA","Caldas"})
	AADD(aMunicipios,{"17867 VICTORIA","Caldas"})
	AADD(aMunicipios,{"17873 VILLAMARIA","Caldas"})
	AADD(aMunicipios,{"17877 VITERBO","Caldas"})
	AADD(aMunicipios,{"18029 ALBANIA","Caquetá"})
	AADD(aMunicipios,{"18094 BELEN DE LOS ANDAQUIES","Caquetá"})
	AADD(aMunicipios,{"18150 CARTAGENA DEL CHAIRA","Caquetá"})
	AADD(aMunicipios,{"18205 CURILLO","Caquetá"})
	AADD(aMunicipios,{"18247 EL DONCELLO","Caquetá"})
	AADD(aMunicipios,{"18256 EL PAUJIL","Caquetá"})
	AADD(aMunicipios,{"18001 FLORENCIA","Caquetá"})
	AADD(aMunicipios,{"18410 LA MONTAÑITA","Caquetá"})
	AADD(aMunicipios,{"18460 MILAN","Caquetá"})
	AADD(aMunicipios,{"18479 MORELIA","Caquetá"})
	AADD(aMunicipios,{"18592 PUERTO RICO","Caquetá"})
	AADD(aMunicipios,{"18610 SAN JOSE DE LA FRAGUA","Caquetá"})
	AADD(aMunicipios,{"18753 SAN VICENTE DEL CAGUAN","Caquetá"})
	AADD(aMunicipios,{"18756 SOLANO","Caquetá"})
	AADD(aMunicipios,{"18785 SOLITA","Caquetá"})
	AADD(aMunicipios,{"18860 VALPARAISO","Caquetá"})
	AADD(aMunicipios,{"85010 AGUAZUL","Casanare"})
	AADD(aMunicipios,{"85015 CHAMEZA","Casanare"})
	AADD(aMunicipios,{"85125 HATO COROZAL","Casanare"})
	AADD(aMunicipios,{"85136 LA SALINA","Casanare"})
	AADD(aMunicipios,{"85139 MANI","Casanare"})
	AADD(aMunicipios,{"85162 MONTERREY","Casanare"})
	AADD(aMunicipios,{"85225 NUNCHIA","Casanare"})
	AADD(aMunicipios,{"85230 OROCUE","Casanare"})
	AADD(aMunicipios,{"85250 PAZ DE ARIPORO","Casanare"})
	AADD(aMunicipios,{"85263 PORE","Casanare"})
	AADD(aMunicipios,{"85279 RECETOR","Casanare"})
	AADD(aMunicipios,{"85300 SABANALARGA","Casanare"})
	AADD(aMunicipios,{"85315 SACAMA","Casanare"})
	AADD(aMunicipios,{"85325 SAN LUIS DE PALENQUE","Casanare"})
	AADD(aMunicipios,{"85400 TAMARA","Casanare"})
	AADD(aMunicipios,{"85410 TAURAMENA","Casanare"})
	AADD(aMunicipios,{"85430 TRINIDAD","Casanare"})
	AADD(aMunicipios,{"85440 VILLANUEVA","Casanare"})
	AADD(aMunicipios,{"85001 YOPAL","Casanare"})
	AADD(aMunicipios,{"19022 ALMAGUER","Cauca"})
	AADD(aMunicipios,{"19050 ARGELIA","Cauca"})
	AADD(aMunicipios,{"19075 BALBOA","Cauca"})
	AADD(aMunicipios,{"19100 BOLIVAR","Cauca"})
	AADD(aMunicipios,{"19110 BUENOS AIRES","Cauca"})
	AADD(aMunicipios,{"19130 CAJIBIO","Cauca"})
	AADD(aMunicipios,{"19137 CALDONO","Cauca"})
	AADD(aMunicipios,{"19142 CALOTO","Cauca"})
	AADD(aMunicipios,{"19212 CORINTO","Cauca"})
	AADD(aMunicipios,{"19256 EL TAMBO","Cauca"})
	AADD(aMunicipios,{"19290 FLORENCIA","Cauca"})
	AADD(aMunicipios,{"19318 GUAPI","Cauca"})
	AADD(aMunicipios,{"19355 INZA","Cauca"})
	AADD(aMunicipios,{"19364 JAMBALO","Cauca"})
	AADD(aMunicipios,{"19392 LA SIERRA","Cauca"})
	AADD(aMunicipios,{"19397 LA VEGA","Cauca"})
	AADD(aMunicipios,{"19418 LOPEZ","Cauca"})
	AADD(aMunicipios,{"19450 MERCADERES","Cauca"})
	AADD(aMunicipios,{"19455 MIRANDA","Cauca"})
	AADD(aMunicipios,{"19473 MORALES","Cauca"})
	AADD(aMunicipios,{"19513 PADILLA","Cauca"})
	AADD(aMunicipios,{"19517 PAEZ","Cauca"})
	AADD(aMunicipios,{"19532 PATIA","Cauca"})
	AADD(aMunicipios,{"19533 PIAMONTE","Cauca"})
	AADD(aMunicipios,{"19548 PIENDAMO","Cauca"})
	AADD(aMunicipios,{"19001 POPAYAN","Cauca"})
	AADD(aMunicipios,{"19573 PUERTO TEJADA","Cauca"})
	AADD(aMunicipios,{"19585 PURACE","Cauca"})
	AADD(aMunicipios,{"19622 ROSAS","Cauca"})
	AADD(aMunicipios,{"19693 SAN SEBASTIAN","Cauca"})
	AADD(aMunicipios,{"19701 SANTA ROSA","Cauca"})
	AADD(aMunicipios,{"19698 SANTANDER DE QUILICHAO","Cauca"})
	AADD(aMunicipios,{"19743 SILVIA","Cauca"})
	AADD(aMunicipios,{"19760 SOTARA","Cauca"})
	AADD(aMunicipios,{"19780 SUAREZ","Cauca"})
	AADD(aMunicipios,{"19785 SUCRE","Cauca"})
	AADD(aMunicipios,{"19807 TIMBIO","Cauca"})
	AADD(aMunicipios,{"19809 TIMBIQUI","Cauca"})
	AADD(aMunicipios,{"19821 TORIBIO","Cauca"})
	AADD(aMunicipios,{"19824 TOTORO","Cauca"})
	AADD(aMunicipios,{"19845 VILLA RICA","Cauca"})
	AADD(aMunicipios,{"20011 AGUACHICA","Cesar"})
	AADD(aMunicipios,{"20013 AGUSTIN CODAZZI","Cesar"})
	AADD(aMunicipios,{"20032 ASTREA","Cesar"})
	AADD(aMunicipios,{"20045 BECERRIL","Cesar"})
	AADD(aMunicipios,{"20060 BOSCONIA","Cesar"})
	AADD(aMunicipios,{"20175 CHIMICHAGUA","Cesar"})
	AADD(aMunicipios,{"20178 CHIRIGUANA","Cesar"})
	AADD(aMunicipios,{"20228 CURUMANI","Cesar"})
	AADD(aMunicipios,{"20238 EL COPEY","Cesar"})
	AADD(aMunicipios,{"20250 EL PASO","Cesar"})
	AADD(aMunicipios,{"20295 GAMARRA","Cesar"})
	AADD(aMunicipios,{"20310 GONZALEZ","Cesar"})
	AADD(aMunicipios,{"20383 LA GLORIA","Cesar"})
	AADD(aMunicipios,{"20400 LA JAGUA DE IBIRICO","Cesar"})
	AADD(aMunicipios,{"20621 LA PAZ","Cesar"})
	AADD(aMunicipios,{"20443 MANAURE","Cesar"})
	AADD(aMunicipios,{"20517 PAILITAS","Cesar"})
	AADD(aMunicipios,{"20550 PELAYA","Cesar"})
	AADD(aMunicipios,{"20570 PUEBLO BELLO","Cesar"})
	AADD(aMunicipios,{"20614 RIO DE ORO","Cesar"})
	AADD(aMunicipios,{"20710 SAN ALBERTO","Cesar"})
	AADD(aMunicipios,{"20750 SAN DIEGO","Cesar"})
	AADD(aMunicipios,{"20770 SAN MARTIN","Cesar"})
	AADD(aMunicipios,{"20787 TAMALAMEQUE","Cesar"})
	AADD(aMunicipios,{"20001 VALLEDUPAR","Cesar"})
	AADD(aMunicipios,{"27006 ACANDI"," Chocó"})
	AADD(aMunicipios,{"27025 ALTO BAUDO"," Chocó"})
	AADD(aMunicipios,{"27050 ATRATO"," Chocó"})
	AADD(aMunicipios,{"27073 BAGADO"," Chocó"})
	AADD(aMunicipios,{"27075 BAHIA SOLANO"," Chocó"})
	AADD(aMunicipios,{"27077 BAJO BAUDO"," Chocó"})
	AADD(aMunicipios,{"27086 BELEN DE BAJIRA"," Chocó"})
	AADD(aMunicipios,{"27099 BOJAYA"," Chocó"})
	AADD(aMunicipios,{"27150 CARMEN DEL DARIEN"," Chocó"})
	AADD(aMunicipios,{"27160 CERTEGUI"," Chocó"})
	AADD(aMunicipios,{"27250 CONDOTO"," Chocó"})
	AADD(aMunicipios,{"27135 EL CANTON DEL SAN PABLO"," Chocó"})
	AADD(aMunicipios,{"27245 EL CARMEN DE ATRATO"," Chocó"})
	AADD(aMunicipios,{"27250 EL LITORAL DEL SAN JUAN"," Chocó"})
	AADD(aMunicipios,{"27361 ISTMINA"," Chocó"})
	AADD(aMunicipios,{"27372 JURADO"," Chocó"})
	AADD(aMunicipios,{"27413 LLORO"," Chocó"})
	AADD(aMunicipios,{"27425 MEDIO ATRATO"," Chocó"})
	AADD(aMunicipios,{"27430 MEDIO BAUDO"," Chocó"})
	AADD(aMunicipios,{"27450 MEDIO SAN JUAN"," Chocó"})
	AADD(aMunicipios,{"27491 NOVITA"," Chocó"})
	AADD(aMunicipios,{"27495 NUQUI"," Chocó"})
	AADD(aMunicipios,{"27001 QUIBDO"," Chocó"})
	AADD(aMunicipios,{"27580 RIO IRO"," Chocó"})
	AADD(aMunicipios,{"27600 RIO QUITO"," Chocó"})
	AADD(aMunicipios,{"27615 RIOSUCIO"," Chocó"})
	AADD(aMunicipios,{"27660 SAN JOSE DEL PALMAR"," Chocó"})
	AADD(aMunicipios,{"27745 SIPI"," Chocó"})
	AADD(aMunicipios,{"27787 TADO"," Chocó"})
	AADD(aMunicipios,{"27800 UNGUIA"," Chocó"})
	AADD(aMunicipios,{"27810 UNION PANAMERICANA"," Chocó"})
	AADD(aMunicipios,{"23068 AYAPEL"," Córdoba"})
	AADD(aMunicipios,{"23079 BUENAVISTA"," Córdoba"})
	AADD(aMunicipios,{"23090 CANALETE"," Córdoba"})
	AADD(aMunicipios,{"23162 CERETE"," Córdoba"})
	AADD(aMunicipios,{"23168 CHIMA"," Córdoba"})
	AADD(aMunicipios,{"23182 CHINU"," Córdoba"})
	AADD(aMunicipios,{"23189 CIENAGA DE ORO"," Córdoba"})
	AADD(aMunicipios,{"23300 COTORRA"," Córdoba"})
	AADD(aMunicipios,{"23350 LA APARTADA"," Córdoba"})
	AADD(aMunicipios,{"23417 LORICA"," Córdoba"})
	AADD(aMunicipios,{"23419 LOS CORDOBAS"," Córdoba"})
	AADD(aMunicipios,{"23464 MOMIL"," Córdoba"})
	AADD(aMunicipios,{"23466 MONTELIBANO"," Córdoba"})
	AADD(aMunicipios,{"23001 MONTERIA"," Córdoba"})
	AADD(aMunicipios,{"23500 MOÑITOS"," Córdoba"})
	AADD(aMunicipios,{"23555 PLANETA RICA"," Córdoba"})
	AADD(aMunicipios,{"23570 PUEBLO NUEVO"," Córdoba"})
	AADD(aMunicipios,{"23574 PUERTO ESCONDIDO"," Córdoba"})
	AADD(aMunicipios,{"23580 PUERTO LIBERTADOR"," Córdoba"})
	AADD(aMunicipios,{"23586 PURISIMA"," Córdoba"})
	AADD(aMunicipios,{"23660 SAHAGUN"," Córdoba"})
	AADD(aMunicipios,{"23670 SAN ANDRES DE SOTAVENTO"," Córdoba"})
	AADD(aMunicipios,{"23672 SAN ANTERO"," Córdoba"})
	AADD(aMunicipios,{"23675 SAN BERNARDO DEL VIENTO"," Córdoba"})
	AADD(aMunicipios,{"23678 SAN CARLOS"," Córdoba"})
	AADD(aMunicipios,{"23686 SAN PELAYO"," Córdoba"})
	AADD(aMunicipios,{"23807 TIERRALTA"," Córdoba"})
	AADD(aMunicipios,{"23855 VALENCIA"," Córdoba"})
	AADD(aMunicipios,{"25001 AGUA DE DIOS","Cundinamarca"})
	AADD(aMunicipios,{"25019 ALBAN","Cundinamarca"})
	AADD(aMunicipios,{"25035 ANAPOIMA","Cundinamarca"})
	AADD(aMunicipios,{"25040 ANOLAIMA","Cundinamarca"})
	AADD(aMunicipios,{"25599 APULO","Cundinamarca"})
	AADD(aMunicipios,{"25053 ARBELAEZ","Cundinamarca"})
	AADD(aMunicipios,{"25086 BELTRAN","Cundinamarca"})
	AADD(aMunicipios,{"25095 BITUIMA","Cundinamarca"})
	AADD(aMunicipios,{"25099 BOJACA","Cundinamarca"})
	AADD(aMunicipios,{"25120 CABRERA","Cundinamarca"})
	AADD(aMunicipios,{"25123 CACHIPAY","Cundinamarca"})
	AADD(aMunicipios,{"25126 CAJICA","Cundinamarca"})
	AADD(aMunicipios,{"25148 CAPARRAPI","Cundinamarca"})
	AADD(aMunicipios,{"25151 CAQUEZA","Cundinamarca"})
	AADD(aMunicipios,{"25154 CARMEN DE CARUPA","Cundinamarca"})
	AADD(aMunicipios,{"25168 CHAGUANI","Cundinamarca"})
	AADD(aMunicipios,{"25175 CHIA","Cundinamarca"})
	AADD(aMunicipios,{"25178 CHIPAQUE","Cundinamarca"})
	AADD(aMunicipios,{"25181 CHOACHI","Cundinamarca"})
	AADD(aMunicipios,{"25183 CHOCONTA","Cundinamarca"})
	AADD(aMunicipios,{"25200 COGUA","Cundinamarca"})
	AADD(aMunicipios,{"25214 COTA","Cundinamarca"})
	AADD(aMunicipios,{"25224 CUCUNUBA","Cundinamarca"})
	AADD(aMunicipios,{"25245 EL COLEGIO","Cundinamarca"})
	AADD(aMunicipios,{"25258 EL PEÑON","Cundinamarca"})
	AADD(aMunicipios,{"25260 EL ROSAL","Cundinamarca"})
	AADD(aMunicipios,{"25269 FACATATIVA","Cundinamarca"})
	AADD(aMunicipios,{"25279 FOMEQUE","Cundinamarca"})
	AADD(aMunicipios,{"25281 FOSCA","Cundinamarca"})
	AADD(aMunicipios,{"25286 FUNZA","Cundinamarca"})
	AADD(aMunicipios,{"25288 FUQUENE","Cundinamarca"})
	AADD(aMunicipios,{"25290 FUSAGASUGA","Cundinamarca"})
	AADD(aMunicipios,{"25293 GACHALA","Cundinamarca"})
	AADD(aMunicipios,{"25295 GACHANCIPA","Cundinamarca"})
	AADD(aMunicipios,{"25297 GACHETA","Cundinamarca"})
	AADD(aMunicipios,{"25299 GAMA","Cundinamarca"})
	AADD(aMunicipios,{"25307 GIRARDOT","Cundinamarca"})
	AADD(aMunicipios,{"25312 GRANADA","Cundinamarca"})
	AADD(aMunicipios,{"25317 GUACHETA","Cundinamarca"})
	AADD(aMunicipios,{"25320 GUADUAS","Cundinamarca"})
	AADD(aMunicipios,{"25322 GUASCA","Cundinamarca"})
	AADD(aMunicipios,{"25324 GUATAQUI","Cundinamarca"})
	AADD(aMunicipios,{"25326 GUATAVITA","Cundinamarca"})
	AADD(aMunicipios,{"25328 GUAYABAL DE SIQUIMA","Cundinamarca"})
	AADD(aMunicipios,{"25335 GUAYABETAL","Cundinamarca"})
	AADD(aMunicipios,{"25339 GUTIERREZ","Cundinamarca"})
	AADD(aMunicipios,{"25368 JERUSALEN","Cundinamarca"})
	AADD(aMunicipios,{"25372 JUNIN","Cundinamarca"})
	AADD(aMunicipios,{"25377 LA CALERA","Cundinamarca"})
	AADD(aMunicipios,{"25386 LA MESA","Cundinamarca"})
	AADD(aMunicipios,{"25394 LA PALMA","Cundinamarca"})
	AADD(aMunicipios,{"25398 LA PEÑA","Cundinamarca"})
	AADD(aMunicipios,{"25402 LA VEGA","Cundinamarca"})
	AADD(aMunicipios,{"25407 LENGUAZAQUE","Cundinamarca"})
	AADD(aMunicipios,{"25426 MACHETA","Cundinamarca"})
	AADD(aMunicipios,{"25430 MADRID","Cundinamarca"})
	AADD(aMunicipios,{"25436 MANTA","Cundinamarca"})
	AADD(aMunicipios,{"25438 MEDINA","Cundinamarca"})
	AADD(aMunicipios,{"25473 MOSQUERA","Cundinamarca"})
	AADD(aMunicipios,{"25483 NARIÑO","Cundinamarca"})
	AADD(aMunicipios,{"25486 NEMOCON","Cundinamarca"})
	AADD(aMunicipios,{"25488 NILO","Cundinamarca"})
	AADD(aMunicipios,{"25489 NIMAIMA","Cundinamarca"})
	AADD(aMunicipios,{"25491 NOCAIMA","Cundinamarca"})
	AADD(aMunicipios,{"25513 PACHO","Cundinamarca"})
	AADD(aMunicipios,{"25518 PAIME","Cundinamarca"})
	AADD(aMunicipios,{"25524 PANDI","Cundinamarca"})
	AADD(aMunicipios,{"25530 PARATEBUENO","Cundinamarca"})
	AADD(aMunicipios,{"25535 PASCA","Cundinamarca"})
	AADD(aMunicipios,{"25572 PUERTO SALGAR","Cundinamarca"})
	AADD(aMunicipios,{"25580 PULI","Cundinamarca"})
	AADD(aMunicipios,{"25592 QUEBRADANEGRA","Cundinamarca"})
	AADD(aMunicipios,{"25594 QUETAME","Cundinamarca"})
	AADD(aMunicipios,{"25596 QUIPILE","Cundinamarca"})
	AADD(aMunicipios,{"25612 RICAURTE","Cundinamarca"})
	AADD(aMunicipios,{"25645 SAN ANTONIO","Cundinamarca"})
	AADD(aMunicipios,{"25647 DEL TEQUENDAMA","Cundinamarca"})
	AADD(aMunicipios,{"25649 SAN BERNARDO","Cundinamarca"})
	AADD(aMunicipios,{"25653 SAN CAYETANO","Cundinamarca"})
	AADD(aMunicipios,{"25658 SAN FRANCISCO","Cundinamarca"})
	AADD(aMunicipios,{"25662 SAN JUAN DE RIO SECO","Cundinamarca"})
	AADD(aMunicipios,{"25718 SASAIMA","Cundinamarca"})
	AADD(aMunicipios,{"25736 SESQUILE","Cundinamarca"})
	AADD(aMunicipios,{"25740 SIBATE","Cundinamarca"})
	AADD(aMunicipios,{"25743 SILVANIA","Cundinamarca"})
	AADD(aMunicipios,{"25745 SIMIJACA","Cundinamarca"})
	AADD(aMunicipios,{"25754 SOACHA","Cundinamarca"})
	AADD(aMunicipios,{"25758 SOPO","Cundinamarca"})
	AADD(aMunicipios,{"25769 SUBACHOQUE","Cundinamarca"})
	AADD(aMunicipios,{"25772 SUESCA","Cundinamarca"})
	AADD(aMunicipios,{"25777 SUPATA","Cundinamarca"})
	AADD(aMunicipios,{"25779 SUSA","Cundinamarca"})
	AADD(aMunicipios,{"25781 SUTATAUSA","Cundinamarca"})
	AADD(aMunicipios,{"25785 TABIO","Cundinamarca"})
	AADD(aMunicipios,{"25793 TAUSA","Cundinamarca"})
	AADD(aMunicipios,{"25797 TENA","Cundinamarca"})
	AADD(aMunicipios,{"25799 TENJO","Cundinamarca"})
	AADD(aMunicipios,{"25805 TIBACUY","Cundinamarca"})
	AADD(aMunicipios,{"25807 TIBIRITA","Cundinamarca"})
	AADD(aMunicipios,{"25815 TOCAIMA","Cundinamarca"})
	AADD(aMunicipios,{"25817 TOCANCIPA","Cundinamarca"})
	AADD(aMunicipios,{"25823 TOPAIPI","Cundinamarca"})
	AADD(aMunicipios,{"25839 UBALA","Cundinamarca"})
	AADD(aMunicipios,{"25841 UBAQUE","Cundinamarca"})
	AADD(aMunicipios,{"25845 UNE","Cundinamarca"})
	AADD(aMunicipios,{"25851 UTICA","Cundinamarca"})
	AADD(aMunicipios,{"25506 VENECIA","Cundinamarca"})
	AADD(aMunicipios,{"25862 VERGARA","Cundinamarca"})
	AADD(aMunicipios,{"25867 VIANI","Cundinamarca"})
	AADD(aMunicipios,{"25843 VILLA DE SAN DIEGO DE UBATE","Cundinamarca"})
	AADD(aMunicipios,{"25871 VILLAGOMEZ","Cundinamarca"})
	AADD(aMunicipios,{"25873 VILLAPINZON","Cundinamarca"})
	AADD(aMunicipios,{"25875 VILLETA","Cundinamarca"})
	AADD(aMunicipios,{"25878 VIOTA","Cundinamarca"})
	AADD(aMunicipios,{"25885 YACOPI","Cundinamarca"})
	AADD(aMunicipios,{"25898 ZIPACON","Cundinamarca"})
	AADD(aMunicipios,{"25899 ZIPAQUIRA","Cundinamarca"})
	AADD(aMunicipios,{"88564 PROVIDENCIA","Departamento Archipiélago de San Andrés, Providencia y Santa Catalina"})
	AADD(aMunicipios,{"88001 SAN ANDRES 1","Departamento Archipiélago de San Andrés, Providencia y Santa Catalina"})
	AADD(aMunicipios,{"94343 BARRANCO MINAS","Guainía"})
	AADD(aMunicipios,{"94886 CACAHUAL","Guainía"})
	AADD(aMunicipios,{"94001 INIRIDA","Guainía"})
	AADD(aMunicipios,{"94885 LA GUADALUPE","Guainía"})
	AADD(aMunicipios,{"94663 MAPIRIPANA","Guainía"})
	AADD(aMunicipios,{"94888 MORICHAL","Guainía"})
	AADD(aMunicipios,{"94887 PANA PANA","Guainía"})
	AADD(aMunicipios,{"94884 PUERTO COLOMBIA","Guainía"})
	AADD(aMunicipios,{"94883 SAN FELIPE","Guainía"})
	AADD(aMunicipios,{"95015 CALAMAR","Guaviare"})
	AADD(aMunicipios,{"95025 EL RETORNO","Guaviare"})
	AADD(aMunicipios,{"95200 MIRAFLORES","Guaviare"})
	AADD(aMunicipios,{"95001 SAN JOSE DEL GUAVIARE","Guaviare"})
	AADD(aMunicipios,{"41006 ACEVEDO","Huila"})
	AADD(aMunicipios,{"41013 AGRADO","Huila"})
	AADD(aMunicipios,{"41016 AIPE","Huila"})
	AADD(aMunicipios,{"41020 ALGECIRAS","Huila"})
	AADD(aMunicipios,{"41026 ALTAMIRA","Huila"})
	AADD(aMunicipios,{"41078 BARAYA","Huila"})
	AADD(aMunicipios,{"41132 CAMPOALEGRE","Huila"})
	AADD(aMunicipios,{"41206 COLOMBIA","Huila"})
	AADD(aMunicipios,{"41244 ELIAS","Huila"})
	AADD(aMunicipios,{"41298 GARZON","Huila"})
	AADD(aMunicipios,{"41306 GIGANTE","Huila"})
	AADD(aMunicipios,{"41319 GUADALUPE","Huila"})
	AADD(aMunicipios,{"41349 HOBO","Huila"})
	AADD(aMunicipios,{"41357 IQUIRA","Huila"})
	AADD(aMunicipios,{"41359 ISNOS","Huila"})
	AADD(aMunicipios,{"41378 LA ARGENTINA","Huila"})
	AADD(aMunicipios,{"41396 LA PLATA","Huila"})
	AADD(aMunicipios,{"41483 NATAGA","Huila"})
	AADD(aMunicipios,{"41001 NEIVA","Huila"})
	AADD(aMunicipios,{"41503 OPORAPA","Huila"})
	AADD(aMunicipios,{"41518 PAICOL","Huila"})
	AADD(aMunicipios,{"41524 PALERMO","Huila"})
	AADD(aMunicipios,{"41530 PALESTINA","Huila"})
	AADD(aMunicipios,{"41548 PITAL","Huila"})
	AADD(aMunicipios,{"41551 PITALITO","Huila"})
	AADD(aMunicipios,{"41615 RIVERA","Huila"})
	AADD(aMunicipios,{"41660 SALADOBLANCO","Huila"})
	AADD(aMunicipios,{"41668 SAN AGUSTIN","Huila"})
	AADD(aMunicipios,{"41676 SANTA MARIA","Huila"})
	AADD(aMunicipios,{"41770 SUAZA","Huila"})
	AADD(aMunicipios,{"41791 TARQUI","Huila"})
	AADD(aMunicipios,{"41799 TELLO","Huila"})
	AADD(aMunicipios,{"41801 TERUEL","Huila"})
	AADD(aMunicipios,{"41797 TESALIA","Huila"})
	AADD(aMunicipios,{"41807 TIMANA","Huila"})
	AADD(aMunicipios,{"41872 VILLAVIEJA","Huila"})
	AADD(aMunicipios,{"41885 YAGUARA","Huila"})
	AADD(aMunicipios,{"44035 ALBANIA","La Guajira"})
	AADD(aMunicipios,{"44078 BARRANCAS","La Guajira"})
	AADD(aMunicipios,{"44090 DIBULLA","La Guajira"})
	AADD(aMunicipios,{"44098 DISTRACCION","La Guajira"})
	AADD(aMunicipios,{"44110 EL MOLINO","La Guajira"})
	AADD(aMunicipios,{"44279 FONSECA","La Guajira"})
	AADD(aMunicipios,{"44378 HATONUEVO","La Guajira"})
	AADD(aMunicipios,{"44420 LA JAGUA DEL PILAR","La Guajira"})
	AADD(aMunicipios,{"44430 MAICAO","La Guajira"})
	AADD(aMunicipios,{"44560 MANAURE","La Guajira"})
	AADD(aMunicipios,{"44001 RIOHACHA","La Guajira"})
	AADD(aMunicipios,{"44650 SAN JUAN DEL CESAR","La Guajira"})
	AADD(aMunicipios,{"44847 URIBIA","La Guajira"})
	AADD(aMunicipios,{"44855 URUMITA","La Guajira"})
	AADD(aMunicipios,{"44874 VILLANUEVA","La Guajira"})
	AADD(aMunicipios,{"47030 ALGARROBO","Magdalena"})
	AADD(aMunicipios,{"47053 ARACATACA","Magdalena"})
	AADD(aMunicipios,{"47058 ARIGUANI","Magdalena"})
	AADD(aMunicipios,{"47161 CERRO SAN ANTONIO","Magdalena"})
	AADD(aMunicipios,{"47170 CHIVOLO","Magdalena"})
	AADD(aMunicipios,{"47189 CIENAGA","Magdalena"})
	AADD(aMunicipios,{"47205 CONCORDIA","Magdalena"})
	AADD(aMunicipios,{"47245 EL BANCO","Magdalena"})
	AADD(aMunicipios,{"47258 EL PIÑON","Magdalena"})
	AADD(aMunicipios,{"47268 EL RETEN","Magdalena"})
	AADD(aMunicipios,{"47288 FUNDACION","Magdalena"})
	AADD(aMunicipios,{"47318 GUAMAL","Magdalena"})
	AADD(aMunicipios,{"47460 NUEVA GRANADA","Magdalena"})
	AADD(aMunicipios,{"47541 PEDRAZA","Magdalena"})
	AADD(aMunicipios,{"47545 PIJIÑO DEL CARMEN","Magdalena"})
	AADD(aMunicipios,{"47551 PIVIJAY","Magdalena"})
	AADD(aMunicipios,{"47555 PLATO","Magdalena"})
	AADD(aMunicipios,{"47570 PUEBLOVIEJO","Magdalena"})
	AADD(aMunicipios,{"47605 REMOLINO","Magdalena"})
	AADD(aMunicipios,{"47660 SABANAS DE SAN ANGEL","Magdalena"})
	AADD(aMunicipios,{"47675 SALAMINA","Magdalena"})
	AADD(aMunicipios,{"47692 SAN SEBASTIAN DE BUENAVISTA","Magdalena"})
	AADD(aMunicipios,{"47703 SAN ZENON","Magdalena"})
	AADD(aMunicipios,{"47707 SANTA ANA","Magdalena"})
	AADD(aMunicipios,{"47720 SANTA BARBARA DE PINTO","Magdalena"})
	AADD(aMunicipios,{"47001 SANTA MARTA","Magdalena"})
	AADD(aMunicipios,{"47745 SITIONUEVO","Magdalena"})
	AADD(aMunicipios,{"47798 TENERIFE","Magdalena"})
	AADD(aMunicipios,{"47960 ZAPAYAN","Magdalena"})
	AADD(aMunicipios,{"47980 ZONA BANANERA","Magdalena"})
	AADD(aMunicipios,{"50006 ACACIAS","Meta"})
	AADD(aMunicipios,{"50110 BARRANCA DE UPIA","Meta"})
	AADD(aMunicipios,{"50124 CABUYARO","Meta"})
	AADD(aMunicipios,{"50150 CASTILLA LA NUEVA","Meta"})
	AADD(aMunicipios,{"50223 CUBARRAL","Meta"})
	AADD(aMunicipios,{"50226 CUMARAL","Meta"})
	AADD(aMunicipios,{"50245 EL CALVARIO","Meta"})
	AADD(aMunicipios,{"50251 EL CASTILLO","Meta"})
	AADD(aMunicipios,{"50270 EL DORADO","Meta"})
	AADD(aMunicipios,{"50287 FUENTE DE ORO","Meta"})
	AADD(aMunicipios,{"50313 GRANADA","Meta"})
	AADD(aMunicipios,{"50318 GUAMAL","Meta"})
	AADD(aMunicipios,{"50350 LA MACARENA","Meta"})
	AADD(aMunicipios,{"50400 LEJANIAS","Meta"})
	AADD(aMunicipios,{"50325 MAPIRIPAN","Meta"})
	AADD(aMunicipios,{"50330 MESETAS","Meta"})
	AADD(aMunicipios,{"50450 PUERTO CONCORDIA","Meta"})
	AADD(aMunicipios,{"05568 PUERTO GAITAN","Meta"})
	AADD(aMunicipios,{"05577 PUERTO LLERAS","Meta"})
	AADD(aMunicipios,{"05573 PUERTO LOPEZ","Meta"})
	AADD(aMunicipios,{"05590 PUERTO RICO","Meta"})
	AADD(aMunicipios,{"50606 RESTREPO","Meta"})
	AADD(aMunicipios,{"50680 SAN CARLOS DE GUAROA","Meta"})
	AADD(aMunicipios,{"50683 SAN JUAN DE ARAMA","Meta"})
	AADD(aMunicipios,{"50686 SAN JUANITO","Meta"})
	AADD(aMunicipios,{"50689 SAN MARTIN","Meta"})
	AADD(aMunicipios,{"50370 URIBE","Meta"})
	AADD(aMunicipios,{"50001 VILLAVICENCIO","Meta"})
	AADD(aMunicipios,{"50711 VISTA HERMOSA","Meta"})
	AADD(aMunicipios,{"52019 ALBAN","Nariño"})
	AADD(aMunicipios,{"52022 ALDANA","Nariño"})
	AADD(aMunicipios,{"52036 ANCUYA","Nariño"})
	AADD(aMunicipios,{"52051 ARBOLEDA","Nariño"})
	AADD(aMunicipios,{"52079 BARBACOAS","Nariño"})
	AADD(aMunicipios,{"52083 BELEN","Nariño"})
	AADD(aMunicipios,{"52110 BUESACO","Nariño"})
	AADD(aMunicipios,{"52240 CHACHAGÜI","Nariño"})
	AADD(aMunicipios,{"52203 COLON","Nariño"})
	AADD(aMunicipios,{"52207 CONSACA","Nariño"})
	AADD(aMunicipios,{"52210 CONTADERO","Nariño"})
	AADD(aMunicipios,{"52215 CORDOBA","Nariño"})
	AADD(aMunicipios,{"52224 CUASPUD","Nariño"})
	AADD(aMunicipios,{"52227 CUMBAL","Nariño"})
	AADD(aMunicipios,{"52233 CUMBITARA","Nariño"})
	AADD(aMunicipios,{"52250 EL CHARCO","Nariño"})
	AADD(aMunicipios,{"52254 EL PEÑOL","Nariño"})
	AADD(aMunicipios,{"52256 EL ROSARIO","Nariño"})
	AADD(aMunicipios,{"52258 EL TABLON DE GOMEZ","Nariño"})
	AADD(aMunicipios,{"52260 EL TAMBO","Nariño"})
	AADD(aMunicipios,{"52520 FRANCISCO PIZARRO","Nariño"})
	AADD(aMunicipios,{"52287 FUNES","Nariño"})
	AADD(aMunicipios,{"52317 GUACHUCAL","Nariño"})
	AADD(aMunicipios,{"52320 GUAITARILLA","Nariño"})
	AADD(aMunicipios,{"52323 GUALMATAN","Nariño"})
	AADD(aMunicipios,{"52352 ILES","Nariño"})
	AADD(aMunicipios,{"52354 IMUES","Nariño"})
	AADD(aMunicipios,{"52356 IPIALES","Nariño"})
	AADD(aMunicipios,{"52378 LA CRUZ","Nariño"})
	AADD(aMunicipios,{"52381 LA FLORIDA","Nariño"})
	AADD(aMunicipios,{"52385 LA LLANADA","Nariño"})
	AADD(aMunicipios,{"52390 LA TOLA","Nariño"})
	AADD(aMunicipios,{"52399 LA UNION","Nariño"})
	AADD(aMunicipios,{"52405 LEIVA","Nariño"})
	AADD(aMunicipios,{"52411 LINARES","Nariño"})
	AADD(aMunicipios,{"52418 LOS ANDES","Nariño"})
	AADD(aMunicipios,{"52427 MAGÜI","Nariño"})
	AADD(aMunicipios,{"52435 MALLAMA","Nariño"})
	AADD(aMunicipios,{"52473 MOSQUERA","Nariño"})
	AADD(aMunicipios,{"52480 NARIÑO","Nariño"})
	AADD(aMunicipios,{"52490 OLAYA HERRERA","Nariño"})
	AADD(aMunicipios,{"52506 OSPINA","Nariño"})
	AADD(aMunicipios,{"52001 PASTO","Nariño"})
	AADD(aMunicipios,{"52540 POLICARPA","Nariño"})
	AADD(aMunicipios,{"52560 POTOSI","Nariño"})
	AADD(aMunicipios,{"52565 PROVIDENCIA","Nariño"})
	AADD(aMunicipios,{"52573 PUERRES","Nariño"})
	AADD(aMunicipios,{"52585 PUPIALES","Nariño"})
	AADD(aMunicipios,{"52612 RICAURTE","Nariño"})
	AADD(aMunicipios,{"52621 ROBERTO PAYAN","Nariño"})
	AADD(aMunicipios,{"52678 SAMANIEGO","Nariño"})
	AADD(aMunicipios,{"52685 SAN BERNARDO","Nariño"})
	AADD(aMunicipios,{"52687 SAN LORENZO","Nariño"})
	AADD(aMunicipios,{"52693 SAN PABLO","Nariño"})
	AADD(aMunicipios,{"52694 SAN PEDRO DE CARTAGO","Nariño"})
	AADD(aMunicipios,{"52683 SANDONA","Nariño"})
	AADD(aMunicipios,{"52696 SANTA BARBARA","Nariño"})
	AADD(aMunicipios,{"52699 SANTACRUZ","Nariño"})
	AADD(aMunicipios,{"52720 SAPUYES","Nariño"})
	AADD(aMunicipios,{"52786 TAMINANGO","Nariño"})
	AADD(aMunicipios,{"52788 TANGUA","Nariño"})
	AADD(aMunicipios,{"52835 TUMACO","Nariño"})
	AADD(aMunicipios,{"52838 TUQUERRES","Nariño"})
	AADD(aMunicipios,{"52885 YACUANQUER","Nariño"})
	AADD(aMunicipios,{"54003 ABREGO","Norte de Santander"})
	AADD(aMunicipios,{"54051 ARBOLEDAS","Norte de Santander"})
	AADD(aMunicipios,{"54099 BOCHALEMA","Norte de Santander"})
	AADD(aMunicipios,{"54109 BUCARASICA","Norte de Santander"})
	AADD(aMunicipios,{"54128 CACHIRA","Norte de Santander"})
	AADD(aMunicipios,{"54125 CACOTA","Norte de Santander"})
	AADD(aMunicipios,{"54172 CHINACOTA","Norte de Santander"})
	AADD(aMunicipios,{"54174 CHITAGA","Norte de Santander"})
	AADD(aMunicipios,{"54206 CONVENCION","Norte de Santander"})
	AADD(aMunicipios,{"54001 CUCUTA","Norte de Santander"})
	AADD(aMunicipios,{"54223 CUCUTILLA","Norte de Santander"})
	AADD(aMunicipios,{"54239 DURANIA","Norte de Santander"})
	AADD(aMunicipios,{"54245 EL CARMEN","Norte de Santander"})
	AADD(aMunicipios,{"54250 EL TARRA","Norte de Santander"})
	AADD(aMunicipios,{"54261 EL ZULIA","Norte de Santander"})
	AADD(aMunicipios,{"54313 GRAMALOTE","Norte de Santander"})
	AADD(aMunicipios,{"54344 HACARI","Norte de Santander"})
	AADD(aMunicipios,{"54347 HERRAN","Norte de Santander"})
	AADD(aMunicipios,{"54385 LA ESPERANZA","Norte de Santander"})
	AADD(aMunicipios,{"54398 LA PLAYA","Norte de Santander"})
	AADD(aMunicipios,{"54377 LABATECA","Norte de Santander"})
	AADD(aMunicipios,{"54405 LOS PATIOS","Norte de Santander"})
	AADD(aMunicipios,{"54418 LOURDES","Norte de Santander"})
	AADD(aMunicipios,{"54480 MUTISCUA","Norte de Santander"})
	AADD(aMunicipios,{"54498 OCAÑA","Norte de Santander"})
	AADD(aMunicipios,{"54518 PAMPLONA","Norte de Santander"})
	AADD(aMunicipios,{"54520 PAMPLONITA","Norte de Santander"})
	AADD(aMunicipios,{"54553 PUERTO SANTANDER","Norte de Santander"})
	AADD(aMunicipios,{"54599 RAGONVALIA","Norte de Santander"})
	AADD(aMunicipios,{"54660 SALAZAR","Norte de Santander"})
	AADD(aMunicipios,{"54670 SAN CALIAADDTO","Norte de Santander"})
	AADD(aMunicipios,{"54673 SAN CAYETANO","Norte de Santander"})
	AADD(aMunicipios,{"54680 SANTIAGO","Norte de Santander"})
	AADD(aMunicipios,{"54720 SARDINATA","Norte de Santander"})
	AADD(aMunicipios,{"54743 SILOS","Norte de Santander"})
	AADD(aMunicipios,{"54800 TEORAMA","Norte de Santander"})
	AADD(aMunicipios,{"54810 TIBU","Norte de Santander"})
	AADD(aMunicipios,{"54820 TOLEDO","Norte de Santander"})
	AADD(aMunicipios,{"54871 VILLA CARO","Norte de Santander"})
	AADD(aMunicipios,{"54874 VILLA DEL ROSARIO","Norte de Santander"})
	AADD(aMunicipios,{"86219 COLON","Putumayo"})
	AADD(aMunicipios,{"86573 LEGUIZAMO","Putumayo"})
	AADD(aMunicipios,{"86001 MOCOA","Putumayo"})
	AADD(aMunicipios,{"86320 ORITO","Putumayo"})
	AADD(aMunicipios,{"86568 PUERTO ASIS","Putumayo"})
	AADD(aMunicipios,{"86569 PUERTO CAICEDO","Putumayo"})
	AADD(aMunicipios,{"86571 PUERTO GUZMAN","Putumayo"})
	AADD(aMunicipios,{"86755 SAN FRANCISCO","Putumayo"})
	AADD(aMunicipios,{"86757 SAN MIGUEL","Putumayo"})
	AADD(aMunicipios,{"86760 SANTIAGO","Putumayo"})
	AADD(aMunicipios,{"86749 SIBUNDOY","Putumayo"})
	AADD(aMunicipios,{"86865 VALLE DEL GUAMUEZ","Putumayo"})
	AADD(aMunicipios,{"86885 VILLAGARZON","Putumayo"})
	AADD(aMunicipios,{"63001 ARMENIA","Quindio"})
	AADD(aMunicipios,{"63111 BUENAVISTA","Quindio"})
	AADD(aMunicipios,{"63130 CALARCA","Quindio"})
	AADD(aMunicipios,{"63190 CIRCASIA","Quindio"})
	AADD(aMunicipios,{"63212 CORDOBA","Quindio"})
	AADD(aMunicipios,{"63272 FILANDIA","Quindio"})
	AADD(aMunicipios,{"63302 GENOVA","Quindio"})
	AADD(aMunicipios,{"63401 LA TEBAIDA","Quindio"})
	AADD(aMunicipios,{"63470 MONTENEGRO","Quindio"})
	AADD(aMunicipios,{"63548 PIJAO","Quindio"})
	AADD(aMunicipios,{"63594 QUIMBAYA","Quindio"})
	AADD(aMunicipios,{"63690 SALENTO","Quindio"})
	AADD(aMunicipios,{"66045 APIA"," Risaralda"})
	AADD(aMunicipios,{"66075 BALBOA"," Risaralda"})
	AADD(aMunicipios,{"66088 BELEN DE UMBRIA"," Risaralda"})
	AADD(aMunicipios,{"66170 DOSQUEBRADAS"," Risaralda"})
	AADD(aMunicipios,{"66318 GUATICA"," Risaralda"})
	AADD(aMunicipios,{"66383 LA CELIA"," Risaralda"})
	AADD(aMunicipios,{"66400 LA VIRGINIA"," Risaralda"})
	AADD(aMunicipios,{"66440 MARSELLA"," Risaralda"})
	AADD(aMunicipios,{"66456 MISTRATO"," Risaralda"})
	AADD(aMunicipios,{"66001 PEREIRA"," Risaralda"})
	AADD(aMunicipios,{"66572 PUEBLO RICO"," Risaralda"})
	AADD(aMunicipios,{"66594 QUINCHIA"," Risaralda"})
	AADD(aMunicipios,{"66682 SANTA ROSA DE CABAL"," Risaralda"})
	AADD(aMunicipios,{"66687 SANTUARIO"," Risaralda"})
	AADD(aMunicipios,{"68013 AGUADA","Santander"})
	AADD(aMunicipios,{"68020 ALBANIA","Santander"})
	AADD(aMunicipios,{"68051 ARATOCA","Santander"})
	AADD(aMunicipios,{"68077 BARBOSA","Santander"})
	AADD(aMunicipios,{"68079 BARICHARA","Santander"})
	AADD(aMunicipios,{"68081 BARRANCABERMEJA","Santander"})
	AADD(aMunicipios,{"68092 BETULIA","Santander"})
	AADD(aMunicipios,{"68101 BOLIVAR","Santander"})
	AADD(aMunicipios,{"68001 BUCARAMANGA","Santander"})
	AADD(aMunicipios,{"68121 CABRERA","Santander"})
	AADD(aMunicipios,{"68132 CALIFORNIA","Santander"})
	AADD(aMunicipios,{"68147 CAPITANEJO","Santander"})
	AADD(aMunicipios,{"68152 CARCASI","Santander"})
	AADD(aMunicipios,{"68160 CEPITA","Santander"})
	AADD(aMunicipios,{"68162 CERRITO","Santander"})
	AADD(aMunicipios,{"68167 CHARALA","Santander"})
	AADD(aMunicipios,{"68169 CHARTA","Santander"})
	AADD(aMunicipios,{"68176 CHIMA","Santander"})
	AADD(aMunicipios,{"68179 CHIPATA","Santander"})
	AADD(aMunicipios,{"68190 CIMITARRA","Santander"})
	AADD(aMunicipios,{"68207 CONCEPCION","Santander"})
	AADD(aMunicipios,{"68209 CONFINES","Santander"})
	AADD(aMunicipios,{"68211 CONTRATACION","Santander"})
	AADD(aMunicipios,{"68217 COROMORO","Santander"})
	AADD(aMunicipios,{"68229 CURITI","Santander"})
	AADD(aMunicipios,{"68235 EL CARMEN DE CHUCURI","Santander"})
	AADD(aMunicipios,{"68245 EL GUACAMAYO","Santander"})
	AADD(aMunicipios,{"68250 EL PEÑON","Santander"})
	AADD(aMunicipios,{"68255 EL PLAYON","Santander"})
	AADD(aMunicipios,{"68264 ENCINO","Santander"})
	AADD(aMunicipios,{"68266 ENCISO","Santander"})
	AADD(aMunicipios,{"68271 FLORIAN","Santander"})
	AADD(aMunicipios,{"68276 FLORIDABLANCA","Santander"})
	AADD(aMunicipios,{"68296 GALAN","Santander"})
	AADD(aMunicipios,{"68298 GAMBITA","Santander"})
	AADD(aMunicipios,{"68307 GIRON","Santander"})
	AADD(aMunicipios,{"68318 GUACA","Santander"})
	AADD(aMunicipios,{"68320 GUADALUPE","Santander"})
	AADD(aMunicipios,{"68322 GUAPOTA","Santander"})
	AADD(aMunicipios,{"68324 GUAVATA","Santander"})
	AADD(aMunicipios,{"68327 GÜEPSA","Santander"})
	AADD(aMunicipios,{"68344 HATO","Santander"})
	AADD(aMunicipios,{"68368 JESUS MARIA","Santander"})
	AADD(aMunicipios,{"68370 JORDAN","Santander"})
	AADD(aMunicipios,{"68377 LA BELLEZA","Santander"})
	AADD(aMunicipios,{"68397 LA PAZ","Santander"})
	AADD(aMunicipios,{"68385 LANDAZURI","Santander"})
	AADD(aMunicipios,{"68406 LEBRIJA","Santander"})
	AADD(aMunicipios,{"68418 LOS SANTOS","Santander"})
	AADD(aMunicipios,{"68425 MACARAVITA","Santander"})
	AADD(aMunicipios,{"68432 MALAGA","Santander"})
	AADD(aMunicipios,{"68444 MATANZA","Santander"})
	AADD(aMunicipios,{"68464 MOGOTES","Santander"})
	AADD(aMunicipios,{"68468 MOLAGAVITA","Santander"})
	AADD(aMunicipios,{"68498 OCAMONTE","Santander"})
	AADD(aMunicipios,{"68500 OIBA","Santander"})
	AADD(aMunicipios,{"68502 ONZAGA","Santander"})
	AADD(aMunicipios,{"68522 PALMAR","Santander"})
	AADD(aMunicipios,{"68524 PALMAS DEL SOCORRO","Santander"})
	AADD(aMunicipios,{"68533 PARAMO","Santander"})
	AADD(aMunicipios,{"68547 PIEDECUESTA","Santander"})
	AADD(aMunicipios,{"68549 PINCHOTE","Santander"})
	AADD(aMunicipios,{"68572 PUENTE NACIONAL","Santander"})
	AADD(aMunicipios,{"68573 PUERTO PARRA","Santander"})
	AADD(aMunicipios,{"68575 PUERTO WILCHES","Santander"})
	AADD(aMunicipios,{"68615 RIONEGRO","Santander"})
	AADD(aMunicipios,{"68655 SABANA DE TORRES","Santander"})
	AADD(aMunicipios,{"68669 SAN ANDRES","Santander"})
	AADD(aMunicipios,{"68673 SAN BENITO","Santander"})
	AADD(aMunicipios,{"68679 SAN GIL","Santander"})
	AADD(aMunicipios,{"68682 SAN JOAQUIN","Santander"})
	AADD(aMunicipios,{"68684 SAN JOSE DE MIRANDA","Santander"})
	AADD(aMunicipios,{"68686 SAN MIGUEL","Santander"})
	AADD(aMunicipios,{"68689 SAN VICENTE DE CHUCURI","Santander"})
	AADD(aMunicipios,{"68705 SANTA BARBARA","Santander"})
	AADD(aMunicipios,{"68720 SANTA HELENA DEL OPON","Santander"})
	AADD(aMunicipios,{"68745 SIMACOTA","Santander"})
	AADD(aMunicipios,{"68755 SOCORRO","Santander"})
	AADD(aMunicipios,{"68770 SUAITA","Santander"})
	AADD(aMunicipios,{"68773 SUCRE","Santander"})
	AADD(aMunicipios,{"68780 SURATA","Santander"})
	AADD(aMunicipios,{"68820 TONA","Santander"})
	AADD(aMunicipios,{"68855 VALLE DE SAN JOSE","Santander"})
	AADD(aMunicipios,{"68861 VELEZ","Santander"})
	AADD(aMunicipios,{"68867 VETAS","Santander"})
	AADD(aMunicipios,{"68872 VILLANUEVA","Santander"})
	AADD(aMunicipios,{"68895 ZAPATOCA","Santander"})
	AADD(aMunicipios,{"70110 BUENAVISTA"," Sucre"})
	AADD(aMunicipios,{"70124 CAIMITO"," Sucre"})
	AADD(aMunicipios,{"70230 CHALAN"," Sucre"})
	AADD(aMunicipios,{"70204 COLOSO"," Sucre"})
	AADD(aMunicipios,{"70015 COROZAL"," Sucre"})
	AADD(aMunicipios,{"70233 EL ROBLE"," Sucre"})
	AADD(aMunicipios,{"70235 GALERAS"," Sucre"})
	AADD(aMunicipios,{"70265 GUARANDA"," Sucre"})
	AADD(aMunicipios,{"70400 LA UNION"," Sucre"})
	AADD(aMunicipios,{"70418 LOS PALMITOS"," Sucre"})
	AADD(aMunicipios,{"70429 MAJAGUAL"," Sucre"})
	AADD(aMunicipios,{"70473 MORROA"," Sucre"})
	AADD(aMunicipios,{"70508 OVEJAS"," Sucre"})
	AADD(aMunicipios,{"70523 PALMITO"," Sucre"})
	AADD(aMunicipios,{"70670 SAMPUES"," Sucre"})
	AADD(aMunicipios,{"70678 SAN BENITO ABAD"," Sucre"})
	AADD(aMunicipios,{"70702 SAN JUAN DE BETULIA"," Sucre"})
	AADD(aMunicipios,{"70708 SAN MARCOS"," Sucre"})
	AADD(aMunicipios,{"70713 SAN ONOFRE"," Sucre"})
	AADD(aMunicipios,{"70717 SAN PEDRO"," Sucre"})
	AADD(aMunicipios,{"70820 SANTIAGO DE TOLU"," Sucre"})
	AADD(aMunicipios,{"70742 SINCE"," Sucre"})
	AADD(aMunicipios,{"70001 SINCELEJO"," Sucre"})
	AADD(aMunicipios,{"70771 SUCRE"," Sucre"})
	AADD(aMunicipios,{"70823 TOLUVIEJO"," Sucre"})
	AADD(aMunicipios,{"73024 ALPUJARRA"," Tolima"})
	AADD(aMunicipios,{"73026 ALVARADO"," Tolima"})
	AADD(aMunicipios,{"73030 AMBALEMA"," Tolima"})
	AADD(aMunicipios,{"73043 ANZOATEGUI"," Tolima"})
	AADD(aMunicipios,{"73055 ARMERO"," Tolima"})
	AADD(aMunicipios,{"73067 ATACO"," Tolima"})
	AADD(aMunicipios,{"73124 CAJAMARCA"," Tolima"})
	AADD(aMunicipios,{"73148 CARMEN DE APICALA"," Tolima"})
	AADD(aMunicipios,{"73152 CASABIANCA"," Tolima"})
	AADD(aMunicipios,{"73168 CHAPARRAL"," Tolima"})
	AADD(aMunicipios,{"73200 COELLO"," Tolima"})
	AADD(aMunicipios,{"73217 COYAIMA"," Tolima"})
	AADD(aMunicipios,{"73226 CUNDAY"," Tolima"})
	AADD(aMunicipios,{"73236 DOLORES"," Tolima"})
	AADD(aMunicipios,{"73268 ESPINAL"," Tolima"})
	AADD(aMunicipios,{"73270 FALAN"," Tolima"})
	AADD(aMunicipios,{"73275 FLANDES"," Tolima"})
	AADD(aMunicipios,{"73283 FRESNO"," Tolima"})
	AADD(aMunicipios,{"73319 GUAMO"," Tolima"})
	AADD(aMunicipios,{"73347 HERVEO"," Tolima"})
	AADD(aMunicipios,{"73349 HONDA"," Tolima"})
	AADD(aMunicipios,{"73001 IBAGUE"," Tolima"})
	AADD(aMunicipios,{"73352 ICONONZO"," Tolima"})
	AADD(aMunicipios,{"73408 LERIDA"," Tolima"})
	AADD(aMunicipios,{"73411 LIBANO"," Tolima"})
	AADD(aMunicipios,{"73443 MARIQUITA"," Tolima"})
	AADD(aMunicipios,{"73449 MELGAR"," Tolima"})
	AADD(aMunicipios,{"73461 MURILLO"," Tolima"})
	AADD(aMunicipios,{"73483 NATAGAIMA"," Tolima"})
	AADD(aMunicipios,{"73504 ORTEGA"," Tolima"})
	AADD(aMunicipios,{"73520 PALOCABILDO"," Tolima"})
	AADD(aMunicipios,{"73547 PIEDRAS"," Tolima"})
	AADD(aMunicipios,{"73555 PLANADAS"," Tolima"})
	AADD(aMunicipios,{"73563 PRADO"," Tolima"})
	AADD(aMunicipios,{"73585 PURIFICACION"," Tolima"})
	AADD(aMunicipios,{"73616 RIOBLANCO"," Tolima"})
	AADD(aMunicipios,{"73622 RONCESVALLES"," Tolima"})
	AADD(aMunicipios,{"73624 ROVIRA"," Tolima"})
	AADD(aMunicipios,{"73671 SALDAÑA"," Tolima"})
	AADD(aMunicipios,{"73675 SAN ANTONIO"," Tolima"})
	AADD(aMunicipios,{"73678 SAN LUIS"," Tolima"})
	AADD(aMunicipios,{"73686 SANTA ISABEL"," Tolima"})
	AADD(aMunicipios,{"73770 SUAREZ"," Tolima"})
	AADD(aMunicipios,{"73854 VALLE DE SAN JUAN"," Tolima"})
	AADD(aMunicipios,{"73861 VENADILLO"," Tolima"})
	AADD(aMunicipios,{"73870 VILLAHERMOSA"," Tolima"})
	AADD(aMunicipios,{"73873 VILLARRICA"," Tolima"})
	AADD(aMunicipios,{"76020 ALCALA ","Valle del","Cauca"})
	AADD(aMunicipios,{"76036 ANDALUCIA ","Valle del","Cauca"})
	AADD(aMunicipios,{"76041 ANSERMANUEVO ","Valle del","Cauca"})
	AADD(aMunicipios,{"76054 ARGELIA ","Valle del","Cauca"})
	AADD(aMunicipios,{"76100 BOLIVAR ","Valle del","Cauca"})
	AADD(aMunicipios,{"76109 BUENAVENTURA ","Valle del","Cauca"})
	AADD(aMunicipios,{"76113 BUGALAGRANDE ","Valle del","Cauca"})
	AADD(aMunicipios,{"76122 CAICEDONIA ","Valle del","Cauca"})
	AADD(aMunicipios,{"76001 CALI ","Valle del","Cauca"})
	AADD(aMunicipios,{"76126 CALIMA ","Valle del","Cauca"})
	AADD(aMunicipios,{"76130 CANDELARIA ","Valle del","Cauca"})
	AADD(aMunicipios,{"76147 CARTAGO ","Valle del","Cauca"})
	AADD(aMunicipios,{"76233 DAGUA ","Valle del","Cauca"})
	AADD(aMunicipios,{"76243 EL AGUILA ","Valle del","Cauca"})
	AADD(aMunicipios,{"76246 EL CAIRO ","Valle del","Cauca"})
	AADD(aMunicipios,{"76248 EL CERRITO ","Valle del","Cauca"})
	AADD(aMunicipios,{"76250 EL DOVIO ","Valle del","Cauca"})
	AADD(aMunicipios,{"76275 FLORIDA ","Valle del","Cauca"})
	AADD(aMunicipios,{"76306 GINEBRA ","Valle del","Cauca"})
	AADD(aMunicipios,{"76318 GUACARI ","Valle del","Cauca"})
	AADD(aMunicipios,{"76111 GUADALAJARA DE BUGA ","Valle del","Cauca"})
	AADD(aMunicipios,{"76364 JAMUNDI ","Valle del","Cauca"})
	AADD(aMunicipios,{"76377 LA CUMBRE ","Valle del","Cauca"})
	AADD(aMunicipios,{"76400 LA UNION ","Valle del","Cauca"})
	AADD(aMunicipios,{"76403 LA VICTORIA ","Valle del","Cauca"})
	AADD(aMunicipios,{"76497 OBANDO ","Valle del","Cauca"})
	AADD(aMunicipios,{"76520 PALMIRA ","Valle del","Cauca"})
	AADD(aMunicipios,{"76563 PRADERA ","Valle del","Cauca"})
	AADD(aMunicipios,{"76606 RESTREPO ","Valle del","Cauca"})
	AADD(aMunicipios,{"76616 RIOFRIO ","Valle del","Cauca"})
	AADD(aMunicipios,{"76622 ROLDANILLO ","Valle del","Cauca"})
	AADD(aMunicipios,{"76670 SAN PEDRO ","Valle del","Cauca"})
	AADD(aMunicipios,{"76736 SEVILLA ","Valle del","Cauca"})
	AADD(aMunicipios,{"76823 TORO ","Valle del","Cauca"})
	AADD(aMunicipios,{"76828 TRUJILLO ","Valle del","Cauca"})
	AADD(aMunicipios,{"76834 TULUA ","Valle del","Cauca"})
	AADD(aMunicipios,{"76845 ULLOA ","Valle del","Cauca"})
	AADD(aMunicipios,{"76863 VERSALLES ","Valle del","Cauca"})
	AADD(aMunicipios,{"76869 VIJES ","Valle del","Cauca"})
	AADD(aMunicipios,{"76890 YOTOCO ","Valle del","Cauca"})
	AADD(aMunicipios,{"76892 YUMBO ","Valle del","Cauca"})
	AADD(aMunicipios,{"76895 ZARZAL ","Valle del","Cauca"})
	AADD(aMunicipios,{"97161 CARURU"," Vaupés"})
	AADD(aMunicipios,{"97001 MITU"," Vaupés"})
	AADD(aMunicipios,{"97511 PACOA"," Vaupés"})
	AADD(aMunicipios,{"97777 PAPUNAUA"," Vaupés"})
	AADD(aMunicipios,{"97666 TARAIRA"," Vaupés"})
	AADD(aMunicipios,{"97889 YAVARATE"," Vaupés"})
	AADD(aMunicipios,{"99773 CUMARIBO"," Vichada"})
	AADD(aMunicipios,{"99524 LA PRIMAVERA"," Vichada"})
	AADD(aMunicipios,{"99001 PUERTO CARREÑO"," Vichada"})
	AADD(aMunicipios,{"99624 SANTA ROSALIA"," Vichada"})
	
	// Carrega a tabela CC2-Municipios
	If AliasInDic("CC2")
		CC2->(dbGoTop())
		CC2->(dbSetOrder(3))
		For nCount := 1 To Len(aMunicipios)
			If ! CC2->(dbSeek(xFilial("CC2")+Subs(aMunicipios[nCount][1],1,5)))
				RecLock("CC2",.T.)
				CC2_FILIAL := xFilial("CC2")
				CC2_EST    := Subs(aMunicipios[nCount][1],1,2)
				CC2_CODMUN := Subs(aMunicipios[nCount][1],1,5)
				CC2_MUN    := Subs(aMunicipios[nCount][1],7,Len(aMunicipios[nCount][1]))
				lCC2       := .T.
				MsUnLock()
			EndIf
		Next nCount
	EndIf                        
	If lCC2
		cTexto := 'Cargando maestro de municipios: '+cAlias+CHR(13)+CHR(10)
	EndIf
EndIf
RestArea(aSavArea)
Return cTexto
