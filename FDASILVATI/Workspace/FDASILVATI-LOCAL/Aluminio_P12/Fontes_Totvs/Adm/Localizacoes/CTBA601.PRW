#include "Protheus.ch"
#include "rwmake.ch"
#INCLUDE "topconn.ch"
#INCLUDE "CTBA601.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออหออออออออออหอออออออหออออออออออออออออออออหออออออหอออออออออออออปฑฑ
ฑฑบPrograma  บCTBA601   บAutor  บLuis Samaniego      บFecha บ  24/07/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออสออออออออออออออออออออสออออออสอออออออออออออนฑฑ
ฑฑบDesc.     บCatalogo de Cuentas SAT                                     บฑฑ
ฑฑบ          บ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       บ CTB                                                        บฑฑ
ฑฑบLSamaniegoบ Se crea funci๓n de validaci๓n de nivel de cuenta           บฑฑ
ฑฑฬออออออออออสออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบ         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             บฑฑ
ฑฑฬออออออออออออหออออออออหอออออออหอออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบProgramador บ Data   บLlamadoบ  Motivo da Alteracao                    บฑฑ
ฑฑฬออออออออออออลออออออออลอออออออลอออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบLSamaniego  บ        บ       บSe crea funci๓n de validaci๓n de nivel deบฑฑ
ฑฑบ            บ        บ       บcuenta.                                  บฑฑ
ฑฑบLaura Medinaบ08/12/14บ       บSe actualizo el Catalogo de Cuentas del  บฑฑ                           
ฑฑบ            บ        บ       บSAT y se agrego la opci๓n de poder cargarบฑฑ
ฑฑบ            บ        บ       บun archivo .CSV (catalogo de cuentas SAT)บฑฑ
ฑฑบLSamaniego  บ08/01/15บTRESLX บSe agrega funci๓n VldCTBNom              บฑฑ
ฑฑศออออออออออออสออออออออสอออออออสอออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function CTBA601()
Local cAlias	 := "CWD"
Local cTitulo	 := STR0001 //"Cuentas del SAT"
Local cVldExc	 := "VldCWDDel()" 
Local cVldAlt	 := "VldCWDNivel()"//".T."     
Local nI         := 0                                                                                        
Local lEsArch    := .F.
Local cNewArch   := "Procesado_Cuentas_SAT.csv" 	  
Local cTablaZM   := SuperGetMV("MV_CTBMPAG", .T., '')

