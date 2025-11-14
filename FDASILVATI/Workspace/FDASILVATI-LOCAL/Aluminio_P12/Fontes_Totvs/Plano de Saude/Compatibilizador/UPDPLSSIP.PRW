#INCLUDE 'PROTHEUS.CH'
#DEFINE SIMPLES Char( 39 )
#DEFINE DUPLAS  Char( 34 )
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณUPDPLSSIP บ Autor ณ Microsiga          บ Data ณ  22/03/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de update dos dicionแrios para compatibiliza็ใo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ UPDPLS   - V.3.0                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
User Function UPDPLSSIP()

Local aSays     := {}
Local aButtons 	:= {}
Local nOpca     := 0
Local aRecnoSM0 := {}
Local lOpen     := .F.
Local lOkEmp    := .F.
Local I         := 0
Local cSTR01    := ""
Local cSTR02    := ""
Local cSTR03    := ""
Local cSTR04    := ""
Local cSTR05    := ""
Local cSTR06    := ""
Local cSTR07    := ""
Local cSTR08    := ""
Local cSTR09    := ""
Local cSTR10    := ""
Local cSTR11    := ""
Local cSTR12    := ""
Private cMessage
Private aArqUpd	:= {}
Private aREOPEN	:= {}
Private cCadastro
Private cCompat := "UPDPLSSIP"
Private cFNC   := ""
Private cRef      // Este mudar de acordo com o Compatibilizador
Private oMainWnd
Private cAlias  := ''
Private nModulo	:= 0
cArqEmp := "SigaMat.Emp"
__cInterNet 	:= Nil
__lPyme     	:= .F.

Set Dele On

#ifdef SPANISH
	cCadastro := "Compatibilizador de Diccionarios vs. Base de datos"
	
	cRef      := "Actualizacion Base de Datos"  // Este mudar de acordo com o Compatibilizador
	
	cSTR01  := "Esta rutina efectuara la compatibilizacion de los diccionarios de datos, base de datos y otros ajustes referentes al "
	cSTR02  := "SIP:"
	cSTR03  := "Referencia:"
	cSTR04  := "กATENCION!"
	cSTR05  := "กEsta rutina debe utilizarse en modo exclusivo! "
	cSTR06  := "Compatibilizador"
	cSTR07  := "ฟDesea confirmar el procesamiento del compatibilizador ?"
	cSTR08  := "Si"
	cSTR09  := "No"
	cSTR10  := "Procesando"
	cSTR11  := "Espere, procesando preparacion de los archivos"
	cSTR12  := "กProcesamiento finalizado con exito!"
	cSTR13  := "กHaga un backup de los diccionarios y de la Base de Datos antes de la actualizacion para eventuales fallas de actualizacion!"
#else
	#ifdef ENGLISH
		cCadastro := "Dictionaries vs. Database Compatibility Program"
		
		cRef      := "Update database" // Este mudar de acordo com o Compatibilizador
		
		cSTR01  := "This routine will make data dictionaries and database compatible and other adjustments referring to the following FNC:"
		cSTR02  := "FNC:"
		cSTR03  := "Reference:"
		cSTR04  := "ATTENTION!"
		cSTR05  := "This routine must be used in exclusive mode! "
		cSTR06  := "Compatibility Program"
		cSTR07  := "Do you confirm compatibility program processing?"
		cSTR08  := "Yes"
		cSTR09  := "No"
		cSTR10  := "Processing"
		cSTR11  := "Wait, preparing files"
		cSTR12  := "Processing successfully finished!"
		cSTR13  := "Backup dictionaries and database before the update to avoid update failures!"
	#else
		cCadastro := "Compatibilizador de Dicionแrios x Banco de dados"
		
		cRef      := "Atualiza็ใo Base de Dados" // Este mudar de acordo com o Compatibilizador
		
		cSTR01 := "Esta rotina irแ efetuar a compatibiliza็ใo dos dicionแrios de dados, banco de dados e demais ajustes referentes ao SIP, "
		cSTR02 := "Instru็ใo Normativa 21"
		cSTR03 := " "
		cSTR04 := "ATENวรO!!!"
		cSTR05 := "Esta rotina deve ser utilizada em modo exclusivo ! "
		cSTR06 := "Compatibilizador"
		cSTR07 := "Deseja confirmar o processamento do compatibilizador ?"
		cSTR08 := "Sim"
		cSTR09 := "Nใo"
		cSTR10 := "Processando"
		cSTR11 := "Aguarde, processando prepara็ใo dos arquivos"
		cSTR12 := "Processamento concluํdo com sucesso !"
		cSTR13 := "Fa็a um backup dos dicionแrios e da Base de Dados antes da atualiza็ใo para eventuais falhas de atualiza็ใo !"
	#endif
#endif

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta texto para janela de processamento                                   ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aadd(aSays,cSTR01) //"Esta rotina irแ efetuar a compatibiliza็ใo dos dicionแrios de dados, banco de dados e demais ajustes referentes ao FNC abaixo:"
aadd(aSays,"   "+cSTR02+" " ) //"FNC:"
aadd(aSays,"   "+cSTR03+" " ) //"Refer๊ncia:"
aadd(aSays," ")
aadd(aSays,cSTR04) //"ATENวรO!!!"
aadd(aSays,cSTR05) //"Esta rotina deve ser utilizada em modo exclusivo ! "
aadd(aSays,cSTR13)//"Fa็a um backup dos dicionแrios e da Base de Dados antes da atualiza็ใo para eventuais falhas de atualiza็ใo !"

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Monta botoes para janela de processamento                                  ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
aadd(aButtons, { 1,.T.,{|| nOpca := 1, FechaBatch() }} )
aadd(aButtons, { 2,.T.,{|| nOpca := 0, FechaBatch() }} )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Exibe janela de processamento                                              ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
FormBatch( cCadastro, aSays, aButtons,, 250, 880 )

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Processa calculo                                                           ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
If  nOpca == 1
	If  Aviso(cSTR06, cSTR07, {cSTR08,cSTR09}) == 1 //"Compatibilizador"###"Deseja confirmar o processamento do compatibilizador ?"###"Sim"###"Nใo"
		Processa({||UpdEmp(aRecnoSM0,lOpen)},cSTR10,cSTR11,.F.) //"Processando"###"Aguarde, processando prepara็ใo dos arquivos"
		For I := 1 To Len(aRecnoSM0)
			If aRecnoSM0[I,1]
				lOkEmp:=.T.
				Exit
			Endif
		Next I
		if lOkEmp
			Final(cSTR12) //"Processamento concluํdo com sucesso !"
		Endif
	Endif
Endif

Return
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณ UpdEmp   ณ Autor ณ Luciano Aparecido     ณ Data ณ 15.05.07 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Trata Empresa. Verifica as Empresas para Atualizar         ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Atualizacao PLS                                            ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

static function  UpdEmp(aRecnoSM0,lOpen)
#ifdef SPANISH
	#Define STR0027	"Seleccione la(s) Empresa(s) que se Actualizara(n)"
	#Define STR0008 "Procesando"
	#Define STR0009 "Espere, procesando preparacion de los archivos"
	#Define STR0028 "No existen bases por consultar"
	#Define STR0029 "Marca/Desmarca"
#else
	#ifdef ENGLISH
		#Define STR0027	"Select the Company(ies) to be Updated"
		#Define STR0008 "Processing"
		#Define STR0009 "Wait, preparing files"
		#Define STR0028 "No database to query"
		#Define STR0029 "Check/Uncheck"
	#else
		#Define STR0027	"Escolha a(s) Empresa(s) que serแ(ใo) Atualizada(s)"
		#Define STR0008 "Processando"
		#Define STR0009 "Aguarde, processando prepara็ใo dos arquivos"
		#Define STR0028 "Nao existe bancos a consultar"
		#Define STR0029 "Marca/Desmarca"
	#endif
#endif
Local cVar     := Nil
Local oDlg     := Nil
Local cTitulo  := STR0027  //"Escolha a(s) Empresa(s) que serแ(ใo) Atualizada(s)"
Local lMark    := .F.
Local oOk      := LoadBitmap( GetResources(), "CHECKED" )   //CHECKED    //LBOK  //LBTIK
Local oNo      := LoadBitmap( GetResources(), "UNCHECKED" ) //UNCHECKED  //LBNO
Local oChk     := Nil                                
Local bCode := {||oDlg:End(),Processa({|lEnd| PlsProc(@lEnd,aRecnoSM0,lOpen)},STR0008,STR0009,.F.)} //"Processando","Aguarde, processando prepara็ใo dos arquivos"
Local nI :=0
Local aRecSM0 :={}

Private lChk := .F.
Private oLbx := Nil

If ( lOpen := MyOpenSm0Ex() )
	dbSelectArea("SM0")

//////////////////////////////////////////
//| Carrega o vetor conforme a condicao |/
//////////////////////////////////////////
	dbGotop()
		
	aRecSM0:=FWLoadSM0()		
		

	For nI := 1 to  len(aRecSM0)
		Aadd(aRecnoSM0,{lMark,aRecSM0[nI][1],aRecSM0[nI][6],aRecSM0[nI][2],aRecSM0[nI][3],aRecSM0[nI][4],aRecSM0[nI][5],aRecSM0[nI][7],aRecSM0[nI][12]})
	Next nI 

////////////////////////////////////////////////////
//| Monta a tela para usuario visualizar consulta |/
////////////////////////////////////////////////////
	If Len( aRecnoSM0 ) == 0
   		Aviso( cTitulo, STR0028, {"Ok"} ) //"Nao existe bancos a consultar"
   	Return
Endif

DEFINE MSDIALOG oDlg TITLE cTitulo FROM 0,0 TO 240,700 PIXEL
   
@ 10,10 LISTBOX oLbx VAR cVar FIELDS HEADER ;
   " ","Grupo Emp","Descricao", "Codigo","Empresa","Unidade","Filial","Descricao","Recno" ;
   SIZE 430,095 OF oDlg PIXEL ON dblClick(aRecnoSM0[oLbx:nAt,1] := !aRecnoSM0[oLbx:nAt,1],oLbx:Refresh())

oLbx:SetArray( aRecnoSM0)
oLbx:bLine := {|| {Iif(aRecnoSM0[oLbx:nAt,1],oOk,oNo),;
                       aRecnoSM0[oLbx:nAt,2],;
                       aRecnoSM0[oLbx:nAt,3],;
                       aRecnoSM0[oLbx:nAt,4],;
                       aRecnoSM0[oLbx:nAt,5],;
                       aRecnoSM0[oLbx:nAt,6],;
                       aRecnoSM0[oLbx:nAt,7],;
                       aRecnoSM0[oLbx:nAt,8],;
                       Alltrim(Str(aRecnoSM0[oLbx:nAt,9]))}} 
     
////////////////////////////////////////////////////////////////////
//| Para marcar e desmarcar todos existem duas op็oes, acompanhe...
////////////////////////////////////////////////////////////////////

@ 110,10 CHECKBOX oChk VAR lChk PROMPT  STR0029 SIZE 60,007 PIXEL OF oDlg ; //"Marca/Desmarca"
         ON CLICK(aEval(aRecnoSM0,{|x| x[1]:=lChk}),oLbx:Refresh())
 
DEFINE SBUTTON FROM 107,213 TYPE 1 ACTION Eval(bCode) ENABLE OF oDlg
ACTIVATE MSDIALOG oDlg CENTER
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ PlsProc  บ Autor ณ Microsiga          บ Data ณ  22/06/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da grava็ใo dos arquivos           ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSTProc  - V.3.0                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PLSProc(lEnd,aRecnoSM0,lOpen)

Local cTexto  := ''
Local cFile   := ""
Local cMask   := ""
Local nRecno  := 0
Local nI      := 0
Local nX      := 0
Local lSel    := .T.
Local cSTR01  := ""
Local cSTR02  := ""
Local cSTR03  := ""
Local cSTR04  := ""
Local cSTR05  := ""
Local cSTR06  := ""
Local cSTR07  := ""
Local cSTR08  := ""
Local cSTR09  := ""
Local cSTR10  := ""
Local cSTR11  := ""
Local cSTR12  := ""
Local cSTR13  := ""
Local cSTR14  := ""
Local cSTR15  := ""
Local cSTR16  := ""

#ifdef SPANISH
	cSTR01  := "Archivos Texto"
	cSTR02  := "Verificando integridad de los diccionarios"
	cSTR03  := "Empresa: "
	cSTR04  := "Analizando Archivo de Campos"
	cSTR05  := "Actualizando estructuras. Espere"
	cSTR06  := "กAtencion!"
	cSTR07  := "Ocurrio un error desconocido durante la actualizacion de la tabla: "
	cSTR08  := "Verifique la integridad del diccionario y de la tabla."
	cSTR09  := "Continuar"
	cSTR10  := "Ocurrio un error desconocido durante la actualizacion de la estructura de la tabla: "
	cSTR11  := "Log de la actualizacion "
	cSTR12  := "No se selecciono ninguna empresa para Actualizacion"
	cSTR13  := "Actualizacion concluida."
	cSTR14  := "กNo actualizado! Actualizacion solamente para Localizacion URUGUAY"
	cSTR15  := "Analizando Archivo de Indices"
	cSTR16  := "Actualizando Archivo de disparador"
#else
	#ifdef ENGLISH
		cSTR01 := "Text Files"
		cSTR02 := "Checking dictionary integrity"
		cSTR03 := "Company: "
		cSTR04 := "Analyzing Field File"
		cSTR05 := "Updating structures. Wait"
		cSTR06 := "Attention!"
		cSTR07 := "Unknown error while updating the table: "
		cSTR08 := "Check dictionary and table integrity."
		cSTR09 := "Continue"
		cSTR10 := "Unknown error while updating structure of table: "
		cSTR11 := "Update log "
		cSTR12 := "No company selected to update"
		cSTR13 := "Update finished."
		cSTR14 := "Not updated! Update only for URUGUAY Localization"
		cSTR15 := "Analyzing Index File"
		cSTR16 := "Updating Trigger File"
	#else
		cSTR01 := "Arquivos Texto"
		cSTR02 := "Verificando integridade dos dicionแrios"
		cSTR03 := "Empresa: "
		cSTR04 := "Analisando Arquivo de Campos"
		cSTR05 := "Atualizando estruturas. Aguarde"
		cSTR06 := "Aten็ใo!"
		cSTR07 := "Ocorreu um erro desconhecido durante a atualiza็ใo da tabela: "
		cSTR08 := "Verifique a integridade do dicionแrio e da tabela."
		cSTR09 := "Continuar"
		cSTR10 := "Ocorreu um erro desconhecido durante a atualiza็ใo da estrutura da tabela: "
		cSTR11 := "Log da atualiza็ใo "
		cSTR12 := "Nใo foram selecionadas nenhuma empresa para Atualiza็ใo"
		cSTR13 := "Atualiza็ใo concluํda."
		cSTR14 := "Nใo atualizado! Atualiza็ใo somente para Localiza็ใo URUGUAI"
		cSTR15 := "Analisando Arquivo de อndices"
		cSTR16 := "Atualizando Arquivo de gatilhos"
	#endif