Private cPath    := Alltrim(SuperGetMV("MV_CTBPATH",,"C:\Temp\Contabilidad\"))   //C:\Temp\Contabilidad\   
Private cArchivo := "Cuentas_SAT.csv" 
Private cPathArc := Iif(!Empty(cPath),Iif((Substr(cPath,len(cPath),1)=="\"),cPath,cPath+"\")+cArchivo,cArchivo)
Private aCuentas := {}     

//Cargar Metodos de Pago
If  !Empty(cTablaZM)
	CTBMPgoSAT(cTablaZM)
EndIf

DbSelectArea("CWD")
DbSetOrder(1) 

If  !Empty(cPath) .And. File(cPathArc)  //Existe la ruta y el archivo "Cuentas_SAT.CSV", se debe cargar
	If  Msgyesno(STR0016)  //ฟExiste el archivo Cuentas_SAT.csv, desea cargar los C๓digos Agrupadores del archivo?
		CargaCtas(1) //Lee el archivo y lo carga
		lEsArch  := .T.   
	Endif
Else
	If !dbSeek(xFilial("CWD")+"NO APLICA")  .Or. dbSeek(xFilial("CWD")+"106.1 ")      //Si no existe informacion se carga
		CargaCtas(2) //Carga el contenido	
	Endif
	//Actualiza las subcuentas del catalogo de la tabla CWD en caso de no ser correctas
	If CHKCWD()
		Processa( {|| UPDCT1() }, "Aguarde...", "",.F.)
	EndIf
Endif

If  len(aCuentas)>0  
	
	DbSelectArea("CWD")
	DbSetOrder(1)     
	
	//Excepcion a Eliminar
	If  dbSeek(xFilial("CWD")+"106.1 ") 
		ActPlanCtas()	
	Endif     
	
	DbSelectArea("CWD")
	DbSetOrder(1)
	//Elimina solo esta vez el catalogo o si Existe un archivo a ser cargado
	If dbSeek(xFilial("CWD")+"0000000000") .Or. lEsArch .Or. dbSeek(xFilial("CWD")+"106.1 ")   
	   BorraCat("CWD","")
	Endif                     
	
	For nI := 1 To Len(aCuentas)   
		If !dbSeek(xFilial("CWD")+aCuentas[nI][02])     //Si no existe informacion se carga
			RecLock('CWD',.T.)
			CWD->CWD_FILIAL := aCuentas[nI][01]
			CWD->CWD_CODIGO := aCuentas[nI][02]
			CWD->CWD_DESCRI := aCuentas[nI][03]
			CWD->CWD_NIVEL  := aCuentas[nI][04]                                            
			MsUnLock()           
		Endif
	Next
	
	If  lEsArch    //Renombrar el archivo
		cNewArch := Iif(!Empty(cPath),Iif((Substr(cPath,len(cPath),1)=="\"),cPath,cPath+"\")+cNewArch,cNewArch)
	    FRename(cPathArc,cNewArch)
	Endif
	 
EndIf 

dbSelectArea(cAlias)
dbsetorder(retordem(cAlias,'CWD_FILIAL+CWD_CODIGO'))   
AxCadastro(cAlias,cTitulo,cVldExc)

Return                                         

  
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVldCWDExistบAutor ณLuis Samaniego      บFecha ณ  24/07/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Al incluir un nuevo registro valida que el codigo no       บฑฑ
ฑฑบ          ณ existe.                                                    บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CTB                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function VldCWDExist()  				  	 
Local lr      := .T.  
Local cCod    := &(Alltrim(ReadVar())) //M->CWD_CODIGO para que aplique para Cuenta y Subcuenta
Local cVarCOD :=  Alltrim(ReadVar())
    
	If !Empty(cCod) 
		If "CWD_CODIGO" $ cVarCOD	//Codigo Agrupador
			Dbselectarea("CWD")	  
			CWD->(DBSETORDER(RETORDEM("CWD","CWD_FILIAL+CWD_CODIGO")))
			If CWD->(DBSEEK( XFILIAL("CWD") + cCod ))	
		  		Aviso( OemToAnsi(STR0003), OemToAnsi(STR0004), {STR0002} ) //OemToAnsi("Atenci๓n"), OemToAnsi("กEl C๓digo ya existe!."), {"OK"}
		  		lr := .f.
			Endif    
		ElseIf	"CT1_CODAGR" $ cVarCOD	//SubCuenta De
			Dbselectarea("CWD")	  
			CWD->(DBSETORDER(RETORDEM("CWD","CWD_FILIAL+CWD_CODIGO")))
			If  !CWD->(DBSEEK( XFILIAL("CWD") + cCod ))	 
				Aviso( OemToAnsi(STR0003), OemToAnsi(STR0012), {STR0002} ) //OemToAnsi("Atenci๓n"), OemToAnsi("El Codigo no existe, verifique!"), {"OK"}
				lr := .F.
			Endif     
		Endif
	ElseIf "CWD_CODIGO" $ cVarCOD
		Aviso( OemToAnsi(STR0003), OemToAnsi(STR0005), {STR0002} )  //"กEl c๓digo es un dato obligatorio!"
		lr := .F.	 
    Endif
Return lr             

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVldCWDDel บAutor  ณLuis Samaniego      บFecha ณ  24/07/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Al borrar valida que el codigo en la tabla CWD no este     บฑฑ
ฑฑบ          ณ referenciada a algun registro en CT1 en el campo CT1_CODAGRบฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function VldCWDDel()   
Local lr   := .T.  
Local cCod := CWD->CWD_CODIGO
Local nNo := 0													
	
	dbselectarea("CT1")	  
	CT1->(DBSETORDER(RETORDEM("CT1","CT1_FILIAL+CT1_CODAGR")))
	If CT1->(DBSEEK( XFILIAL("CT1") + cCod ))	
  		Aviso( OemToAnsi(STR0003), OemToAnsi(STR0006 + CRLF +;
  											  STR0007), {STR0002} )
  		lr := .F. 
	/*Else
  		dbSelectArea("CWD")
  		CWD->(dbSetOrder(Retordem("CWD", "CWD_FILIAL+CWD_SUBCDE")))
  		If CWD->(DbSeek(xFilial("CWD") + cCod))
  			Aviso( OemToAnsi(STR0003), OemToAnsi(STR0013 + CRLF +;
  											  STR0007), {STR0002} )
  			lr := .F.
  		EndIf
  		If lr
  			CWD->(dbSetOrder(Retordem("CWD", "CWD_FILIAL+CWD_CODIGO")))
  			CWD->(DbSeek(xFilial("CWD") + cCod))	
  		EndIf */
  	EndIf   
  	
  	If lr
		nNo := Aviso( OemToAnsi(STR0003), OemToAnsi(STR0008 + Alltrim(cCod)+" - "+ Alltrim(CWD->CWD_DESCRI) + "?"), {STR0009,STR0010} )  //"ฟEstแ seguro de querer borrar la cuenta " "Si","No"
	  	
	  	If nNo == 2
			lr := .F.	
		EndIf
	Endif  
Return lr 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ VldCWDCtaบAutor  ณLuis Samaniego      บFecha ณ  24/07/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Valida que el codigo de la cuenta maestra sea diferente al บฑฑ
ฑฑบ          ณ codigo de la cuenta.                                       บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function VldCWDCta()
Local lr        := .T.      
Local cCod      := AllTrim(M->CWD_CODIGO)     
Local cCodCtaDe := AllTrim(M->CWD_SUBCDE)
	
	If  cCod == cCodCtaDe
		Aviso( OemToAnsi(STR0003), OemToAnsi(STR0011), {STR0002} )	  //"El c๓digo de la 'Cuenta' y 'Subcuenta De', no pueden ser iguales, verifique!."
		lr := .F.
	EndIf
Return lr

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ VldCWDCtaบAutor  ณLuis Samaniego      บFecha ณ  24/07/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica que numero de mes sea valido.                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function VldCTBMes(cValMes)
Local lr        := .F. 
	If cValMes $("01|02|03|04|05|06|07|08|09|10|11|12")
		lr := .T.	
	EndIf
Return lr

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ VldCTBAnoบAutor  ณLuis Samaniego      บFecha ณ  24/07/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica que numero de a๑o sea valido.                     บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function VldCTBAno(cValAno)
Local lr        := .F.  
	If Val(cValAno) >= 2013 .And. Val(cValAno) <= 2099
		lr := .T.	
	EndIf
Return lr

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMonedaSAT บAutor  ณ Luis Samaniego       บ Data ณ  03/10/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ  													        บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ 				                                           	    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function CTBMonedaSAT(cTabla)
Local nI         := 0
Local lEsArch    := .F.
Local cNewArch   := "Procesado_Monedas_SAT.csv" 	  

Private cPath    := Alltrim(SuperGetMV("MV_CTBPATH",,"C:\Temp\Contabilidad\"))   //C:\Temp\Contabilidad\   
Private cArchivo := "Monedas_SAT.csv" 
Private cPathArc := Iif(!Empty(cPath),Iif((Substr(cPath,len(cPath),1)=="\"),cPath,cPath+"\")+cArchivo,cArchivo)
Private aSX5     := {}

DbSelectArea("SX5")
SX5->(DbSetOrder(1))

If  !Empty(cPath) .And. File(cPathArc)  //Existe la ruta y el archivo "Cuentas_SAT.CSV", se debe cargar
	CargaMon(1,cTabla) //Lee el archivo y lo carga
	lEsArch  := .T.
Else
	If !dbSeek( Space(Len(SX5->X5_FILIAL)) + cTabla )     //Si no existe informacion se carga
		CargaMon(2,cTabla) //Carga el contenido	  	
	Elseif dbSeek(xFilial("SX5")+cTabla+Padr('1',TAMSX3("X5_CHAVE")[1]))  //Encuentra el catalogo anterior	
		CargaMon(2,cTabla) //Carga el contenido	 
	Endif
Endif

If  len(aSX5)>0 
	DbSelectArea("SX5")
	SX5->(DbSetOrder(1))
	
	//Elimina solo esta vez el catalogo
	If dbSeek(xFilial("SX5")+cTabla+Padr('1',TAMSX3("X5_CHAVE")[1]))   
	   BorraCat("SX5"," X5_TABELA ='00' AND X5_CHAVE = '"+Padr(cTabla,TAMSX3("X5_CHAVE")[1])+"'" )
	   BorraCat("SX5"," X5_TABELA ='"+Padr(cTabla,TAMSX3("X5_CHAVE")[1])+"'" )
	Endif                         
	
	Begin Transaction
		For nI := 1 To Len(aSX5)
			If !dbSeek(xFilial("SX5")+aSX5[nI][02]+aSX5[nI][03])
				RecLock("SX5",.T.)
				Replace X5_FILIAL		With aSX5[nI][1]
				Replace X5_TABELA		With aSX5[nI][2]
				Replace X5_CHAVE 		With aSX5[nI][3]
				Replace X5_DESCSPA 	    With aSX5[nI][4]
				Replace X5_DESCENG   	With aSX5[nI][5]
				Replace X5_DESCRI		With aSX5[nI][6]
				MsUnLock()
			EndIf
		Next
	End Transaction
		
	If  lEsArch    //Renombrar el archivo
		cNewArch := Iif(!Empty(cPath),Iif((Substr(cPath,len(cPath),1)=="\"),cPath,cPath+"\")+cNewArch,cNewArch)
	    FRename(cPathArc,cNewArch)
	Endif

EndIf 

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณMonedaSAT  บAutor  ณ Luis Samaniego      บ Data ณ  03/10/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ  															บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ 				                                           	    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/      
Function CTBBancoSAT(cTabla)
Local aSX5     := {}
Local nI       := 0  

	DbSelectArea("SX5")
	SX5->(DbSetOrder(1))
	If !dbSeek( Space(Len(SX5->X5_FILIAL)) + cTabla )
	
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), "00", cTabla, "Catแlogo de Bancos SAT", "Catแlogo de Bancos SAT", "Catแlogo de Bancos SAT" })
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "002", "Banco Nacional de M้xico", "Banco Nacional de M้xico", "Banco Nacional de M้xico"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "006", "Bancomext", "Bancomext", "Bancomext"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "009", "Banobras", "Banobras", "Banobras"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "012", "BBVA Bancomer", "BBVA Bancomer", "BBVA Bancomer"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "014", "Banco Santander", "Banco Santander", "Banco Santander"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "019", "Banco Nacional del Ej้rcito, Fuerza A้rea y Armada", "Banco Nacional del Ej้rcito, Fuerza A้rea y Armada", "Banco Nacional del Ej้rcito, Fuerza A้rea y Armada"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "021", "HSBC", "HSBC", "HSBC"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "030", "Banco del Bajํo", "Banco del Bajํo", "Banco del Bajํo"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "032", "IXE Banco", "IXE Banco", "IXE Banco"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "036", "Banco Inbursa", "Banco Inbursa", "Banco Inbursa"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "037", "Banco Interacciones", "Banco Interacciones", "Banco Interacciones"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "042", "Banca Mifel", "Banca Mifel", "Banca Mifel"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "044", "Scotiabank Inverlat", "Scotiabank Inverlat", "Scotiabank Inverlat"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "058", "Banco Regional de Monterrey", "Banco Regional de Monterrey", "Banco Regional de Monterrey"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "059", "Banco Invex", "Banco Invex", "Banco Invex"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "060", "Bansi", "Bansi", "Bansi"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "062", "Banca Afirme", "Banca Afirme", "Banca Afirme"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "072", "Banco Mercantil del Norte", "Banco Mercantil del Norte", "Banco Mercantil del Norte"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "102", "The Royal Bank", "The Royal Bank", "The Royal Bank"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "103", "American Express Bank", "American Express Bank", "American Express Bank"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "106", "Bank of Am้rica", "Bank of Am้rica", "Bank of Am้rica"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "108", "Bank of Tokyo-Mitsubichi", "Bank of Tokyo-Mitsubichi", "Bank of Tokyo-Mitsubichi"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "110", "Banco J.P. Morgan", "Banco J.P. Morgan", "Banco J.P. Morgan"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "112", "Banco Monex", "Banco Monex", "Banco Monex"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "113", "Banco Ve Por Mas", "Banco Ve Por Mas", "Banco Ve Por Mas"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "116", "ING Bank", "ING Bank", "ING Bank"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "124", "Deutsche Bank M้xico", "Deutsche Bank M้xico", "Deutsche Bank M้xico"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "126", "Banco Credit Suisse", "Banco Credit Suisse", "Banco Credit Suisse"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "127", "Banco Azteca", "Banco Azteca", "Banco Azteca"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "128", "Banco Autofin M้xico", "Banco Autofin M้xico", "Banco Autofin M้xico"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "129", "Barclays Bank M้xico", "Barclays Bank M้xico", "Barclays Bank M้xico"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "130", "Banco Compartamos", "Banco Compartamos", "Banco Compartamos"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "131", "Banco Famsa", "Banco Famsa", "Banco Famsa"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "132", "Banco Multiva", "Banco Multiva", "Banco Multiva"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "133", "Banco Actinver", "Banco Actinver", "Banco Actinver"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "134", "Banco Wal-Mart de M้xico AdeLante", "Banco Wal-Mart de M้xico AdeLante", "Banco Wal-Mart de M้xico AdeLante"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "135", "Nacional Financiera", "Nacional Financiera", "Nacional Financiera"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "136", "Inter Banco", "Inter Banco", "Inter Banco"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "137", "BanCoppel", "BanCoppel", "BanCoppel"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "138", "ABC Capital", "ABC Capital", "ABC Capital"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "139", "UBS Bank M้xico", "UBS Bank M้xico", "UBS Bank M้xico"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "140", "Consubanco", "Consubanco", "Consubanco"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "141", "VolksWagen Bank", "VolksWagen Bank", "VolksWagen Bank"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "143", "CIBanco", "CIBanco", "CIBanco"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "145", "Banco Base", "Banco Base", "Banco Base"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "166", "Banco del Ahorro Nacional y Servicios Financieros", "Banco del Ahorro Nacional y Servicios Financieros", "Banco del Ahorro Nacional y Servicios Financieros"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "168", "Sociedad Hipotecaria Federal", "Sociedad Hipotecaria Federal", "Sociedad Hipotecaria Federal"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "600", "Monex Casa de Bolsa", "Monex Casa de Bolsa", "Monex Casa de Bolsa"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "601", "GBM Grupo Bursแtil Mexicano", "GBM Grupo Bursแtil Mexicano", "GBM Grupo Bursแtil Mexicano"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "602", "Masari Casa de Bolsa", "Masari Casa de Bolsa", "Masari Casa de Bolsa"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "605", "Value", "Value", "Value"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "606", "Estructuradores del Mercado de Valores Casa de Bolsa", "Estructuradores del Mercado de Valores Casa de Bolsa", "Estructuradores del Mercado de Valores Casa de Bolsa"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "607", "Casa de Cambio Tiber", "Casa de Cambio Tiber", "Casa de Cambio Tiber"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "608", "Vector Casa de Bolsa", "Vector Casa de Bolsa", "Vector Casa de Bolsa"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "610", "B y B Casa de Cambio", "B y B Casa de Cambio", "B y B Casa de Cambio"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "614", "Acciones y Valores Banamex", "Acciones y Valores Banamex", "Acciones y Valores Banamex"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "615", "Merrill Lynch M้xico", "Merrill Lynch M้xico", "Merrill Lynch M้xico"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "616", "Casa de Bolsa Finamex", "Casa de Bolsa Finamex", "Casa de Bolsa Finamex"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "617", "Vaores Mexicanos Casa de Bolsa", "Vaores Mexicanos Casa de Bolsa", "Vaores Mexicanos Casa de Bolsa"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "618", "Unica Casa de Cambio", "Unica Casa de Cambio", "Unica Casa de Cambio"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "619", "Mapfre Tepeyac", "Mapfre Tepeyac", "Mapfre Tepeyac"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "620", "Profuturo G.N.P.", "Profuturo G.N.P.", "Profuturo G.N.P."})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "621", "Actinver Casa de Bolsa", "Actinver Casa de Bolsa", "Actinver Casa de Bolsa"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "622", "Operadora Actinver", "Operadora Actinver", "Operadora Actinver"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "623", "Skandia Vida ", "Skandia Vida ", "Skandia Vida "})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "626", "Deutsche Securities Casa de Bolsa", "Deutsche Securities Casa de Bolsa", "Deutsche Securities Casa de Bolsa"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "627", "Zurich Compa๑ํa de Seguros", "Zurich Compa๑ํa de Seguros", "Zurich Compa๑ํa de Seguros"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "628", "Zurich Vida, Compa๑ํa de Seguros", "Zurich Vida, Compa๑ํa de Seguros", "Zurich Vida, Compa๑ํa de Seguros"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "629", "Hipotecaria Su Casita", "Hipotecaria Su Casita", "Hipotecaria Su Casita"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "630", "Intercam Casa de Bolsa", "Intercam Casa de Bolsa", "Intercam Casa de Bolsa"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "631", "CI Casa de Bolsa", "CI Casa de Bolsa", "CI Casa de Bolsa"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "632", "Bulltick Casa de Bolsa", "Bulltick Casa de Bolsa", "Bulltick Casa de Bolsa"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "633", "Sterling Casa de Cambio", "Sterling Casa de Cambio", "Sterling Casa de Cambio"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "634", "Fincom๚n, Servicios Financieros Comunitarios", "Fincom๚n, Servicios Financieros Comunitarios", "Fincom๚n, Servicios Financieros Comunitarios"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "636", "HDI Seguros", "HDI Seguros", "HDI Seguros"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "637", "Order Express Casa de Cambio", "Order Express Casa de Cambio", "Order Express Casa de Cambio"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "638", "Akala Sociedad Financiera Popular", "Akala Sociedad Financiera Popular", "Akala Sociedad Financiera Popular"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "640", "J.P. Morgan casa de Bolsa", "J.P. Morgan casa de Bolsa", "J.P. Morgan casa de Bolsa"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "642", "Operadora de Recursos Reforma", "Operadora de Recursos Reforma", "Operadora de Recursos Reforma"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "646", "Sistema de Trasferencias y Pagos STP", "Sistema de Trasferencias y Pagos STP", "Sistema de Trasferencias y Pagos STP"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "647", "Telecomunicaciones de M้xico", "Telecomunicaciones de M้xico", "Telecomunicaciones de M้xico"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "648", "Evercore Casa de Bolsa", "Evercore Casa de Bolsa", "Evercore Casa de Bolsa"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "649", "Skandia Operadora de Fondos", "Skandia Operadora de Fondos", "Skandia Operadora de Fondos"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "651", "Seguros Monterrey New York Life", "Seguros Monterrey New York Life", "Seguros Monterrey New York Life"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "652", "Soluciones Asea", "Soluciones Asea", "Soluciones Asea"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "653", "Kuspit Casa de Bolsa", "Kuspit Casa de Bolsa", "Kuspit Casa de Bolsa"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "655", "J.P. Sofiexpress", "J.P. Sofiexpress", "J.P. Sofiexpress"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "656", "Unagra ", "Unagra ", "Unagra "})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "659", "Opciones Empresariales del Noreste", "Opciones Empresariales del Noreste", "Opciones Empresariales del Noreste"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "670", "Libertad Servicios Financieros", "Libertad Servicios Financieros", "Libertad Servicios Financieros"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "901", "Cls Bank International", "Cls Bank International", "Cls Bank International"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "902", "SD Indeval", "SD Indeval", "SD Indeval"})
		
		Begin Transaction
			For nI := 1 To Len(aSX5)
				If !dbSeek(xFilial("SX5")+aSX5[nI][02]+aSX5[nI][03])
					RecLock("SX5",.T.)
					Replace X5_FILIAL		With aSX5[nI][1]
					Replace X5_TABELA		With aSX5[nI][2]
					Replace X5_CHAVE 		With aSX5[nI][3]
					Replace X5_DESCSPA 	With aSX5[nI][4]
					Replace X5_DESCENG 	With aSX5[nI][5]
					Replace X5_DESCRI		With aSX5[nI][6]
					MsUnLock()
				EndIf
			Next
		End Transaction
		
	EndIf	
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณVldCWDNivelบAutor ณLuis Samaniego      บFecha ณ  24/07/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Validar el nivel de la cuenta                              บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CTB                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function VldCWDNivel()  				  	 
Local lr      := .T.  
Local cNivel    := M->CT1_NIVEL
Local cSubCtaDe    := M->CT1_CTASUP
Local aAreaCT1  := CT1->(GetArea())

    
    If Empty(cSubCtaDe)
    	If cNivel # "1"
    		Aviso( OemToAnsi(STR0003), OemToAnsi(STR0014), {STR0002} )
			lr := .F.	
		EndIf
	Else 
		If !(cNivel $ "2|3|4|5|6|7|8|9")
			Aviso( OemToAnsi(STR0003), OemToAnsi(STR0015), {STR0002} )
			lr := .F.
		Else 
			CT1->(dbselectarea("CT1"))   
			CT1->(DbSetOrder(RETORDEM("CT1","CT1_FILIAL+CT1_CONTA")))
			CT1->(DbGoTop())
			
			If CT1->(Dbseek(xFilial("CT1")+cSubCtaDe))
				If !Val(cNivel)-1 == Val(CT1->CT1_NIVEL)
					Aviso( OemToAnsi(STR0003), OemToAnsi(STR0018), {STR0002} )
					lr := .F.
				EndIf
			Else
				Aviso( OemToAnsi(STR0003), OemToAnsi(STR0019), {STR0002} )
				lr := .F.
			EndIf
		EndIf 	
    EndIf
   CT1->(RestArea(aAreaCT1))
Return lr 



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCargaCtas บAutor  ณLaura Medina        บFecha ณ  09/12/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncion para cargar las cuentas del SAT por medio de archivoบฑฑ
ฑฑบ          ณCSV                                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CTB                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CargaCtas(nOpc)  
Local aStruTmp := {} 
Local cTmp     := ""  
Local cArchivo := ""
Local nloop    := 0	

aCuentas := {}

If  nOpc == 1

	Begin Sequence                              
		aAdd(aStruTmp,{ "NIVEL",	"C", 1,  0})
		aAdd(aStruTmp,{ "CODIGO",	"C", 10, 0})
		aAdd(aStruTmp,{ "DESCRI",	"C", 150,0})
	
		cTmp := CriaTrab(aStruTmp, .T.)
		dbUseArea(.T., , cTmp, "TMP", .F.)     
		
		dbSelectArea("TMP")
		Append From (cPathArc) Delimited With ","
		dbGoTop()
	
		//Inicia regla de procesamiento
		ProcRegua( Reccount() )
	
		Do  While !TMP->(Eof())
			IncProc()
	
			//Inicializa campos y arreglos para items                                                                    //Subcuenta   //No tiene Subcuenta
	  		aAdd(aCuentas,{xFilial("CWD"),TMP->CODIGO,TMP->DESCRI,TMP->NIVEL})    
			TMP->(dbSkip())
		Enddo
		If len(aCuentas)>0 //Se agrega la cuenta NO APLICA
			aAdd(aCuentas,{xFilial("CWD"),"NO APLICA","No aplica SAT","1" })
		Endif    
		
		TMP->(dbCloseArea())
		FErase(AllTrim(cTmp)+GetDBExtension())
	
	End Sequence      

Elseif nOpc == 2
	aAdd(aCuentas,{xFilial("CWD"),"100","Activo","1" })
	aAdd(aCuentas,{xFilial("CWD"),"100.01","Activo a corto plazo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"101","Caja","1" })
	aAdd(aCuentas,{xFilial("CWD"),"101.01","Caja y efectivo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"102","Bancos","1" })
	aAdd(aCuentas,{xFilial("CWD"),"102.01","Bancos nacionales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"102.02","Bancos extranjeros","2" })
	aAdd(aCuentas,{xFilial("CWD"),"103","Inversiones","1" })
	aAdd(aCuentas,{xFilial("CWD"),"103.01","Inversiones temporales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"103.02","Inversiones en fideicomisos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"103.03","Otras inversiones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"104","Otros instrumentos financieros","1" })
	aAdd(aCuentas,{xFilial("CWD"),"104.01","Otros instrumentos financieros","2" })
	aAdd(aCuentas,{xFilial("CWD"),"105","Clientes","1" })
	aAdd(aCuentas,{xFilial("CWD"),"105.01","Clientes nacionales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"105.02","Clientes extranjeros","2" })
	aAdd(aCuentas,{xFilial("CWD"),"105.03","Clientes nacionales parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"105.04","Clientes extranjeros parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"106","Cuentas y documentos por cobrar a corto plazo","1" })
	aAdd(aCuentas,{xFilial("CWD"),"106.01","Cuentas y documentos por cobrar a corto plazo nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"106.02","Cuentas y documentos por cobrar a corto plazo extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"106.03","Cuentas y documentos por cobrar a corto plazo nacional parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"106.04","Cuentas y documentos por cobrar a corto plazo extranjero parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"106.05","Intereses por cobrar a corto plazo nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"106.06","Intereses por cobrar a corto plazo extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"106.07","Intereses por cobrar a corto plazo nacional parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"106.08","Intereses por cobrar a corto plazo extranjero parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"106.09","Otras cuentas y documentos por cobrar a corto plazo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"106.10","Otras cuentas y documentos por cobrar a corto plazo parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"107","Deudores diversos","1" })
	aAdd(aCuentas,{xFilial("CWD"),"107.01","Funcionarios y empleados","2" })
	aAdd(aCuentas,{xFilial("CWD"),"107.02","Socios y accionistas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"107.03","Partes relacionadas nacionales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"107.04","Partes relacionadas extranjeros","2" })
	aAdd(aCuentas,{xFilial("CWD"),"107.05","Otros deudores diversos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"108","Estimaci๓n de cuentas incobrables","1" })
	aAdd(aCuentas,{xFilial("CWD"),"108.01","Estimaci๓n de cuentas incobrables nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"108.02","Estimaci๓n de cuentas incobrables extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"108.03","Estimaci๓n de cuentas incobrables nacional parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"108.04","Estimaci๓n de cuentas incobrables extranjero parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"109","Pagos anticipados","1" })
	aAdd(aCuentas,{xFilial("CWD"),"109.01","Seguros y fianzas pagados por anticipado nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"109.02","Seguros y fianzas pagados por anticipado extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"109.03","Seguros y fianzas pagados por anticipado nacional parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"109.04","Seguros y fianzas pagados por anticipado extranjero parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"109.05","Rentas pagados por anticipado nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"109.06","Rentas pagados por anticipado extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"109.07","Rentas pagados por anticipado nacional parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"109.08","Rentas pagados por anticipado extranjero parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"109.09","Intereses pagados por anticipado nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"109.10","Intereses pagados por anticipado extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"109.11","Intereses pagados por anticipado nacional parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"109.12","Intereses pagados por anticipado extranjero parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"109.13","Factoraje financiero pagados por anticipado nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"109.14","Factoraje financiero pagados por anticipado extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"109.15","Factoraje financiero pagados por anticipado nacional parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"109.16","Factoraje financiero pagados por anticipado extranjero parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"109.17","Arrendamiento financiero pagados por anticipado nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"109.18","Arrendamiento financiero pagados por anticipado extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"109.19","Arrendamiento financiero pagados por anticipado nacional parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"109.20","Arrendamiento financiero pagados por anticipado extranjero parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"109.21","P้rdida por deterioro de pagos anticipados","2" })
	aAdd(aCuentas,{xFilial("CWD"),"109.22","Derechos fiduciarios","2" })
	aAdd(aCuentas,{xFilial("CWD"),"109.23","Otros pagos anticipados","2" })
	aAdd(aCuentas,{xFilial("CWD"),"110","Subsidio al empleo por aplicar","1" })
	aAdd(aCuentas,{xFilial("CWD"),"110.01","Subsidio al empleo por aplicar","2" })
	aAdd(aCuentas,{xFilial("CWD"),"111","Cr้dito al diesel por acreditar","1" })
	aAdd(aCuentas,{xFilial("CWD"),"111.01","Cr้dito al diesel por acreditar","2" })
	aAdd(aCuentas,{xFilial("CWD"),"112","Otros estํmulos","1" })
	aAdd(aCuentas,{xFilial("CWD"),"112.01","Otros estํmulos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"113","Impuestos a favor","1" })
	aAdd(aCuentas,{xFilial("CWD"),"113.01","IVA a favor","2" })
	aAdd(aCuentas,{xFilial("CWD"),"113.02","ISR a favor","2" })
	aAdd(aCuentas,{xFilial("CWD"),"113.03","IETU a favor","2" })
	aAdd(aCuentas,{xFilial("CWD"),"113.04","IDE a favor","2" })
	aAdd(aCuentas,{xFilial("CWD"),"113.05","IA a favor","2" })
	aAdd(aCuentas,{xFilial("CWD"),"113.06","Subsidio al empleo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"113.07","Pago de lo indebido","2" })
	aAdd(aCuentas,{xFilial("CWD"),"113.08","Otros impuestos a favor","2" })
	aAdd(aCuentas,{xFilial("CWD"),"114","Pagos provisionales","1" })
	aAdd(aCuentas,{xFilial("CWD"),"114.01","Pagos provisionales de ISR","2" })
	aAdd(aCuentas,{xFilial("CWD"),"115","Inventario","1" })
	aAdd(aCuentas,{xFilial("CWD"),"115.01","Inventario","2" })
	aAdd(aCuentas,{xFilial("CWD"),"115.02","Materia prima y materiales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"115.03","Producci๓n en proceso","2" })
	aAdd(aCuentas,{xFilial("CWD"),"115.04","Productos terminados","2" })
	aAdd(aCuentas,{xFilial("CWD"),"115.05","Mercancํas en trแnsito","2" })
	aAdd(aCuentas,{xFilial("CWD"),"115.06","Mercancํas en poder de terceros","2" })
	aAdd(aCuentas,{xFilial("CWD"),"115.07","Otros","2" })
	aAdd(aCuentas,{xFilial("CWD"),"116","Estimaci๓n de inventarios obsoletos y de lento movimiento","1" })
	aAdd(aCuentas,{xFilial("CWD"),"116.01","Estimaci๓n de inventarios obsoletos y de lento movimiento","2" })
	aAdd(aCuentas,{xFilial("CWD"),"117","Obras en proceso de inmuebles","1" })
	aAdd(aCuentas,{xFilial("CWD"),"117.01","Obras en proceso de inmuebles","2" })
	aAdd(aCuentas,{xFilial("CWD"),"118","Impuestos acreditables pagados","1" })
	aAdd(aCuentas,{xFilial("CWD"),"118.01","IVA acreditable pagado","2" })
	aAdd(aCuentas,{xFilial("CWD"),"118.02","IVA acreditable de importaci๓n pagado","2" })
	aAdd(aCuentas,{xFilial("CWD"),"118.03","IEPS acreditable pagado","2" })
	aAdd(aCuentas,{xFilial("CWD"),"118.04","IEPS pagado en importaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"119","Impuestos acreditables por pagar","1" })
	aAdd(aCuentas,{xFilial("CWD"),"119.01","IVA pendiente de pago","2" })
	aAdd(aCuentas,{xFilial("CWD"),"119.02","IVA de importaci๓n pendiente de pago","2" })
	aAdd(aCuentas,{xFilial("CWD"),"119.03","IEPS pendiente de pago","2" })
	aAdd(aCuentas,{xFilial("CWD"),"119.04","IEPS pendiente de pago en importaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"120","Anticipo a proveedores","1" })
	aAdd(aCuentas,{xFilial("CWD"),"120.01","Anticipo a proveedores nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"120.02","Anticipo a proveedores extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"120.03","Anticipo a proveedores nacional parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"120.04","Anticipo a proveedores extranjero parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"121","Otros activos a corto plazo","1" })
	aAdd(aCuentas,{xFilial("CWD"),"121.01","Otros activos a corto plazo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"151","Terrenos","1" })
	aAdd(aCuentas,{xFilial("CWD"),"151.01","Terrenos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"152","Edificios","1" })
	aAdd(aCuentas,{xFilial("CWD"),"152.01","Edificios","2" })
	aAdd(aCuentas,{xFilial("CWD"),"153","Maquinaria y equipo","1" })
	aAdd(aCuentas,{xFilial("CWD"),"153.01","Maquinaria y equipo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"154","Autom๓viles","1" })
	aAdd(aCuentas,{xFilial("CWD"),"154.01","Autom๓viles","2" })
	aAdd(aCuentas,{xFilial("CWD"),"155","Mobiliario y equipo de oficina","1" })
	aAdd(aCuentas,{xFilial("CWD"),"155.01","Mobiliario y equipo de oficina","2" })
	aAdd(aCuentas,{xFilial("CWD"),"156","Equipo de c๓mputo","1" })
	aAdd(aCuentas,{xFilial("CWD"),"156.01","Equipo de c๓mputo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"157","Equipo de comunicaci๓n","1" })
	aAdd(aCuentas,{xFilial("CWD"),"157.01","Equipo de comunicaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"158","Activos biol๓gicos","1" })
	aAdd(aCuentas,{xFilial("CWD"),"158.01","Activos biol๓gicos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"159","Obras en proceso de activos fijos","1" })
	aAdd(aCuentas,{xFilial("CWD"),"159.01","Obras en proceso de activos fijos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"160","Otros activos fijos","1" })
	aAdd(aCuentas,{xFilial("CWD"),"160.01","Otros activos fijos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"161","Ferrocarriles","1" })
	aAdd(aCuentas,{xFilial("CWD"),"161.01","Ferrocarriles","2" })
	aAdd(aCuentas,{xFilial("CWD"),"162","Embarcaciones","1" })
	aAdd(aCuentas,{xFilial("CWD"),"162.01","Embarcaciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"163","Aviones","1" })
	aAdd(aCuentas,{xFilial("CWD"),"163.01","Aviones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"164","Troqueles","1" })
	aAdd(aCuentas,{xFilial("CWD"),"164.01","Troqueles","2" })
	aAdd(aCuentas,{xFilial("CWD"),"165","Equipo de comunicaciones telef๓nicas","1" })
	aAdd(aCuentas,{xFilial("CWD"),"165.01","Equipo de comunicaciones telef๓nicas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"166","Equipo de comunicaci๓n satelital","1" })
	aAdd(aCuentas,{xFilial("CWD"),"166.01","Equipo de comunicaci๓n satelital","2" })
	aAdd(aCuentas,{xFilial("CWD"),"167","Equipo de adaptaciones para personas con capacidades diferentes","1" })
	aAdd(aCuentas,{xFilial("CWD"),"167.01","Equipo de adaptaciones para personas con capacidades diferentes","2" })
	aAdd(aCuentas,{xFilial("CWD"),"168","Maquinaria y equipo de generaci๓n de energํa de fuentes renovables o de sistemas de cogeneraci๓n de electricidad eficiente","1" })
	aAdd(aCuentas,{xFilial("CWD"),"168.01","Maquinaria y equipo de generaci๓n de energํa de fuentes renovables o de sistemas de cogeneraci๓n de electricidad eficiente","2" })
	aAdd(aCuentas,{xFilial("CWD"),"169","Otra maquinaria y equipo","1" })
	aAdd(aCuentas,{xFilial("CWD"),"169.01","Otra maquinaria y equipo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"170","Adaptaciones y mejoras","1" })
	aAdd(aCuentas,{xFilial("CWD"),"170.01","Adaptaciones y mejoras","2" })
	aAdd(aCuentas,{xFilial("CWD"),"171","Depreciaci๓n acumulada de activos fijos","1" })
	aAdd(aCuentas,{xFilial("CWD"),"171.01","Depreciaci๓n acumulada de edificios","2" })
	aAdd(aCuentas,{xFilial("CWD"),"171.02","Depreciaci๓n acumulada de maquinaria y equipo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"171.03","Depreciaci๓n acumulada de autom๓viles","2" })
	aAdd(aCuentas,{xFilial("CWD"),"171.04","Depreciaci๓n acumulada de mobiliario y equipo de oficina","2" })
	aAdd(aCuentas,{xFilial("CWD"),"171.05","Depreciaci๓n acumulada de equipo de c๓mputo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"171.06","Depreciaci๓n acumulada de equipo de comunicaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"171.07","Depreciaci๓n acumulada de activos biol๓gicos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"171.08","Depreciaci๓n acumulada de otros activos fijos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"171.09","Depreciaci๓n acumulada de ferrocarriles","2" })
	aAdd(aCuentas,{xFilial("CWD"),"171.10","Depreciaci๓n acumulada de embarcaciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"171.11","Depreciaci๓n acumulada de aviones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"171.12","Depreciaci๓n acumulada de troqueles","2" })
	aAdd(aCuentas,{xFilial("CWD"),"171.13","Depreciaci๓n acumulada de equipo de comunicaciones telef๓nicas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"171.14","Depreciaci๓n acumulada de equipo de comunicaci๓n satelital","2" })
	aAdd(aCuentas,{xFilial("CWD"),"171.15","Depreciaci๓n acumulada de equipo de adaptaciones para personas con capacidades diferentes","2" })
	aAdd(aCuentas,{xFilial("CWD"),"171.16","Depreciaci๓n acumulada de maquinaria y equipo de generaci๓n de energํa de fuentes renovables o de sistemas de cogeneraci๓n de electricidad eficiente","2" })
	aAdd(aCuentas,{xFilial("CWD"),"171.17","Depreciaci๓n acumulada de adaptaciones y mejoras","2" })
	aAdd(aCuentas,{xFilial("CWD"),"171.18","Depreciaci๓n acumulada de otra maquinaria y equipo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"172","P้rdida por deterioro acumulado de activos fijos","1" })
	aAdd(aCuentas,{xFilial("CWD"),"172.01","P้rdida por deterioro acumulado de edificios","2" })
	aAdd(aCuentas,{xFilial("CWD"),"172.02","P้rdida por deterioro acumulado de maquinaria y equipo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"172.03","P้rdida por deterioro acumulado de autom๓viles","2" })
	aAdd(aCuentas,{xFilial("CWD"),"172.04","P้rdida por deterioro acumulado de mobiliario y equipo de oficina","2" })
	aAdd(aCuentas,{xFilial("CWD"),"172.05","P้rdida por deterioro acumulado de equipo de c๓mputo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"172.06","P้rdida por deterioro acumulado de equipo de comunicaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"172.07","P้rdida por deterioro acumulado de activos biol๓gicos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"172.08","P้rdida por deterioro acumulado de otros activos fijos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"172.09","P้rdida por deterioro acumulado de ferrocarriles","2" })
	aAdd(aCuentas,{xFilial("CWD"),"172.10","P้rdida por deterioro acumulado de embarcaciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"172.11","P้rdida por deterioro acumulado de aviones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"172.12","P้rdida por deterioro acumulado de troqueles","2" })
	aAdd(aCuentas,{xFilial("CWD"),"172.13","P้rdida por deterioro acumulado de equipo de comunicaciones telef๓nicas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"172.14","P้rdida por deterioro acumulado de equipo de comunicaci๓n satelital","2" })
	aAdd(aCuentas,{xFilial("CWD"),"172.15","P้rdida por deterioro acumulado de equipo de adaptaciones para personas con capacidades diferentes","2" })
	aAdd(aCuentas,{xFilial("CWD"),"172.16","P้rdida por deterioro acumulado de maquinaria y equipo de generaci๓n de energํa de fuentes renovables o de sistemas de cogeneraci๓n de electricidad ef","2" })
	aAdd(aCuentas,{xFilial("CWD"),"172.17","P้rdida por deterioro acumulado de adaptaciones y mejoras","2" })
	aAdd(aCuentas,{xFilial("CWD"),"172.18","P้rdida por deterioro acumulado de otra maquinaria y equipo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"173","Gastos diferidos","1" })
	aAdd(aCuentas,{xFilial("CWD"),"173.01","Gastos diferidos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"174","Gastos pre operativos","1" })
	aAdd(aCuentas,{xFilial("CWD"),"174.01","Gastos pre operativos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"175","Regalํas","1" })
	aAdd(aCuentas,{xFilial("CWD"),"175.01","Regalํas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"176","Activos intangibles","1" })
	aAdd(aCuentas,{xFilial("CWD"),"176.01","Activos intangibles","2" })
	aAdd(aCuentas,{xFilial("CWD"),"177","Gastos de organizaci๓n","1" })
	aAdd(aCuentas,{xFilial("CWD"),"177.01","Gastos de organizaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"178","Investigaci๓n y desarrollo de mercado","1" })
	aAdd(aCuentas,{xFilial("CWD"),"178.01","Investigaci๓n y desarrollo de mercado","2" })
	aAdd(aCuentas,{xFilial("CWD"),"179","Marcas y patentes","1" })
	aAdd(aCuentas,{xFilial("CWD"),"179.01","Marcas y patentes","2" })
	aAdd(aCuentas,{xFilial("CWD"),"180","Cr้dito mercantil","1" })
	aAdd(aCuentas,{xFilial("CWD"),"180.01","Cr้dito mercantil","2" })
	aAdd(aCuentas,{xFilial("CWD"),"181","Gastos de instalaci๓n","1" })
	aAdd(aCuentas,{xFilial("CWD"),"181.01","Gastos de instalaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"182","Otros activos diferidos","1" })
	aAdd(aCuentas,{xFilial("CWD"),"182.01","Otros activos diferidos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"183","Amortizaci๓n acumulada de activos diferidos","1" })
	aAdd(aCuentas,{xFilial("CWD"),"183.01","Amortizaci๓n acumulada de gastos diferidos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"183.02","Amortizaci๓n acumulada de gastos pre operativos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"183.03","Amortizaci๓n acumulada de regalํas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"183.04","Amortizaci๓n acumulada de activos intangibles","2" })
	aAdd(aCuentas,{xFilial("CWD"),"183.05","Amortizaci๓n acumulada de gastos de organizaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"183.06","Amortizaci๓n acumulada de investigaci๓n y desarrollo de mercado","2" })
	aAdd(aCuentas,{xFilial("CWD"),"183.07","Amortizaci๓n acumulada de marcas y patentes","2" })
	aAdd(aCuentas,{xFilial("CWD"),"183.08","Amortizaci๓n acumulada de cr้dito mercantil","2" })
	aAdd(aCuentas,{xFilial("CWD"),"183.09","Amortizaci๓n acumulada de gastos de instalaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"183.10","Amortizaci๓n acumulada de otros activos diferidos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"184","Dep๓sitos en garantํa","1" })
	aAdd(aCuentas,{xFilial("CWD"),"184.01","Dep๓sitos de fianzas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"184.02","Dep๓sitos de arrendamiento de bienes inmuebles","2" })
	aAdd(aCuentas,{xFilial("CWD"),"184.03","Otros dep๓sitos en garantํa","2" })
	aAdd(aCuentas,{xFilial("CWD"),"185","Impuestos diferidos","1" })
	aAdd(aCuentas,{xFilial("CWD"),"185.01","Impuestos diferidos ISR","2" })
	aAdd(aCuentas,{xFilial("CWD"),"186","Cuentas y documentos por cobrar a largo plazo","1" })
	aAdd(aCuentas,{xFilial("CWD"),"186.01","Cuentas y documentos por cobrar a largo plazo nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"186.02","Cuentas y documentos por cobrar a largo plazo extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"186.03","Cuentas y documentos por cobrar a largo plazo nacional parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"186.04","Cuentas y documentos por cobrar a largo plazo extranjero parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"186.05","Intereses por cobrar a largo plazo nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"186.06","Intereses por cobrar a largo plazo extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"186.07","Intereses por cobrar a largo plazo nacional parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"186.08","Intereses por cobrar a largo plazo extranjero parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"186.09","Otras cuentas y documentos por cobrar a largo plazo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"186.10","Otras cuentas y documentos por cobrar a largo plazo parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"187","Participaci๓n de los trabajadores en las utilidades diferidas","1" })
	aAdd(aCuentas,{xFilial("CWD"),"187.01","Participaci๓n de los trabajadores en las utilidades diferidas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"188","Inversiones permanentes en acciones","1" })
	aAdd(aCuentas,{xFilial("CWD"),"188.01","Inversiones a largo plazo en subsidiarias","2" })
	aAdd(aCuentas,{xFilial("CWD"),"188.02","Inversiones a largo plazo en asociadas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"188.03","Otras inversiones permanentes en acciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"189","Estimaci๓n por deterioro de inversiones permanentes en acciones","1" })
	aAdd(aCuentas,{xFilial("CWD"),"189.01","Estimaci๓n por deterioro de inversiones permanentes en acciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"190","Otros instrumentos financieros","1" })
	aAdd(aCuentas,{xFilial("CWD"),"190.01","Otros instrumentos financieros","2" })
	aAdd(aCuentas,{xFilial("CWD"),"191","Otros activos a largo plazo","1" })
	aAdd(aCuentas,{xFilial("CWD"),"191.01","Otros activos a largo plazo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"201","Proveedores","1" })
	aAdd(aCuentas,{xFilial("CWD"),"201.01","Proveedores nacionales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"201.02","Proveedores extranjeros","2" })
	aAdd(aCuentas,{xFilial("CWD"),"201.03","Proveedores nacionales parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"201.04","Proveedores extranjeros parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"202","Cuentas por pagar a corto plazo","1" })
	aAdd(aCuentas,{xFilial("CWD"),"202.01","Documentos por pagar bancario y financiero nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"202.02","Documentos por pagar bancario y financiero extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"202.03","Documentos y cuentas por pagar a corto plazo nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"202.04","Documentos y cuentas por pagar a corto plazo extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"202.05","Documentos y cuentas por pagar a corto plazo nacional parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"202.06","Documentos y cuentas por pagar a corto plazo extranjero parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"202.07","Intereses por pagar a corto plazo nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"202.08","Intereses por pagar a corto plazo extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"202.09","Intereses por pagar a corto plazo nacional parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"202.10","Intereses por pagar a corto plazo extranjero parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"202.11","Dividendo por pagar nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"202.12","Dividendo por pagar extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"203","Cobros anticipados a corto plazo","1" })
	aAdd(aCuentas,{xFilial("CWD"),"203.01","Rentas cobradas por anticipado a corto plazo nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"203.02","Rentas cobradas por anticipado a corto plazo extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"203.03","Rentas cobradas por anticipado a corto plazo nacional parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"203.04","Rentas cobradas por anticipado a corto plazo extranjero parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"203.05","Intereses cobrados por anticipado a corto plazo nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"203.06","Intereses cobrados por anticipado a corto plazo extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"203.07","Intereses cobrados por anticipado a corto plazo nacional parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"203.08","Intereses cobrados por anticipado a corto plazo extranjero parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"203.09","Factoraje financiero cobrados por anticipado a corto plazo nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"203.10","Factoraje financiero cobrados por anticipado a corto plazo extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"203.11","Factoraje financiero cobrados por anticipado a corto plazo nacional parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"203.12","Factoraje financiero cobrados por anticipado a corto plazo extranjero parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"203.13","Arrendamiento financiero cobrados por anticipado a corto plazo nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"203.14","Arrendamiento financiero cobrados por anticipado a corto plazo extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"203.15","Arrendamiento financiero cobrados por anticipado a corto plazo nacional parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"203.16","Arrendamiento financiero cobrados por anticipado a corto plazo extranjero parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"203.17","Derechos fiduciarios","2" })
	aAdd(aCuentas,{xFilial("CWD"),"203.18","Otros cobros anticipados","2" })
	aAdd(aCuentas,{xFilial("CWD"),"204","Instrumentos financieros a corto plazo","1" })
	aAdd(aCuentas,{xFilial("CWD"),"204.01","Instrumentos financieros a corto plazo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"205","Acreedores diversos a corto plazo","1" })
	aAdd(aCuentas,{xFilial("CWD"),"205.01","Socios","2" })
	aAdd(aCuentas,{xFilial("CWD"),"205.02","Acreedores diversos a corto plazo nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"205.03","Acreedores diversos a corto plazo extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"205.04","Acreedores diversos a corto plazo nacional parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"205.05","Acreedores diversos a corto plazo extranjero parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"205.06","Otros acreedores diversos a corto plazo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"206","Anticipo de cliente","1" })
	aAdd(aCuentas,{xFilial("CWD"),"206.01","Anticipo de cliente nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"206.02","Anticipo de cliente extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"206.03","Anticipo de cliente nacional parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"206.04","Anticipo de cliente extranjero parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"206.05","Otros anticipos de clientes","2" })
	aAdd(aCuentas,{xFilial("CWD"),"207","Impuestos trasladados","1" })
	aAdd(aCuentas,{xFilial("CWD"),"207.01","IVA trasladado","2" })
	aAdd(aCuentas,{xFilial("CWD"),"207.02","IEPS trasladado","2" })
	aAdd(aCuentas,{xFilial("CWD"),"208","Impuestos trasladados cobrados","1" })
	aAdd(aCuentas,{xFilial("CWD"),"208.01","IVA trasladado cobrado","2" })
	aAdd(aCuentas,{xFilial("CWD"),"208.02","IEPS trasladado cobrado","2" })
	aAdd(aCuentas,{xFilial("CWD"),"209","Impuestos trasladados no cobrados","1" })
	aAdd(aCuentas,{xFilial("CWD"),"209.01","IVA trasladado no cobrado","2" })
	aAdd(aCuentas,{xFilial("CWD"),"209.02","IEPS trasladado no cobrado","2" })
	aAdd(aCuentas,{xFilial("CWD"),"210","Provisi๓n de sueldos y salarios por pagar","1" })
	aAdd(aCuentas,{xFilial("CWD"),"210.01","Provisi๓n de sueldos y salarios por pagar","2" })
	aAdd(aCuentas,{xFilial("CWD"),"210.02","Provisi๓n de vacaciones por pagar","2" })
	aAdd(aCuentas,{xFilial("CWD"),"210.03","Provisi๓n de aguinaldo por pagar","2" })
	aAdd(aCuentas,{xFilial("CWD"),"210.04","Provisi๓n de fondo de ahorro por pagar","2" })
	aAdd(aCuentas,{xFilial("CWD"),"210.05","Provisi๓n de asimilados a salarios por pagar","2" })
	aAdd(aCuentas,{xFilial("CWD"),"210.06","Provisi๓n de anticipos o remanentes por distribuir","2" })
	aAdd(aCuentas,{xFilial("CWD"),"210.07","Provisi๓n de otros sueldos y salarios por pagar","2" })
	aAdd(aCuentas,{xFilial("CWD"),"211","Provisi๓n de contribuciones de seguridad social por pagar","1" })
	aAdd(aCuentas,{xFilial("CWD"),"211.01","Provisi๓n de IMSS patronal por pagar","2" })
	aAdd(aCuentas,{xFilial("CWD"),"211.02","Provisi๓n de SAR por pagar","2" })
	aAdd(aCuentas,{xFilial("CWD"),"211.03","Provisi๓n de infonavit por pagar","2" })
	aAdd(aCuentas,{xFilial("CWD"),"212","Provisi๓n de impuesto estatal sobre n๓mina por pagar","1" })
	aAdd(aCuentas,{xFilial("CWD"),"212.01","Provisi๓n de impuesto estatal sobre n๓mina por pagar","2" })
	aAdd(aCuentas,{xFilial("CWD"),"213","Impuestos y derechos por pagar","1" })
	aAdd(aCuentas,{xFilial("CWD"),"213.01","IVA por pagar","2" })
	aAdd(aCuentas,{xFilial("CWD"),"213.02","IEPS por pagar","2" })
	aAdd(aCuentas,{xFilial("CWD"),"213.03","ISR por pagar","2" })
	aAdd(aCuentas,{xFilial("CWD"),"213.04","Impuesto estatal sobre n๓mina por pagar","2" })
	aAdd(aCuentas,{xFilial("CWD"),"213.05","Impuesto estatal y municipal por pagar","2" })
	aAdd(aCuentas,{xFilial("CWD"),"213.06","Derechos por pagar","2" })
	aAdd(aCuentas,{xFilial("CWD"),"213.07","Otros impuestos por pagar","2" })
	aAdd(aCuentas,{xFilial("CWD"),"214","Dividendos por pagar","1" })
	aAdd(aCuentas,{xFilial("CWD"),"214.01","Dividendos por pagar","2" })
	aAdd(aCuentas,{xFilial("CWD"),"215","PTU por pagar","1" })
	aAdd(aCuentas,{xFilial("CWD"),"215.01","PTU por pagar","2" })
	aAdd(aCuentas,{xFilial("CWD"),"215.02","PTU por pagar de ejercicios anteriores","2" })
	aAdd(aCuentas,{xFilial("CWD"),"215.03","Provisi๓n de PTU por pagar","2" })
	aAdd(aCuentas,{xFilial("CWD"),"216","Impuestos retenidos","1" })
	aAdd(aCuentas,{xFilial("CWD"),"216.01","Impuestos retenidos de ISR por sueldos y salarios","2" })
	aAdd(aCuentas,{xFilial("CWD"),"216.02","Impuestos retenidos de ISR por asimilados a salarios","2" })
	aAdd(aCuentas,{xFilial("CWD"),"216.03","Impuestos retenidos de ISR por arrendamiento","2" })
	aAdd(aCuentas,{xFilial("CWD"),"216.04","Impuestos retenidos de ISR por servicios profesionales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"216.05","Impuestos retenidos de ISR por dividendos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"216.06","Impuestos retenidos de ISR por intereses","2" })
	aAdd(aCuentas,{xFilial("CWD"),"216.07","Impuestos retenidos de ISR por pagos al extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"216.08","Impuestos retenidos de ISR por venta de acciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"216.09","Impuestos retenidos de ISR por venta de partes sociales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"216.10","Impuestos retenidos de IVA","2" })
	aAdd(aCuentas,{xFilial("CWD"),"216.11","Retenciones de IMSS a los trabajadores","2" })
	aAdd(aCuentas,{xFilial("CWD"),"216.12","Otras impuestos retenidos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"217","Pagos realizados por cuenta de terceros","1" })
	aAdd(aCuentas,{xFilial("CWD"),"217.01","Pagos realizados por cuenta de terceros","2" })
	aAdd(aCuentas,{xFilial("CWD"),"218","Otros pasivos a corto plazo","1" })
	aAdd(aCuentas,{xFilial("CWD"),"218.01","Otros pasivos a corto plazo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"251","Acreedores diversos a largo plazo","1" })
	aAdd(aCuentas,{xFilial("CWD"),"251.01","Socios","2" })
	aAdd(aCuentas,{xFilial("CWD"),"251.02","Acreedores diversos a largo plazo nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"251.03","Acreedores diversos a largo plazo extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"251.04","Acreedores diversos a largo plazo nacional parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"251.05","Acreedores diversos a largo plazo extranjero parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"251.06","Otros acreedores diversos a largo plazo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"252","Cuentas por pagar a largo plazo","1" })
	aAdd(aCuentas,{xFilial("CWD"),"252.01","Documentos bancarios y financieros por pagar a largo plazo nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"252.02","Documentos bancarios y financieros por pagar a largo plazo extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"252.03","Documentos y cuentas por pagar a largo plazo nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"252.04","Documentos y cuentas por pagar a largo plazo extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"252.05","Documentos y cuentas por pagar a largo plazo nacional parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"252.06","Documentos y cuentas por pagar a largo plazo extranjero parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"252.07","Hipotecas por pagar a largo plazo nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"252.08","Hipotecas por pagar a largo plazo extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"252.09","Hipotecas por pagar a largo plazo nacional parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"252.10","Hipotecas por pagar a largo plazo extranjero parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"252.11","Intereses por pagar a largo plazo nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"252.12","Intereses por pagar a largo plazo extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"252.13","Intereses por pagar a largo plazo nacional parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"252.14","Intereses por pagar a largo plazo extranjero parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"252.15","Dividendos por pagar nacionales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"252.16","Dividendos por pagar extranjeros","2" })
	aAdd(aCuentas,{xFilial("CWD"),"252.17","Otras cuentas y documentos por pagar a largo plazo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"253","Cobros anticipados a largo plazo","1" })
	aAdd(aCuentas,{xFilial("CWD"),"253.01","Rentas cobradas por anticipado a largo plazo nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"253.02","Rentas cobradas por anticipado a largo plazo extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"253.03","Rentas cobradas por anticipado a largo plazo nacional parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"253.04","Rentas cobradas por anticipado a largo plazo extranjero parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"253.05","Intereses cobrados por anticipado a largo plazo nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"253.06","Intereses cobrados por anticipado a largo plazo extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"253.07","Intereses cobrados por anticipado a largo plazo nacional parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"253.08","Intereses cobrados por anticipado a largo plazo extranjero parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"253.09","Factoraje financiero cobrados por anticipado a largo plazo nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"253.10","Factoraje financiero cobrados por anticipado a largo plazo extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"253.11","Factoraje financiero cobrados por anticipado a largo plazo nacional parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"253.12","Factoraje financiero cobrados por anticipado a largo plazo extranjero parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"253.13","Arrendamiento financiero cobrados por anticipado a largo plazo nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"253.14","Arrendamiento financiero cobrados por anticipado a largo plazo extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"253.15","Arrendamiento financiero cobrados por anticipado a largo plazo nacional parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"253.16","Arrendamiento financiero cobrados por anticipado a largo plazo extranjero parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"253.17","Derechos fiduciarios","2" })
	aAdd(aCuentas,{xFilial("CWD"),"253.18","Otros cobros anticipados","2" })
	aAdd(aCuentas,{xFilial("CWD"),"254","Instrumentos financieros a largo plazo","1" })
	aAdd(aCuentas,{xFilial("CWD"),"254.01","Instrumentos financieros a largo plazo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"255","Pasivos por beneficios a los empleados a largo plazo","1" })
	aAdd(aCuentas,{xFilial("CWD"),"255.01","Pasivos por beneficios a los empleados a largo plazo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"256","Otros pasivos a largo plazo","1" })
	aAdd(aCuentas,{xFilial("CWD"),"256.01","Otros pasivos a largo plazo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"257","Participaci๓n de los trabajadores en las utilidades diferida","1" })
	aAdd(aCuentas,{xFilial("CWD"),"257.01","Participaci๓n de los trabajadores en las utilidades diferida","2" })
	aAdd(aCuentas,{xFilial("CWD"),"258","Obligaciones contraํdas de fideicomisos","1" })
	aAdd(aCuentas,{xFilial("CWD"),"258.01","Obligaciones contraํdas de fideicomisos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"259","Impuestos diferidos","1" })
	aAdd(aCuentas,{xFilial("CWD"),"259.01","ISR diferido","2" })
	aAdd(aCuentas,{xFilial("CWD"),"259.02","ISR por dividendo diferido","2" })
	aAdd(aCuentas,{xFilial("CWD"),"259.03","Otros impuestos diferidos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"260","Pasivos diferidos","1" })
	aAdd(aCuentas,{xFilial("CWD"),"260.01","Pasivos diferidos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"301","Capital social","1" })
	aAdd(aCuentas,{xFilial("CWD"),"301.01","Capital fijo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"301.02","Capital variable","2" })
	aAdd(aCuentas,{xFilial("CWD"),"301.03","Aportaciones para futuros aumentos de capital","2" })
	aAdd(aCuentas,{xFilial("CWD"),"301.04","Prima en suscripci๓n de acciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"301.05","Prima en suscripci๓n de partes sociales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"302","Patrimonio","1" })
	aAdd(aCuentas,{xFilial("CWD"),"302.01","Patrimonio","2" })
	aAdd(aCuentas,{xFilial("CWD"),"302.02","Aportaci๓n patrimonial","2" })
	aAdd(aCuentas,{xFilial("CWD"),"302.03","D้ficit o remanente del ejercicio","2" })
	aAdd(aCuentas,{xFilial("CWD"),"303","Reserva legal","1" })
	aAdd(aCuentas,{xFilial("CWD"),"303.01","Reserva legal","2" })
	aAdd(aCuentas,{xFilial("CWD"),"304","Resultado de ejercicios anteriores","1" })
	aAdd(aCuentas,{xFilial("CWD"),"304.01","Utilidad de ejercicios anteriores","2" })
	aAdd(aCuentas,{xFilial("CWD"),"304.02","P้rdida de ejercicios anteriores","2" })
	aAdd(aCuentas,{xFilial("CWD"),"304.03","Resultado integral de ejercicios anteriores","2" })
	aAdd(aCuentas,{xFilial("CWD"),"304.04","D้ficit o remanente de ejercicio anteriores","2" })
	aAdd(aCuentas,{xFilial("CWD"),"305","Resultado del ejercicio","1" })
	aAdd(aCuentas,{xFilial("CWD"),"305.01","Utilidad del ejercicio","2" })
	aAdd(aCuentas,{xFilial("CWD"),"305.02","P้rdida del ejercicio","2" })
	aAdd(aCuentas,{xFilial("CWD"),"305.03","Resultado integral","2" })
	aAdd(aCuentas,{xFilial("CWD"),"306","Otras cuentas de capital","1" })
	aAdd(aCuentas,{xFilial("CWD"),"306.01","Otras cuentas de capital","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401","Ingresos","1" })
	aAdd(aCuentas,{xFilial("CWD"),"401.01","Ventas y/o servicios gravados a la tasa general","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.02","Ventas y/o servicios gravados a la tasa general de contado","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.03","Ventas y/o servicios gravados a la tasa general a cr้dito","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.04","Ventas y/o servicios gravados al 0%","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.05","Ventas y/o servicios gravados al 0% de contado","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.06","Ventas y/o servicios gravados al 0% a cr้dito","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.07","Ventas y/o servicios exentos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.08","Ventas y/o servicios exentos de contado","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.09","Ventas y/o servicios exentos a cr้dito","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.10","Ventas y/o servicios gravados a la tasa general nacionales partes relacionadas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.11","Ventas y/o servicios gravados a la tasa general extranjeros partes relacionadas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.12","Ventas y/o servicios gravados al 0% nacionales partes relacionadas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.13","Ventas y/o servicios gravados al 0% extranjeros partes relacionadas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.14","Ventas y/o servicios exentos nacionales partes relacionadas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.15","Ventas y/o servicios exentos extranjeros partes relacionadas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.16","Ingresos por servicios administrativos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.17","Ingresos por servicios administrativos nacionales partes relacionadas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.18","Ingresos por servicios administrativos extranjeros partes relacionadas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.19","Ingresos por servicios profesionales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.20","Ingresos por servicios profesionales nacionales partes relacionadas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.21","Ingresos por servicios profesionales extranjeros partes relacionadas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.22","Ingresos por arrendamiento","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.23","Ingresos por arrendamiento nacionales partes relacionadas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.24","Ingresos por arrendamiento extranjeros partes relacionadas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.25","Ingresos por exportaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.26","Ingresos por comisiones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.27","Ingresos por maquila","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.28","Ingresos por coordinados","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.29","Ingresos por regalํas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.30","Ingresos por asistencia t้cnica","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.31","Ingresos por donativos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.32","Ingresos por intereses (actividad propia)","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.33","Ingresos de copropiedad","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.34","Ingresos por fideicomisos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.35","Ingresos por factoraje financiero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.36","Ingresos por arrendamiento financiero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.37","Ingresos de extranjeros con establecimiento en el paํs","2" })
	aAdd(aCuentas,{xFilial("CWD"),"401.38","Otros ingresos propios","2" })
	aAdd(aCuentas,{xFilial("CWD"),"402","Devoluciones","1" })
	aAdd(aCuentas,{xFilial("CWD"),"402.01","Devoluciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"402.02","Devoluciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"402.03","Devoluciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"402.04","Devoluciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"403","Otros ingresos","1" })
	aAdd(aCuentas,{xFilial("CWD"),"403.01","Otros Ingresos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"403.02","Otros ingresos nacionales parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"403.03","Otros ingresos extranjeros parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"403.04","Ingresos por operaciones discontinuas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"403.05","Ingresos por condonaci๓n de adeudo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"501","Costo de venta y/o servicio","1" })
	aAdd(aCuentas,{xFilial("CWD"),"501.01","Costo de venta","2" })
	aAdd(aCuentas,{xFilial("CWD"),"501.02","Costo de servicios (Mano de obra)","2" })
	aAdd(aCuentas,{xFilial("CWD"),"501.03","Materia prima directa utilizada para la producci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"501.04","Materia prima consumida en el proceso productivo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"501.05","Mano de obra directa consumida","2" })
	aAdd(aCuentas,{xFilial("CWD"),"501.06","Mano de obra directa","2" })
	aAdd(aCuentas,{xFilial("CWD"),"501.07","Cargos indirectos de producci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"501.08","Otros conceptos de costo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"502","Compras","1" })
	aAdd(aCuentas,{xFilial("CWD"),"502.01","Compras nacionales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"502.02","Compras nacionales parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"502.03","Compras de Importaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"502.04","Compras de Importaci๓n partes relacionadas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"503","Devoluciones","1" })
	aAdd(aCuentas,{xFilial("CWD"),"503.01","Devoluciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"504","Otras cuentas de costos","1" })
	aAdd(aCuentas,{xFilial("CWD"),"504.01","Gastos indirectos de fabricaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"504.02","Gastos indirectos de fabricaci๓n de partes relacionadas nacionales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"504.03","Gastos indirectos de fabricaci๓n de partes relacionadas extranjeras","2" })
	aAdd(aCuentas,{xFilial("CWD"),"504.04","Otras cuentas de costos incurridos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"504.05","Otras cuentas de costos incurridos con partes relacionadas nacionales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"504.06","Otras cuentas de costos incurridos con partes relacionadas extranjeras","2" })
	aAdd(aCuentas,{xFilial("CWD"),"504.07","Depreciaci๓n de edificios","2" })
	aAdd(aCuentas,{xFilial("CWD"),"504.08","Depreciaci๓n de maquinaria y equipo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"504.09","Depreciaci๓n de autom๓viles","2" })
	aAdd(aCuentas,{xFilial("CWD"),"504.10","Depreciaci๓n de mobiliario y equipo de oficina","2" })
	aAdd(aCuentas,{xFilial("CWD"),"504.11","Depreciaci๓n de equipo de c๓mputo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"504.12","Depreciaci๓n de equipo de comunicaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"504.13","Depreciaci๓n de activos biol๓gicos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"504.14","Depreciaci๓n de otros activos fijos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"504.15","Depreciaci๓n de ferrocarriles","2" })
	aAdd(aCuentas,{xFilial("CWD"),"504.16","Depreciaci๓n de embarcaciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"504.17","Depreciaci๓n de aviones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"504.18","Depreciaci๓n de troqueles","2" })
	aAdd(aCuentas,{xFilial("CWD"),"504.19","Depreciaci๓n de equipo de comunicaciones telef๓nicas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"504.20","Depreciaci๓n de equipo de comunicaci๓n satelital","2" })
	aAdd(aCuentas,{xFilial("CWD"),"504.21","Depreciaci๓n de equipo de adaptaciones para personas con capacidades diferentes","2" })
	aAdd(aCuentas,{xFilial("CWD"),"504.22","Depreciaci๓n de maquinaria y equipo de generaci๓n de energํa de fuentes renovables o de sistemas de cogeneraci๓n de electricidad eficiente","2" })
	aAdd(aCuentas,{xFilial("CWD"),"504.23","Depreciaci๓n de adaptaciones y mejoras","2" })
	aAdd(aCuentas,{xFilial("CWD"),"504.24","Depreciaci๓n de otra maquinaria y equipo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"504.25","Otras cuentas de costos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"505","Costo de activo fijo","1" })
	aAdd(aCuentas,{xFilial("CWD"),"505.01","Costo por venta de activo fijo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"505.01","Costo por baja de activo fijo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601","Gastos generales","1" })
	aAdd(aCuentas,{xFilial("CWD"),"601.01","Sueldos y salarios","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.02","Compensaciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.03","Tiempos extras","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.04","Premios de asistencia","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.05","Premios de puntualidad","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.06","Vacaciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.07","Prima vacacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.08","Prima dominical","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.09","Dํas festivos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.10","Gratificaciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.11","Primas de antigüedad","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.12","Aguinaldo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.13","Indemnizaciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.14","Destajo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.15","Despensa","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.16","Transporte","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.17","Servicio m้dico","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.18","Ayuda en gastos funerarios","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.19","Fondo de ahorro","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.20","Cuotas sindicales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.21","PTU","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.22","Estํmulo al personal","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.23","Previsi๓n social","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.24","Aportaciones para el plan de jubilaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.25","Otras prestaciones al personal","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.26","Cuotas al IMSS","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.27","Aportaciones al infonavit","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.28","Aportaciones al SAR","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.29","Impuesto estatal sobre n๓minas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.30","Otras aportaciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.31","Asimilados a salarios","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.32","Servicios administrativos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.33","Servicios administrativos partes relacionadas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.34","Honorarios a personas fํsicas residentes nacionales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.35","Honorarios a personas fํsicas residentes nacionales partes relacionadas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.36","Honorarios a personas fํsicas residentes del extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.37","Honorarios a personas fํsicas residentes del extranjero partes relacionadas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.38","Honorarios a personas morales residentes nacionales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.39","Honorarios a personas morales residentes nacionales partes relacionadas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.40","Honorarios a personas morales residentes del extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.41","Honorarios a personas morales residentes del extranjero partes relacionadas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.42","Honorarios aduanales personas fํsicas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.43","Honorarios aduanales personas morales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.44","Honorarios al consejo de administraci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.45","Arrendamiento a personas fํsicas residentes nacionales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.46","Arrendamiento a personas morales residentes nacionales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.47","Arrendamiento a residentes del extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.48","Combustibles y lubricantes","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.49","Viแticos y gastos de viaje","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.50","Tel้fono","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.51","Agua","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.52","Energํa el้ctrica","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.53","Vigilancia y seguridad","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.54","Limpieza","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.55","Papelerํa y artํculos de oficina","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.56","Mantenimiento y conservaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.57","Seguros y fianzas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.58","Otros impuestos y derechos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.59","Recargos fiscales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.60","Cuotas y suscripciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.61","Propaganda y publicidad","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.62","Capacitaci๓n al personal","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.63","Donativos y ayudas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.64","Asistencia t้cnica","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.65","Regalํas sujetas a otros porcentajes","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.66","Regalํas sujetas al 5%","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.67","Regalํas sujetas al 10%","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.68","Regalํas sujetas al 15%","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.69","Regalํas sujetas al 25%","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.70","Regalํas sujetas al 30%","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.71","Regalํas sin retenci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.72","Fletes y acarreos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.73","Gastos de importaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.74","Comisiones sobre ventas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.75","Comisiones por tarjetas de cr้dito","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.76","Patentes y marcas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.77","Uniformes","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.78","Prediales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.79","Gastos generales de urbanizaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.80","Gastos generales de construcci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.81","Fletes del extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.82","Recolecci๓n de bienes del sector agropecuario y/o ganadero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.83","Gastos no deducibles (sin requisitos fiscales)","2" })
	aAdd(aCuentas,{xFilial("CWD"),"601.84","Otros gastos generales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602","Gastos de venta","1" })
	aAdd(aCuentas,{xFilial("CWD"),"602.01","Sueldos y salarios","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.02","Compensaciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.03","Tiempos extras","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.04","Premios de asistencia","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.05","Premios de puntualidad","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.06","Vacaciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.07","Prima vacacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.08","Prima dominical","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.09","Dํas festivos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.10","Gratificaciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.11","Primas de antigüedad","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.12","Aguinaldo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.13","Indemnizaciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.14","Destajo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.15","Despensa","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.16","Transporte","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.17","Servicio m้dico","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.18","Ayuda en gastos funerarios","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.19","Fondo de ahorro","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.20","Cuotas sindicales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.21","PTU","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.22","Estํmulo al personal","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.23","Previsi๓n social","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.24","Aportaciones para el plan de jubilaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.25","Otras prestaciones al personal","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.26","Cuotas al IMSS","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.27","Aportaciones al infonavit","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.28","Aportaciones al SAR","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.29","Impuesto estatal sobre n๓minas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.30","Otras aportaciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.31","Asimilados a salarios","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.32","Servicios administrativos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.33","Servicios administrativos partes relacionadas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.34","Honorarios a personas fํsicas residentes nacionales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.35","Honorarios a personas fํsicas residentes nacionales partes relacionadas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.36","Honorarios a personas fํsicas residentes del extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.37","Honorarios a personas fํsicas residentes del extranjero partes relacionadas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.38","Honorarios a personas morales residentes nacionales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.39","Honorarios a personas morales residentes nacionales partes relacionadas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.40","Honorarios a personas morales residentes del extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.41","Honorarios a personas morales residentes del extranjero partes relacionadas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.42","Honorarios aduanales personas fํsicas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.43","Honorarios aduanales personas morales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.44","Honorarios al consejo de administraci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.45","Arrendamiento a personas fํsicas residentes nacionales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.46","Arrendamiento a personas morales residentes nacionales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.47","Arrendamiento a residentes del extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.48","Combustibles y lubricantes","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.49","Viแticos y gastos de viaje","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.50","Tel้fono","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.51","Agua","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.52","Energํa el้ctrica","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.53","Vigilancia y seguridad","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.54","Limpieza","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.55","Papelerํa y artํculos de oficina","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.56","Mantenimiento y conservaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.57","Seguros y fianzas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.58","Otros impuestos y derechos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.59","Recargos fiscales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.60","Cuotas y suscripciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.61","Propaganda y publicidad","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.62","Capacitaci๓n al personal","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.63","Donativos y ayudas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.64","Asistencia t้cnica","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.65","Regalํas sujetas a otros porcentajes","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.66","Regalํas sujetas al 5%","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.67","Regalํas sujetas al 10%","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.68","Regalํas sujetas al 15%","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.69","Regalํas sujetas al 25%","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.70","Regalํas sujetas al 30%","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.71","Regalํas sin retenci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.72","Fletes y acarreos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.73","Gastos de importaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.74","Comisiones sobre ventas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.75","Comisiones por tarjetas de cr้dito","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.76","Patentes y marcas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.77","Uniformes","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.78","Prediales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.79","Gastos de venta de urbanizaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.80","Gastos de venta de construcci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.81","Fletes del extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.82","Recolecci๓n de bienes del sector agropecuario y/o ganadero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.83","Gastos no deducibles (sin requisitos fiscales)","2" })
	aAdd(aCuentas,{xFilial("CWD"),"602.84","Otros gastos de venta","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603","Gastos de administraci๓n","1" })
	aAdd(aCuentas,{xFilial("CWD"),"603.01","Sueldos y salarios","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.02","Compensaciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.03","Tiempos extras","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.04","Premios de asistencia","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.05","Premios de puntualidad","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.06","Vacaciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.07","Prima vacacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.08","Prima dominical","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.09","Dํas festivos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.10","Gratificaciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.11","Primas de antigüedad","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.12","Aguinaldo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.13","Indemnizaciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.14","Destajo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.15","Despensa","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.16","Transporte","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.17","Servicio m้dico","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.18","Ayuda en gastos funerarios","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.19","Fondo de ahorro","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.20","Cuotas sindicales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.21","PTU","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.22","Estํmulo al personal","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.23","Previsi๓n social","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.24","Aportaciones para el plan de jubilaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.25","Otras prestaciones al personal","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.26","Cuotas al IMSS","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.27","Aportaciones al infonavit","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.28","Aportaciones al SAR","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.29","Impuesto estatal sobre n๓minas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.30","Otras aportaciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.31","Asimilados a salarios","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.32","Servicios administrativos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.33","Servicios administrativos partes relacionadas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.34","Honorarios a personas fํsicas residentes nacionales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.35","Honorarios a personas fํsicas residentes nacionales partes relacionadas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.36","Honorarios a personas fํsicas residentes del extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.37","Honorarios a personas fํsicas residentes del extranjero partes relacionadas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.38","Honorarios a personas morales residentes nacionales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.39","Honorarios a personas morales residentes nacionales partes relacionadas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.40","Honorarios a personas morales residentes del extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.41","Honorarios a personas morales residentes del extranjero partes relacionadas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.42","Honorarios aduanales personas fํsicas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.43","Honorarios aduanales personas morales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.44","Honorarios al consejo de administraci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.45","Arrendamiento a personas fํsicas residentes nacionales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.46","Arrendamiento a personas morales residentes nacionales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.47","Arrendamiento a residentes del extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.48","Combustibles y lubricantes","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.49","Viแticos y gastos de viaje","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.50","Tel้fono","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.51","Agua","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.52","Energํa el้ctrica","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.53","Vigilancia y seguridad","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.54","Limpieza","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.55","Papelerํa y artํculos de oficina","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.56","Mantenimiento y conservaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.57","Seguros y fianzas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.58","Otros impuestos y derechos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.59","Recargos fiscales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.60","Cuotas y suscripciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.61","Propaganda y publicidad","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.62","Capacitaci๓n al personal","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.63","Donativos y ayudas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.64","Asistencia t้cnica","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.65","Regalํas sujetas a otros porcentajes","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.66","Regalํas sujetas al 5%","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.67","Regalํas sujetas al 10%","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.68","Regalํas sujetas al 15%","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.69","Regalํas sujetas al 25%","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.70","Regalํas sujetas al 30%","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.71","Regalํas sin retenci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.72","Fletes y acarreos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.73","Gastos de importaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.74","Patentes y marcas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.75","Uniformes","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.76","Prediales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.77","Gastos de administraci๓n de urbanizaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.78","Gastos de administraci๓n de construcci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.79","Fletes del extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.80","Recolecci๓n de bienes del sector agropecuario y/o ganadero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.81","Gastos no deducibles (sin requisitos fiscales)","2" })
	aAdd(aCuentas,{xFilial("CWD"),"603.82","Otros gastos de administraci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604","Gastos de fabricaci๓n","1" })
	aAdd(aCuentas,{xFilial("CWD"),"604.01","Sueldos y salarios","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.02","Compensaciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.03","Tiempos extras","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.04","Premios de asistencia","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.05","Premios de puntualidad","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.06","Vacaciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.07","Prima vacacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.08","Prima dominical","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.09","Dํas festivos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.10","Gratificaciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.11","Primas de antigüedad","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.12","Aguinaldo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.13","Indemnizaciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.14","Destajo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.15","Despensa","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.16","Transporte","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.17","Servicio m้dico","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.18","Ayuda en gastos funerarios","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.19","Fondo de ahorro","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.20","Cuotas sindicales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.21","PTU","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.22","Estํmulo al personal","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.23","Previsi๓n social","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.24","Aportaciones para el plan de jubilaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.25","Otras prestaciones al personal","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.26","Cuotas al IMSS","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.27","Aportaciones al infonavit","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.28","Aportaciones al SAR","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.29","Impuesto estatal sobre n๓minas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.30","Otras aportaciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.31","Asimilados a salarios","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.32","Servicios administrativos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.33","Servicios administrativos partes relacionadas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.34","Honorarios a personas fํsicas residentes nacionales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.35","Honorarios a personas fํsicas residentes nacionales partes relacionadas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.36","Honorarios a personas fํsicas residentes del extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.37","Honorarios a personas fํsicas residentes del extranjero partes relacionadas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.38","Honorarios a personas morales residentes nacionales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.39","Honorarios a personas morales residentes nacionales partes relacionadas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.40","Honorarios a personas morales residentes del extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.41","Honorarios a personas morales residentes del extranjero partes relacionadas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.42","Honorarios aduanales personas fํsicas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.43","Honorarios aduanales personas morales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.44","Honorarios al consejo de administraci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.45","Arrendamiento a personas fํsicas residentes nacionales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.46","Arrendamiento a personas morales residentes nacionales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.47","Arrendamiento a residentes del extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.48","Combustibles y lubricantes","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.49","Viแticos y gastos de viaje","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.50","Tel้fono","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.51","Agua","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.52","Energํa el้ctrica","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.53","Vigilancia y seguridad","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.54","Limpieza","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.55","Papelerํa y artํculos de oficina","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.56","Mantenimiento y conservaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.57","Seguros y fianzas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.58","Otros impuestos y derechos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.59","Recargos fiscales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.60","Cuotas y suscripciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.61","Propaganda y publicidad","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.62","Capacitaci๓n al personal","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.63","Donativos y ayudas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.64","Asistencia t้cnica","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.65","Regalํas sujetas a otros porcentajes","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.66","Regalํas sujetas al 5%","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.67","Regalํas sujetas al 10%","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.68","Regalํas sujetas al 15%","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.69","Regalํas sujetas al 25%","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.70","Regalํas sujetas al 30%","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.71","Regalํas sin retenci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.72","Fletes y acarreos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.73","Gastos de importaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.74","Patentes y marcas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.75","Uniformes","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.76","Prediales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.77","Gastos de fabricaci๓n de urbanizaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.78","Gastos de fabricaci๓n de construcci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.79","Fletes del extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.80","Recolecci๓n de bienes del sector agropecuario y/o ganadero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.81","Gastos no deducibles (sin requisitos fiscales)","2" })
	aAdd(aCuentas,{xFilial("CWD"),"604.82","Otros gastos de fabricaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"605","Mano de obra directa","1" })
	aAdd(aCuentas,{xFilial("CWD"),"605.01","Mano de obra","2" })
	aAdd(aCuentas,{xFilial("CWD"),"605.02","Sueldos y Salarios","2" })
	aAdd(aCuentas,{xFilial("CWD"),"605.03","Compensaciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"605.04","Tiempos extras","2" })
	aAdd(aCuentas,{xFilial("CWD"),"605.05","Premios de asistencia","2" })
	aAdd(aCuentas,{xFilial("CWD"),"605.06","Premios de puntualidad","2" })
	aAdd(aCuentas,{xFilial("CWD"),"605.07","Vacaciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"605.08","Prima vacacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"605.09","Prima dominical","2" })
	aAdd(aCuentas,{xFilial("CWD"),"605.10","Dํas festivos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"605.11","Gratificaciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"605.12","Primas de antigüedad","2" })
	aAdd(aCuentas,{xFilial("CWD"),"605.13","Aguinaldo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"605.14","Indemnizaciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"605.15","Destajo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"605.16","Despensa","2" })
	aAdd(aCuentas,{xFilial("CWD"),"605.17","Transporte","2" })
	aAdd(aCuentas,{xFilial("CWD"),"605.18","Servicio m้dico","2" })
	aAdd(aCuentas,{xFilial("CWD"),"605.19","Ayuda en gastos funerarios","2" })
	aAdd(aCuentas,{xFilial("CWD"),"605.20","Fondo de ahorro","2" })
	aAdd(aCuentas,{xFilial("CWD"),"605.21","Cuotas sindicales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"605.22","PTU","2" })
	aAdd(aCuentas,{xFilial("CWD"),"605.23","Estํmulo al personal","2" })
	aAdd(aCuentas,{xFilial("CWD"),"605.24","Previsi๓n social","2" })
	aAdd(aCuentas,{xFilial("CWD"),"605.25","Aportaciones para el plan de jubilaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"605.26","Otras prestaciones al personal","2" })
	aAdd(aCuentas,{xFilial("CWD"),"605.27","Asimilados a salarios","2" })
	aAdd(aCuentas,{xFilial("CWD"),"605.28","Cuotas al IMSS","2" })
	aAdd(aCuentas,{xFilial("CWD"),"605.29","Aportaciones al infonavit","2" })
	aAdd(aCuentas,{xFilial("CWD"),"605.30","Aportaciones al SAR","2" })
	aAdd(aCuentas,{xFilial("CWD"),"605.31","Otros costos de mano de obra directa","2" })
	aAdd(aCuentas,{xFilial("CWD"),"606","Facilidades administrativas fiscales","1" })
	aAdd(aCuentas,{xFilial("CWD"),"606.01","Facilidades administrativas fiscales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"607","Participaci๓n de los trabajadores en las utilidades","1" })
	aAdd(aCuentas,{xFilial("CWD"),"607.01","Participaci๓n de los trabajadores en las utilidades","2" })
	aAdd(aCuentas,{xFilial("CWD"),"608","Participaci๓n en resultados de subsidiarias","1" })
	aAdd(aCuentas,{xFilial("CWD"),"608.01","Participaci๓n en resultados de subsidiarias","2" })
	aAdd(aCuentas,{xFilial("CWD"),"609","Participaci๓n en resultados de asociadas","1" })
	aAdd(aCuentas,{xFilial("CWD"),"609.01","Participaci๓n en resultados de asociadas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"610","Participaci๓n de los trabajadores en las utilidades diferida","1" })
	aAdd(aCuentas,{xFilial("CWD"),"610.01","Participaci๓n de los trabajadores en las utilidades diferida","2" })
	aAdd(aCuentas,{xFilial("CWD"),"611","Impuesto Sobre la renta","1" })
	aAdd(aCuentas,{xFilial("CWD"),"611.01","Impuesto Sobre la renta","2" })
	aAdd(aCuentas,{xFilial("CWD"),"611.02","Impuesto Sobre la renta por remanente distribuible","2" })
	aAdd(aCuentas,{xFilial("CWD"),"612","Gastos no deducibles para CUFIN","1" })
	aAdd(aCuentas,{xFilial("CWD"),"612.01","Gastos no deducibles para CUFIN","2" })
	aAdd(aCuentas,{xFilial("CWD"),"613","Depreciaci๓n contable","1" })
	aAdd(aCuentas,{xFilial("CWD"),"613.01","Depreciaci๓n de edificios","2" })
	aAdd(aCuentas,{xFilial("CWD"),"613.02","Depreciaci๓n de maquinaria y equipo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"613.03","Depreciaci๓n de autom๓viles","2" })
	aAdd(aCuentas,{xFilial("CWD"),"613.04","Depreciaci๓n de mobiliario y equipo de oficina","2" })
	aAdd(aCuentas,{xFilial("CWD"),"613.05","Depreciaci๓n de equipo de c๓mputo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"613.06","Depreciaci๓n de equipo de comunicaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"613.07","Depreciaci๓n de activos biol๓gicos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"613.08","Depreciaci๓n de otros activos fijos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"613.09","Depreciaci๓n de ferrocarriles","2" })
	aAdd(aCuentas,{xFilial("CWD"),"613.10","Depreciaci๓n de embarcaciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"613.11","Depreciaci๓n de aviones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"613.12","Depreciaci๓n de troqueles","2" })
	aAdd(aCuentas,{xFilial("CWD"),"613.13","Depreciaci๓n de equipo de comunicaciones telef๓nicas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"613.14","Depreciaci๓n de equipo de comunicaci๓n satelital","2" })
	aAdd(aCuentas,{xFilial("CWD"),"613.15","Depreciaci๓n de equipo de adaptaciones para personas con capacidades diferentes","2" })
	aAdd(aCuentas,{xFilial("CWD"),"613.16","Depreciaci๓n de maquinaria y equipo de generaci๓n de energํa de fuentes renovables o de sistemas de cogeneraci๓n de electricidad eficiente","2" })
	aAdd(aCuentas,{xFilial("CWD"),"613.17","Depreciaci๓n de adaptaciones y mejoras","2" })
	aAdd(aCuentas,{xFilial("CWD"),"613.18","Depreciaci๓n de otra maquinaria y equipo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"614","Amortizaci๓n contable","1" })
	aAdd(aCuentas,{xFilial("CWD"),"614.01","Amortizaci๓n de gastos diferidos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"614.02","Amortizaci๓n de gastos pre operativos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"614.03","Amortizaci๓n de regalํas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"614.04","Amortizaci๓n de activos intangibles","2" })
	aAdd(aCuentas,{xFilial("CWD"),"614.05","Amortizaci๓n de gastos de organizaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"614.06","Amortizaci๓n de investigaci๓n y desarrollo de mercado","2" })
	aAdd(aCuentas,{xFilial("CWD"),"614.07","Amortizaci๓n de marcas y patentes","2" })
	aAdd(aCuentas,{xFilial("CWD"),"614.08","Amortizaci๓n de cr้dito mercantil","2" })
	aAdd(aCuentas,{xFilial("CWD"),"614.09","Amortizaci๓n de gastos de instalaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"614.10","Amortizaci๓n de otros activos diferidos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"701","Gastos financieros","1" })
	aAdd(aCuentas,{xFilial("CWD"),"701.01","P้rdida cambiaria","2" })
	aAdd(aCuentas,{xFilial("CWD"),"701.02","P้rdida cambiaria nacional parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"701.03","P้rdida cambiaria extranjero parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"701.04","Intereses a cargo bancario nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"701.05","Intereses a cargo bancario extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"701.06","Intereses a cargo de personas fํsicas nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"701.07","Intereses a cargo de personas fํsicas extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"701.08","Intereses a cargo de personas morales nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"701.09","Intereses a cargo de personas morales extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"701.10","Comisiones bancarias","2" })
	aAdd(aCuentas,{xFilial("CWD"),"701.11","Otros gastos financieros","2" })
	aAdd(aCuentas,{xFilial("CWD"),"702","Productos financieros","1" })
	aAdd(aCuentas,{xFilial("CWD"),"702.01","Utilidad cambiaria","2" })
	aAdd(aCuentas,{xFilial("CWD"),"702.02","Utilidad cambiaria nacional parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"702.03","Utilidad cambiaria extranjero parte relacionada","2" })
	aAdd(aCuentas,{xFilial("CWD"),"702.04","Intereses a favor bancarios nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"702.05","Intereses a favor bancarios extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"702.06","Intereses a favor de personas fํsicas nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"702.07","Intereses a favor de personas fํsicas extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"702.08","Intereses a favor de personas morales nacional","2" })
	aAdd(aCuentas,{xFilial("CWD"),"702.09","Intereses a favor de personas morales extranjero","2" })
	aAdd(aCuentas,{xFilial("CWD"),"702.10","Otros productos financieros","2" })
	aAdd(aCuentas,{xFilial("CWD"),"703","Otros gastos","1" })
	aAdd(aCuentas,{xFilial("CWD"),"703.01","P้rdida en venta y/o baja de terrenos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"703.02","P้rdida en venta y/o baja de edificios","2" })
	aAdd(aCuentas,{xFilial("CWD"),"703.03","P้rdida en venta y/o baja de maquinaria y equipo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"703.04","P้rdida en venta y/o baja de autom๓viles","2" })
	aAdd(aCuentas,{xFilial("CWD"),"703.05","P้rdida en venta y/o baja de mobiliario y equipo de oficina","2" })
	aAdd(aCuentas,{xFilial("CWD"),"703.06","P้rdida en venta y/o baja de equipo de c๓mputo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"703.07","P้rdida en venta y/o baja de equipo de comunicaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"703.08","P้rdida en venta y/o baja de activos biol๓gicos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"703.09","P้rdida en venta y/o baja de otros activos fijos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"703.10","P้rdida en venta y/o baja de ferrocarriles","2" })
	aAdd(aCuentas,{xFilial("CWD"),"703.11","P้rdida en venta y/o baja de embarcaciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"703.12","P้rdida en venta y/o baja de aviones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"703.13","P้rdida en venta y/o baja de troqueles","2" })
	aAdd(aCuentas,{xFilial("CWD"),"703.14","P้rdida en venta y/o baja de equipo de comunicaciones telef๓nicas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"703.15","P้rdida en venta y/o baja de equipo de comunicaci๓n satelital","2" })
	aAdd(aCuentas,{xFilial("CWD"),"703.16","P้rdida en venta y/o baja de equipo de adaptaciones para personas con capacidades diferentes","2" })
	aAdd(aCuentas,{xFilial("CWD"),"703.17","P้rdida en venta y/o baja de maquinaria y equipo de generaci๓n de energํa de fuentes renovables o de sistemas de cogeneraci๓n de electricidad eficient","2" })
	aAdd(aCuentas,{xFilial("CWD"),"703.18","P้rdida en venta y/o baja de otra maquinaria y equipo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"703.19","P้rdida por enajenaci๓n de acciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"703.20","P้rdida por enajenaci๓n de partes sociales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"703.21","Otros gastos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"704","Otros productos","1" })
	aAdd(aCuentas,{xFilial("CWD"),"704.01","Ganancia en venta y/o baja de terrenos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"704.02","Ganancia en venta y/o baja de edificios","2" })
	aAdd(aCuentas,{xFilial("CWD"),"704.03","Ganancia en venta y/o baja de maquinaria y equipo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"704.04","Ganancia en venta y/o baja de autom๓viles","2" })
	aAdd(aCuentas,{xFilial("CWD"),"704.05","Ganancia en venta y/o baja de mobiliario y equipo de oficina","2" })
	aAdd(aCuentas,{xFilial("CWD"),"704.06","Ganancia en venta y/o baja de equipo de c๓mputo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"704.07","Ganancia en venta y/o baja de equipo de comunicaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"704.08","Ganancia en venta y/o baja de activos biol๓gicos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"704.09","Ganancia en venta y/o baja de otros activos fijos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"704.10","Ganancia en venta y/o baja de ferrocarriles","2" })
	aAdd(aCuentas,{xFilial("CWD"),"704.11","Ganancia en venta y/o baja de embarcaciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"704.12","Ganancia en venta y/o baja de aviones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"704.13","Ganancia en venta y/o baja de troqueles","2" })
	aAdd(aCuentas,{xFilial("CWD"),"704.14","Ganancia en venta y/o baja de equipo de comunicaciones telef๓nicas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"704.15","Ganancia en venta y/o baja de equipo de comunicaci๓n satelital","2" })
	aAdd(aCuentas,{xFilial("CWD"),"704.16","Ganancia en venta y/o baja de equipo de adaptaciones para personas con capacidades diferentes","2" })
	aAdd(aCuentas,{xFilial("CWD"),"704.17","Ganancia en venta de maquinaria y equipo de generaci๓n de energํa de fuentes renovables o de sistemas de cogeneraci๓n de electricidad eficiente","2" })
	aAdd(aCuentas,{xFilial("CWD"),"704.18","Ganancia en venta y/o baja de otra maquinaria y equipo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"704.19","Ganancia por enajenaci๓n de acciones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"704.20","Ganancia por enajenaci๓n de partes sociales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"704.21","Ingresos por estํmulos fiscales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"704.22","Ingresos por condonaci๓n de adeudo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"704.23","Otros productos","2" })
	aAdd(aCuentas,{xFilial("CWD"),"801","UFIN del ejercicio","1" })
	aAdd(aCuentas,{xFilial("CWD"),"801.01","UFIN","2" })
	aAdd(aCuentas,{xFilial("CWD"),"801.02","Contra cuenta UFIN","2" })
	aAdd(aCuentas,{xFilial("CWD"),"802","CUFIN del ejercicio","1" })
	aAdd(aCuentas,{xFilial("CWD"),"802.01","CUFIN","2" })
	aAdd(aCuentas,{xFilial("CWD"),"802.02","Contra cuenta CUFIN","2" })
	aAdd(aCuentas,{xFilial("CWD"),"803","CUFIN de ejercicios anteriores","1" })
	aAdd(aCuentas,{xFilial("CWD"),"803.01","CUFIN de ejercicios anteriores","2" })
	aAdd(aCuentas,{xFilial("CWD"),"803.02","Contra cuenta CUFIN de ejercicios anteriores","2" })
	aAdd(aCuentas,{xFilial("CWD"),"804","CUFINRE del ejercicio","1" })
	aAdd(aCuentas,{xFilial("CWD"),"804.01","CUFINRE","2" })
	aAdd(aCuentas,{xFilial("CWD"),"804.02","Contra cuenta CUFINRE","2" })
	aAdd(aCuentas,{xFilial("CWD"),"805","CUFINRE de ejercicios anteriores","1" })
	aAdd(aCuentas,{xFilial("CWD"),"805.01","CUFINRE de ejercicios anteriores","2" })
	aAdd(aCuentas,{xFilial("CWD"),"805.02","Contra cuenta CUFINRE de ejercicios anteriores","2" })
	aAdd(aCuentas,{xFilial("CWD"),"806","CUCA del ejercicio","1" })
	aAdd(aCuentas,{xFilial("CWD"),"806.01","CUCA","2" })
	aAdd(aCuentas,{xFilial("CWD"),"806.02","Contra cuenta CUCA","2" })
	aAdd(aCuentas,{xFilial("CWD"),"807","CUCA de ejercicios anteriores","1" })
	aAdd(aCuentas,{xFilial("CWD"),"807.01","CUCA de ejercicios anteriores","2" })
	aAdd(aCuentas,{xFilial("CWD"),"807.02","Contra cuenta CUCA de ejercicios anteriores","2" })
	aAdd(aCuentas,{xFilial("CWD"),"808","Ajuste anual por inflaci๓n acumulable","1" })
	aAdd(aCuentas,{xFilial("CWD"),"808.01","Ajuste anual por inflaci๓n acumulable","2" })
	aAdd(aCuentas,{xFilial("CWD"),"808.02","Acumulaci๓n del ajuste anual inflacionario","2" })
	aAdd(aCuentas,{xFilial("CWD"),"809","Ajuste anual por inflaci๓n deducible","1" })
	aAdd(aCuentas,{xFilial("CWD"),"809.01","Ajuste anual por inflaci๓n deducible","2" })
	aAdd(aCuentas,{xFilial("CWD"),"809.02","Deducci๓n del ajuste anual inflacionario","2" })
	aAdd(aCuentas,{xFilial("CWD"),"810","Deducci๓n de inversi๓n","1" })
	aAdd(aCuentas,{xFilial("CWD"),"810.01","Deducci๓n de inversi๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"810.02","Contra cuenta deducci๓n de inversiones","2" })
	aAdd(aCuentas,{xFilial("CWD"),"811","Utilidad o p้rdida fiscal en venta y/o baja de activo fijo","1" })
	aAdd(aCuentas,{xFilial("CWD"),"811.01","Utilidad o p้rdida fiscal en venta y/o baja de activo fijo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"811.02","Contra cuenta utilidad o p้rdida fiscal en venta y/o baja de activo fijo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"812","Utilidad o p้rdida fiscal en venta acciones o partes sociales","1" })
	aAdd(aCuentas,{xFilial("CWD"),"812.01","Utilidad o p้rdida fiscal en venta acciones o partes sociales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"812.02","Contra cuenta utilidad o p้rdida fiscal en venta acciones o partes sociales","2" })
	aAdd(aCuentas,{xFilial("CWD"),"813","P้rdidas fiscales pendientes de amortizar actualizadas de ejercicios anteriores","1" })
	aAdd(aCuentas,{xFilial("CWD"),"813.01","P้rdidas fiscales pendientes de amortizar actualizadas de ejercicios anteriores","2" })
	aAdd(aCuentas,{xFilial("CWD"),"813.02","Actualizaci๓n de p้rdidas fiscales pendientes de amortizar de ejercicios anteriores","2" })
	aAdd(aCuentas,{xFilial("CWD"),"814","Mercancํas recibidas en consignaci๓n","1" })
	aAdd(aCuentas,{xFilial("CWD"),"814.01","Mercancํas recibidas en consignaci๓n","2" })
	aAdd(aCuentas,{xFilial("CWD"),"814.02","Consignaci๓n de mercancํas recibidas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"815","Cr้dito fiscal de IVA e IEPS por la importaci๓n de mercancํas para empresas certificadas","1" })
	aAdd(aCuentas,{xFilial("CWD"),"815.01","Cr้dito fiscal de IVA e IEPS por la importaci๓n de mercancํas","2" })
	aAdd(aCuentas,{xFilial("CWD"),"815.02","Importaci๓n de mercancํas con aplicaci๓n de cr้dito fiscal de IVA e IEPS","2" })
	aAdd(aCuentas,{xFilial("CWD"),"816","Cr้dito fiscal de IVA e IEPS por la importaci๓n de activos fijos para empresas certificadas","1" })
	aAdd(aCuentas,{xFilial("CWD"),"816.01","Cr้dito fiscal de IVA e IEPS por la importaci๓n de activo fijo","2" })
	aAdd(aCuentas,{xFilial("CWD"),"816.02","Importaci๓n de activo fijo con aplicaci๓n de cr้dito fiscal de IVA e IEPS","2" })
	aAdd(aCuentas,{xFilial("CWD"),"899","Otras cuentas de orden","1" })
	aAdd(aCuentas,{xFilial("CWD"),"899.01","Otras cuentas de orden","2" })
	aAdd(aCuentas,{xFilial("CWD"),"899.02","Contra cuenta otras cuentas de orden","2" })
	aAdd(aCuentas,{xFilial("CWD"),"000","C๓digo para uso exclusivo de contribuyentes del sector financiero","1" })
	aAdd(aCuentas,{xFilial("CWD"),"NO APLICA","No aplica SAT","1" })
Endif    

/* Crear archivo para actualizar catalogo, con la siguiente estructura:
	aAdd(aCuentas,{xFilial("CWD"),"100","Activo","","1"" })
	aAdd(aCuentas,{xFilial("CWD"),"100.01","Activo a corto plazo","100","2"" })
	aAdd(aCuentas,{xFilial("CWD"),"101","Caja","","1"" })   */
   
/*Local cArchivo := ""
Local nloop    := 0	   */
/*
If  len(aCuentas) > 0  
	cArchivo  := Iif(!Empty(cPath),Iif((Substr(cPath,len(cPath),1)=="\"),cPath,cPath+"\")+"CTBCuentas_SAT.txt","CTBCuentas_SAT.txt")
	nArchivo  := MSfCreate(cArchivo,0)  
	
	For nloop:=1 to len(aCuentas) 
		FWrite(nArchivo,'aAdd(aCuentas,{xFilial("CWD"),"'+Alltrim(aCuentas[nloop,2])+'","'+Alltrim(aCuentas[nloop,3])+'","'+Alltrim(aCuentas[nloop,4])+'","'+Alltrim(aCuentas[nloop,5])+'" })'+Chr(13) + Chr(10))     //
		If  nloop== len(aCuentas) //Agregar la cuenta "NO APLICA"
			FWrite(nArchivo,'aAdd(aCuentas,{xFilial("CWD"),"NO APLICA","No aplica SAT","","1" })'+Chr(13) + Chr(10))     //
		Endif
    Next nloop
    //aAdd(aCuentas,{xFilial("CWD"),"1","Caja","","1"})
   	//Para cerrar el archivo creado
	If  Len(aCuentas)>0 
		fClose(nArchivo)  
	Endif         
Endif    */ 
Return       


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCargaMon  บAutor  ณLaura Medina        บFecha ณ  09/12/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncion para cargar las monedas del SAT por medio de archivoบฑฑ
ฑฑบ          ณCSV                                                         บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CTB                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function CargaMon(nOpc,cTabla)  
Local aStruTmp := {} 
Local cTmp     := ""    
Local cArchivo := ""
Local nloop    := 0	  

aSX5 := {}
		
If  nOpc == 1

	Begin Sequence                              
		aAdd(aStruTmp,{ "CLAVE",	"C", 6,  0})
		aAdd(aStruTmp,{ "DESCRI",	"C", 150,0})
	
		cTmp := CriaTrab(aStruTmp, .T.)
		dbUseArea(.T., , cTmp, "TMP", .F.)     
		
		dbSelectArea("TMP")
		Append From (cPathArc) Delimited With ","
		dbGoTop()
	
		//Inicia regla de procesamiento
		ProcRegua( Reccount() )
	
		Do  While !TMP->(Eof())
			IncProc()
	
			//Inicializa campos y arreglos para items                                                                    
	  		aAdd(aSX5,{Space(Len(SX5->X5_FILIAL)),cTabla,TMP->CLAVE,TMP->DESCRI,TMP->DESCRI,TMP->DESCRI})    
			TMP->(dbSkip())
		Enddo	
		
		If len(aSX5)>0 //Se agrega la tabla (Encabezado)
			aAdd(aSX5,{Space(Len(SX5->X5_FILIAL)),"00",cTabla,"Catแlogo de Monedas SAT", "Catแlogo de Monedas SAT", "Catแlogo de Monedas SAT"})
		Endif    
		
		TMP->(dbCloseArea())
		FErase(AllTrim(cTmp)+GetDBExtension())
	
	End Sequence      

Elseif nOpc == 2       
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),"00",cTabla,"Catแlogo de Monedas SAT","Catแlogo de Monedas SAT","Catแlogo de Monedas SAT" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"AED","Dirham de los Emiratos มrabes Unidos","Dirham de los Emiratos มrabes Unidos","Dirham de los Emiratos มrabes Unidos" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"AFN","Afgani afgano","Afgani afgano","Afgani afgano" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"ALL","Lek alban้s","Lek alban้s","Lek alban้s" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"AMD","Dram armenio","Dram armenio","Dram armenio" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"ANG","Florํn antillano neerland้s","Florํn antillano neerland้s","Florํn antillano neerland้s" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"AOA","Kwanza angole๑o","Kwanza angole๑o","Kwanza angole๑o" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"ARS","Peso argentino","Peso argentino","Peso argentino" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"AUD","D๓lar australiano","D๓lar australiano","D๓lar australiano" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"AWG","Florํn arube๑o","Florํn arube๑o","Florํn arube๑o" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"AZN","Manat azerbaiyano","Manat azerbaiyano","Manat azerbaiyano" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"BAM","Marco convertible de Bosnia-Herzegovina","Marco convertible de Bosnia-Herzegovina","Marco convertible de Bosnia-Herzegovina" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"BBD","D๓lar de Barbados","D๓lar de Barbados","D๓lar de Barbados" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"BDT","Taka de Banglad้s","Taka de Banglad้s","Taka de Banglad้s" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"BGN","Lev b๚lgaro","Lev b๚lgaro","Lev b๚lgaro" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"BHD","Dinar bahreinํ","Dinar bahreinํ","Dinar bahreinํ" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"BIF","Franco burund้s","Franco burund้s","Franco burund้s" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"BMD","D๓lar de Bermuda","D๓lar de Bermuda","D๓lar de Bermuda" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"BND","D๓lar de Brun้i","D๓lar de Brun้i","D๓lar de Brun้i" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"BOB","Boliviano","Boliviano","Boliviano" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"BOV","Mvdol boliviano (c๓digo de fondos)","Mvdol boliviano (c๓digo de fondos)","Mvdol boliviano (c๓digo de fondos)" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"BRL","Real brasile๑o","Real brasile๑o","Real brasile๑o" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"BSD","D๓lar bahame๑o","D๓lar bahame๑o","D๓lar bahame๑o" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"BTN","Ngultrum de Butแn","Ngultrum de Butแn","Ngultrum de Butแn" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"BWP","Pula de Botsuana","Pula de Botsuana","Pula de Botsuana" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"BYR","Rublo bielorruso","Rublo bielorruso","Rublo bielorruso" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"BZD","D๓lar de Belice","D๓lar de Belice","D๓lar de Belice" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"CAD","D๓lar canadiense","D๓lar canadiense","D๓lar canadiense" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"CDF","Franco congole๑o","Franco congole๑o","Franco congole๑o" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"CHF","Franco suizo","Franco suizo","Franco suizo" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"CLF","Unidades de fomento chilenas (c๓digo de fondos)","Unidades de fomento chilenas (c๓digo de fondos)","Unidades de fomento chilenas (c๓digo de fondos)" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"CLP","Peso chileno","Peso chileno","Peso chileno" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"CNY","Yuan chino","Yuan chino","Yuan chino" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"COP","Peso colombiano","Peso colombiano","Peso colombiano" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"COU","Unidad de valor real colombiana (a๑adida al COP)","Unidad de valor real colombiana (a๑adida al COP)","Unidad de valor real colombiana (a๑adida al COP)" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"CRC","Col๓n costarricense","Col๓n costarricense","Col๓n costarricense" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"CSD","Dinar serbio (Reemplazado por RSD el 25 de octubre de 2006)","Dinar serbio (Reemplazado por RSD el 25 de octubre de 2006)","Dinar serbio (Reemplazado por RSD el 25 de octubre de 2006)" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"CUP","Peso cubano","Peso cubano","Peso cubano" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"CUC","Peso cubano convertible","Peso cubano convertible","Peso cubano convertible" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"CVE","Escudo caboverdiano","Escudo caboverdiano","Escudo caboverdiano" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"CZK","Koruna checa","Koruna checa","Koruna checa" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"DJF","Franco yibutiano","Franco yibutiano","Franco yibutiano" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"DKK","Corona danesa","Corona danesa","Corona danesa" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"DOP","Peso dominicano","Peso dominicano","Peso dominicano" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"DZD","Dinar argelino","Dinar argelino","Dinar argelino" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"EGP","Libra egipcia","Libra egipcia","Libra egipcia" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"ERN","Nakfa eritreo","Nakfa eritreo","Nakfa eritreo" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"ETB","Birr etํope","Birr etํope","Birr etํope" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"EUR","Euro","Euro","Euro" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"FJD","D๓lar fiyiano","D๓lar fiyiano","D๓lar fiyiano" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"FKP","Libra malvinense","Libra malvinense","Libra malvinense" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"GBP","Libra esterlina (libra de Gran Breta๑a)","Libra esterlina (libra de Gran Breta๑a)","Libra esterlina (libra de Gran Breta๑a)" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"GEL","Lari georgiano","Lari georgiano","Lari georgiano" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"GHS","Cedi ghan้s","Cedi ghan้s","Cedi ghan้s" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"GIP","Libra de Gibraltar","Libra de Gibraltar","Libra de Gibraltar" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"GMD","Dalasi gambiano","Dalasi gambiano","Dalasi gambiano" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"GNF","Franco guineano","Franco guineano","Franco guineano" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"GTQ","Quetzal guatemalteco","Quetzal guatemalteco","Quetzal guatemalteco" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"GYD","D๓lar guyan้s","D๓lar guyan้s","D๓lar guyan้s" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"HKD","D๓lar de Hong Kong","D๓lar de Hong Kong","D๓lar de Hong Kong" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"HNL","Lempira hondure๑o","Lempira hondure๑o","Lempira hondure๑o" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"HRK","Kuna croata","Kuna croata","Kuna croata" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"HTG","Gourde haitiano","Gourde haitiano","Gourde haitiano" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"HUF","Forint h๚ngaro","Forint h๚ngaro","Forint h๚ngaro" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"IDR","Rupiah indonesia","Rupiah indonesia","Rupiah indonesia" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"ILS","Nuevo sh้quel israelํ","Nuevo sh้quel israelํ","Nuevo sh้quel israelํ" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"INR","Rupia india","Rupia india","Rupia india" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"IQD","Dinar iraquํ","Dinar iraquํ","Dinar iraquํ" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"IRR","Rial iranํ","Rial iranํ","Rial iranํ" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"ISK","Kr๓na islandesa","Kr๓na islandesa","Kr๓na islandesa" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"JMD","D๓lar jamaicano","D๓lar jamaicano","D๓lar jamaicano" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"JOD","Dinar jordano","Dinar jordano","Dinar jordano" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"JPY","Yen japon้s","Yen japon้s","Yen japon้s" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"KES","Chelํn keniata","Chelํn keniata","Chelํn keniata" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"KGS","Som kirguํs (de Kirguistแn)","Som kirguํs (de Kirguistแn)","Som kirguํs (de Kirguistแn)" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"KHR","Riel camboyano","Riel camboyano","Riel camboyano" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"KMF","Franco comoriano (de Comoras)","Franco comoriano (de Comoras)","Franco comoriano (de Comoras)" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"KPW","Won norcoreano","Won norcoreano","Won norcoreano" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"KRW","Won surcoreano","Won surcoreano","Won surcoreano" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"KWD","Dinar kuwaitํ","Dinar kuwaitํ","Dinar kuwaitํ" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"KYD","D๓lar caimano (de Islas Caimแn)","D๓lar caimano (de Islas Caimแn)","D๓lar caimano (de Islas Caimแn)" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"KZT","Tenge kazajo","Tenge kazajo","Tenge kazajo" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"LAK","Kip lao","Kip lao","Kip lao" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"LBP","Libra libanesa","Libra libanesa","Libra libanesa" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"LKR","Rupia de Sri Lanka","Rupia de Sri Lanka","Rupia de Sri Lanka" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"LRD","D๓lar liberiano","D๓lar liberiano","D๓lar liberiano" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"LSL","Loti lesotense","Loti lesotense","Loti lesotense" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"LTL","Litas lituano","Litas lituano","Litas lituano" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"LVL","Lat let๓n","Lat let๓n","Lat let๓n" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"LYD","Dinar libio","Dinar libio","Dinar libio" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"MAD","Dirham marroquํ","Dirham marroquํ","Dirham marroquํ" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"MDL","Leu moldavo","Leu moldavo","Leu moldavo" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"MGA","Ariary malgache","Ariary malgache","Ariary malgache" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"MKD","Denar macedonio","Denar macedonio","Denar macedonio" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"MMK","Kyat birmano","Kyat birmano","Kyat birmano" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"MNT","Tughrik mongol","Tughrik mongol","Tughrik mongol" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"MOP","Pataca de Macao","Pataca de Macao","Pataca de Macao" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"MRO","Ouguiya mauritana","Ouguiya mauritana","Ouguiya mauritana" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"MUR","Rupia mauricia","Rupia mauricia","Rupia mauricia" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"MVR","Rufiyaa maldiva","Rufiyaa maldiva","Rufiyaa maldiva" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"MWK","Kwacha malauํ","Kwacha malauํ","Kwacha malauํ" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"MXN","Peso mexicano","Peso mexicano","Peso mexicano" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"MXV","Unidad de Inversi๓n (UDI) mexicana (c๓digo de fondos)","Unidad de Inversi๓n (UDI) mexicana (c๓digo de fondos)","Unidad de Inversi๓n (UDI) mexicana (c๓digo de fondos)" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"MYR","Ringgit malayo","Ringgit malayo","Ringgit malayo" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"MZN","Metical mozambique๑o","Metical mozambique๑o","Metical mozambique๑o" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"NAD","D๓lar namibio","D๓lar namibio","D๓lar namibio" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"NGN","Naira nigeriana","Naira nigeriana","Naira nigeriana" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"NIO","C๓rdoba nicaragüense","C๓rdoba nicaragüense","C๓rdoba nicaragüense" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"NOK","Corona noruega","Corona noruega","Corona noruega" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"NPR","Rupia nepalesa","Rupia nepalesa","Rupia nepalesa" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"NZD","D๓lar neozeland้s","D๓lar neozeland้s","D๓lar neozeland้s" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"OMR","Rial omanํ","Rial omanํ","Rial omanํ" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"PAB","Balboa paname๑a","Balboa paname๑a","Balboa paname๑a" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"PEN","Nuevo sol peruano","Nuevo sol peruano","Nuevo sol peruano" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"PGK","Kina de Pap๚a Nueva Guinea","Kina de Pap๚a Nueva Guinea","Kina de Pap๚a Nueva Guinea" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"PHP","Peso filipino","Peso filipino","Peso filipino" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"PKR","Rupia pakistanํ","Rupia pakistanํ","Rupia pakistanํ" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"PLN","zloty polaco","zloty polaco","zloty polaco" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"PYG","Guaranํ paraguayo","Guaranํ paraguayo","Guaranํ paraguayo" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"QAR","Rial qatarํ","Rial qatarํ","Rial qatarํ" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"RON","Leu rumano","Leu rumano","Leu rumano" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"RUB","Rublo ruso","Rublo ruso","Rublo ruso" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"RWF","Franco ruand้s","Franco ruand้s","Franco ruand้s" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"SAR","Riyal saudํ","Riyal saudํ","Riyal saudํ" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"SBD","D๓lar de las Islas Salom๓n","D๓lar de las Islas Salom๓n","D๓lar de las Islas Salom๓n" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"SCR","Rupia de Seychelles","Rupia de Seychelles","Rupia de Seychelles" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"SDG","Dinar sudan้s","Dinar sudan้s","Dinar sudan้s" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"SEK","Corona sueca","Corona sueca","Corona sueca" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"SGD","D๓lar de Singapur","D๓lar de Singapur","D๓lar de Singapur" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"SHP","Libra de Santa Helena","Libra de Santa Helena","Libra de Santa Helena" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"SLL","Leone de Sierra Leona","Leone de Sierra Leona","Leone de Sierra Leona" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"SOS","Chelํn somalํ","Chelํn somalํ","Chelํn somalํ" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"SRD","D๓lar surinam้s","D๓lar surinam้s","D๓lar surinam้s" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"STD","Dobra de Santo Tom้ y Prํncipe","Dobra de Santo Tom้ y Prํncipe","Dobra de Santo Tom้ y Prํncipe" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"SYP","Libra siria","Libra siria","Libra siria" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"SZL","Lilangeni suazi","Lilangeni suazi","Lilangeni suazi" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"THB","Baht tailand้s","Baht tailand้s","Baht tailand้s" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"TJS","Somoni tayik (de Tayikistแn)","Somoni tayik (de Tayikistแn)","Somoni tayik (de Tayikistแn)" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"TMT","Manat turcomano","Manat turcomano","Manat turcomano" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"TND","Dinar tunecino","Dinar tunecino","Dinar tunecino" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"TOP","Pa'anga tongano","Pa'anga tongano","Pa'anga tongano" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"TRY","Lira turca","Lira turca","Lira turca" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"TTD","D๓lar de Trinidad y Tobago","D๓lar de Trinidad y Tobago","D๓lar de Trinidad y Tobago" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"TWD","D๓lar taiwan้s","D๓lar taiwan้s","D๓lar taiwan้s" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"TZS","Chelํn tanzano","Chelํn tanzano","Chelํn tanzano" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"UAH","Grivna ucraniana","Grivna ucraniana","Grivna ucraniana" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"UGX","Chelํn ugand้s","Chelํn ugand้s","Chelํn ugand้s" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"USD","D๓lar estadounidense","D๓lar estadounidense","D๓lar estadounidense" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"USN","D๓lar estadounidense (Siguiente dํa) (c๓digo de fondos)","D๓lar estadounidense (Siguiente dํa) (c๓digo de fondos)","D๓lar estadounidense (Siguiente dํa) (c๓digo de fondos)" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"USS","D๓lar estadounidense (Mismo dํa) (c๓digo de fondos)","D๓lar estadounidense (Mismo dํa) (c๓digo de fondos)","D๓lar estadounidense (Mismo dํa) (c๓digo de fondos)" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"UYU","Peso uruguayo","Peso uruguayo","Peso uruguayo" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"UZS","Som uzbeko","Som uzbeko","Som uzbeko" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"VEF","Bolํvar fuerte venezolano","Bolํvar fuerte venezolano","Bolํvar fuerte venezolano" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"VND","Dong vietnamita","Dong vietnamita","Dong vietnamita" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"VUV","Vatu vanuatense","Vatu vanuatense","Vatu vanuatense" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"WST","Tala samoana","Tala samoana","Tala samoana" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"XAF","Franco CFA de มfrica Central","Franco CFA de มfrica Central","Franco CFA de มfrica Central" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"XAG","Onza de plata","Onza de plata","Onza de plata" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"XAU","Onza de oro","Onza de oro","Onza de oro" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"XBA","European Composite Unit (EURCO) (unidad del mercado de bonos)","European Composite Unit (EURCO) (unidad del mercado de bonos)","European Composite Unit (EURCO) (unidad del mercado de bonos)" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"XBB","European Monetary Unit (E.M.U.-6) (unidad del mercado de bonos)","European Monetary Unit (E.M.U.-6) (unidad del mercado de bonos)","European Monetary Unit (E.M.U.-6) (unidad del mercado de bonos)" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"XBC","European Unit of Account 9 (E.U.A.-9) (unidad del mercado de bonos)","European Unit of Account 9 (E.U.A.-9) (unidad del mercado de bonos)","European Unit of Account 9 (E.U.A.-9) (unidad del mercado de bonos)" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"XBD","European Unit of Account 17 (E.U.A.-17) (unidad del mercado de bonos)","European Unit of Account 17 (E.U.A.-17) (unidad del mercado de bonos)","European Unit of Account 17 (E.U.A.-17) (unidad del mercado de bonos)" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"XCD","D๓lar del Caribe Oriental","D๓lar del Caribe Oriental","D๓lar del Caribe Oriental" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"XDR","Derechos Especiales de Giro (FMI)","Derechos Especiales de Giro (FMI)","Derechos Especiales de Giro (FMI)" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"XFO","Franco de oro (Special settlement currency)","Franco de oro (Special settlement currency)","Franco de oro (Special settlement currency)" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"XFU","Franco UIC (Special settlement currency)","Franco UIC (Special settlement currency)","Franco UIC (Special settlement currency)" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"XOF","Franco CFA de มfrica Occidental","Franco CFA de มfrica Occidental","Franco CFA de มfrica Occidental" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"XPD","Onza de paladio","Onza de paladio","Onza de paladio" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"XPF","Franco CFP","Franco CFP","Franco CFP" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"XPT","Onza de platino","Onza de platino","Onza de platino" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"XTS","Reservado para pruebas","Reservado para pruebas","Reservado para pruebas" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"XXX","Sin divisa","Sin divisa","Sin divisa" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"YER","Rial yemenํ (de Yemen)","Rial yemenํ (de Yemen)","Rial yemenํ (de Yemen)" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"ZAR","Rand sudafricano","Rand sudafricano","Rand sudafricano" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"ZMW","Kwacha zambiano","Kwacha zambiano","Kwacha zambiano" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"ZWL","D๓lar zimbabuense","D๓lar zimbabuense","D๓lar zimbabuense" })

Endif    

/* Crear archivo para actualizar catalogo, con la siguiente estructura:
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"ZMW","Kwacha zambiano","Kwacha zambiano","Kwacha zambiano" })
	aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),cTabla,"ZWL","D๓lar zimbabuense","D๓lar zimbabuense","D๓lar zimbabuense" })   */
   
/*If  len(aSX5) > 0  
	cArchivo  := Iif(!Empty(cPath),Iif((Substr(cPath,len(cPath),1)=="\"),cPath,cPath+"\")+"CTBMonedas_SAT.txt","CTBMonedas_SAT.txt")
	nArchivo  := MSfCreate(cArchivo,0)  
	
	For nloop:=1 to len(aSX5) 
		FWrite(nArchivo,'aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)),"'+Alltrim(aSX5[nloop,2])+'","'+Alltrim(aSX5[nloop,3])+'","'+Alltrim(aSX5[nloop,4])+'","'+Alltrim(aSX5[nloop,5])+'","'+Alltrim(aSX5[nloop,6])+'" })'+Chr(13) + Chr(10))    
    Next nloop
   	//Para cerrar el archivo creado
	If  Len(aSX5)>0 
		fClose(nArchivo)  
	Endif         
Endif  */

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณBorraCat  บAutor  ณLaura Medina        บFecha ณ  10/12/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณFuncion para borrar catalogos, solo mientras tengan constan-บฑฑ
ฑฑบ          ณtes cambios.    b                                           บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ CTB                                                        บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Static Function BorraCat(cAliasElm,cWhere)
Local cQuery := ""

cQuery := "DELETE FROM " +RetSqlName(cAliasElm) +"  "
If  !Empty(cWhere)
	cQuery += " WHERE ("+cWhere+") " 
Endif

If TcSqlExec(cQuery) <> 0  
   MsgAlert(TcSqlError()) 
Endif

Return  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณCTBMPgoSATบAutor  ณ Laura Medina         บ Data ณ  03/10/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ  															บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ 				                                           	    บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/      
Function CTBMPgoSAT(cTabla)
Local aSX5 := {}
Local nI := 0

	DbSelectArea("SX5")
	SX5->(DbSetOrder(1))
	If !dbSeek( Space(Len(SX5->X5_FILIAL)) + cTabla )
	    
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), "00", cTabla, "Catแlogo de m้todos de pago", "Catแlogo de m้todos de pago", "Catแlogo de m้todos de pago" })
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "01", "EF - Efectivo", "EF - Efectivo", "EF - Efectivo"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "02", "CH - Cheque", "CH - Cheque", "CH - Cheque"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "03", "TF - Transferencia", "TF - Transferencia", "TF - Transferencia"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "04", "Tarjetas de cr้dito", "Tarjetas de cr้dito", "Tarjetas de cr้dito"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "05", "Monederos electr๓nicos", "Monederos electr๓nicos", "Monederos electr๓nicos"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "06", "Dinero electr๓nico", "Dinero electr๓nico", "Dinero electr๓nico"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "07", "Tarjetas digitales", "Tarjetas digitales", "Tarjetas digitales"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "08", "Vales de despensa", "Vales de despensa", "Vales de despensa"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "09", "Bienes", "Bienes", "Bienes"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "10", "Servicio", "Servicio", "Servicio"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "11", "Por cuenta de tercero", "Por cuenta de tercero", "Por cuenta de tercero"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "12", "Daci๓n en pago", "Daci๓n en pago", "Daci๓n en pago"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "13", "Pago por subrogaci๓n", "Pago por subrogaci๓n", "Pago por subrogaci๓n"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "14", "Pago por consignaci๓n", "Pago por consignaci๓n", "Pago por consignaci๓n"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "15", "Condonaci๓n", "Condonaci๓n", "Condonaci๓n"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "16", "Cancelaci๓n", "Cancelaci๓n", "Cancelaci๓n"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "17", "CP - Compensaci๓n", "CP - Compensaci๓n", "CP - Compensaci๓n"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "98", "NA", "NA", "NA"})
		aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "99", "Otros", "Otros", "Otros"})			
		
		Begin Transaction
			For nI := 1 To Len(aSX5)
				If !dbSeek(xFilial("SX5")+aSX5[nI][02]+aSX5[nI][03])
					RecLock("SX5",.T.)
					Replace X5_FILIAL		With aSX5[nI][1]
					Replace X5_TABELA		With aSX5[nI][2]
					Replace X5_CHAVE 		With aSX5[nI][3]
					Replace X5_DESCSPA 		With aSX5[nI][4]
					Replace X5_DESCENG 		With aSX5[nI][5]
					Replace X5_DESCRI		With aSX5[nI][6]
					MsUnLock()
				EndIf
			Next
		End Transaction
	Else
		If SX5->(!dbSeek(xFilial("SX5")+cTabla+"01"))
			aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "01", "EF - Efectivo", "EF - Efectivo", "EF - Efectivo"})
			aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "02", "CH - Cheque", "CH - Cheque", "CH - Cheque"})
			aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "03", "TF - Transferencia", "TF - Transferencia", "TF - Transferencia"})
			aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "04", "Tarjetas de cr้dito", "Tarjetas de cr้dito", "Tarjetas de cr้dito"})
			aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "05", "Monederos electr๓nicos", "Monederos electr๓nicos", "Monederos electr๓nicos"})
			aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "06", "Dinero electr๓nico", "Dinero electr๓nico", "Dinero electr๓nico"})
			aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "07", "Tarjetas digitales", "Tarjetas digitales", "Tarjetas digitales"})
			aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "08", "Vales de despensa", "Vales de despensa", "Vales de despensa"})
			aAdd( aSX5, { Space(Len(SX5->X5_FILIAL)), cTabla, "09", "Bienes", "Bienes", "Bienes"})	
			
			For nI := 1 To Len(aSX5)
				If SX5->(dbSeek(xFilial("SX5")+aSX5[nI][02]+ PADR(Substr(aSX5[nI][03],2,1),TAMSX3("X5_CHAVE")[1])))
					RecLock("SX5",.F.)
						SX5->X5_CHAVE := aSX5[nI][3]
					MsUnLock()	
				EndIf 	
			Next
		EndIf
		
	EndIf	
Return

//Funci๓n de update temporal
Static Function ActPlanCtas()  

DbSelectArea("CT1")
DbSetOrder(1) 

If  Dbseek(xFilial("CT1"))
	While !CT1->(EOF()) 
		If  AT(".",CT1->CT1_CODAGR)>0 //Puedes ser actualizado
			If  Len(Substr(Alltrim(CT1->CT1_CODAGR),AT(".",CT1->CT1_CODAGR)+1 )) ==1
				RecLock("CT1",.F.)
				CT1->CT1_CODAGR := Substr(Alltrim(CT1->CT1_CODAGR),1,AT(".",CT1->CT1_CODAGR))+ Substr(Alltrim(CT1->CT1_CODAGR),AT(".",CT1->CT1_CODAGR)+1 )+'0'                                         
				MsUnLock()   
			Endif		                     
		Endif                            
	CT1->(dbSkip())
	Enddo
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ VldCTBNomบAutor  ณRaul Ortiz	       บFecha ณ  22/12/14   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Verifica si se va a utilizar contabilidad de nomina        บฑฑ
ฑฑบ          ณ y manda a llamar la funcion                                บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
*/
Function VldCTBNom(nValNom, cPeriodo)
Local lr        := .T.
	If RCH->(FieldPos("RCH_FILIAL")) > 0 
		If nValNom == 2 .and. AllTrim(cPeriodo) <> ''
			ObtNomina(cPeriodo)
		EndIf
	EndIf
Return lr

//Asigna nivel al plan de cuentas
Function UPDCT1()
Local cContaSup := ""
Local cNivel := ""
Local nRecNo := 0


	CT1->(dbselectarea("CT1"))   
	CT1->(DbSetOrder(RETORDEM("CT1","CT1_FILIAL+CT1_CTASUP")))
	CT1->(DbGoTop())
	
	ProcRegua(RecCount())
	While !CT1->(EOF()) .and. CT1->CT1_FILIAL == Xfilial("CT1")
		IncProc() 
		If Empty(CT1->CT1_CTASUP)
			RecLock("CT1", .F.)
	          CT1->CT1_NIVEL := "1"
	  		MsUnLock()
	  	Else
	  		If !cContaSup == CT1->CT1_CTASUP
	  			nRecNo := CT1->(Recno())
	  			getNivel(CT1->CT1_CTASUP,@cContaSup,@cNivel)
	  			cNivel := AllTrim(STR(Val(CT1->CT1_NIVEL)+1))
	  			CT1->(DbSetOrder(RETORDEM("CT1","CT1_FILIAL+CT1_CTASUP")))
	  			dbGoto(nRecNo)
	  		EndIf	 
	  		RecLock("CT1", .F.)
	          		CT1->CT1_NIVEL := cNivel
	  		MsUnLock()
	  	EndIf
		
	    CT1-> (dbskip())
    Enddo
    
Return

//Obtiene el codigo y nivel de la cuenta superior
static Function getNivel(cCtaSup,cContaSup,cNivel)
	
	CT1->(dbselectarea("CT1"))   
	CT1->(DbSetOrder(RETORDEM("CT1","CT1_FILIAL+CT1_CONTA")))
	CT1->(DbGoTop())
	
	If CT1->(Dbseek(xFilial("CT1")+cCtaSup))
		cContaSup := cCtaSup
		cNivel := CT1->CT1_NIVEL
	EndIf
	
Return

//Comprueba si el primer registro de subcuenta es erroneo
Static Function CHKCWD()
	Local lRet := .F.
	Local lPrimer := .F.
	
	
	CT1->(dbselectarea("CT1"))
	CT1->(DbGoTop())
	CT1->(DbSetOrder(1))
	
	If CT1->(FieldPos("CT1_NIVEL")) > 0
		While !CT1->(EOF()) .and. !lPrimer
			If	Empty(CT1->CT1_NIVEL)
				lPrimer := .T.
				lRet := MSGYESNO( STR0017, STR0001)							
			EndIf
		    CT1-> (dbskip())
	    Enddo	
	EndIf
Return lRet