#endif

cMask     := cSTR01+" (*.TXT) |*.txt|" //"Arquivos Texto"

ProcRegua(1)
IncProc(cSTR02+"....") //"Verificando integridade dos dicionแrios"
ProcessMessage()

If lOpen
	lSel:=.F.
	For nI := 1 To Len(aRecnoSM0)
		if ! aRecnoSM0[nI,1]
			loop
		Endif
		lSel:=.T.
		SM0->(dbGoto(aRecnoSM0[nI,9]))
		RpcSetType(2)
		RpcSetEnv(SM0->M0_CODIGO, SM0->M0_CODFIL)
		nModulo 	 := 33 //SIGAPLS
		lMsFinalAuto := .F.
		cTexto += Replicate("-",128)+CHR(13)+CHR(10)
		cTexto += cSTR03+SM0->M0_CODIGO+" - "+SM0->M0_NOME+CHR(13)+CHR(10) //"Empresa: "
		ProcRegua(12)
		
		//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
		//ณ Atualiza SX2 e SX3                                                               |
		//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
		IncProc("Atualizando dicionแrio de campos...")
		ProcessMessage()
		
		cTexto += PlsAtuSX2()
		cTexto += PlsAtuSX3()
		cTexto += PlsAtuHlp()
		cTexto += PlsAtuSx6()
		
		
		IncProc("Atualizando Indices...")
		ProcessMessage()
		cTexto += PlsAtuSIX()
		
		IncProc("Atualizando Consulta Padrao...")
		ProcessMessage()
		cTexto += PlsAtuSXB()
		
		IncProc("Atualizando BD7_RECSIP...")
		ProcessMessage()
		cTexto += Plsupdbd7()
		
		__SetX31Mode(.F.)
		For nX := 1 To Len(aArqUpd)
			IncProc(cSTR05+"... ["+aArqUpd[nx]+"]") //"Atualizando estruturas. Aguarde"
			ProcessMessage()
			If Select(aArqUpd[nx])>0
				dbSelecTArea(aArqUpd[nx])
				dbCloseArea()
			EndIf
			X31UpdTable(aArqUpd[nx])
			If __GetX31Error()
				Alert(__GetX31Trace())
				Aviso(cSTR06,cSTR07+ aArqUpd[nx] + ". "+cSTR08,{cSTR09},2) //"Aten็ใo!"###"Ocorreu um erro desconhecido durante a atualiza็ใo da tabela: "###"Verifique a integridade do dicionแrio e da tabela."###"Continuar"
				cTexto += cSTR10+aArqUpd[nx] +CHR(13)+CHR(10) //"Ocorreu um erro desconhecido durante a atualiza็ใo da estrutura da tabela: "
			EndIf
			dbSelectArea(aArqUpd[nx])
			
		Next nX
		
		RpcClearEnv()
		If !( lOpen := MyOpenSm0Ex() )
			Exit
		EndIf
	Next nI
	
	If lOpen
		cTexto := cSTR11+CHR(13)+CHR(10)+cTexto //"Log da atualiza็ใo "
		if !lSel
			cTexto+=cSTR12 //"Nใo foram selecionadas nenhuma empresa para Atualiza็ใo"
		Endif
		__cFileLog := MemoWrite(Criatrab(,.f.)+".LOG",cTexto)
		DEFINE FONT oFont NAME "Arial" SIZE 7,15
		DEFINE MSDIALOG oDlg TITLE cSTR13 From 0,0 to 420,680 PIXEL //"Atualiza็ใo concluํda."
		@ 5,5 GET oMemo  VAR cTexto MEMO SIZE 330,185 OF oDlg PIXEL
		oMemo:bRClicked := {||AllwaysTrue() }
		oMemo:oFont:=oFont
		DEFINE SBUTTON  FROM 195,300 TYPE 1 ACTION oDlg:End() ENABLE OF oDlg PIXEL //Apaga
		DEFINE SBUTTON  FROM 195,270 TYPE 13 ACTION (cFile:=cGetFile(cMask,""),If(cFile="",.t.,MemoWrite(cFile,cTexto))) ENABLE OF oDlg PIXEL //Salva e Apaga //"Salvar Como..."
		ACTIVATE MSDIALOG oDlg CENTER
	EndIf
	
EndIf

Return(.T.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ PLSAtuSX2 บ Autor ณ Microsiga          บ Data ณ  22/06/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX2 - Arquivos      ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ PLSAtuSX2 -                                                ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PLSAtuSX2()
Local aSX2      := {}
Local aEstrut   := {}
Local nI        := 0
Local nJ        := 0
Local cAlias    := ''
Local cTexto    := 'Inicio da Atualizacao do SX2' + CRLF + CRLF
Local cPath     := ''
Local cEmpr     := ''

aEstrut := { 'X2_CHAVE', 'X2_PATH', 'X2_ARQUIVO', 'X2_NOME'  , 'X2_NOMESPA', 'X2_NOMEENG', ;
'X2_DELET', 'X2_MODO', 'X2_TTS'    , 'X2_ROTINA', 'X2_PYME'   , 'X2_UNICO'  }

dbSelectArea( 'SX2' )
SX2->( dbSetOrder( 1 ) )
SX2->( dbGoTop() )
cPath := SX2->X2_PATH
cEmpr := Substr( SX2->X2_ARQUIVO, 4 )

aAdd( aSX2, { ;
'BZZ'																	, ; //X2_CHAVE
cPath																	, ; //X2_PATH
'BZZ'+cEmpr																, ; //X2_ARQUIVO
'HISTORICO SIP          '											, ; //X2_NOME
'HISTORICO SIP          '											, ; //X2_NOMESPA
'HISTORICO SIP          '											, ; //X2_NOMEENG
0																		, ; //X2_DELET
'C'																		, ; //X2_MODO
''																		, ; //X2_TTS
''																		, ; //X2_ROTINA
''																		, ; //X2_PYME
''																		} ) //X2_UNICO

aAdd( aSX2, { ;
'BZW'																	, ; //X2_CHAVE
cPath																	, ; //X2_PATH
'BZW'+cEmpr																, ; //X2_ARQUIVO
'TABELA ANALITICA SIP'											, ; //X2_NOME
'TABELA ANALITICA SIP'											, ; //X2_NOMESPA
'TABELA ANALITICA SIP'											, ; //X2_NOMEENG
0																		, ; //X2_DELET
'C'																		, ; //X2_MODO
''																		, ; //X2_TTS
''																		, ; //X2_ROTINA
''																		, ; //X2_PYME
''																		} ) //X2_UNICO

//
// Atualizando dicionแrio
//
//oProcess:SetRegua2( Len( aSX2 ) )

dbSelectArea( 'SX2' )
dbSetOrder( 1 )

For nI := 1 To Len( aSX2 )
	
	If !SX2->( dbSeek( aSX2[nI][1] ) )
		
		If !( aSX2[nI][1] $ cAlias )
			cAlias += aSX2[nI][1] + '/'
			cTexto += 'Foi incluํda a tabela ' + aSX2[nI][1] + CRLF
		EndIf
		
		RecLock( 'SX2', .T. )
		For nJ := 1 To Len( aSX2[nI] )
			If FieldPos( aEstrut[nJ] ) > 0
				If AllTrim( aEstrut[nJ] ) == 'X2_ARQUIVO'
					FieldPut( FieldPos( aEstrut[nJ] ), SubStr( aSX2[nI][nJ], 1, 3 ) + cEmpAnt +  '0' )
				Else
					FieldPut( FieldPos( aEstrut[nJ] ), aSX2[nI][nJ] )
				EndIf
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
		
		//oProcess:IncRegua2( 'Atualizando Arquivos (SX2)...')
		
	EndIf
	
Next nI

cTexto += CRLF + 'Final da Atualizacao do SX2' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ PLSAtuSX3 บ Autor ณ Microsiga          บ Data ณ  22/06/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SX3 - Campos        ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ PLsAtuSX3                                                  ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PLSAtuSX3()
Local aSX3      := {}
Local aEstrut   := {}
Local nI        := 0
Local nJ        := 0
Local nTamSeek  := Len( SX3->X3_CAMPO )
Local cAlias    := ''
Local cAliasAtu := ''
Local cTexto    := 'Inicio da Atualizacao do SX3' + CRLF + CRLF
Local cOrdem    := ""
aEstrut := { 'X3_ARQUIVO', 'X3_ORDEM'  , 'X3_CAMPO'  , 'X3_TIPO'   , 'X3_TAMANHO', 'X3_DECIMAL', ;
'X3_TITULO' , 'X3_TITSPA' , 'X3_TITENG' , 'X3_DESCRIC', 'X3_DESCSPA', 'X3_DESCENG', ;
'X3_PICTURE', 'X3_VALID'  , 'X3_USADO'  , 'X3_RELACAO', 'X3_F3'     , 'X3_NIVEL'  , ;
'X3_RESERV' , 'X3_CHECK'  , 'X3_TRIGGER', 'X3_PROPRI' , 'X3_BROWSE' , 'X3_VISUAL' , ;
'X3_CONTEXT', 'X3_OBRIGAT', 'X3_VLDUSER', 'X3_CBOX'   , 'X3_CBOXSPA', 'X3_CBOXENG', ;
'X3_PICTVAR', 'X3_WHEN'   , 'X3_INIBRW' , 'X3_GRPSXG' , 'X3_FOLDER' , 'X3_PYME'   }




AADD(aSx3,{"BZW","01","BZW_FILIAL","C",FWSizeFilial(),00,"Filial      ","Sucursal    ","Branch      ","Filial                   ","Sucursal                 ","Branch                   ","@!  ","  ","€€€€€€€€€€€€€€€"," ","      ",01,"€€"," "," "," "," "," "," "," ","  ",""," ",""," "," "," "," ",""})
AADD(aSx3,{"BZW","02","BZW_CODOPE","C",04,00,"Operadora   ","Operadora   ","Operator    ","Operadora                ","Operadora                ","Operator                 ","@!","                                                                                                 ","€€€€€€€€€€€€€€ ","                                                 ","      ",01,"€"," "," "," "," "})
AADD(aSx3,{"BZW","03","BZW_CODLDP","C",04,00,"Cd.Local Dig","Cd.Local Dig","Typ.Loc.Code","Codigo Local Digitacao   ","Codigo Local Digitacion  ","Typing location code     ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"€"," "," "," "," "})
AADD(aSx3,{"BZW","04","BZW_CODPEG","C",08,00,"C๓digo PEG  ","Codigo PEG  ","PEG code    ","Codigo PEG               ","Codigo PEG               ","PEG code                 ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"€"," "," "," "," "})
AADD(aSx3,{"BZW","05","BZW_NUMERO","C",08,00,"N๚mero      ","Numero      ","Number      ","Numero da Movimentacao   ","Numero del Movimiento    ","Movement number          ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"…€"," "," "," "," "})
AADD(aSx3,{"BZW","06","BZW_VLRPAG","N",17,02,"Vlr.Pagto   ","Vlr.Pago    ","Pymnt. Amnt.","Valor Pagto              ","Valor Pago               ","Payment amount           ","@E 999,999,999.99                            ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þภ"," "," "," "," "})
AADD(aSx3,{"BZW","07","BZW_CODPLA","C",04,00,"C๓d.Produto ","Cod Producto","Product Code","Codigo Produto           ","Codigo Producto          ","Product Code             ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þภ"," "," "," "," "})
AADD(aSx3,{"BZW","08","BZW_DATPRO","D",08,00,"Data Proced.","Fch.Proced. ","Proced. date","Data Proced.             ","Fecha Procedimiento      ","Procedure date           ","@D                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"ÿภ"," "," "," "," "})
AADD(aSx3,{"BZW","09","BZW_CODPAD","C",02,00,"Cd.Tp.Tabela","Cd.Tp.Tabla ","TableTpCode ","Cod Tipo Tabela          ","Cod Tipo Tabla           ","Table type code          ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","GETMV('MV_PLSTBPD')                                                                                                             ","      ",01,"þภ"," "," "," "," "})
AADD(aSx3,{"BZW","10","BZW_CODPRO","C",16,00,"Cod. Proc.  ","Cod. Proc.  ","Proced. code","Cod Proc.                ","Cod Proc.                ","Procedure code           ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þภ"," "," "," "," "})
AADD(aSx3,{"BZW","11","BZW_ORIMOV","C",01,00,"Origem Movto","Origen Movim","Movem.Origin","Origem do Movimento      ","Origem del Movimiento    ","Movement origin          ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þภ"," "," "," "," "})
AADD(aSx3,{"BZW","12","BZW_SEQUEN","C",03,00,"Evento      ","Evento      ","Event       ","Evento                   ","Evento                   ","Event                    ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þภ"," "," "," "," "})
AADD(aSx3,{"BZW","13","BZW_TIPPLA","C",01,00,"Tipo Plano? ","Tipo Plano? ","Tipo Plano? ","Tipo de Plano ?          ","Tipo de Plano ?          ","Tipo de Plano ?          ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þภ"," "," "," "," "})
AADD(aSx3,{"BZW","14","BZW_CLASIP","C",07,00,"Clas SIP Amb","Clas SIP Amb","Clas SIP Amb","Classificacao SIP Ambulat","Classificacao SIP Ambulat","Classificacao SIP Ambulat","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þภ"," "," "," "," "})
AADD(aSx3,{"BZW","15","BZW_CLASP2","C",07,00,"Clas SIP Int","Clas SIP Int","Clas SIP Int","Classificacao SIP Interna","Classificacao SIP Interna","Classificacao SIP Interna","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þภ"," "," "," "," "})
AADD(aSx3,{"BZW","16","BZW_TPBENE","C",01,00,"Tipo Benefic","Tipo Benefic","Tipo Benefic","Tipo beneficiario        ","Tipo beneficiario        ","Tipo beneficiario        ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þภ"," "," "," "," "," "," "," "," ","1=Exposto;2=Nao Exposto"})
AADD(aSx3,{"BZW","17","BZW_OPEUSR","C",04,00,"Oper.Usuแrio","Oper.Usuario","User operat.","Operadora do Usuario     ","Operadora del Usuario    ","User operator            ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þภ"," "," "," "," "," "," "," "," "," "})
AADD(aSx3,{"BZW","18","BZW_TIPREG","C",02,00,"Tp. Reg.    ","Tp. Reg.    ","Record Type ","Tipo de Registro         ","Tipo de Registro         ","Record Type              ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þภ"," "," "," "," "})
AADD(aSx3,{"BZW","19","BZW_MATRIC","C",06,00,"Matrํcula   ","Matricula   ","Registration","Matricula do Usuario     ","Matricula del Usuario    ","User Registration        ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þภ"," "," "," "," "})
AADD(aSx3,{"BZW","20","BZW_CODEMP","C",04,00,"C๓d.Empresa ","Cod Empresa ","Comp. Code  ","Codigo Empresa           ","Codigo Empresa           ","Company code             ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",01,"þภ"," "," "," "," "})
AADD(aSx3,{"BZW","21","BZW_DIGITO","C",01,00,"Digito      ","            ","            ","Digito                   ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",00,"þA"," "," "," ","N"})
AADD(aSx3,{"BZW","22","BZW_PERIOD","C",06,00,"Rec. SIP    ","            ","            ","Rec. SIP                 ","                         ","                         ","@!                                           ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",00,"þA"," "," "," ","N"})
AADD(aSx3,{"BZW","23","BZW_QTDPRO","N",11,00,"Qtd Realizad","            ","            ","Quantidade Realizada     ","                         ","                         ","@E 999.999.999                               ","                                                                                                                                ","€€€€€€€€€€€€€€ ","                                                                                                                                ","      ",00,"þA"," "," "," ","N"})


SX3->(DbSetOrder(1))
SX3->(MsSeek("BR8"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BR8"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
EndIf

AADD(aSX3,{;
						"BR8"        ,;       //X3_ARQUIVO
						cOrdem         ,;       //X3_ORDEM
						"BR8_TPCONS" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						1           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Tp Consulta",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"      ",;                     //X3_TITENG
						"Tipo de Consulta        ",;        //X3_DESCRIC
						"                ",;         //X3_DESCSPA
						"     ",;                     //X3_DESCENG
						"@!                                           ",;  //X3_PICTURE
						"                                             ",;  //X3_VALID
						"€€€€€€€€€€€€€€" ,;         //X3_USADO
						"             ",;          //X3_RELACAO
						"      ",;               //X3_F3
						0,;                     //X3_NIVEL
						"þภ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"1=Ambulatorial; 2= Pronto Socorro",;                 //X3_CBOX
						"1=Ambulatorial; 2= Pronto Socorro ",;                 //X3_CBOXSPA
						"1=Ambulatorial; 2= Pronto Socorro",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						"Substr(M->BR8_CLASIP,1,1)=='A' ",;                //X3_WHEN
						" ",;                //X3_INIBRW
						"",;             //X3_GRPSXG
						"7",;              //X3_FOLDER
						" "})              //X3_PYME

cOrdem := Soma1(SX3->X3_ORDEM,2)

AADD(aSX3,{;
					"BR8"        ,;       //X3_ARQUIVO
					cOrdem         ,;       //X3_ORDEM
					"BR8_REGATD" ,;      //X3_CAMPO
					"C"          ,;      //X3_TIPO
					1           ,;     //X3_TAMANHO
					0           ,;        //X3_DECIMAL
					"Regime atend.",;                   //X3_TITULO
					"    ",;                    //X3_TITSPA
					"      ",;                     //X3_TITENG
					"Regime atendimento ",;        //X3_DESCRIC
					"                ",;         //X3_DESCSPA
					"     ",;                     //X3_DESCENG
					"@!                                           ",;  //X3_PICTURE
					"                                             ",;  //X3_VALID
					"€€€€€€€€€€€€€€" ,;         //X3_USADO
					"             ",;          //X3_RELACAO
					"      ",;               //X3_F3
					0,;                     //X3_NIVEL
					"þภ",;                   //X3_RESERV
					" ",;                   //X3_CHECK
					" ",;                   //X3_TRIGGER
					"S",;                  // X3_PROPRI
					"N",;                  // X3_BROWSE
					" ",;                 // X3_VISUAL
					" ",;                  //X3_CONTEXT
					" ",;                  //X3_OBRIGAT
					" ",;                 //X3_VLDUSER
					"1=Ambulatorial;2=Internacao;3=Ambos",;                 //X3_CBOX
					"1=Ambulatorial;2=Internacao;3=Ambos",;                 //X3_CBOXSPA
					"1=Ambulatorial;2=Internacao;3=Ambos",;                // X3_CBOXENG
					" ",;                //X3_PICTVAR
					" ",;                //X3_WHEN
					" ",;                //X3_INIBRW
					"",;             //X3_GRPSXG
					"1",;              //X3_FOLDER
					" "})              //X3_PYME

cOrdem := Soma1(cOrdem,2)
aAdd(aSX3,{"BR8",;		   	// X3_ARQUIVO
						cOrdem,;		// X3_ORDEM
						"BR8_FCAREN",;	// X3_CAMPO
						"C",;			// X3_TIPO
						1,;			// X3_TAMANHO
						0,;			// X3_DECIMAL
						"Cons. F. Car",;// X3_TITULO
						"Cons. F. Car",;// X3_TITSPA
						"Cons. F. Car",;// X3_TITENG
						"Cons. F. Car",;// X3_DESCRIC
						"Cons. F. Car",;// X3_DESCSPA
						"Cons. F. Car",;// X3_DESCENG
						"",;  	 		// X3_PICTURE
						"",;   	   		// X3_VALID
						"€€€€€€€€€€€€€€",;		// X3_USADO
						"0",;   			// X3_RELACAO
						"",;			// X3_F3
						0,; 		// X3_NIVEL
						"þภ",;		// X3_RESERV
						"",;  			// X3_CHECK
						"",; 			// X3_TRIGGER
						"S",;			// X3_PROPRI
						"N",;			// X3_BROWSE
						"A",;			// X3_VISUAL
						"R",;			// X3_CONTEXT
						"",;  			// X3_OBRIGAT
						"",;   			// X3_VLDUSER
						"0=Nao;1=Sim",;	// X3_CBOX
						"0=Nao;1=Sim",;	// X3_CBOXSPA
						"0=Nao;1=Sim",;	// X3_CBOXENG
						"",;  			// X3_PICTVAR
						"",;  			// X3_WHEN
						"",;  			// X3_INIBRW
						"",;  			// X3_GRPSXG
						"",;  			// X3_FOLDER
						""})  			// X3_PYME

aAdd( aSX3, { ;
						'BR8'																	, ; //X3_ARQUIVO
						Nil																	, ; //X3_ORDEM
						'BR8_CLASIP'															, ; //X3_CAMPO
						Nil																		, ; //X3_TIPO
						7																		, ; //X3_TAMANHO
						Nil																		, ; //X3_DECIMAL
						'Clas.SIP Amb'															, ; //X3_TITULO
						' '															, ; //X3_TITSPA
						' '															, ; //X3_TITENG
						'Classificacao SIP Ambulat'														, ; //X3_DESCRIC
						''														, ; //X3_DESCSPA
						''														, ; //X3_DESCENG
						'@!'																	, ; //X3_PICTURE
						'vazio().or. ExistCpo("BF0",GetNewPar("MV_PLGRSIP","0001")+M->BR8_CLASIP)'	, ; //X3_VALID
						Nil					, ; //X3_USADO
						''																		, ; //X3_RELACAO
						'BF0SIP'																		, ; //X3_F3
						Nil																		, ; //X3_NIVEL
						Nil														, ; //X3_RESERV
						Nil																		, ;//X3_CHECK
						Nil																		, ;//X3_TRIGGER
						Nil																		, ; //X3_PROPRI
						Nil																		, ; //X3_BROWSE
						Nil																		, ; //X3_VISUAL
						Nil																		, ; //X3_CONTEXT
						Nil																		, ; //X3_OBRIGAT
						Nil														, ; //X3_VLDUSER
						Nil												, ; //X3_CBOX
						Nil												, ; //X3_CBOXSPA
						Nil												, ; //X3_CBOXENG
						Nil																		, ; //X3_PICTVAR
						Nil																		, ; //X3_WHEN
						Nil																		, ; //X3_INIBRW
						Nil																		, ; //X3_GRPSXG
						Nil																		, ; //X3_FOLDER
						Nil																		} ) //X3_PYME

aAdd( aSX3, { ;
						'BR8'																	, ; //X3_ARQUIVO
						Nil																	, ; //X3_ORDEM
						'BR8_CLASP2'																, ; //X3_CAMPO
						Nil																		, ; //X3_TIPO
						7																		, ; //X3_TAMANHO
						Nil																		, ; //X3_DECIMAL
						'Clas.SIP Int'																	, ; //X3_TITULO
						''																	, ; //X3_TITSPA
						''																	, ; //X3_TITENG
						'Classificacao SIP Interna'													, ; //X3_DESCRIC
						''													, ; //X3_DESCSPA
						''													, ; //X3_DESCENG
						'@!'																	, ; //X3_PICTURE
						'vazio().or. ExistCpo("BF0",GetNewPar("MV_PLGRSIP","0001")+M->BR8_CLASP2)' , ; //X3_VALID
						Nil				, ; //X3_USADO
						Nil															, ; //X3_RELACAO
						'BF0SIP'  															, ; //X3_F3
						Nil																		, ; //X3_NIVEL
						Nil            														, ; //X3_RESERV
						Nil																		, ;//X3_CHECK
						Nil																		, ; //X3_TRIGGER
						Nil																		, ; //X3_PROPRI
						Nil																		, ; //X3_BROWSE
						Nil																		, ; //X3_VISUAL
						Nil																		, ; //X3_CONTEXT
						Nil																		, ;//X3_OBRIGAT
						Nil																		, ; //X3_VLDUSER
						Nil																		, ; //X3_CBOX
						Nil																		, ; //X3_CBOXSPA
						Nil																		, ; //X3_CBOXENG
						Nil																		, ; //X3_PICTVAR
						Nil																		, ; //X3_WHEN
						Nil																		, ; //X3_INIBRW
						Nil																		, ; //X3_GRPSXG
						Nil																		, ; //X3_FOLDER
						Nil																		} ) //X3_PYME


AADD(aSX3,{;
					"BZZ"        ,;       //X3_ARQUIVO
					"01"         ,;       //X3_ORDEM
					"BZZ_FILIAL" ,;      //X3_CAMPO
					"C"          ,;      //X3_TIPO
					FWSizeFilial()       ,;     //X3_TAMANHO
					0           ,;        //X3_DECIMAL
					"Filial      ",;                   //X3_TITULO
					"Sucursal    ",;                    //X3_TITSPA
					"Branch      ",;                     //X3_TITENG
					"Filial do Sistema        ",;        //X3_DESCRIC
					"Sucursal                 ",;         //X3_DESCSPA
					"Branch of the System     ",;                     //X3_DESCENG
					"@!                                           ",;  //X3_PICTURE
					"                                             ",;  //X3_VALID
					"€€€€€€€€€€€€€€€",;         //X3_USADO
					"             ",;          //X3_RELACAO
					"      ",;               //X3_F3
					01,;                     //X3_NIVEL
					"þภ",;                   //X3_RESERV
					" ",;                   //X3_CHECK
					" ",;                   //X3_TRIGGER
					"S",;                  // X3_PROPRI
					"N",;                  // X3_BROWSE
					" ",;                 // X3_VISUAL
					" ",;                  //X3_CONTEXT
					" ",;                  //X3_OBRIGAT
					" ",;                 //X3_VLDUSER
					" ",;                 //X3_CBOX
					" ",;                 //X3_CBOXSPA
					" ",;                // X3_CBOXENG
					" ",;                //X3_PICTVAR
					" ",;                //X3_WHEN
					" ",;                //X3_INIBRW
					"033",;             //X3_GRPSXG
					" ",;              //X3_FOLDER
					" "})              //X3_PYME
					
AADD(aSx3,{;
					"BZZ"        ,;       //X3_ARQUIVO
					"02"         ,;       //X3_ORDEM
					"BZZ_PERIOD" ,;      //X3_CAMPO
					"C"          ,;      //X3_TIPO
					6           ,;     //X3_TAMANHO
					0           ,;        //X3_DECIMAL
					"Periodo     ",;                   //X3_TITULO
					"Periodo    ",;                    //X3_TITSPA
					"Periodo    ",;                     //X3_TITENG
					"Periodo Reconhec        ",;        //X3_DESCRIC
					"                         ",;         //X3_DESCSPA
					"                         ",;                     //X3_DESCENG
					"@R 9999/99               ",;  //X3_PICTURE
					"                                             ",;  //X3_VALID
					"€€€€€€€€€€€€€€€",;         //X3_USADO
					"             ",;          //X3_RELACAO
					"      ",;               //X3_F3
					00,;                     //X3_NIVEL
					"þภ",;                   //X3_RESERV
					" ",;                   //X3_CHECK
					" ",;                   //X3_TRIGGER
					"S",;                  // X3_PROPRI
					"N",;                  // X3_BROWSE
					" ",;                 // X3_VISUAL
					" ",;                  //X3_CONTEXT
					" ",;                  //X3_OBRIGAT
					" ",;                 //X3_VLDUSER
					" ",;                 //X3_CBOX
					" ",;                 //X3_CBOXSPA
					" ",;                // X3_CBOXENG
					" ",;                //X3_PICTVAR
					" ",;                //X3_WHEN
					" ",;                //X3_INIBRW
					" ",;             //X3_GRPSXG
					" ",;              //X3_FOLDER
					" "})              //X3_PYME

AADD(aSx3,{;
					"BZZ"        ,;       //X3_ARQUIVO
					"03"         ,;       //X3_ORDEM
					"BZZ_UF" ,;      //X3_CAMPO
					"C"          ,;      //X3_TIPO
					2           ,;     //X3_TAMANHO
					0           ,;        //X3_DECIMAL
					"UF     ",;                   //X3_TITULO
					"UF     ",;                    //X3_TITSPA
					"UF    ",;                     //X3_TITENG
					"Unidade Federativa        ",;        //X3_DESCRIC
					"                         ",;         //X3_DESCSPA
					"                         ",;                     //X3_DESCENG
					"@!               ",;  //X3_PICTURE
					"                                             ",;  //X3_VALID
					"€€€€€€€€€€€€€€€",;         //X3_USADO
					"             ",;          //X3_RELACAO
					"12",;               //X3_F3
					00,;                     //X3_NIVEL
					"þภ",;                   //X3_RESERV
					" ",;                   //X3_CHECK
					" ",;                   //X3_TRIGGER
					"S",;                  // X3_PROPRI
					"N",;                  // X3_BROWSE
					" ",;                 // X3_VISUAL
					" ",;                  //X3_CONTEXT
					" ",;                  //X3_OBRIGAT
					" ",;                 //X3_VLDUSER
					" ",;                 //X3_CBOX
					" ",;                 //X3_CBOXSPA
					" ",;                // X3_CBOXENG
					" ",;                //X3_PICTVAR
					" ",;                //X3_WHEN
					" ",;                //X3_INIBRW
					" ",;             //X3_GRPSXG
					" ",;              //X3_FOLDER
					" "})              //X3_PYME

AADD(aSx3,{;
						"BZZ"        ,;       //X3_ARQUIVO
						"04"         ,;       //X3_ORDEM
						"BZZ_ITEM" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						7           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Item Assiste",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"    ",;                     //X3_TITENG
						"Item Assistencial        ",;        //X3_DESCRIC
						"                         ",;         //X3_DESCSPA
						"                         ",;                     //X3_DESCENG
						"@!               ",;  //X3_PICTURE
						"                                             ",;  //X3_VALID
						"€€€€€€€€€€€€€€€",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"      ",;               //X3_F3
						01,;                     //X3_NIVEL
						"þภ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						" ",;                 //X3_CBOX
						" ",;                 //X3_CBOXSPA
						" ",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						" ",;                //X3_WHEN
						" ",;                //X3_INIBRW
						" ",;             //X3_GRPSXG
						" ",;              //X3_FOLDER
						" "})              //X3_PYME

AADD(aSx3,{;
						"BZZ"        ,;       //X3_ARQUIVO
						"05"         ,;       //X3_ORDEM
						"BZZ_EVENTO" ,;      //X3_CAMPO
						"N"          ,;      //X3_TIPO
						11           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Eventos Ocor",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"    ",;                     //X3_TITENG
						"Eventos Ocorridos   ",;        //X3_DESCRIC
						"                         ",;         //X3_DESCSPA
						"                         ",;                     //X3_DESCENG
						"@E 999.999.999",;  //X3_PICTURE
						"                                             ",;  //X3_VALID
						"€€€€€€€€€€€€€€€",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"      ",;               //X3_F3
						00,;                     //X3_NIVEL
						"þภ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						" ",;                 //X3_CBOX
						" ",;                 //X3_CBOXSPA
						" ",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						" ",;                //X3_WHEN
						" ",;                //X3_INIBRW
						" ",;             //X3_GRPSXG
						" ",;              //X3_FOLDER
						" "})              //X3_PYME
						

AADD(aSx3,{;
						"BZZ"        ,;       //X3_ARQUIVO
						"06"         ,;       //X3_ORDEM
						"BZZ_BENEFI" ,;      //X3_CAMPO
						"N"          ,;      //X3_TIPO
						11           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Beneficiario",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"    ",;                     //X3_TITENG
						"Beneficiarios   ",;        //X3_DESCRIC
						"                         ",;         //X3_DESCSPA
						"                         ",;                     //X3_DESCENG
						"@E 999.999.999",;  //X3_PICTURE
						"                                             ",;  //X3_VALID
						"€€€€€€€€€€€€€€€",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"      ",;               //X3_F3
						00,;                     //X3_NIVEL
						"þภ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						" ",;                 //X3_CBOX
						" ",;                 //X3_CBOXSPA
						" ",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						" ",;                //X3_WHEN
						" ",;                //X3_INIBRW
						" ",;             //X3_GRPSXG
						" ",;              //X3_FOLDER
						" "})              //X3_PYME
						

AADD(aSx3,{;
							"BZZ"        ,;       //X3_ARQUIVO
							"07"         ,;       //X3_ORDEM
							"BZZ_TOTAL" ,;      //X3_CAMPO
							"N"          ,;      //X3_TIPO
							16           ,;     //X3_TAMANHO
							2           ,;        //X3_DECIMAL
							"Tot Despesa",;                   //X3_TITULO
							"    ",;                    //X3_TITSPA
							"    ",;                     //X3_TITENG
							"Total Despesas   ",;        //X3_DESCRIC
							"                         ",;         //X3_DESCSPA
							"                         ",;                     //X3_DESCENG
							"@E 99,999,999,999.99",;  //X3_PICTURE
							"                                             ",;  //X3_VALID
							"€€€€€€€€€€€€€€€",;         //X3_USADO
							"             ",;          //X3_RELACAO
							"      ",;               //X3_F3
							00,;                     //X3_NIVEL
							"þภ",;                   //X3_RESERV
							" ",;                   //X3_CHECK
							" ",;                   //X3_TRIGGER
							"S",;                  // X3_PROPRI
							"N",;                  // X3_BROWSE
							" ",;                 // X3_VISUAL
							" ",;                  //X3_CONTEXT
							" ",;                  //X3_OBRIGAT
							" ",;                 //X3_VLDUSER
							" ",;                 //X3_CBOX
							" ",;                 //X3_CBOXSPA
							" ",;                // X3_CBOXENG
							" ",;                //X3_PICTVAR
							" ",;                //X3_WHEN
							" ",;                //X3_INIBRW
							" ",;             //X3_GRPSXG
							" ",;              //X3_FOLDER
							" "})              //X3_PYME

AADD(aSx3,{;
							"BZZ"        ,;       //X3_ARQUIVO
							"08"         ,;       //X3_ORDEM
							"BZZ_GRPGER" ,;      //X3_CAMPO
							"C"          ,;      //X3_TIPO
							4           ,;     //X3_TAMANHO
							0           ,;        //X3_DECIMAL
							"Gr Gerencial",;                   //X3_TITULO
							"    ",;                    //X3_TITSPA
							"    ",;                     //X3_TITENG
							"Grupo Gerencial  ",;        //X3_DESCRIC
							"                         ",;         //X3_DESCSPA
							"                         ",;                     //X3_DESCENG
							"@!",;  //X3_PICTURE
							"                                             ",;  //X3_VALID
							"€€€€€€€€€€€€€€€",;         //X3_USADO
							"             ",;          //X3_RELACAO
							"      ",;               //X3_F3
							00,;                     //X3_NIVEL
							"þภ",;                   //X3_RESERV
							" ",;                   //X3_CHECK
							" ",;                   //X3_TRIGGER
							"S",;                  // X3_PROPRI
							"N",;                  // X3_BROWSE
							" ",;                 // X3_VISUAL
							" ",;                  //X3_CONTEXT
							" ",;                  //X3_OBRIGAT
							" ",;                 //X3_VLDUSER
							" ",;                 //X3_CBOX
							" ",;                 //X3_CBOXSPA
							" ",;                // X3_CBOXENG
							" ",;                //X3_PICTVAR
							" ",;                //X3_WHEN
							" ",;                //X3_INIBRW
							" ",;             //X3_GRPSXG
							" ",;              //X3_FOLDER
							" "})              //X3_PYME
							
AADD(aSx3,{;
						"BZZ"        ,;       //X3_ARQUIVO
						"09"         ,;       //X3_ORDEM
						"BZZ_TIPPLA" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						1           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Tipo Plano",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"    ",;                     //X3_TITENG
						"Tipo Contratacao Plano   ",;        //X3_DESCRIC
						"                         ",;         //X3_DESCSPA
						"                         ",;                     //X3_DESCENG
						"@!",;  //X3_PICTURE
						"                                             ",;  //X3_VALID
						"€€€€€€€€€€€€€€€",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"      ",;               //X3_F3
						00,;                     //X3_NIVEL
						"þภ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						"1=Individual/Familiar;2=Coletivo Empresarial;3=Coletivo Adesao ",;                 //X3_CBOX
						" ",;                 //X3_CBOXSPA
						" ",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						" ",;                //X3_WHEN
						" ",;                //X3_INIBRW
						" ",;             //X3_GRPSXG
						" ",;              //X3_FOLDER
						" "})              //X3_PYME

AADD(aSx3,{;
							"BZZ"        ,;       //X3_ARQUIVO
							"10"         ,;       //X3_ORDEM
							"BZZ_REFERE" ,;      //X3_CAMPO
							"C"          ,;      //X3_TIPO
							6           ,;     //X3_TAMANHO
							0           ,;        //X3_DECIMAL
							"Referencia",;                   //X3_TITULO
							"    ",;                    //X3_TITSPA
							"    ",;                     //X3_TITENG
							"Referencia   ",;        //X3_DESCRIC
							"                         ",;         //X3_DESCSPA
							"                         ",;                     //X3_DESCENG
							"@R 9999/99",;  //X3_PICTURE
							"                                             ",;  //X3_VALID
							"€€€€€€€€€€€€€€€",;         //X3_USADO
							"             ",;          //X3_RELACAO
							"      ",;               //X3_F3
							00,;                     //X3_NIVEL
							"þภ",;                   //X3_RESERV
							" ",;                   //X3_CHECK
							" ",;                   //X3_TRIGGER
							"S",;                  // X3_PROPRI
							"N",;                  // X3_BROWSE
							" ",;                 // X3_VISUAL
							" ",;                  //X3_CONTEXT
							" ",;                  //X3_OBRIGAT
							" ",;                 //X3_VLDUSER
							" ",;                 //X3_CBOX
							" ",;                 //X3_CBOXSPA
							" ",;                // X3_CBOXENG
							" ",;                //X3_PICTVAR
							" ",;                //X3_WHEN
							" ",;                //X3_INIBRW
							" ",;             //X3_GRPSXG
							" ",;              //X3_FOLDER
							" "})              //X3_PYME
							
AADD(aSx3,{;
						"BZZ"        ,;       //X3_ARQUIVO
						"11"         ,;       //X3_ORDEM
						"BZZ_CODSEG" ,;      //X3_CAMPO
						"C"          ,;      //X3_TIPO
						3           ,;     //X3_TAMANHO
						0           ,;        //X3_DECIMAL
						"Segmentacao",;                   //X3_TITULO
						"    ",;                    //X3_TITSPA
						"    ",;                     //X3_TITENG
						"Segmentacao   ",;        //X3_DESCRIC
						"                         ",;         //X3_DESCSPA
						"                         ",;                     //X3_DESCENG
						"" ,;  //X3_PICTURE
						"                                             ",;  //X3_VALID
						"€€€€€€€€€€€€€€€",;         //X3_USADO
						"             ",;          //X3_RELACAO
						"      ",;               //X3_F3
						00,;                     //X3_NIVEL
						"þภ",;                   //X3_RESERV
						" ",;                   //X3_CHECK
						" ",;                   //X3_TRIGGER
						"S",;                  // X3_PROPRI
						"N",;                  // X3_BROWSE
						" ",;                 // X3_VISUAL
						" ",;                  //X3_CONTEXT
						" ",;                  //X3_OBRIGAT
						" ",;                 //X3_VLDUSER
						" ",;                 //X3_CBOX
						" ",;                 //X3_CBOXSPA
						" ",;                // X3_CBOXENG
						" ",;                //X3_PICTVAR
						" ",;                //X3_WHEN
						" ",;                //X3_INIBRW
						" ",;             //X3_GRPSXG
						" ",;              //X3_FOLDER
						" "})              //X3_PYME


aAdd( aSX3, { ;
						'BAQ'																	, ; //X3_ARQUIVO
						Nil																	, ; //X3_ORDEM
						'BAQ_ESPSP2'																, ; //X3_CAMPO
						Nil																		, ; //X3_TIPO
						7																		, ; //X3_TAMANHO
						Nil																		, ; //X3_DECIMAL
						'Clas.SIP '																	, ; //X3_TITULO
						''																	, ; //X3_TITSPA
						''																	, ; //X3_TITENG
						'Classificacao SIP '													, ; //X3_DESCRIC
						''													, ; //X3_DESCSPA
						''													, ; //X3_DESCENG
						'@!'																	, ; //X3_PICTURE
						'vazio().or. ExistCpo("BF0",GetNewPar("MV_PLGRSIP","0001")+M->BAQ_ESPSP2)' , ; //X3_VALID
						Nil				, ; //X3_USADO
						Nil															, ; //X3_RELACAO
						'BF0SIP'  															, ; //X3_F3
						Nil																		, ; //X3_NIVEL
						Nil            														, ; //X3_RESERV
						Nil																		, ;//X3_CHECK
						Nil																		, ; //X3_TRIGGER
						Nil																		, ; //X3_PROPRI
						Nil																		, ; //X3_BROWSE
						Nil																		, ; //X3_VISUAL
						Nil																		, ; //X3_CONTEXT
						Nil																		, ;//X3_OBRIGAT
						Nil																		, ; //X3_VLDUSER
						Nil																		, ; //X3_CBOX
						Nil																		, ; //X3_CBOXSPA
						Nil																		, ; //X3_CBOXENG
						Nil																		, ; //X3_PICTVAR
						Nil																		, ; //X3_WHEN
						Nil																		, ; //X3_INIBRW
						Nil																		, ; //X3_GRPSXG
						Nil																		, ; //X3_FOLDER
						Nil																		} ) //X3_PYME

aAdd( aSX3, { ;
					'BE4'																	, ; //X3_ARQUIVO
					Nil																	, ; //X3_ORDEM
					'BE4_GRPINT'																, ; //X3_CAMPO
					Nil																		, ; //X3_TIPO
					Nil																		, ; //X3_TAMANHO
					Nil																		, ; //X3_DECIMAL
					Nil																	, ; //X3_TITULO
					Nil																	, ; //X3_TITSPA
					Nil																	, ; //X3_TITENG
					Nil													, ; //X3_DESCRIC
					Nil													, ; //X3_DESCSPA
					Nil													, ; //X3_DESCENG
					Nil																	, ; //X3_PICTURE
					'Pertence("12345")'     , ; //X3_VALID
					Nil				, ; //X3_USADO
					Nil															, ; //X3_RELACAO
					Nil  															, ; //X3_F3
					Nil																		, ; //X3_NIVEL
					Nil            														, ; //X3_RESERV
					Nil																		, ;//X3_CHECK
					Nil																		, ; //X3_TRIGGER
					Nil																		, ; //X3_PROPRI
					Nil																		, ; //X3_BROWSE
					Nil																		, ; //X3_VISUAL
					Nil																		, ; //X3_CONTEXT
					Nil																		, ;//X3_OBRIGAT
					Nil																		, ; //X3_VLDUSER
					'1=Internacao Clinica;2=Internacao Cirurgica;3=Internacao Obstetrica;4=Internacao Pediatrica;5=Internacao Psiquiatrica', ; //X3_CBOX
					Nil																		, ; //X3_CBOXSPA
					Nil																		, ; //X3_CBOXENG
					Nil																		, ; //X3_PICTVAR
					Nil																		, ; //X3_WHEN
					Nil																		, ; //X3_INIBRW
					Nil																		, ; //X3_GRPSXG
					Nil																		, ; //X3_FOLDER
					Nil																		} ) //X3_PYME

SX3->(DbSetOrder(1))
SX3->(MsSeek("BE4"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BE4"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
EndIf

aAdd( aSX3, { ;
					'BE4'																	, ; //X3_ARQUIVO
					cOrdem																	, ; //X3_ORDEM
					'BE4_NASSIP'																, ; //X3_CAMPO
					'C'																		, ; //X3_TIPO
					6																		, ; //X3_TAMANHO
					0																		, ; //X3_DECIMAL
					'Ref.SIP NV '																	, ; //X3_TITULO
					''																	, ; //X3_TITSPA
					''																	, ; //X3_TITENG
					'Referencia SIP Nascido Vivo '													, ; //X3_DESCRIC
					''													, ; //X3_DESCSPA
					''													, ; //X3_DESCENG
					'@!'																	, ; //X3_PICTURE
					'' , ; //X3_VALID
					'€€€€€€€€€€€€€€' 				, ; //X3_USADO
					' '															, ; //X3_RELACAO
					''  															, ; //X3_F3
					0																		, ; //X3_NIVEL
					'þA'            														, ; //X3_RESERV
					' '																		, ;//X3_CHECK
					' '																		, ; //X3_TRIGGER
					'S'																		, ; //X3_PROPRI
					'N'																		, ; //X3_BROWSE
					'V'																		, ; //X3_VISUAL
					'R'																		, ; //X3_CONTEXT
					''																		, ;//X3_OBRIGAT
					''																		, ; //X3_VLDUSER
					''																		, ; //X3_CBOX
					''																		, ; //X3_CBOXSPA
					''																		, ; //X3_CBOXENG
					''																		, ; //X3_PICTVAR
					''																		, ; //X3_WHEN
					''																		, ; //X3_INIBRW
					''																		, ; //X3_GRPSXG
					''																		, ; //X3_FOLDER
					''																		} ) //X3_PYME
					

SX3->(DbSetOrder(1))
SX3->(MsSeek("BD7"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BD7"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
EndIf

aAdd( aSX3, { ;
					'BD7'																	, ; //X3_ARQUIVO
					cOrdem																	, ; //X3_ORDEM
					'BD7_RECSIP'																, ; //X3_CAMPO
					'C'																		, ; //X3_TIPO
					6																		, ; //X3_TAMANHO
					0																		, ; //X3_DECIMAL
					'Refer. SIP '																	, ; //X3_TITULO
					''																	, ; //X3_TITSPA
					''																	, ; //X3_TITENG
					'Referencia SIP '													, ; //X3_DESCRIC
					''													, ; //X3_DESCSPA
					''													, ; //X3_DESCENG
					'@!'																	, ; //X3_PICTURE
					'' , ; //X3_VALID
					'€€€€€€€€€€€€€€' 				, ; //X3_USADO
					' '															, ; //X3_RELACAO
					''  															, ; //X3_F3
					0																		, ; //X3_NIVEL
					'þA'            														, ; //X3_RESERV
					' '																		, ;//X3_CHECK
					' '																		, ; //X3_TRIGGER
					'S'																		, ; //X3_PROPRI
					'N'																		, ; //X3_BROWSE
					'A'																		, ; //X3_VISUAL
					'R'																		, ; //X3_CONTEXT
					''																		, ;//X3_OBRIGAT
					''																		, ; //X3_VLDUSER
					''																		, ; //X3_CBOX
					''																		, ; //X3_CBOXSPA
					''																		, ; //X3_CBOXENG
					''																		, ; //X3_PICTVAR
					''																		, ; //X3_WHEN
					''																		, ; //X3_INIBRW
					''																		, ; //X3_GRPSXG
					''																		, ; //X3_FOLDER
					''																		} ) //X3_PYME

SX3->(DbSetOrder(1))
SX3->(MsSeek("BA9"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BA9"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
EndIf

//tabelas CID
aAdd( aSX3, { ;
							'BA9'																	, ; //X3_ARQUIVO
							cOrdem																	, ; //X3_ORDEM
							'BA9_CLASIP'															, ; //X3_CAMPO
							'C'																		, ; //X3_TIPO
							7																		, ; //X3_TAMANHO
							0																		, ; //X3_DECIMAL
							'Clas.SIP '															, ; //X3_TITULO
							''															, ; //X3_TITSPA
							''															, ; //X3_TITENG
							'Classificacao SIP'														, ; //X3_DESCRIC
							''														, ; //X3_DESCSPA
							''														, ; //X3_DESCENG
							'@!'																	, ; //X3_PICTURE
							'vazio().or. ExistCpo("BF0",GetNewPar("MV_PLGRSIP","0001")+M->BA9_CLASIP)'	, ; //X3_VALID
							'€€€€€€€€€€€€€€' 					, ; //X3_USADO
							''																		, ; //X3_RELACAO
							'BF0SIP'																		, ; //X3_F3
							1																		, ; //X3_NIVEL
							'þA'														, ; //X3_RESERV
							''																		, ;//X3_CHECK
							''																		, ;//X3_TRIGGER
							'S'																		, ; //X3_PROPRI
							''																		, ; //X3_BROWSE
							''																		, ; //X3_VISUAL
							''																		, ; //X3_CONTEXT
							''																		, ; //X3_OBRIGAT
							''														, ; //X3_VLDUSER
							''												, ; //X3_CBOX
							''												, ; //X3_CBOXSPA
							''												, ; //X3_CBOXENG
							''																		, ; //X3_PICTVAR
							''																		, ; //X3_WHEN
							''																		, ; //X3_INIBRW
							''																		, ; //X3_GRPSXG
							''																		, ; //X3_FOLDER
							''																		} ) //X3_PYME
SX3->(DbSetOrder(1))
SX3->(MsSeek("BGQ"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BGQ"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
EndIf

//tabelas CID
aAdd( aSX3, { ;
							'BGQ'																	, ; //X3_ARQUIVO
							cOrdem																	, ; //X3_ORDEM
							'BGQ_CLASIP'															, ; //X3_CAMPO
							'C'																		, ; //X3_TIPO
							7																		, ; //X3_TAMANHO
							0																		, ; //X3_DECIMAL
							'Clas.SIP '															, ; //X3_TITULO
							''															, ; //X3_TITSPA
							''															, ; //X3_TITENG
							'Classificacao SIP'														, ; //X3_DESCRIC
							''														, ; //X3_DESCSPA
							''														, ; //X3_DESCENG
							'@!'																	, ; //X3_PICTURE
							'vazio().or. ExistCpo("BF0",GetNewPar("MV_PLGRSIP","0001")+M->BGQ_CLASIP)'	, ; //X3_VALID
							'€€€€€€€€€€€€€€' 					, ; //X3_USADO
							''																		, ; //X3_RELACAO
							'BF0SIP'																		, ; //X3_F3
							1																		, ; //X3_NIVEL
							'þA'														, ; //X3_RESERV
							''																		, ;//X3_CHECK
							''																		, ;//X3_TRIGGER
							'S'																		, ; //X3_PROPRI
							''																		, ; //X3_BROWSE
							''																		, ; //X3_VISUAL
							''																		, ; //X3_CONTEXT
							''																		, ; //X3_OBRIGAT
							''														, ; //X3_VLDUSER
							''												, ; //X3_CBOX
							''												, ; //X3_CBOXSPA
							''												, ; //X3_CBOXENG
							''																		, ; //X3_PICTVAR
							''																		, ; //X3_WHEN
							''																		, ; //X3_INIBRW
							''																		, ; //X3_GRPSXG
							''																		, ; //X3_FOLDER
							''																		} ) //X3_PYME
cOrdem := Soma1(SX3->X3_ORDEM,2)
aAdd( aSX3, { ;
								'BGQ'																	, ; //X3_ARQUIVO
								cOrdem																	, ; //X3_ORDEM
								'BGQ_RECSIP'															, ; //X3_CAMPO
								'C'																		, ; //X3_TIPO
								6																		, ; //X3_TAMANHO
								0																		, ; //X3_DECIMAL
								'Rec. SIP '															, ; //X3_TITULO
								''															, ; //X3_TITSPA
								''															, ; //X3_TITENG
								'Reconhecimento SIP'														, ; //X3_DESCRIC
								''														, ; //X3_DESCSPA
								''														, ; //X3_DESCENG
								'@!'																	, ; //X3_PICTURE
								''	, ; //X3_VALID
								'€€€€€€€€€€€€€€' 					, ; //X3_USADO
								''																		, ; //X3_RELACAO
								''																		, ; //X3_F3
								1																		, ; //X3_NIVEL
								'þA'														, ; //X3_RESERV
								''																		, ;//X3_CHECK
								''																		, ;//X3_TRIGGER
								'S'																		, ; //X3_PROPRI
								''																		, ; //X3_BROWSE
								''																		, ; //X3_VISUAL
								''																		, ; //X3_CONTEXT
								''																		, ; //X3_OBRIGAT
								''														, ; //X3_VLDUSER
								''												, ; //X3_CBOX
								''												, ; //X3_CBOXSPA
								''												, ; //X3_CBOXENG
								''																		, ; //X3_PICTVAR
								''																		, ; //X3_WHEN
								''																		, ; //X3_INIBRW
								''																		, ; //X3_GRPSXG
								''																		, ; //X3_FOLDER
								''																		} ) //X3_PYME
cOrdem := Soma1(SX3->X3_ORDEM,2)
aAdd( aSX3, { ;
								'BGQ'																	, ; //X3_ARQUIVO
								cOrdem																	, ; //X3_ORDEM
								'BGQ_TIPPLA'															, ; //X3_CAMPO
								'C'																		, ; //X3_TIPO
								1																		, ; //X3_TAMANHO
								0																		, ; //X3_DECIMAL
								'Tp Plano SIP '															, ; //X3_TITULO
								''															, ; //X3_TITSPA
								''															, ; //X3_TITENG
								'Tipo Plano SIP'														, ; //X3_DESCRIC
								''														, ; //X3_DESCSPA
								''														, ; //X3_DESCENG
								'@!'																	, ; //X3_PICTURE
								''	, ; //X3_VALID
								'€€€€€€€€€€€€€€' 					, ; //X3_USADO
								''																		, ; //X3_RELACAO
								''																		, ; //X3_F3
								1																		, ; //X3_NIVEL
								'þA'														, ; //X3_RESERV
								''																		, ;//X3_CHECK
								''																		, ;//X3_TRIGGER
								'S'																		, ; //X3_PROPRI
								''																		, ; //X3_BROWSE
								''																		, ; //X3_VISUAL
								''																		, ; //X3_CONTEXT
								''																		, ; //X3_OBRIGAT
								''														, ; //X3_VLDUSER
								'1=Individual;2=Coletivo Empresarial;3=Coletivo Adesao'	, ; //X3_CBOX
								''												, ; //X3_CBOXSPA
								''												, ; //X3_CBOXENG
								''																		, ; //X3_PICTVAR
								''																		, ; //X3_WHEN
								''																		, ; //X3_INIBRW
								''																		, ; //X3_GRPSXG
								''																		, ; //X3_FOLDER
								''																		} ) //X3_PYME
cOrdem := Soma1(SX3->X3_ORDEM,2)
aAdd( aSX3, { ;
						'BGQ'																	, ; //X3_ARQUIVO
						cOrdem																	, ; //X3_ORDEM
						'BGQ_CODSEG'															, ; //X3_CAMPO
						'C'																		, ; //X3_TIPO
						3																		, ; //X3_TAMANHO
						0																		, ; //X3_DECIMAL
						'Segmentacao '															, ; //X3_TITULO
						''															, ; //X3_TITSPA
						''															, ; //X3_TITENG
						'Segmentacao'														, ; //X3_DESCRIC
						''														, ; //X3_DESCSPA
						''														, ; //X3_DESCENG
						'@!'																	, ; //X3_PICTURE
						'PlsZero() .And. ExistCpo("BI6",M->BGQ_CODSEG,1)'	, ; //X3_VALID
						'€€€€€€€€€€€€€€' 					, ; //X3_USADO
						''																		, ; //X3_RELACAO
						'B52PLS'																		, ; //X3_F3
						1																		, ; //X3_NIVEL
						'þA'														, ; //X3_RESERV
						''																		, ;//X3_CHECK
						''																		, ;//X3_TRIGGER
						'S'																		, ; //X3_PROPRI
						''																		, ; //X3_BROWSE
						''																		, ; //X3_VISUAL
						''																		, ; //X3_CONTEXT
						''																		, ; //X3_OBRIGAT
						''														, ; //X3_VLDUSER
						''												, ; //X3_CBOX
						''												, ; //X3_CBOXSPA
						''												, ; //X3_CBOXENG
						''																		, ; //X3_PICTVAR
						''																		, ; //X3_WHEN
						''																		, ; //X3_INIBRW
						''																		, ; //X3_GRPSXG
						''																		, ; //X3_FOLDER
						''																		} ) //X3_PYME
						
SX3->(DbSetOrder(1))
SX3->(MsSeek("BF0"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BF0"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
EndIf

//tabelas Natureza SIP
aAdd( aSX3, { ;
							'BF0'																	, ; //X3_ARQUIVO
							cOrdem																	, ; //X3_ORDEM
							'BF0_IDADE1'															, ; //X3_CAMPO
							'N'																		, ; //X3_TIPO
							3																		, ; //X3_TAMANHO
							0																		, ; //X3_DECIMAL
							'Idade de     '															, ; //X3_TITULO
							''															, ; //X3_TITSPA
							''															, ; //X3_TITENG
							'Idade de    '														, ; //X3_DESCRIC
							''														, ; //X3_DESCSPA
							''														, ; //X3_DESCENG
							'999'																	, ; //X3_PICTURE
							' '	, ; //X3_VALID
							'€€€€€€€€€€€€€€' 					, ; //X3_USADO
							''																		, ; //X3_RELACAO
							''																		, ; //X3_F3
							0																		, ; //X3_NIVEL
							'þภ'														, ; //X3_RESERV
							''																		, ;//X3_CHECK
							''																		, ;//X3_TRIGGER
							'S'																		, ; //X3_PROPRI
							''																		, ; //X3_BROWSE
							''																		, ; //X3_VISUAL
							''																		, ; //X3_CONTEXT
							''																		, ; //X3_OBRIGAT
							''														, ; //X3_VLDUSER
							''												, ; //X3_CBOX
							''												, ; //X3_CBOXSPA
							''												, ; //X3_CBOXENG
							''																		, ; //X3_PICTVAR
							''																		, ; //X3_WHEN
							''																		, ; //X3_INIBRW
							''																		, ; //X3_GRPSXG
							''																		, ; //X3_FOLDER
							''																		} ) //X3_PYME
cOrdem := Soma1(SX3->X3_ORDEM,2)
aAdd( aSX3, { ;
				'BF0'																	, ; //X3_ARQUIVO
				cOrdem																	, ; //X3_ORDEM
				'BF0_IDADE2'															, ; //X3_CAMPO
				'N'																		, ; //X3_TIPO
				3																		, ; //X3_TAMANHO
				0																		, ; //X3_DECIMAL
				'Idade ate     '															, ; //X3_TITULO
				''															, ; //X3_TITSPA
				''															, ; //X3_TITENG
				'Idade ate    '														, ; //X3_DESCRIC
				''														, ; //X3_DESCSPA
				''														, ; //X3_DESCENG
				'999'																	, ; //X3_PICTURE
				' '	, ; //X3_VALID
				'€€€€€€€€€€€€€€' 					, ; //X3_USADO
				''																		, ; //X3_RELACAO
				''																		, ; //X3_F3
				0																		, ; //X3_NIVEL
				'þภ'														, ; //X3_RESERV
				''																		, ;//X3_CHECK
				''																		, ;//X3_TRIGGER
				'S'																		, ; //X3_PROPRI
				''																		, ; //X3_BROWSE
				''																		, ; //X3_VISUAL
				''																		, ; //X3_CONTEXT
				''																		, ; //X3_OBRIGAT
				''														, ; //X3_VLDUSER
				''												, ; //X3_CBOX
				''												, ; //X3_CBOXSPA
				''												, ; //X3_CBOXENG
				''																		, ; //X3_PICTVAR
				''																		, ; //X3_WHEN
				''																		, ; //X3_INIBRW
				''																		, ; //X3_GRPSXG
				''																		, ; //X3_FOLDER
				''																		} ) //X3_PYME
				
cOrdem := Soma1(SX3->X3_ORDEM,2)
aAdd( aSX3, { ;
								'BF0'																	, ; //X3_ARQUIVO
								cOrdem																	, ; //X3_ORDEM
								'BF0_SEXO'															, ; //X3_CAMPO
								'C'																		, ; //X3_TIPO
								1																		, ; //X3_TAMANHO
								0																		, ; //X3_DECIMAL
								'Sexo             '															, ; //X3_TITULO
								''															, ; //X3_TITSPA
								''															, ; //X3_TITENG
								'Sexo            '														, ; //X3_DESCRIC
								''														, ; //X3_DESCSPA
								''														, ; //X3_DESCENG
								'@!'																	, ; //X3_PICTURE
								"Pertence('12') "	, ; //X3_VALID
								'€€€€€€€€€€€€€€' 					, ; //X3_USADO
								''																		, ; //X3_RELACAO
								''																		, ; //X3_F3
								1																		, ; //X3_NIVEL
								'þA'														, ; //X3_RESERV
								''																		, ;//X3_CHECK
								''																		, ;//X3_TRIGGER
								'S'																		, ; //X3_PROPRI
								''																		, ; //X3_BROWSE
								''																		, ; //X3_VISUAL
								''																		, ; //X3_CONTEXT
								''																		, ; //X3_OBRIGAT
								''														, ; //X3_VLDUSER
								'1=Masculino;2=Feminino '												, ; //X3_CBOX
								''												, ; //X3_CBOXSPA
								''												, ; //X3_CBOXENG
								''																		, ; //X3_PICTVAR
								''																		, ; //X3_WHEN
								''																		, ; //X3_INIBRW
								''																		, ; //X3_GRPSXG
								''																		, ; //X3_FOLDER
								''																		} ) //X3_PYME
cOrdem := Soma1(SX3->X3_ORDEM,2)
aAdd( aSX3, { ;
								'BF0'																	, ; //X3_ARQUIVO
								cOrdem																	, ; //X3_ORDEM
								'BF0_BENEF'															, ; //X3_CAMPO
								'C'																		, ; //X3_TIPO
								1																		, ; //X3_TAMANHO
								0																		, ; //X3_DECIMAL
								'Tot. Benefic'															, ; //X3_TITULO
								''															, ; //X3_TITSPA
								''															, ; //X3_TITENG
								'Tot. Benefic'														, ; //X3_DESCRIC
								''														, ; //X3_DESCSPA
								''														, ; //X3_DESCENG
								'@!'																	, ; //X3_PICTURE
								"Pertence('01') "	, ; //X3_VALID
								'€€€€€€€€€€€€€€' 					, ; //X3_USADO
								''																		, ; //X3_RELACAO
								''																		, ; //X3_F3
								1																		, ; //X3_NIVEL
								'þA'														, ; //X3_RESERV
								''																		, ;//X3_CHECK
								''																		, ;//X3_TRIGGER
								'S'																		, ; //X3_PROPRI
								''																		, ; //X3_BROWSE
								''																		, ; //X3_VISUAL
								''																		, ; //X3_CONTEXT
								''																		, ; //X3_OBRIGAT
								''														, ; //X3_VLDUSER
								'0=Nao;1=Sim     '									, ; //X3_CBOX
								''												, ; //X3_CBOXSPA
								''												, ; //X3_CBOXENG
								''																		, ; //X3_PICTVAR
								''																		, ; //X3_WHEN
								''																		, ; //X3_INIBRW
								''																		, ; //X3_GRPSXG
								''																		, ; //X3_FOLDER
								''																		} ) //X3_PYME
cOrdem := Soma1(SX3->X3_ORDEM,2)

SX3->(DbSetOrder(1))
SX3->(MsSeek("BCE"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BCE"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
EndIf

//tabelas Natureza SIP
aAdd( aSX3, { ;
			'BCE'																	, ; //X3_ARQUIVO
			cOrdem																	, ; //X3_ORDEM
			'BCE_RECSIP'															, ; //X3_CAMPO
			'C'																		, ; //X3_TIPO
			6																		, ; //X3_TAMANHO
			0																		, ; //X3_DECIMAL
			'Rec. SIP     '															, ; //X3_TITULO
			''															, ; //X3_TITSPA
			''															, ; //X3_TITENG
			'Reconhecimento SIP     '														, ; //X3_DESCRIC
			''														, ; //X3_DESCSPA
			''														, ; //X3_DESCENG
			''																	, ; //X3_PICTURE
			' '	, ; //X3_VALID
			'€€€€€€€€€€€€€€' 					, ; //X3_USADO
			''																		, ; //X3_RELACAO
			''																		, ; //X3_F3
			1																		, ; //X3_NIVEL
			'þA'														, ; //X3_RESERV
			''																		, ;//X3_CHECK
			''																		, ;//X3_TRIGGER
			'S'																		, ; //X3_PROPRI
			''																		, ; //X3_BROWSE
			''																		, ; //X3_VISUAL
			''																		, ; //X3_CONTEXT
			''																		, ; //X3_OBRIGAT
			''														, ; //X3_VLDUSER
			''												, ; //X3_CBOX
			''												, ; //X3_CBOXSPA
			''												, ; //X3_CBOXENG
			''																		, ; //X3_PICTVAR
			''																		, ; //X3_WHEN
			''																		, ; //X3_INIBRW
			''																		, ; //X3_GRPSXG
			''																		, ; //X3_FOLDER
			''																		} ) //X3_PYME
cOrdem := Soma1(SX3->X3_ORDEM,2)

aAdd( aSX3, { ;
					'BCE'																	, ; //X3_ARQUIVO
					cOrdem																	, ; //X3_ORDEM
					'BCE_CLASIP'															, ; //X3_CAMPO
					'C'																		, ; //X3_TIPO
					7																		, ; //X3_TAMANHO
					0																		, ; //X3_DECIMAL
					'Clas.SIP '															, ; //X3_TITULO
					''															, ; //X3_TITSPA
					''															, ; //X3_TITENG
					'Classificacao SIP'														, ; //X3_DESCRIC
					''														, ; //X3_DESCSPA
					''														, ; //X3_DESCENG
					'@!'																	, ; //X3_PICTURE
					'vazio().or. ExistCpo("BF0",GetNewPar("MV_PLGRSIP","0001")+M->BCE_CLASIP)'	, ; //X3_VALID
					'€€€€€€€€€€€€€€' 					, ; //X3_USADO
					''																		, ; //X3_RELACAO
					'BF0SIP'																		, ; //X3_F3
					1																		, ; //X3_NIVEL
					'þA'														, ; //X3_RESERV
					''																		, ;//X3_CHECK
					''																		, ;//X3_TRIGGER
					'S'																		, ; //X3_PROPRI
					''																		, ; //X3_BROWSE
					''																		, ; //X3_VISUAL
					''																		, ; //X3_CONTEXT
					''																		, ; //X3_OBRIGAT
					''														, ; //X3_VLDUSER
					''												, ; //X3_CBOX
					''												, ; //X3_CBOXSPA
					''												, ; //X3_CBOXENG
					''																		, ; //X3_PICTVAR
					''																		, ; //X3_WHEN
					''																		, ; //X3_INIBRW
					''																		, ; //X3_GRPSXG
					''																		, ; //X3_FOLDER
					''																		} ) //X3_PYME

cOrdem := Soma1(SX3->X3_ORDEM,2)
aAdd( aSX3, { ;
				'BCE'																	, ; //X3_ARQUIVO
				cOrdem																	, ; //X3_ORDEM
				'BCE_TIPPLA'															, ; //X3_CAMPO
				'C'																		, ; //X3_TIPO
				1																		, ; //X3_TAMANHO
				0																		, ; //X3_DECIMAL
				'Tipo Plano '															, ; //X3_TITULO
				''															, ; //X3_TITSPA
				''															, ; //X3_TITENG
				'Tipo Plano'														, ; //X3_DESCRIC
				''														, ; //X3_DESCSPA
				''														, ; //X3_DESCENG
				'@!'																	, ; //X3_PICTURE
				''	, ; //X3_VALID
				'€€€€€€€€€€€€€€' 					, ; //X3_USADO
				''																		, ; //X3_RELACAO
				''																		, ; //X3_F3
				1																		, ; //X3_NIVEL
				'þA'														, ; //X3_RESERV
				''																		, ;//X3_CHECK
				''																		, ;//X3_TRIGGER
				'S'																		, ; //X3_PROPRI
				''																		, ; //X3_BROWSE
				''																		, ; //X3_VISUAL
				''																		, ; //X3_CONTEXT
				''																		, ; //X3_OBRIGAT
				''														, ; //X3_VLDUSER
				'1=Individual;2=Coletivo Empresarial;3=Coletivo Adesao'	, ; //X3_CBOX
				''												, ; //X3_CBOXSPA
				''												, ; //X3_CBOXENG
				''																		, ; //X3_PICTVAR
				''																		, ; //X3_WHEN
				''																		, ; //X3_INIBRW
				''																		, ; //X3_GRPSXG
				''																		, ; //X3_FOLDER
				''																		} ) //X3_PYME
cOrdem := Soma1(SX3->X3_ORDEM,2)
aAdd( aSX3, { ;
					'BCE'																	, ; //X3_ARQUIVO
					cOrdem																	, ; //X3_ORDEM
					'BCE_CODSEG'															, ; //X3_CAMPO
					'C'																		, ; //X3_TIPO
					3																		, ; //X3_TAMANHO
					0																		, ; //X3_DECIMAL
					'Segmentacao '															, ; //X3_TITULO
					''															, ; //X3_TITSPA
					''															, ; //X3_TITENG
					'Segmentacao'														, ; //X3_DESCRIC
					''														, ; //X3_DESCSPA
					''														, ; //X3_DESCENG
					'@!'																	, ; //X3_PICTURE
					'PlsZero() .And. ExistCpo("BI6",M->BCE_CODSEG,1)'	, ; //X3_VALID
					'€€€€€€€€€€€€€€' 					, ; //X3_USADO
					''																		, ; //X3_RELACAO
					'B52PLS'																		, ; //X3_F3
					1																		, ; //X3_NIVEL
					'þA'														, ; //X3_RESERV
					''																		, ;//X3_CHECK
					''																		, ;//X3_TRIGGER
					'S'																		, ; //X3_PROPRI
					''																		, ; //X3_BROWSE
					''																		, ; //X3_VISUAL
					''																		, ; //X3_CONTEXT
					''																		, ; //X3_OBRIGAT
					''														, ; //X3_VLDUSER
					''												, ; //X3_CBOX
					''												, ; //X3_CBOXSPA
					''												, ; //X3_CBOXENG
					''																		, ; //X3_PICTVAR
					''																		, ; //X3_WHEN
					''																		, ; //X3_INIBRW
					''																		, ; //X3_GRPSXG
					''																		, ; //X3_FOLDER
					''																		} ) //X3_PYME
					

SX3->(DbSetOrder(1))
SX3->(MsSeek("BI6"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BI6"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
EndIf

//Criacao dos campos necessarios
aAdd( aSX3,		{ ;
				'BI6'													, ; //X3_ARQUIVO
				cOrdem												, ; //X3_ORDEM
				'BI6_SEGSIP'										, ; //X3_CAMPO
				'C'													, ; //X3_TIPO
				1														, ; //X3_TAMANHO
				0														, ; //X3_DECIMAL
				'Seg.SIP'											, ; //X3_TITULO
				''														, ; //X3_TITSPA
				''														, ; //X3_TITENG
				'Segmentacao SIP'									, ; //X3_DESCRIC
				''														, ; //X3_DESCSPA
				''														, ; //X3_DESCENG
				'@!'													, ; //X3_PICTURE
				''														, ; //X3_VALID
				'€€€€€€€€€€€€€€'									, ; //X3_USADO
				''														, ; //X3_RELACAO
				''														, ; //X3_F3
				1														, ; //X3_NIVEL
				'þA'													, ; //X3_RESERV
				''														, ;//X3_CHECK
				''														, ;//X3_TRIGGER
				'S'														, ; //X3_PROPRI
				''														, ; //X3_BROWSE
				''														, ; //X3_VISUAL
				''														, ; //X3_CONTEXT
				''														, ; //X3_OBRIGAT
				''														, ; //X3_VLDUSER
				'1=Hospitalar;2=Hospitalar Obstetricia;3=Outros', ; //X3_CBOX
				''														, ; //X3_CBOXSPA
				''														, ; //X3_CBOXENG
				''														, ; //X3_PICTVAR
				''														, ; //X3_WHEN
				''														, ; //X3_INIBRW
				''														, ; //X3_GRPSXG
				''														, ; //X3_FOLDER
				''														} ) //X3_PYME
				

//tabelas Natureza SIP

//B44 E B45
aAdd( aSX3, { ;
					'B44'																	, ; //X3_ARQUIVO
					Nil																	, ; //X3_ORDEM
					'B44_CODPEG'															, ; //X3_CAMPO
					'C'																		, ; //X3_TIPO
					8																	, ; //X3_TAMANHO
					Nil																		, ; //X3_DECIMAL
					Nil															, ; //X3_TITULO
					Nil															, ; //X3_TITSPA
					Nil															, ; //X3_TITENG
					Nil														, ; //X3_DESCRIC
					Nil														, ; //X3_DESCSPA
					nil													, ; //X3_DESCENG
					Nil 																	, ; //X3_PICTURE
					Nil	, ; //X3_VALID
					Nil					, ; //X3_USADO
					Nil																		, ; //X3_RELACAO
					Nil																		, ; //X3_F3
					Nil																		, ; //X3_NIVEL
					Nil														, ; //X3_RESERV
					Nil																		, ;//X3_CHECK
					Nil																		, ;//X3_TRIGGER
					Nil																		, ; //X3_PROPRI
					Nil																		, ; //X3_BROWSE
					Nil																		, ; //X3_VISUAL
					Nil																		, ; //X3_CONTEXT
					Nil																		, ; //X3_OBRIGAT
					Nil														, ; //X3_VLDUSER
					Nil												, ; //X3_CBOX
					Nil												, ; //X3_CBOXSPA
					Nil												, ; //X3_CBOXENG
					Nil																		, ; //X3_PICTVAR
					Nil																		, ; //X3_WHEN
					Nil																		, ; //X3_INIBRW
					Nil																		, ; //X3_GRPSXG
					Nil																		, ; //X3_FOLDER
					Nil																		} ) //X3_PYME
					
aAdd( aSX3, { ;
					'B45'																	, ; //X3_ARQUIVO
					Nil																	, ; //X3_ORDEM
					'B45_CODPEG'															, ; //X3_CAMPO
					'C'																		, ; //X3_TIPO
					8																	, ; //X3_TAMANHO
					Nil																		, ; //X3_DECIMAL
					Nil															, ; //X3_TITULO
					Nil															, ; //X3_TITSPA
					Nil															, ; //X3_TITENG
					Nil														, ; //X3_DESCRIC
					Nil														, ; //X3_DESCSPA
					nil													, ; //X3_DESCENG
					Nil 																	, ; //X3_PICTURE
					Nil	, ; //X3_VALID
					Nil					, ; //X3_USADO
					Nil																		, ; //X3_RELACAO
					Nil																		, ; //X3_F3
					Nil																		, ; //X3_NIVEL
					Nil														, ; //X3_RESERV
					Nil																		, ;//X3_CHECK
					Nil																		, ;//X3_TRIGGER
					Nil																		, ; //X3_PROPRI
					Nil																		, ; //X3_BROWSE
					Nil																		, ; //X3_VISUAL
					Nil																		, ; //X3_CONTEXT
					Nil																		, ; //X3_OBRIGAT
					Nil														, ; //X3_VLDUSER
					Nil												, ; //X3_CBOX
					Nil												, ; //X3_CBOXSPA
					Nil												, ; //X3_CBOXENG
					Nil																		, ; //X3_PICTVAR
					Nil																		, ; //X3_WHEN
					Nil																		, ; //X3_INIBRW
					Nil																		, ; //X3_GRPSXG
					Nil																		, ; //X3_FOLDER
					Nil																		} ) //X3_PYME
					
					

SX3->(DbSetOrder(1))
SX3->(MsSeek("BII"+"ZZ",.T.))
SX3->(DbSkip(-1))

If SX3->(!Eof()) .And. SX3->X3_ARQUIVO == "BII"
	cOrdem := Soma1(SX3->X3_ORDEM,2)
EndIf

aAdd( aSX3, { ;
						'BII'																	, ; //X3_ARQUIVO
						cOrdem																	, ; //X3_ORDEM
						'BII_TIPPLA'															, ; //X3_CAMPO
						'C'																		, ; //X3_TIPO
						1																		, ; //X3_TAMANHO
						0																		, ; //X3_DECIMAL
						'Tp Plano'															, ; //X3_TITULO
						''															, ; //X3_TITSPA
						''															, ; //X3_TITENG
						'Tipo Plano SIP'														, ; //X3_DESCRIC
						''														, ; //X3_DESCSPA
						''														, ; //X3_DESCENG
						'@!'																	, ; //X3_PICTURE
						''	, ; //X3_VALID
						'€€€€€€€€€€€€€€' 					, ; //X3_USADO
						''																		, ; //X3_RELACAO
						''																		, ; //X3_F3
						1																		, ; //X3_NIVEL
						'þA'														, ; //X3_RESERV
						''																		, ;//X3_CHECK
						''																		, ;//X3_TRIGGER
						'S'																		, ; //X3_PROPRI
						''																		, ; //X3_BROWSE
						''																		, ; //X3_VISUAL
						''																		, ; //X3_CONTEXT
						''																		, ; //X3_OBRIGAT
						''														, ; //X3_VLDUSER
						'1=Individual/familiar;2=Coletivo Empresarial;3=Coletivo Adesao'	, ; //X3_CBOX
						''												, ; //X3_CBOXSPA
						''												, ; //X3_CBOXENG
						''																		, ; //X3_PICTVAR
						''																		, ; //X3_WHEN
						''																		, ; //X3_INIBRW
						''																		, ; //X3_GRPSXG
						''																		, ; //X3_FOLDER
						''																		} ) //X3_PYME
						

//
// Atualizando dicionแrio
//
//aSort( aSX3,,, { |x,y| x[1]+x[2]+x[3] < y[1]+y[2]+y[3] } )

//oProcess:SetRegua2( Len( aSX3 ) )

dbSelectArea( 'SX3' )
dbSetOrder( 2 )
cAliasAtu := ''

For nI := 1 To Len( aSX3 )
	
	SX3->( dbSetOrder( 2 ) )
	
	If !SX3->( dbSeek( PadR( aSX3[nI][3], nTamSeek ) ) )
		
		If !( aSX3[nI][1] $ cAlias )
			cAlias += aSX3[nI][1] + '/'
			aAdd( aArqUpd, aSX3[nI][1] )
		EndIf
		
		//
		// Busca ultima ocorrencia do alias
		//
		If ( aSX3[nI][1] <> cAliasAtu )
			cSeqAtu   := '00'
			cAliasAtu := aSX3[nI][1]
			
			dbSetOrder( 1 )
			SX3->( dbSeek( cAliasAtu + 'ZZ', .T. ) )
			dbSkip( -1 )
			
			If ( SX3->X3_ARQUIVO == cAliasAtu )
				cSeqAtu := X3_ORDEM
			EndIf
		EndIf
		
		cSeqAtu := Soma1( cSeqAtu )
		
		RecLock( 'SX3', .T. )
		For nJ := 1 To Len( aSX3[nI] )
			If     nJ == 2    // Ordem
				FieldPut( FieldPos( aEstrut[nJ] ), cSeqAtu )
				
			ElseIf FieldPos( aEstrut[nJ] ) > 0
				FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
				
			EndIf
		Next nJ
		dbCommit()
		MsUnLock()
		
		cTexto += 'Criado o campo ' + aSX3[nI][3] + CRLF
		
	Else
		
		//
		// Verifica todos os campos
		//
		For nJ := 1 To Len( aSX3[nI] )
			
			//
			// Se o campo estiver diferente da estrutura
			//
			If aEstrut[nJ] == SX3->( FieldName( nJ ) ) .AND. ;
				PadR( StrTran( AllToChar( SX3->( FieldGet( nJ ) ) ), ' ', '' ), 250 ) <> ;
				PadR( StrTran( AllToChar( aSX3[nI][nJ] )           , ' ', '' ), 250 ) .AND. ;
				AllTrim( SX3->( FieldName( nJ ) ) ) <> 'X3_ORDEM' .AND. aSX3[nI][nJ] <> nil
				
				If ApMsgNoYes( 'O campo ' + aSX3[nI][3] + ' estแ com o ' + SX3->( FieldName( nJ ) ) + ;
					' com o conte๚do' + CRLF + ;
					'[' + RTrim( AllToChar( SX3->( FieldGet( nJ ) ) ) ) + ']' + CRLF + ;
					'que serแ substituido pelo NOVO conte๚do' + CRLF + ;
					'[' + RTrim( AllToChar( aSX3[nI][nJ] ) ) + ']' + CRLF + ;
					'Deseja substituir ? ', 'Confirmar substitui็ใo de conte๚do' )
					
					cTexto += 'Alterado o campo ' + aSX3[nI][3] + CRLF
					cTexto += '   ' + PadR( SX3->( FieldName( nJ ) ), 10 ) + ' de [' + AllToChar( SX3->( FieldGet( nJ ) ) ) + ']' + CRLF
					cTexto += '            para [' + AllToChar( aSX3[nI][nJ] )          + ']' + CRLF + CRLF
					
					RecLock( 'SX3', .F. )
					FieldPut( FieldPos( aEstrut[nJ] ), aSX3[nI][nJ] )
					dbCommit()
					MsUnLock()
					
					If !( aSX3[nI][1] $ cAlias )
						cAlias += aSX3[nI][1] + '/'
						aAdd( aArqUpd, aSX3[nI][1] )
					EndIf
					
				EndIf
				
			EndIf
			
		Next
		
	EndIf
	
	//oProcess:IncRegua2( 'Atualizando Campos de Tabelas (SX3)...' )
	
Next nI

cTexto += CRLF + 'Final da Atualizacao do SX3' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return cTexto


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuSIX บ Autor ณ Microsiga          บ Data ณ  22/06/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao do SIX - Indices       ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuSIX                                                   ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PLSAtuSIX()
Local cTexto    := 'Inicio da Atualizacao do SIX' + CRLF + CRLF
Local lDelInd   := .F.
Local aSIX      := {}
Local aEstrut   := {}
Local nI        := 0
Local nJ        := 0
Local lAlt      := .F.

aEstrut := { 'INDICE' , 'ORDEM' , 'CHAVE', 'DESCRICAO', 'DESCSPA'  , ;
'DESCENG', 'PROPRI', 'F3'   , 'NICKNAME' , 'SHOWPESQ' }

aAdd( aSIX, { ;
				'BZW'																	, ; //INDICE
				'1'																		, ; //ORDEM
				'BZW_FILIAL + BZW_CODOPE + BZW_CODLDP + BZW_CODPEG + BZW_NUMERO + BZW_ORIMOV + BZW_SEQUEN + BZW_CODPAD + BZW_CODPRO'										, ; //CHAVE
				'Operadora + Cd.Local Dig + Codigo PEG + Numero + Origem Movto + Sequen + Cd.Tp.'														, ; //DESCRICAO
				'Codigo'														, ; //DESCSPA
				'Codigo'														, ; //DESCENG
				'S'																		, ; //PROPRI
				''																		, ; //F3
				''																		, ; //NICKNAME
				'S'																		} ) //SHOWPESQ
				

aAdd( aSIX, { ;
				'BF0'																	, ; //INDICE
				'4'																		, ; //ORDEM
				'BF0_FILIAL+BF0_CODIGO'										, ; //CHAVE
				'Codigo'														, ; //DESCRICAO
				'Codigo'														, ; //DESCSPA
				'Codigo'														, ; //DESCENG
				'S'																		, ; //PROPRI
				''																		, ; //F3
				''																		, ; //NICKNAME
				'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
				'BZZ'																	, ; //INDICE
				'1'																		, ; //ORDEM
				'BZZ_FILIAL+BZZ_GRPGER+BZZ_PERIOD+BZZ_REFERE+BZZ_UF+BZZ_TIPPLA+BZZ_CODSEG+BZZ_ITEM'										, ; //CHAVE
				'Gr Gerencial+Periodo+Referencia+UF+Tip+Segm+Item Assiste'	, ; //DESCRICAO
				'Gr Gerencial+Periodo+Referencia+UF+Tip+Segm+Item Assiste' , ; //DESCSPA
				'Gr Gerencial+Periodo+Referencia+UF+Tip+Segm+Item Assiste'	, ; //DESCENG
				'S'																		, ; //PROPRI
				''																		, ; //F3
				''																		, ; //NICKNAME
				'S'																		} ) //SHOWPESQ
				
aAdd( aSIX, { ;
				'BZZ'																	, ; //INDICE
				'2'																		, ; //ORDEM
				'BZZ_FILIAL+BZZ_ITEM+BZZ_UF+BZZ_TIPPLA+BZZ_CODSEG+BZZ_PERIOD+BZZ_REFERE' 		, ; //CHAVE
				'Item Assiste+UF+Tipo Plano+Seguimento+Periodo+Referencia '	, ; //DESCRICAO
				'Item Assiste+UF+Tipo Plano+Seguimento+Periodo+Referencia' , ; //DESCSPA
				'Item Assiste+UF+Tipo Plano+Seguimento+Periodo+Referencia'	, ; //DESCENG
				'S'																		, ; //PROPRI
				''																		, ; //F3
				''																		, ; //NICKNAME
				'S'																		} ) //SHOWPESQ

aAdd( aSIX, { ;
				'BZZ'																	, ; //INDICE
				'3'																		, ; //ORDEM
				'BZZ_FILIAL+BZZ_PERIOD+BZZ_TIPPLA+BZZ_CODSEG+BZZ_REFERE+BZZ_UF+BZZ_ITEM' 		, ; //CHAVE
				'Periodo+Tipo Plano+Segmentacao+Referencia+UF+Item Assiste'	, ; //DESCRICAO
				'Periodo+Tipo Plano+Segmentacao+Referencia+UF+Item Assiste' , ; //DESCSPA
				'Periodo+Tipo Plano+Segmentacao+Referencia+UF+Item Assiste'	, ; //DESCENG
				'S'																		, ; //PROPRI
				''																		, ; //F3
				''																		, ; //NICKNAME
				'S'																		} ) //SHOWPESQ



aAdd( aSIX, { ;
				'BD7'																	, ; //INDICE
				'9'																		, ; //ORDEM
				'BD7_FILIAL+BD7_NUMLOT+BD7_FASE+BD7_SITUAC+BD7_ORIMOV+BD7_CODOPE+BD7_CODLDP+BD7_CODPEG+BD7_NUMERO+BD7_SEQUEN' 		, ; //CHAVE
				'Numero Lote+Fase+Situacใo+Origem Movim+Operadora+Cod Local Dig+Cod Peg+Numero+Sequencia'	, ; //DESCRICAO
				'Numero Lote+Fase+Situacใo+Origem Movim+Operadora+Cod Local Dig+Cod Peg+Numero+Sequencia' , ; //DESCSPA
				'Numero Lote+Fase+Situacใo+Origem Movim+Operadora+Cod Local Dig+Cod Peg+Numero+Sequencia'	, ; //DESCENG
				'S'																		, ; //PROPRI
				''																		, ; //F3
				''																		, ; //NICKNAME
				'S'																		} ) //SHOWPESQ
				

aAdd( aSIX, { ;
				'BR8'																	, ; //INDICE
				'6'																		, ; //ORDEM
				'BR8_FILIAL+BR8_FCAREN+BR8_CLASIP+BR8_CODPAD+BR8_CODPSA'										, ; //CHAVE
				'Cons. F. Car+Clas.SIP Amb+Tp.Pad.Saude+Cod.Tab.Pad.'														, ; //DESCRICAO
				''														, ; //DESCSPA
				''														, ; //DESCENG
				'S'																		, ; //PROPRI
				''																		, ; //F3
				''																		, ; //NICKNAME
				'S'																		} ) //SHOWPESQ
				
/// criar um indice de usuแrio para o BD5_GUIINT

aAdd( aSIX, { ;
				'BD5'																	, ; //INDICE
				'D'																		, ; //ORDEM
				'BD5_FILIAL+BD5_GUIINT'										, ; //CHAVE
				'Guia Interna'														, ; //DESCRICAO
				''														, ; //DESCSPA
				''														, ; //DESCENG
				'S'																		, ; //PROPRI
				''																		, ; //F3
				''																		, ; //NICKNAME
				'S'																		} ) //SHOWPESQ

//
// Atualizando dicionแrio
//
//oProcess:SetRegua2( Len( aSIX ) )

dbSelectArea( 'SIX' )
SIX->( dbSetOrder( 1 ) )

For nI := 1 To Len( aSIX )
	
	lAlt := .F.
	
	If !SIX->( dbSeek( aSIX[nI][1] + aSIX[nI][2] ) )
		RecLock( 'SIX', .T. )
		lDelInd := .F.
		cTexto += 'อndice criado ' + aSIX[nI][1] + '/' + aSIX[nI][2] + ' - ' + aSIX[nI][3] + CRLF
	Else
		lAlt := .T.
		RecLock( 'SIX', .F. )
	EndIf

		
	If lAlt
		lDelInd := .T.  // Se for alteracao precisa apagar o indice do banco
		cTexto += 'อndice alterado ' + aSIX[nI][1] + '/' + aSIX[nI][2] + ' - ' + aSIX[nI][3] + CRLF
	EndIf
		
	For nJ := 1 To Len( aSIX[nI] )
		If FieldPos( aEstrut[nJ] ) > 0
			FieldPut( FieldPos( aEstrut[nJ] ), aSIX[nI][nJ] )
		EndIf
	Next nJ
		
	If lDelInd
		TcInternal( 60, RetSqlName( aSIX[nI][1] ) + '|' + RetSqlName( aSIX[nI][1] ) + aSIX[nI][2] ) // Exclui sem precisar baixar o TOP
	EndIf
		
	
	dbCommit()
	MsUnLock()
	
	//	oProcess:IncRegua2( 'Atualizando ํndices...' )
	
Next nI

cTexto += CRLF + 'Final da Atualizacao do SIX' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ FSAtuHlp บ Autor ณ Microsiga          บ Data ณ  22/06/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento da gravacao dos Helps de Campos    ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ FSAtuHlp - V.3.0                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PlsAtuHlp()
Local aHlpPor   := {}
Local aHlpEng   := {}
Local aHlpSpa   := {}
Local cTexto    := 'Inicio da Atualizacao ds Helps de Campos' + CRLF + CRLF


//oProcess:IncRegua2(  'Atualizando Helps de Campos ...' )

//

//
aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'BR8_CLASIP', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Classificacao SIP ambulatorial' + CRLF

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'BR8_CLASP2', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Classificacao SIP Internacao' + CRLF

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'BAQ_ESPSP2', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Classificacao SIP' + CRLF

aHlpPor := {}
aHlpEng := {}
aHlpSpa := {}

PutHelp( 'BR8_TPCONS', aHlpPor, aHlpEng, aHlpSpa, .T. )
cTexto += 'Tipo de Consulta' + CRLF

cTexto += CRLF + 'Final da Atualizacao dos Helps de Campos' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return cTexto
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณPlsAtuSXB  ณ Autor ณLuciano Aparecido     ณ Data ณ25/10/2007ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ 															  ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Atualizacao 												  ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function PLSAtuSXB()

Local aSXB   	:= {}
Local aEstrut	:= {}
Local i      	:= 0
Local j      	:= 0
LOCAL cTexto	:= ''

aEstrut:= {"XB_ALIAS","XB_TIPO","XB_SEQ","XB_COLUNA","XB_DESCRI","XB_DESCSPA","XB_DESCENG","XB_CONTEM","XB_WCONTEM"}

SXB->( dbSetorder(01) )
If !SXB->( dbSeek("BF0SIP") )
			aAdd(aSXB,{	"BF0SIP",;					// ALIAS
			"1",;						// TIPO
			"01",;						// SEQUENCIA
			"DB",;						// COLUNA
			"Naturezas de Saude",;	     	// DESCRICAO
			"",;			// DESCRICAO SPA
			"",;				// DESCRICAL ENG
			"BF0",;						// CONTEUDO
			''})						// CONTEUDO WEB
	
	aAdd(aSXB,{	"BF0SIP",;					// ALIAS
			"2",;						// TIPO
			"01",;						// SEQUENCIA
			"04",;						// COLUNA
			"Codigo",;    	// DESCRICAO
			"",;	    // DESCRICAO SPA
			"",;			// DESCRICAL ENG
			"",;						// CONTEUDO
			''})
			// CONTEUDO WEB
	aAdd(aSXB,{	"BF0SIP",;					// ALIAS
			"2",;						// TIPO
			"02",;						// SEQUENCIA
			"02",;						// COLUNA
			"Descricao",;    	// DESCRICAO
			"",;	    // DESCRICAO SPA
			"",;			// DESCRICAL ENG
			"",;						// CONTEUDO
			''})						// CONTEUDO WEB
	
	aAdd(aSXB,{	"BF0SIP",;					// ALIAS
			"4",;						// TIPO
			"01",;						// SEQUENCIA
			"01",;						// COLUNA
			"Codigo",;   			// DESCRICAO
			"",;				// DESCRICAO SPA
			"",;					// DESCRICAL ENG
			"BF0_CODIGO",;			// CONTEUDO
			''})						// CONTEUDO WEB
	
	aAdd(aSXB,{	"BF0SIP",;					// ALIAS
			"4",;						// TIPO
			"01",;						// SEQUENCIA
			"02",;						// COLUNA
			"Descricao",;		    		// DESCRICAO
			"",;					// DESCRICAO SPA
			"",;					// DESCRICAL ENG
			"BF0_DESCRI",;			// CONTEUDO
			''})						// CONTEUDO WEB
	
	aAdd(aSXB,{	"BF0SIP",;					// ALIAS
			"4",;						// TIPO
			"02",;						// SEQUENCIA
			"01",;						// COLUNA
			"Descricao",;   			// DESCRICAO
			"",;				// DESCRICAO SPA
			"",;					// DESCRICAL ENG
			"BF0_DESCRI",;			// CONTEUDO
			''})						// CONTEUDO WEB
			
	aAdd(aSXB,{	"BF0SIP",;					// ALIAS
			"4",;						// TIPO
			"02",;						// SEQUENCIA
			"02",;						// COLUNA
			"Codigo",;		    		// DESCRICAO
			"",;					// DESCRICAO SPA
			"",;					// DESCRICAL ENG
			"BF0_CODIGO",;			// CONTEUDO
			''})						// CONTEUDO WEB
	
	
	
	aAdd(aSXB,{	"BF0SIP",;					// ALIAS
			"5",;						// TIPO
			"01",;						// SEQUENCIA
			"",;						// COLUNA
			"",;						// DESCRICAO
			"",;						// DESCRICAO SPA
			"",;						// DESCRICAL ENG
			"BF0->BF0_CODIGO",;      // CONTEUDO
			''})
	
	aAdd(aSXB,{	"BF0SIP",;					// ALIAS
			"6",;						// TIPO
			"01",;						// SEQUENCIA
			"01",;						// COLUNA
			"",;						// DESCRICAO
			"",;						// DESCRICAO SPA
			"",;						// DESCRICAL ENG
			"BF0->BF0_GRUGEN = GetNewPar('MV_PLGRSIP','0001') .And. BF0->BF0_CLASSE = '2'",;      // CONTEUDO
			''})
			
	
Endif

ProcRegua(Len(aSXB))

dbSelectArea("SXB")
SXB->(DbSetOrder(1))
For i:= 1 To Len(aSXB)
	RecLock("SXB",.T.)
	
	For j:=1 To Len(aSXB[i])
		If !Empty(FieldName(FieldPos(aEstrut[j]))) .And. aSXB[i,j] != NIL
			FieldPut(FieldPos(aEstrut[j]),aSXB[i,j])
		EndIf
	Next j
	
	dbCommit()
	MsUnLock()
	IncProc("Atualizando consultas padroes...")
Next i

cTexto := "A consulta BF0SIP foi criada com sucesso..."+CHR(13)+CHR(10)

Return(cTexto)
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณFun…o    ณPlsAtuSX6 ณ Autor ณ TOTVS Plano de Saude ณ Data ณ 16/07/10 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณDescri…o ณ Atualiza SX6                                               ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso      ณ Compatibilizador PLS                                       ณฑฑ
ฑฑภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤูฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function PlsAtuSX6()

Local aSX6   := {}
Local aEstrut:= {}
Local i      := 0
Local j      := 0
Local lSX6	 := .F.
Local cTexto := ''
Local cAlias := ''


aEstrut := { "X6_FIL","X6_VAR","X6_TIPO","X6_DESCRIC","X6_DSCSPA","X6_DSCENG","X6_DESC1","X6_DSCSPA1","X6_DSCENG1",;
"X6_DESC2","X6_DSCSPA2","X6_DSCENG2","X6_CONTEUD","X6_CONTSPA","X6_CONTENG","X6_PROPRI"}

DbSelectarea("SX6")
SX6->( DbSetOrder(1) )

aAdd(aSX6,{ "  ",;							// Filial
				"MV_PLSEQSI",;					// Var
				"C",;							// Tipo
				"Sequencial de envio XML para SIP"  ,;	// Desc Portugues //"Habilita controle sequencial por"
				"",;							// Desc Espanhol
				"",;							// Desc Ingles
				"Sequencial de envio XML para SIP"  ,;							// Desc1 Portugues //"procedure?."
				"",;							// Desc1 Espanhol
				"",;							// Desc1 Ingles
				"",;							// Desc2 Portugues
				"",;							// Desc2 Espanhol
				"",;							// Desc2 Ingles
				"000000000001",;							// Conteudo Portugues
				"",;							// Conteudo Espanhol
				"",;							// Conteudo Ingles
				"S" })							// Proprietario

dbSetOrder(1)
For i:= 1 To Len(aSX6)
	If !Empty(aSX6[i][2])
		lSX6 := .T.
		If !(aSX6[i,2]$cAlias)
			cAlias += aSX6[i,2]+"/"
		EndIf
		
		If !MsSeek(aSX6[i,1]+aSX6[i,2])
			RecLock("SX6",.T.)
		Else
			RecLock("SX6",.F.)
		EndIf
		
		For j:=1 To Len(aSX6[i])
			If FieldPos(aEstrut[j])>0 .And. aSX6[i,j] != NIL
				FieldPut(FieldPos(aEstrut[j]),aSX6[i,j])
			EndIf
		Next j
		
		dbCommit()
		MsUnLock()
	EndIf
Next i

If lSX6
	cTexto := 'Parโmetros que devem ser incluํdos ou alterados. Verifique a configura็ใo e funcionalidade : '+cAlias+CHR(13)+CHR(10) //'Parโmetros que devem ser incluํdos ou alterados. Verifique a configura็ใo e funcionalidade : '
EndIf

Return cTexto

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบ Programa ณ MyOpenSM บ Autor ณ Microsiga          บ Data ณ  22/06/09   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบ Descricaoณ Funcao de processamento abertura do SM0 modo exclusivo     ณฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑณ Uso      ณ MyOpenSM - V.3.0                                           ณฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function MyOpenSM0Ex()

Local lOpen   := .F.
Local nLoop   := 0
Local cSTR01  := ""
Local cSTR02  := ""
Local cSTR03  := ""

#ifdef SPANISH
	cSTR01 := "Ok"
	cSTR02 := "กAtencion !"
	cSTR03 := "กNo fue posible abrir la tabla de empresas de forma exclusiva !"
#else
	#ifdef ENGLISH
		cSTR01 := "Ok"
		cSTR02 := "Attention!"
		cSTR03 := "Unable to open the company table in exclusive mode!"
	#else
		cSTR01 := "Ok"
		cSTR02 := "Aten็ใo !"
		cSTR03 := "Nใo foi possํvel a abertura da tabela de empresas de forma exclusiva !"
	#endif
#endif

For nLoop := 1 to 20
	dbUseArea( .T.,, "SIGAMAT.EMP", "SM0", .F., .F. )
	If  ! Empty(Select("SM0"))
		lOpen := .T.
		dbSetIndex("SIGAMAT.IND")
		Exit
	EndIf
	Sleep( 500 )
Next nLoop

If  ! lOpen
	Aviso( cSTR02, cSTR03, { cSTR01 }, 2 )
EndIf

Return(lOpen)


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSUPDBD7 บAutor  ณMicrosiga           บ Data ณ  08/11/10   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ                                                            บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/

Static Function PLSUPDBD7

Local cTexto    := 'Inicio da Atualizacao do campo BD7_RECSIP' + CRLF + CRLF

TCSQLEXEC("UPDATE "+RetSQLName("BD7")+" SET BD7_RECSIP='XXXXXX' WHERE BD7_NUMLOT<'200912ZZ' and BD7_NUMLOT <> '"+space(len(BD7->BD7_NUMLOT))+"'  ")


cTexto += CRLF + 'Final da Atualizacao do campo BD7_RECSIP' + CRLF + Replicate( '-', 128 ) + CRLF + CRLF

Return cTexto