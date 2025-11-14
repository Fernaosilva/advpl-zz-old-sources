#include "rwmake.ch"
#include "protheus.ch"
#include "UPDGPEMEX.ch"

// -Data da ultima atualizacao realizada
// -====================================
//#define CMP_LAST_UPDATED "08/05/2012"	// 01 -Ajuste de diccionario para SUA para Versión 11.5
//#define CMP_LAST_UPDATED "03/10/2012"  // 02 -Criacao dos campos RCP_CARGO, RCP_CC, RCP_CODFUN, RCP_DEPTO, RCP_TIPALT e RCP_TIPFIN na Trajetoria Laboral
//#define CMP_LAST_UPDATED "21/05/2013"  // 03 -Creacion del campo RCV_STATUS en el encabezado de la Declaración Anual
#define CMP_LAST_UPDATED "09/12/2013"  // //04 - Ajuste de los campos Horas - Tabla RG7

/*/
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³UPDGPEMEX ³Autor³Gpe Santacruz            ³ Data ³08/05/12  ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Rotina para Update de Diccionario de datos					³
³	       ³Este Update deve ser Executado atraves do REMOTE            ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Uso       ³RHUPDMOD                                                    ³
ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³            ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL           ³
ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Analista    ³Data      ³Cham. ³Motivo da Alteracao               		³
ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Claudinei S.|03/10/2012³TFJRXK³2-Criacao dos campos RCP_CARGO, RCP_CC, ³ 
³            ³          ³      ³RCP_CODFUN, RCP_DEPTO, RCP_TIPALT e     ³  
³            ³          ³      ³RCP_TIPFIN na Trajetoria Laboral        ³
³Claudinei S.|08/10/2012³TFJRXK³incluida a funcao fRhUpdMsgm() para     ³ 
³            ³          ³      ³utilizar as informacoes do update em    ³  
³            ³          ³      ³rotinas de validação de dicionario.     ³   
³Laura Medina|21/05/2013³THGXPI³Se agrego la opcion 03-Creacion del cam-³ 
³            ³          ³      ³po RCV_STATUS.                          ³  
³Claudinei S.|09/12/2013³TIBVL8³4 - Alterado o tamanho dos campos de    ³ 
³            ³          ³      ³Horas da tabela RG7 para 8.             ³ 
³L Samaniego ³19/12/2013³TICPF8³Ajuste diccionario recibo de nomina CFDI³
³Laura Medina³18/02/2014³      ³Se agrego el parametro MV_ENVTIMB, para ³  
³            ³          ³      ³enviar enviar a timbrar o solo imprimir ³  
³            ³          ³      ³los recibos.                            ³ 
³L Samaniego ³03/03/2014³TIEXS2|Se actualizo el tamano del campo        ³  
³            ³          ³      |RA_TIPREG por la actualizacion del      ³ 
³            ³          ³      |catalogo SAT.                           ³
³L Samaniego ³04/03/2014³TIEXS2|Se quito el parametro MV_ENVTIMB y se   ³
|            |          |      |agrego la funcionalidad por pregunta.   |
ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ/*/   

/*
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³LdLtGPEMEX ³ Autor ³Gpe Santacruz 		   ³ Data ³05/05/2012³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Carrega a lista de atualizacoes do Mexico 					 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³LdLtGPEMEX()											     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ 															 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ RHUPDMOD												 	 ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function LdLtGPEMEX()

aAdd(aLista, { .F., "01", OemToAnsi(STR0001), Ctod("08/05/2012"), Ctod("//") }) //01 -Ajuste de diccionario para SUA para Versión 11.5
Aadd(aLista, { .F., "02", OemToAnsi(STR0002), Ctod("02/10/2012"), Ctod("//") }) //02 -Criacao dos campos RCP_CARGO, RCP_CC, RCP_CODFUN, RCP_DEPTO, RCP_TIPALT e RCP_TIPFIN na Trajetoria Laboral
aAdd(aLista, { .F., "03", OemToAnsi(STR0004), Ctod("21/05/2013"), Ctod("//") }) //03 - Creacion del campo RCV_STATUS en el encabezado de la Declaración Anual
aAdd(aLista, { .F., "04", OemToAnsi(STR0005), Ctod("09/12/2013"), Ctod("//") }) //04 - Ajuste dos campos Horas - Tabela RG7
aAdd(aLista, { .F., "05", OemToAnsi(STR0006), Ctod("19/12/2013"), Ctod("28/02/2014") }) //05 - Ajuste de diccionario para Recibos de nomina CFDi

Return (Nil)

/*                                                           	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡…o    ³LdUpGPEMEX ³ Autor ³Gpe Santacruz 		   ³ Data ³08/05/2012³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡…o ³Carrega as atualizacoes do SIGAGPE							 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³LdUpGPEMEX													 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³ 															 ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³ RHUPDMOD												 	 ³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
Function LdUpGPEMEX( cAtu ) 
Local aArea	:= GetArea()
Local aOrden	:= {{0,""},{0,""},{0,""}}
Local nOrden	:= 0 
Local lExTpReg  := .F.  
Local cOrdTpReg := "" 
DEFAULT cAtu 	:= ""

If ( cAtu == "01" ) //01 -Ajuste de diccionario para SUA para Versión 11.5

	aAdd(aSX3Cpos,{'RHB','03' ,'RHB_CODRPA','C',4,0,'Cod Reg Patr','Cod Reg Patr','Cod Reg Patr','Codigo de Registro Patron','Codigo de Registro Patron','Codigo de Registro Patron','','IF (!EMPTY(M->RHB_CODRPA),ExistCpo("RCO",M->RHB_CODRPA),.T.)','€€€€€€€€€€€€€€ ','','RCO',0,'þÀ','','',"" ,'S','A','R','€','','','','','','','','','','','',''})
	aAdd(aSX3Cpos,{'RHB','08' ,'RHB_VALINF','N',12,4,'Vlr.Desc.Inf','Vlr.Desc.Inf','Vlr.Desc.Inf','Valor de descuento','Valor de descuento','Valor de descuento','@E 9,999,999.9999','','€€€€€€€€€€€€€€ ','','',1,'þÀ','','',"" ,'S','A','R','€','','','','','','','','','','','',''})
	aAdd(aSX3Cpos,{'RHC','27' ,'RHC_INFONA','N',12,4,'Apor Infonav','Apor Infonav','Apor Infonav','Aport Infonavit','Aport Infonavit','Aport Infonavit','@E 9,999,999.9999','','€€€€€€€€€€€€€€ ','','',1,'þÀ','','',"" ,'S','A','R','€','','','','','','','','','','','',''})
	aAdd(aSX3Cpos,{'RHC','28' ,'RHC_AMORCF','N',14,4,'Amortizacion','Amortizacion','Amortizacion','Amortizac Cred. Infonavit','Amortizac Cred. Infona','Amortizac Cred. Infona','@E 999,999,999.9999','','€€€€€€€€€€€€€€ ','','',1,'þÀ','','',"" ,'S','A','R','€','','','','','','','','','','','',''})
	aAdd(aSX3Cpos,{'RHC','33' ,'RHC_VALINF','N',12,4,'Vlr.Desc.Inf','Vlr.Desc.Inf','Vlr.Desc.Inf','Valor de descuento','Valor de descuento','Valor de descuento','@E 9,999,999.9999','','€€€€€€€€€€€€€€ ','','',1,'þÀ','','',"" ,'S','A','R','€','','','','','','','','','','','',''})
	aAdd(aSX3Cpos,{'RHC','34' ,'RHC_DIAINF','N',2,0,'Dias Infonav','Dias Infonavit','Dias Infonavit','" Dias Infonavit','" Dias Infonavit','Dias Infonavit','99','','€€€€€€€€€€€€€€ ','','',0,'þÀ','','',"" ,'N','A','R',' ','','','','','','','','','','','',''})
	aAdd(aSX3Cpos,{'RHD','13' ,'RHD_VALINF','N',12,4,'Vlr.Desc.Inf','Vlr.Desc.Inf','Vlr.Desc.Inf','Valor de descuento','Valor de descuento','Valor de descuento','@E 9,999,999.9999','','€€€€€€€€€€€€€€ ','','',1,'þÀ','','',"" ,'S','A','R','€','','','','','','','','','','','',''})
	aAdd(aSX3Cpos,{'RHE','08' ,'RHE_DURACA','N',2,0,'Duracion','Duracion','Duracion','Duracion','Duracion','Duracion','99','','€€€€€€€€€€€€€€ ','','',1,'þÀ','','',"" ,'S','A','R','€','','','','','','','','','','','',''})
	aAdd(aSX3Cpos,{'RHF','09' ,'RHF_VALINF','N',12,4,'Vlr.Desc.Inf','Vlr.Desc.Inf','Vlr.Desc.Inf','Valor de descuento','Valor de descuento','Valor de descuento','@E 9,999,999.9999','','€€€€€€€€€€€€€€ ','','',1,'þÀ','','',"" ,'S','A','R','€','','','','','','','','','','','',''})
	
	aAdd(aSiXCpos,{'RHC','3','RHC_FILIAL+RHC_ANOMES+RHC_CODRPA+RHC_MAT+DTOS(RHC_DTMOV)','Ano/Mes Reg+Cod Reg Pat.+Matricula+Fch Mov.','Ano/Mes Reg+Cod Reg Pat.+Matricula+Fch Mov.','Ano/Mes Reg+Cod Reg Pat.+Matricula+Fch Mov.',"",'N'})

	Aadd(aSX1Cpos, {'GPEM830','10','¿Ubicacion Archivo?','¿Ubicacion Archivo?','¿Ubicacion Archivo?','MV_CHA','C',50,0,0,'G','naovazio()','MV_PAR10','','','','c:\temp\','','','','','','','','','','','','','','','','','','','','','MEXDIR','',''})

	aAdd(aSX1Cpos,{'GPEM831','01','¿Mes/Año?','¿Mes/Año?','¿Mes/Año?','MV_CH1','C',6,0,0,'G','NAOVAZIO()','MV_PAR01','','','','     ','','','','','','','','','','','','','','','','','','','','','','',''})
	aAdd(aSX1Cpos,{'GPEM831','04','¿Ubicacion Archivo?','¿Ubicacion Archivo?','¿Ubicacion Archivo?','MV_CH4','C',50,0,0,'G','','MV_PAR04','','','','c:\temp\','','','','','','','','','','','','','','','','','','','','','MEXDIR','',''})

	aAdd(aSX1Cpos,{'GPER920','02','¿Centro de Costo?','¿Centro de Costo?','¿Centro de Costo?','MV_CH2','C',99,0,0,'R','','MV_PAR02','','','','RA_CC','','','','','              ','','','','','','','','','','','','','','','','CTT','',''})
	aAdd(aSX1Cpos,{'GPER920','05','¿Situaciones?','¿Situaciones?','¿Situaciones?','MV_CH5','C',5,0,0,'G','fSituacao()','MV_PAR05','','','','    ','','','','','','','','','','','','','','','','','','','','','','',''})
	aAdd(aSX1Cpos,{'GPER920','08','¿Proceso?','¿Proceso?','¿Proceso?','MV_CH8','C',99,0,0,'R','','MV_PAR08','','','','RA_PROCES','','','','','  ','','','','','','','','','','','','','','','','RCJ','',''})
	aAdd(aSX1Cpos,{'GPER920','09','¿De Anio inicial?','¿De Anio inicial?','¿De Anio inicial?','MV_CH9','N',4,0,0,'G','naovazio()','MV_PAR09','','','','    ','','','','','','','','','','','','','','','','','','','','','','',''})
	aAdd(aSX1Cpos,{'GPER920','10','¿Hasta Anio inicial?','¿Hasta Anio inicial?','¿Hasta Anio incial?','MV_CHA','N',4,0,0,'G','naovazio()','MV_PAR10','','','','    ','','','','','','','','','','','','','','','','','','','','','','',''})

	aAdd(aSX1Cpos,{'GPER921','02','¿Centro de Costo?','¿Centro de Costo?','¿Centro de Costo?','MV_CH2','C',99,0,0,'R','','MV_PAR02','','','','RA_CC','','','','','              ','','','','','','','','','','','','','','','','CTT','',''})
	aAdd(aSX1Cpos,{'GPER921','04','¿Matricula?','¿Matricula?','¿Matricula?','MV_CH4','C',99,0,0,'R','','MV_PAR04','','','','RA_MAT','','','','','','','','','','','','','','','','','','','','','SRA','',''})
	aAdd(aSX1Cpos,{'GPER921','05','¿Situaciones?','¿Situaciones?','¿Situaciones?','MV_CH5','C',5,0,0,'G','fSituacao()','MV_PAR05','','','','    ','','','','','','','','','','','','','','','','','','','','','','',''})
	aAdd(aSX1Cpos,{'GPER921','07','¿Tipo de Detalle?','¿Tipo de Detalle?','¿Tipo de Detalle?','MV_CH7','C',1,0,2,'C','','MV_PAR07','Analitico','Analitico','Analitico','','','Sintetico','Sintetico','Sintetico','','','','','','','','','','','','','','','','','','',''})
	aAdd(aSX1Cpos,{'GPER921','08','¿Proceso?','¿Proceso?','¿Proceso?','MV_CH8','C',99,0,0,'R','','MV_PAR08','','','','RA_PROCES','','','','','','','','','','','','','','','','','','','','','RCJ','',''})
	aAdd(aSX1Cpos,{'GPER921','09','¿De Anio Inicial(AAAA)?','¿De Anio Inicial(AAAA)?','¿De Anio Inicial(AAAA)?','MV_CH9','N',4,0,0,'G','naovazio()','MV_PAR09','','','','    ','','','','','','','','','','','','','','','','','','','','','','',''})
	aAdd(aSX1Cpos,{'GPER921','10','¿A Anio Inicial (AAAA)?','¿A Anio Inicial (AAAA)?','¿A Anio Inicial (AAAA)?','MV_CHA','N',4,0,0,'G','naovazio()','MV_PAR10','','','','    ','','','','','','','','','','','','','','','','','','','','','','',''})
	aAdd(aSX1Cpos,{'GPER921','11','¿Conceptos a Listar?','¿Conceptos a Listar?','¿Conceptos a Listar?','MV_CHB','C',33,0,0,'G','fVerbas(NIL,MV_PAR12) .and. naovazio()','MV_PAR11','','','','   ','','','','','','','','','','','','','','','','','','','','','','',''})
	aAdd(aSX1Cpos,{'GPER921','12','¿Cont. Conceptos a Listar?','¿Cont. Conceptos a Listar?','¿Cont. Conceptos a Listar?','MV_CHC','C',33,0,0,'G','fVerbas(NIL,MV_PAR11)','MV_PAR12','','','','         ','','','','','','','','','','','','','','','','','','','','','','',''})
	
	aAdd(aSX1Cpos,{'GPR660','01','Bimestre de Processamento  ?','¿Bimestre de Procesamiento?','Process Bimester ?','mv_ch1','C',1,0,0,'G','GPER660BIM()','mv_par01','','','',' ','','','','','','','','','','','','','','','','','','','','','','','S'})
	aAdd(aSX1Cpos,{'GPR660','02','Ano de Processamento?','¿Año de Procesamiento?','Month/Year Final      ?','mv_ch2','C',4,0,0,'G','NaoVazio','mv_par02','','','','    ','','','','','','','','','','','','','','','','','','','','','','','S'})

	aAdd(aSX1Cpos,{'GPR650','01','¿Mes/Anio?','¿Mes/Anio?','','MV_CH1','N',6,0,0,'G','GPER65001()','MV_PAR01','','','','     ','','','','','','','','','','','','','','','','','','','','','','',''})
	
	aAdd(aSXBCpos,{'MEXDIR','1','01','RE','Selecciona Carpeta','Selecciona Carpeta','Selecciona Carpeta','SX5'})
	aAdd(aSXBCpos,{'MEXDIR','2','01','01','','','','GPM830DIR()'})
	aAdd(aSXBCpos,{'MEXDIR','5','01','','','','','GPM830RET()'})

ElseIf ( cAtu == "02" )	//Criacao dos campos RCP_CARGO, RCP_CC, RCP_CODFUN, RCP_DEPTO, RCP_TIPALT e RCP_TIPFIN na Trajetoria Laboral

	//             X3_ARQUIVO , X3_ORDEM , X3_CAMPO     , X3_TIPO , X3_TAMANHO, X3_DECIMAL , X3_TITULO      , X3_TITSPA      , X3_TITENG      , X3_DESCRIC                  , X3_DESCSPA                , X3_DESCENG                 , X3_PICTURE , X3_VALID                                             , X3_USADO        , X3_RELACAO       , X3_F3    , X3_NIVEL , X3_RESERV , X3_CHECK , X3_TRIGGER , X3_PROPRI , X3_BROWSE , X3_VISUAL , X3_CONTEXT , X3_OBRIGAT , X3_VLDUSER , X3_CBOX , X3_CBOXSPA , X3_CBOXENG , X3_PICTVAR , X3_WHEN , X3_INIBRW , X3_GRPSXG , X3_FOLDER , X3_PYME})
	aAdd(aSX3Cpos,{"RCP"      ,"19"      , "RCP_CARGO"  , "C"     ,5          ,0           , "Cargo"        , "Cargo"        , "Position"     , "Código Cargo"              , "Código Cargo"            , "Position Code"            , "@!"     , 'VAZIO() .OR. ExistCpo("SQ3")'                       ,"€€€€€€€€€€€€€€ ", "SRA->RA_CARGO"  , "SQ3"    ,1        , "†À"      , ""       , ""         , ""        , "N"       , "A"       ,"A"         ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         , ""        ,""         ,"S"} )
	aAdd(aSX3Cpos,{"RCP"      ,"20"      , "RCP_CC"     , "C"     ,9          ,0           , "C de Custos"  , "C de Costo"   , "C.Center"     , "Codigo do Centro de Custo" , "Código Centro de Costo"  , "Cost Center Code"         , "@!"     , "VAZIO() .OR. CTB105CC()"                            ,"€€€€€€€€€€€€€€ ", "SRA->RA_CC"     , "CTT"    ,1        , "†À"      , ""       , ""         , ""        , "N"       , "A"       ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         , "004"     ,""         ,"S"} )
	aAdd(aSX3Cpos,{"RCP"      ,"21"      , "RCP_CODFUN" , "C"     ,5          ,0           , "Cod. Função"  , "Cod.Funcion"  , "Func.Code"    , "Código Função"             , "Código de la Función"    , "Function Code"            , "@!"     , 'VAZIO() .OR.ExistCpo("SRJ")'                        ,"€€€€€€€€€€€€€€ ", "SRA->RA_CODFUNC", "SRJ"    ,1        , "†À"      , ""       , ""         , ""        , "N"       , "A"       ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         , ""        ,""         ,"S"} )
	aAdd(aSX3Cpos,{"RCP"      ,"22"      , "RCP_DEPTO"  , "C"     ,9          ,0           , "Cód. Depto"   , "Cód. Depto"   , "Dept.Code"    , "Código do Departamento"    , "Código del Departamento" , "Depto.Code"               , "@!"     , 'VAZIO() .OR. EXISTCPO("SQB")'                       ,"€€€€€€€€€€€€€€ ", "SRA->RA_DEPTO"  , "SQB"    ,1        , "†À"      , ""       , ""         , ""        , "S"       , "A"       ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         , "025"     ,""         ,"S"} )
	aAdd(aSX3Cpos,{"RCP"      ,"23"      , "RCP_TIPALT" , "C"     ,3          ,0           , "Tipo Mod Sal" , "Tipo Mod Sal" , "Sal.M.Tp."    , "Tipo Mod Salario"          , "Tipo Mod Salario"        , "Sal.Mod.Type"             , "@!"     , 'VAZIO() .OR. EXISTCPO("SX5", "41" + M->RCP_TIPALT)' ,"€€€€€€€€€€€€€€ ", ""               , "41"     ,1        , "†À"      , ""       , ""         , ""        , "S"       , "A"       ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         , ""        ,""         ,"S"} )
	aAdd(aSX3Cpos,{"RCP"      ,"24"      , "RCP_TIPFIN" , "C"     ,2          ,0           , "Motivo Baixa" , "Motivo Baja"  , "WriteOffMotv" , "Motivo de Baixa Empresa"   , "Motivo de Baja Empresa"  , "Company Write-off Motive" , "@!"     , ""                                                   ,"€€€€€€€€€€€€€€ ", ""               , "X61MEX" ,1        , "†À"      , ""       , ""         , ""        , "S"       , "A"       ,"R"         ,""          ,""          ,""       ,""          ,""          ,""          ,""       ,""         , ""        ,""         ,"S"} )
	
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,"Código do Cargo em que o trabalhador  ")
	AADD(aHelpPor,"ocupava quando ocorreu o movimento.   ")
	AADD(aHelpSpa,"Codigo del cargo que ocupaba el       ")
	AADD(aHelpSpa,"trabajador cuando ocurrio el          ")
	AADD(aHelpSpa,"movimiento.                           ")
	AADD(aHelpEng,"Code of Position worker occupied      ")
	AADD(aHelpEng,"when transaction took place.          ")
	PutSX1Help("P"+"RCP_CARGO", aHelpPor,aHelpEng,aHelpSpa) 	

	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,"Código do Centro de Custo em que      ")
	AADD(aHelpPor,"estava o trabalhador quando ocorreu   ")
	AADD(aHelpPor,"o movimento.                          ")
	AADD(aHelpSpa,"Codigo del centro de costo donde      ")
	AADD(aHelpSpa,"estaba el trabajador cuando ocurrio   ")
	AADD(aHelpSpa,"el movimiento.                        ")
	AADD(aHelpEng,"Code of Cost Center where worker      ")
	AADD(aHelpEng,"was found when transaction took       ")
	AADD(aHelpEng,"place.                                ")
	PutSX1Help("P"+"RCP_CC", aHelpPor,aHelpEng,aHelpSpa) 

	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,"Código da Função em que ocupava o     ")
	AADD(aHelpPor,"funcionário quando ocorreu o          ")
	AADD(aHelpPor,"movimento.                            ")
	AADD(aHelpSpa,"Codigo de la funcion que ocupaba      ")
	AADD(aHelpSpa,"el empleado cuando ocurrio el         ")
	AADD(aHelpSpa,"movimiento.                           ")
	AADD(aHelpEng,"Code of Function worker occupied      ")
	AADD(aHelpEng,"when transaction took place.          ")
	PutSX1Help("P"+"RCP_CODFUN",aHelpPor,aHelpEng,aHelpSpa) 

	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,"Código do Departamento em que estava  ")
	AADD(aHelpPor,"o trabalhador quando ocorreu          ")
	AADD(aHelpPor,"o movimento.                          ")
	AADD(aHelpSpa,"Codigo del departamento en el que     ")
	AADD(aHelpSpa,"estava el trabajador cuando ocurrio   ")
	AADD(aHelpSpa,"el movimiento.                        ")
	AADD(aHelpEng,"Code of Department where worker       ")
	AADD(aHelpEng,"was found when transaction took       ")
	AADD(aHelpEng,"place.                                ")
	PutSX1Help("P"+"RCP_DEPTO", aHelpPor,aHelpEng,aHelpSpa) 

	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,"Informe o Tipo de Modificação         ")
	AADD(aHelpPor,"de Salário.                           ")
	AADD(aHelpSpa,"Informe el Tipo de Modificacion       ")
	AADD(aHelpSpa,"de Salario.                           ")
	AADD(aHelpEng,"Enter the type of salary change.      ")
	PutSX1Help("P"+"RCP_TIPALT",aHelpPor,aHelpEng,aHelpSpa) 

	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,"Motivo de Baixa segundo a empresa.    ")
	AADD(aHelpPor,"Consulte os codigos através da        ")
	AADD(aHelpPor,"tecla F3 posicionado sobre o campo.   ")
	AADD(aHelpSpa,"Motivo de Baja segun la empresa.      ")
	AADD(aHelpSpa,"Consulte los codigos a traves de      ")
	AADD(aHelpSpa,"la tecla F3 posicionandose sobre      ")
	AADD(aHelpSpa,"el campo.                             ")
	AADD(aHelpEng,"Reason of Writte-off, according to    ")
	AADD(aHelpEng,"the company. Check codes by           ")
	AADD(aHelpEng,"pressing F3 on the field.             ")
	PutSX1Help("P"+"RCP_TIPFIN",aHelpPor,aHelpEng,aHelpSpa)
	
 				 // {"X9_DOM","X9_IDENT","X9_CDOM"	,"X9_EXPDOM"            ,"X9_EXPCDOM"	    ,"X9_PROPRI","X9_LIGDOM","X9_LIGCDOM","X9_CONDSQL","X9_USEFIL","X9_ENABLE"}
	aAdd( aSX9Cpos ,{"SX5"   ,"000"		,"RCP"		,"X5_TABELA+X5_CHAVE"	,"'41'+RCP_TIPALT"	,"S"		,"1"		,"N"		 ,""		  ,"N"		  ,"S"})
    aAdd( aSX9Cpos ,{"CTT"   ,"000"		,"RCP"		,"CTT_CUSTO"         	,"RCP_CC"           ,"S"		,"1"		,"N"		 ,""		  ,"N"		  ,"S"})   
    aAdd( aSX9Cpos ,{"SQB"   ,"000"		,"RCP"		,"QB_DEPTO"         	,"RCP_DEPTO"        ,"S"		,"1"		,"N"		 ,""		  ,"N"		  ,"S"})   
    aAdd( aSX9Cpos ,{"RCJ"   ,"000"		,"RCP"		,"RCJ_CODIGO"         	,"RCP_CODFUN"       ,"S"		,"1"		,"N"		 ,""		  ,"N"		  ,"S"})   
	aAdd( aSX9Cpos ,{"SRX"   ,"000"		,"RCP"		,"RX_TIP+RX_COD"       	,"RCP_TIPFIN"       ,"S"		,"1"		,"N"		 ,""		  ,"N"		  ,"S"})       

ElseIf ( cAtu == "03" )  //Creacion del campo RCV_STATUS en el encabezado de la Declaración Anual
	//             X3_ARQUIVO , X3_ORDEM , X3_CAMPO     , X3_TIPO , X3_TAMANHO, X3_DECIMAL , X3_TITULO      , X3_TITSPA      , X3_TITENG      , X3_DESCRIC                  , X3_DESCSPA                 , X3_DESCENG                  , X3_PICTURE , X3_VALID     , X3_USADO        , X3_RELACAO       , X3_F3  , X3_NIVEL , X3_RESERV , X3_CHECK , X3_TRIGGER , X3_PROPRI , X3_BROWSE , X3_VISUAL , X3_CONTEXT , X3_OBRIGAT , X3_VLDUSER , X3_CBOX , X3_CBOXSPA , X3_CBOXENG , X3_PICTVAR , X3_WHEN , X3_INIBRW , X3_GRPSXG , X3_FOLDER , X3_PYME})
	aAdd(aSX3Cpos,{"RCV"      ,"35"     , "RCV_STATUS" , "C"     ,1          , 0          , "Estado"       ,"Estado"        ,"Estado"       , "Creado por sist o usuario" , "Creado por sist o usuario", "Creado por sist o usuario" , "@!"       , ''           ,"€€€€€€€€€€€€€€ ", ""              , ""     ,1         , "þA"      , ""       , ""         , "U"        , "N"       , "V"       ,"R"         ,""        ,"Pertence('SU')" ,"S=Sistema;U=Usuario" ,"S=Sistema;U=Usuario","S=System,U=User",""          ,""       ,""         , ""        ,""         ,"S"} )
	
	aHelpPor	:= {}
	aHelpEng	:= {}
	aHelpSpa	:= {}
	AADD(aHelpPor,"Indica se a registro foi criado pelo  ")   
	AADD(aHelpPor,"sistema na rotina de geração do       ") 
	AADD(aHelpPor,"arquivo para o declaração anual ou    ") 
	AADD(aHelpPor,"alterado em manutenção de rotina.     ")	
	AADD(aHelpSpa,"Indica si el registro fue creado por  ") 
	AADD(aHelpSpa,"el sistema en la rutina de generacion ")
	AADD(aHelpSpa,"de archivo para declaración anual o   ")   
	AADD(aHelpSpa,"fue modificado en la rutina de        ")
	AADD(aHelpSpa,"mantenimiento. ")                     	
	AADD(aHelpEng,"Indicates whether a search was created ")
	AADD(aHelpEng,"by the system in the file generation  ")      
	AADD(aHelpEng,"routine for annual statement or       ")   
	AADD(aHelpEng,"amended in routine maintenance.")      
	                                                                                                                    
	PutSX1Help("P"+"RCV_STATUS", aHelpPor,aHelpEng,aHelpSpa) 	

Elseif (cAtu == "04" )  //?-"Ajuste - RG7" 
		aAdd( aSX3Cpos, { "RG7","12","RG7_HRS01","N",8,2,"Hrs.Ref.01","Hrs.Ref.01","Ref.01 Hrs." ,"Referência 01"      ,"Referencia 01"      ,"Reference 01"     ,"@R 99,999.99","" ,"€€€€€€€€€€€€€€","" ,"" ,1,"„€","N","" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"N","" })
		aAdd( aSX3Cpos, { "RG7","14","RG7_HRS02","N",8,2,"Ref.Hrs 02","Ref.Hrs 02","02 Hr.Ref."  ,"Referência Horas 02","Referencia Horas 02","02 Hour Reference","@R 99,999.99","" ,"€€€€€€€€€€€€€€","" ,"" ,1,"„€","" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"N","" ,"" })
		aAdd( aSX3Cpos, { "RG7","16","RG7_HRS03","N",8,2,"Ref.Hrs.03","Ref.Hrs.03","03 Hr.Ref."  ,"Referência Horas 03","Referencia Horas 03","03 Hour Reference","@R 99,999.99","" ,"€€€€€€€€€€€€€€","" ,"" ,1,"„€","" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"N","" ,"" })
		aAdd( aSX3Cpos, { "RG7","18","RG7_HRS04","N",8,2,"Ref.Hrs.04","Ref.Hrs.04","04 Hr.Ref."  ,"Referência Horas 04","Referencia Horas 04","04 Hour Reference","@R 99,999.99","" ,"€€€€€€€€€€€€€€","" ,"" ,1,"„€","" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"N","" ,"" })
		aAdd( aSX3Cpos, { "RG7","20","RG7_HRS05","N",8,2,"Ref.Hrs.05","Ref.Hrs.05","Hrs.05 Ref." ,"Referência Horas 05","Referencia Horas 05","Hour 05 Reference","@R 99,999.99","" ,"€€€€€€€€€€€€€€","" ,"" ,1,"„€","" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"N","" ,"" })
		aAdd( aSX3Cpos, { "RG7","22","RG7_HRS06","N",8,2,"Ref.Hrs.06","Ref.Hrs.06","06 Hr.Ref."  ,"Referência Horas 06","Referencia Horas 06","06 Hour Reference","@R 99,999.99","" ,"€€€€€€€€€€€€€€","" ,"" ,1,"„€","" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"N","" ,"" })
		aAdd( aSX3Cpos, { "RG7","24","RG7_HRS07","N",8,2,"Ref.Hrs.07","Ref.Hrs.07","07 Hr.Ref."  ,"Referência Horas 07","Referencia Horas 07","07 Hour Reference","@R 99,999.99","" ,"€€€€€€€€€€€€€€","" ,"" ,1,"„€","" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"N","" ,"" })
		aAdd( aSX3Cpos, { "RG7","26","RG7_HRS08","N",8,2,"Ref.Hrs.08","Ref.Hrs.08","07 Accr.Ref.","Referência Horas 08","Referencia Horas 08","08 Hour Reference","@R 99,999.99","" ,"€€€€€€€€€€€€€€","" ,"" ,1,"„€","" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"N","" ,"" })
		aAdd( aSX3Cpos, { "RG7","28","RG7_HRS09","N",8,2,"Ref.hrs.09","Ref.hrs.09","09 Hr.Ref."  ,"Referência Horas 09","Referencia Horas 09","09 Hour Reference","@R 99,999.99","" ,"€€€€€€€€€€€€€€","" ,"" ,1,"„€","" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"N","" ,"" })
		aAdd( aSX3Cpos, { "RG7","30","RG7_HRS10","N",8,2,"Ref.Hrs.10","Ref.Hrs.10","10 Hr.Ref."  ,"Referência Hrs. 10" ,"Referencia Hrs. 10" ,"10 Hour Reference","@R 99,999.99","" ,"€€€€€€€€€€€€€€","" ,"" ,1,"„€","" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"N","" ,"" })
		aAdd( aSX3Cpos, { "RG7","32","RG7_HRS11","N",8,2,"Ref.Hrs.11","Ref.Hrs.11","11 Hr.Ref."  ,"Referência Horas 11","Referencia Horas 11","11 Hour Reference","@R 99,999.99","" ,"€€€€€€€€€€€€€€","" ,"" ,1,"„€","" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"N","" ,"" })
		aAdd( aSX3Cpos, { "RG7","34","RG7_HRS12","N",8,2,"Ref.Hrs.12","Ref.Hrs.12","12 Hr.Ref."  ,"Referência Horas 12","Referencia Horas 12","12 Hour Reference","@R 99,999.99","" ,"€€€€€€€€€€€€€€","" ,"" ,1,"„€","" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"N","" ,"" })
		aAdd( aSX3Cpos, { "RG7","36","RG7_HRS13","N",8,2,"Ref.Hrs.13","Ref.Hrs.13","Hr.13 Ref."  ,"Referência Horas 13","Referencia Horas 13","Hour 13 Reference","@R 99,999.99","" ,"€€€€€€€€€€€€€€","" ,"" ,1,"„€","" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"" ,"N","" ,"" })

ElseIf ( cAtu == "05" ) //01 - Creacion de los campos RA_TIPREG, RA_CLABE, RA_TIPCON y RA_DESCONT en la declaracion anual	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campos nuevos en Maestro de empleados (SRA): RA_TIPREG, RA_CLABE, RA_TIPCON y RA_DESCONT      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ


	/* RA_TIPREG */




	//validar si existe el campo RA_TIPREG
	SX3-> (dbSelectArea("SX3")) //Seleccionar definicion de campos -SX3
	SX3-> (dbSetOrder(2)) //Ordenar por indice No. 2
	If  SX3->(dbSeek("RA_TIPREG"))
		SX3->(RecLock("SX3",.F.))
		cOrdTpReg :=  SX3->X3_ORDEM
		SX3->(dbDelete())
		SX3->(MsUnlock())
		SX3->(dbSkip())  
		lExTpReg := .T.
	EndIf  
	  
 	If  lExTpReg      
		aOrden[1,2] := cOrdTpReg //Convertir de 100-> A0
 	Else 			
		nOrden := ProxOrdem("SRA") //Buscar el siguiente consecutivo para agregar los campos a la tabla SRA
		aOrden[1,1] := AllTrim(Str(nORden)) //Convertir a caracter el valor de consecutivo
		aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.) //Convertir de 100-> A0    
	Endif   

	If !SX3->(dbSeek("RA_TIPREG")) // Validar si ya existe un campo con el nombre RA_TIPREG
		
			//         X3_ARQUIVO,	X3_ORDEM,	X3_CAMPO,	X3_TIPO, X3_TAMANHO, X3_DECIMAL, X3_TITULO,		X3_TITSPA,		X3_TITENG,		X3_DESCRIC,		X3_DESCSPA,		X3_DESCENG,		X3_PICTURE,	X3_VALID,						X3_USADO, 		X3_RELACAO,		X3_F3,		X3_NIVEL,	X3_RESERV,		X3_CHECK,	X3_TRIGGER,	X3_PROPRI,	X3_BROWSE,	X3_VISUAL,	X3_CONTEXT,	X3_OBRIGAT,	X3_VLDUSER,	X3_CBOX,	X3_CBOXSPA,		X3_CBOXENG,		X3_PICTVAR,	X3_WHEN,	X3_INIBRW,	X3_GRPSXG,	X3_FOLDER,	X3_PYME})
			aAdd(aSX3Cpos,{"SRA",		aOrden[1,2],	"RA_TIPREG", "C",		 2,			 0,			 "Tipo Regimen",	"Tipo Regimen",	"Tipo Regimen",	"Típo Régimen",	"Típo Régimen",	"Típo Régimen",	"@!",		'ValidRCC("S027",M->RA_TIPREG,1,2)',	"€€€€€€€€€€€€€€ ",	"",				"S27MEX",		0, 			"þA",			"",			"",			"",			"S",			"A",			"R",			"€",			"",			"",			"",				"",				"",			"",			"",			"",			"",			"S"} )
			
			aHelpPor	:= {}
			aHelpEng	:= {}
			aHelpSpa	:= {}
			
			AADD(aHelpPor,"Indicar el tipo de régimen por el cual ")
			AADD(aHelpPor,"se tiene contratado al trabajador, con")
			AADD(aHelpPor,"forme al código publicado en el portal")
			AADD(aHelpPor," del SAT en internet.")
			
			AADD(aHelpSpa,"Indicar el tipo de régimen por el cual ")
			AADD(aHelpSpa,"se tiene contratado al trabajador, con")
			AADD(aHelpSpa,"forme al código publicado en el portal")
			AADD(aHelpSpa," del SAT en internet.")
			
			AADD(aHelpEng,"Indicar el tipo de régimen por el cual ")
			AADD(aHelpEng,"se tiene contratado al trabajador, con")
			AADD(aHelpEng,"forme al código publicado en el portal")
			AADD(aHelpEng," del SAT en internet.")
			
		                                                                                                                    
			PutSX1Help("P"+"RA_TIPREG", aHelpPor,aHelpEng,aHelpSpa)
		EndIF
	 	
 	/* RA_CLABE */
	nORden+=1
	aOrden[1,1] := AllTrim(Str(nORden)) //Convertir a caracter el valor de consecutivo
	aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.) //Convertir de 100-> A0
	
	SX3-> (dbSelectArea("SX3")) //Seleccionar definicion de campos -SX3
	SX3-> (dbSetOrder(2)) //Ordenar por indice No. 2
		If !SX3->(dbSeek("RA_CLABE")) // Validar si ya existe un campo con el nombre RA_CLABE
		
			//         X3_ARQUIVO,	X3_ORDEM,	X3_CAMPO,	X3_TIPO, X3_TAMANHO, X3_DECIMAL, X3_TITULO,	X3_TITSPA,	X3_TITENG,	X3_DESCRIC,				X3_DESCSPA,				X3_DESCENG,				X3_PICTURE,	X3_VALID,	X3_USADO, 				X3_RELACAO,		X3_F3,	X3_NIVEL,	X3_RESERV,	X3_CHECK,	X3_TRIGGER,	X3_PROPRI,	X3_BROWSE,	X3_VISUAL,	X3_CONTEXT,	X3_OBRIGAT,	X3_VLDUSER,	X3_CBOX,	X3_CBOXSPA,		X3_CBOXENG,		X3_PICTVAR,	X3_WHEN,	X3_INIBRW,	X3_GRPSXG,	X3_FOLDER,	X3_PYME})
			aAdd(aSX3Cpos,{"SRA",		aOrden[1,2],	"RA_CLABE", "C",		 18,			 0,			 "CLABE",		"CLABE",		"CLABE",		"CLABE depósito bancario",	"CLABE depósito bancario",	"CLABE depósito bancario",	"@!",		"",			"€€€€€€€€€€€€€€ ",			"",				"",		0, 			"þA",		"",			"",			"",			"N",			"A",			"R",			"",			"",			"",			"",				"",				"",			"",			"",			"",			"",			"S"} )
			
			aHelpPor	:= {}
			aHelpEng	:= {}
			aHelpSpa	:= {}
			
			AADD(aHelpPor,"Indicar la CLABE para el depósito banc")
			AADD(aHelpPor,"ario, adicional a la cuenta de depósit")
			AADD(aHelpPor,"o.")
			
			AADD(aHelpSpa,"Indicar la CLABE para el depósito banc")
			AADD(aHelpSpa,"ario, adicional a la cuenta de depósit")
			AADD(aHelpSpa,"o.")
			
			AADD(aHelpEng,"Indicar la CLABE para el depósito banc")
			AADD(aHelpEng,"ario, adicional a la cuenta de depósit")
			AADD(aHelpEng,"o.")
		                                                                                                                    
			PutSX1Help("P"+"RA_CLABE", aHelpPor,aHelpEng,aHelpSpa)
		EndIF
		
	/* RA_TIPCON */
	nORden+=1
	aOrden[1,1] := AllTrim(Str(nORden)) //Convertir a caracter el valor de consecutivo
	aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.) //Convertir de 100-> A0
	
	SX3-> (dbSelectArea("SX3")) //Seleccionar definicion de campos -SX3
	SX3-> (dbSetOrder(2)) //Ordenar por indice No. 2
		If !SX3->(dbSeek("RA_TIPCON")) // Validar si ya existe un campo con el nombre RA_TIPCON
		
			//         X3_ARQUIVO,	X3_ORDEM,	X3_CAMPO,	X3_TIPO, X3_TAMANHO, X3_DECIMAL, X3_TITULO,		X3_TITSPA,		X3_TITENG,		X3_DESCRIC,			X3_DESCSPA,			X3_DESCENG,			X3_PICTURE,	X3_VALID,										X3_USADO, 				X3_RELACAO,		X3_F3,		X3_NIVEL,	X3_RESERV,	X3_CHECK,	X3_TRIGGER,	X3_PROPRI,	X3_BROWSE,	X3_VISUAL,	X3_CONTEXT,	X3_OBRIGAT,	X3_VLDUSER,	X3_CBOX,	X3_CBOXSPA,		X3_CBOXENG,		X3_PICTVAR,	X3_WHEN,	X3_INIBRW,	X3_GRPSXG,	X3_FOLDER,	X3_PYME})
			aAdd(aSX3Cpos,{"SRA",		aOrden[1,2],	"RA_TIPCON", "C",		 2,			 0,			 "Tipo Contrat",	"Tipo Contrat",		"Tipo Contrat",		"Tipo Contrato SAT",		"Tipo Contrato SAT",		"Tipo Contrato SAT",		"@!",		'VALIDRCC("S028",M->RA_TIPCON,1,2) .AND. NAOVAZIO()',	"€€€€€€€€€€€€€€ ",			"",				"S28MEX",		0, 			"þA",			"",			"",			"",			"S",			"A",			"R",			"",			"",			"",			"",				"",				"",			"",			"",			"",			"",			"S"} )
			
			aHelpPor	:= {}
			aHelpEng	:= {}
			aHelpSpa	:= {}
			
			AADD(aHelpPor,"Indicar el Tipo de Contrato de acuerdo")
			AADD(aHelpPor," al código publicado en el portal del ")
			AADD(aHelpPor,"SAT in internet.")
			
			AADD(aHelpSpa,"Indicar el Tipo de Contrato de acuerdo")
			AADD(aHelpSpa," al código publicado en el portal del ")
			AADD(aHelpSpa,"SAT in internet.")
			
			AADD(aHelpEng,"Indicar el Tipo de Contrato de acuerdo")
			AADD(aHelpEng," al código publicado en el portal del ")
			AADD(aHelpEng,"SAT in internet.")
		                                                                                                                    
			PutSX1Help("P"+"RA_TIPCON", aHelpPor,aHelpEng,aHelpSpa)
		EndIF

	nORden+=1
	aOrden[1,1] := AllTrim(Str(nORden)) //Convertir a caracter el valor de consecutivo
	aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.) //Convertir de 100-> A0
	
	SX3-> (dbSelectArea("SX3")) //Seleccionar definicion de campos -SX3
	SX3-> (dbSetOrder(2)) //Ordenar por indice No. 2
		If !SX3->(dbSeek("RA_PAIS")) // Validar si ya existe un campo con el nombre RA_PAIS
		
			//         X3_ARQUIVO,	X3_ORDEM,	X3_CAMPO,	X3_TIPO, X3_TAMANHO, X3_DECIMAL, X3_TITULO,		X3_TITSPA,		X3_TITENG,		X3_DESCRIC,		X3_DESCSPA,		X3_DESCENG,		X3_PICTURE,	X3_VALID,						X3_USADO, 				X3_RELACAO,		X3_F3,		X3_NIVEL,	X3_RESERV,	X3_CHECK,	X3_TRIGGER,	X3_PROPRI,	X3_BROWSE,	X3_VISUAL,	X3_CONTEXT,	X3_OBRIGAT,	X3_VLDUSER,	X3_CBOX,	X3_CBOXSPA,		X3_CBOXENG,		X3_PICTVAR,	X3_WHEN,	X3_INIBRW,	X3_GRPSXG,	X3_FOLDER,	X3_PYME})
			aAdd(aSX3Cpos,{"SRA",		aOrden[1,2],	"RA_PAIS", 	"C",		 3,			 0,			 "País",	  		"País",			"País",			"País",			"País",			"País",			"@!",		'EXISTCPO("SX5","BH"+M->RA_PAIS) ',	"€€€€€€€€€€€€€€ ",			"",				"BH",		0, 			"þA",		"",			"",			"",			"N",			"A",			"R",			"€",			"",			"",			"",				"",				"",			"",			"",			"",			"1",			"S"} )
			
			aHelpPor	:= {}
			aHelpEng	:= {}
			aHelpSpa	:= {}
			
			AADD(aHelpPor,"Indicar el país en el que vive el traba")
			AADD(aHelpPor,"jador")
						
			AADD(aHelpSpa,"Indicar el país en el que vive el traba")
			AADD(aHelpSpa,"jador")
			
			AADD(aHelpEng,"Indicar el país en el que vive el traba")
			AADD(aHelpEng,"jador")
		                                                                                                                    
			PutSX1Help("P"+"RA_PAIS", aHelpPor,aHelpEng,aHelpSpa)
		EndIF
		
	/* RA_DESCONT */
/*	nORden+=1
	aOrden[1,1] := AllTrim(Str(nORden)) //Convertir a caracter el valor de consecutivo
	aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.) //Convertir de 100-> A0
	
	SX3-> (dbSelectArea("SX3")) //Seleccionar definicion de campos -SX3
	SX3-> (dbSetOrder(2)) //Ordenar por indice No. 2
		If !SX3->(dbSeek("RA_DESCONT")) // Validar si ya existe un campo con el nombre RA_DESCONT
		
			//         X3_ARQUIVO,	X3_ORDEM,	X3_CAMPO,		X3_TIPO, X3_TAMANHO, X3_DECIMAL, X3_TITULO,		X3_TITSPA,		X3_TITENG,		X3_DESCRIC,				X3_DESCSPA,				X3_DESCENG,				X3_PICTURE,	X3_VALID,	X3_USADO, 				X3_RELACAO,										X3_F3,		X3_NIVEL,	X3_RESERV,		X3_CHECK,	X3_TRIGGER,	X3_PROPRI,	X3_BROWSE,	X3_VISUAL,	X3_CONTEXT,	X3_OBRIGAT,	X3_VLDUSER,	X3_CBOX,	X3_CBOXSPA,		X3_CBOXENG,		X3_PICTVAR,	X3_WHEN,	X3_INIBRW,										X3_GRPSXG,	X3_FOLDER,	X3_PYME})
			aAdd(aSX3Cpos,{"SRA",		aOrden[1,2],	"RA_DESCONT", 	"C",		 50,			 0,			 "Desc. Contrat",	"Desc. Contrat",	"Desc. Contrat",	"Descripción Contrato SAT",	"Descripción Contrato SAT",	"Descripción Contrato SAT",	"@!",		"",			"€€€€€€€€€€€€€€ ",			'If(Inclui,"",fDescRCC("S028",SRA->RA_TIPCON, 1,2,3,50))',	"",			0, 			"þA",			"",			"",			"",			"N",			"V",			"V",			"€",			"",			"",			"",				"",				"",			"",			'If(Inclui,"",fDescRCC("S028",SRA->RA_TIPCON, 1,2,3,50))',	"",			"",			"S"} )
			
			aHelpPor	:= {}
			aHelpEng	:= {}
			aHelpSpa	:= {}
			
			AADD(aHelpPor,"Descripción del Tipo de Contrato de ac")
			AADD(aHelpPor,"uerdo al código publicado en el portal")
			AADD(aHelpPor," del SAT in internet.")
			
			AADD(aHelpSpa,"Descripción del Tipo de Contrato de ac")
			AADD(aHelpSpa,"uerdo al código publicado en el portal")
			AADD(aHelpSpa," del SAT in internet.")
			
			AADD(aHelpEng,"Descripción del Tipo de Contrato de ac")
			AADD(aHelpEng,"uerdo al código publicado en el portal")
			AADD(aHelpEng," del SAT in internet.")
		                                                                                                                    
			PutSX1Help("P"+"RA_DESCONT", aHelpPor,aHelpEng,aHelpSpa)
		EndIF
*/
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campo nuevo en Proceso (RCJ): RCJ_PERIOD						                    	      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	/* RCJ_PERIOD */
	aOrden      := {{0,""},{0,""},{0,""}}
	nOrden      := 0  
	            
	nOrden := ProxOrdem("RCJ") //Buscar el siguiente consecutivo para agregar los campos a la tabla RCJ
	aOrden[1,1] := AllTrim(Str(nORden)) //Convertir a caracter el valor de consecutivo
	aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.) //Convertir de 100-> A0
	
	SX3-> (dbSelectArea("SX3")) //Seleccionar definicion de campos -SX3
	SX3-> (dbSetOrder(2)) //Ordenar por indice No. 2
		If !SX3->(dbSeek("RCJ_PERIOD")) // Validar si ya existe un campo con el nombre RCJ_PERIOD
		
			//         X3_ARQUIVO,	X3_ORDEM,	X3_CAMPO,		X3_TIPO, X3_TAMANHO, X3_DECIMAL, X3_TITULO,		X3_TITSPA,		X3_TITENG,		X3_DESCRIC,		X3_DESCSPA,		X3_DESCENG,		X3_PICTURE,	X3_VALID,							X3_USADO, 			X3_RELACAO,		X3_F3,		X3_NIVEL,	X3_RESERV,		X3_CHECK,	X3_TRIGGER,	X3_PROPRI,	X3_BROWSE,	X3_VISUAL,	X3_CONTEXT,	X3_OBRIGAT,	X3_VLDUSER,	X3_CBOX,	X3_CBOXSPA,		X3_CBOXENG,		X3_PICTVAR,	X3_WHEN,	X3_INIBRW,	X3_GRPSXG,	X3_FOLDER,	X3_PYME})
			aAdd(aSX3Cpos,{"RCJ",		aOrden[1,2],	"RCJ_PERIOD", 	"C",		 2,			 0,			 "Periodicidad",	"Periodicidad",		"Periodicidad",		"Periodicidad",		"Periodicidad",		"Periodicidad",		"@!",		'ValidRCC("S029",M->RCJ_PERIOD,1,2)',		"€€€€€€€€€€€€€€ ",		"",				"S29MEX",		0, 			"þA",			"",			"",			"",			"S",			"A",			"R",			"€",			"",			"",			"",				"",				"",			"",			"",			"",			"",			"S"} )
			
			aHelpPor	:= {}
			aHelpEng	:= {}
			aHelpSpa	:= {}
			
			AADD(aHelpPor,"Forma en que se establece el pago del ")
			AADD(aHelpPor,"salario: diario, semanal, quincenal, ")
			AADD(aHelpPor,"catorcenal, mensual, bimestral, unidad")
			AADD(aHelpPor," de obra, comisión, precio alzado, etc")
			AADD(aHelpPor,". conforme al código publicado en el p")
			AADD(aHelpPor,"ortal del SAT en internet.")
			
			AADD(aHelpSpa,"Forma en que se establece el pago del ")
			AADD(aHelpSpa,"salario: diario, semanal, quincenal, ")
			AADD(aHelpSpa,"catorcenal, mensual, bimestral, unidad")
			AADD(aHelpSpa," de obra, comisión, precio alzado, etc")
			AADD(aHelpSpa,". conforme al código publicado en el p")
			AADD(aHelpSpa,"ortal del SAT en internet.")
			
			AADD(aHelpEng,"Forma en que se establece el pago del ")
			AADD(aHelpEng,"salario: diario, semanal, quincenal, ")
			AADD(aHelpEng,"catorcenal, mensual, bimestral, unidad")
			AADD(aHelpEng," de obra, comisión, precio alzado, etc")
			AADD(aHelpEng,". conforme al código publicado en el p")
			AADD(aHelpEng,"ortal del SAT en internet.")
			                                                                                                               
			PutSX1Help("P"+"RCJ_PERIOD", aHelpPor,aHelpEng,aHelpSpa)
		EndIF

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campo nuevo en Funciones (SRJ): RJ_RIESGO						                    	      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	/* RJ_RIESGO */
	aOrden      := {{0,""},{0,""},{0,""}}
	nOrden      := 0 

	nOrden := ProxOrdem("SRJ") //Buscar el siguiente consecutivo para agregar los campos a la tabla SRJ
	aOrden[1,1] := AllTrim(Str(nORden)) //Convertir a caracter el valor de consecutivo
	aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.) //Convertir de 100-> A0
	
	SX3-> (dbSelectArea("SX3")) //Seleccionar definicion de campos -SX3
	SX3-> (dbSetOrder(2)) //Ordenar por indice No. 2
		If !SX3->(dbSeek("RJ_RIESGO")) // Validar si ya existe un campo con el nombre RJ_RIESGO
		
			//         X3_ARQUIVO,	X3_ORDEM,	X3_CAMPO,	X3_TIPO, X3_TAMANHO, X3_DECIMAL, X3_TITULO,		X3_TITSPA,		X3_TITENG,		X3_DESCRIC,			X3_DESCSPA,			X3_DESCENG,			X3_PICTURE,	X3_VALID,							X3_USADO, 			X3_RELACAO,		X3_F3,		X3_NIVEL,	X3_RESERV,		X3_CHECK,	X3_TRIGGER,	X3_PROPRI,	X3_BROWSE,	X3_VISUAL,	X3_CONTEXT,	X3_OBRIGAT,	X3_VLDUSER,	X3_CBOX,	X3_CBOXSPA,		X3_CBOXENG,		X3_PICTVAR,	X3_WHEN,	X3_INIBRW,	X3_GRPSXG,	X3_FOLDER,	X3_PYME})
			aAdd(aSX3Cpos,{"SRJ",		aOrden[1,2],	"RJ_RIESGO", 	"C",		 1,			 0,			 "Riesgo",		"Riesgo",			"Riesgo",			"Riesgo del puesto",		"Riesgo del puesto",		"Riesgo del puesto ",	"@!",		'ValidRCC("S030",M->RJ_RIESGO,1,1)',		"€€€€€€€€€€€€€€ ",		"",				"S30MEX",		0, 			"þA",			"",			"",			"",			"S",			"A",			"R",			"",			"",			"",			"",				"",				"",			"",			"",			"",			"",			"S"} )
			
			aHelpPor	:= {}
			aHelpEng	:= {}
			aHelpSpa	:= {}
			
			AADD(aHelpPor,"Clave conforme a la Clase en que deben")
			AADD(aHelpPor," inscribirse los patrones, de acuerdo a")
			AADD(aHelpPor," las actividades que desempeñan sus tra")
			AADD(aHelpPor,"bajadores, según lo previsto en el art")
			AADD(aHelpPor,"ículo 196 del Reglamento en Materia de")
			AADD(aHelpPor," Afiliación Clasificación de Empresas, ")
			AADD(aHelpPor,"Recaudación y Fiscalización. Catálogo ")
			AADD(aHelpPor,"conforme al código publicado en el por")
			AADD(aHelpPor," tal del SAT en internet.")
			
			AADD(aHelpSpa,"Clave conforme a la Clase en que deben")
			AADD(aHelpSpa," inscribirse los patrones, de acuerdo a")
			AADD(aHelpSpa," las actividades que desempeñan sus tra")
			AADD(aHelpSpa,"bajadores, según lo previsto en el art")
			AADD(aHelpSpa,"ículo 196 del Reglamento en Materia de")
			AADD(aHelpSpa," Afiliación Clasificación de Empresas, ")
			AADD(aHelpSpa,"Recaudación y Fiscalización. Catálogo ")
			AADD(aHelpSpa,"conforme al código publicado en el por")
			AADD(aHelpSpa," tal del SAT en internet.")
			
			AADD(aHelpEng,"Clave conforme a la Clase en que deben")
			AADD(aHelpEng," inscribirse los patrones, de acuerdo a")
			AADD(aHelpEng," las actividades que desempeñan sus tra")
			AADD(aHelpEng,"bajadores, según lo previsto en el art")
			AADD(aHelpEng,"ículo 196 del Reglamento en Materia de")
			AADD(aHelpEng," Afiliación Clasificación de Empresas, ")
			AADD(aHelpEng,"Recaudación y Fiscalización. Catálogo ")
			AADD(aHelpEng,"conforme al código publicado en el por")
			AADD(aHelpEng," tal del SAT en internet.")
				                                                                                                                    
			PutSX1Help("P"+"RJ_RIESGO", aHelpPor,aHelpEng,aHelpSpa)
		EndIF
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campo nuevo en Conceptos (SRV): RV_TIPSAT						                    	      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	/* RV_TIPSAT */
	aOrden      := {{0,""},{0,""},{0,""}}
	nOrden      := 0  
 	
	nOrden := ProxOrdem("SRV") //Buscar el siguiente consecutivo para agregar los campos a la tabla SRV
	aOrden[1,1] := AllTrim(Str(nORden)) //Convertir a caracter el valor de consecutivo
	aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.) //Convertir de 100-> A0
	
	SX3-> (dbSelectArea("SX3")) //Seleccionar definicion de campos -SX3
	SX3-> (dbSetOrder(2)) //Ordenar por indice No. 2
		If !SX3->(dbSeek("RV_TIPSAT")) // Validar si ya existe un campo con el nombre RJ_RIESGO
		
			//         X3_ARQUIVO,	X3_ORDEM,	X3_CAMPO,	X3_TIPO, X3_TAMANHO, X3_DECIMAL, X3_TITULO,		X3_TITSPA,		X3_TITENG,		X3_DESCRIC,			X3_DESCSPA,			X3_DESCENG,			X3_PICTURE,	X3_VALID,							X3_USADO, 			X3_RELACAO,		X3_F3,		X3_NIVEL,	X3_RESERV,		X3_CHECK,	X3_TRIGGER,	X3_PROPRI,	X3_BROWSE,	X3_VISUAL,	X3_CONTEXT,	X3_OBRIGAT,	X3_VLDUSER,	X3_CBOX,	X3_CBOXSPA,		X3_CBOXENG,		X3_PICTVAR,	X3_WHEN,	X3_INIBRW,	X3_GRPSXG,	X3_FOLDER,	X3_PYME})
			aAdd(aSX3Cpos,{"SRV",		aOrden[1,2],	"RV_TIPSAT", 	"C",		 4,			 0,			 "Tipo SAT",		"Tipo SAT",		"Tipo SAT",		"Tipo Concepto SAT",	"Tipo Concepto SAT",	"Tipo Concepto SAT",	"@!",		'ValidRCC("S031",M->RV_TIPSAT,1,4)',		"€€€€€€€€€€€€€€ ",		"",				"S31MEX",		0, 			"þA",			"",			"",			"",			"S",			"A",			"R",			"",			"",			"",			"",				"",				"",			"",			"",			"",			"",			"S"} )
			
			aHelpPor	:= {}
			aHelpEng	:= {}
			aHelpSpa	:= {}
			
			AADD(aHelpPor,"Clave agrupadora del concepto conforme")
			AADD(aHelpPor," al código publicado en el portal del ")
			AADD(aHelpPor,"SAT en internet.")
			
			AADD(aHelpSpa,"Clave agrupadora del concepto conforme")
			AADD(aHelpSpa," al código publicado en el portal del ")
			AADD(aHelpSpa,"SAT en internet.")
			
			AADD(aHelpEng,"Clave agrupadora del concepto conforme")
			AADD(aHelpEng," al código publicado en el portal del ")
			AADD(aHelpEng,"SAT en internet.")
		                                                                                                                    
			PutSX1Help("P"+"RV_TIPSAT", aHelpPor,aHelpEng,aHelpSpa)
		EndIF
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campo nuevo en Tipo Ausencia (RCM): RCM_TIPSAT						                    	      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	/* RCM_TIPSAT */
	aOrden      := {{0,""},{0,""},{0,""}}
	nOrden      := 0

	nOrden := ProxOrdem("RCM") //Buscar el siguiente consecutivo para agregar los campos a la tabla RCM
	aOrden[1,1] := AllTrim(Str(nORden)) //Convertir a caracter el valor de consecutivo
	aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.) //Convertir de 100-> A0
	
	SX3-> (dbSelectArea("SX3")) //Seleccionar definicion de campos -SX3
	SX3-> (dbSetOrder(2)) //Ordenar por indice No. 2
		If !SX3->(dbSeek("RCM_TIPSAT")) // Validar si ya existe un campo con el nombre RCM_TIPSAT
		
			//         X3_ARQUIVO,	X3_ORDEM,	X3_CAMPO,		X3_TIPO, X3_TAMANHO, X3_DECIMAL, X3_TITULO,		X3_TITSPA,		X3_TITENG,		X3_DESCRIC,			X3_DESCSPA,			X3_DESCENG,			X3_PICTURE,	X3_VALID,							X3_USADO, 			X3_RELACAO,		X3_F3,		X3_NIVEL,	X3_RESERV,		X3_CHECK,	X3_TRIGGER,	X3_PROPRI,	X3_BROWSE,	X3_VISUAL,	X3_CONTEXT,	X3_OBRIGAT,	X3_VLDUSER,	X3_CBOX,	X3_CBOXSPA,		X3_CBOXENG,		X3_PICTVAR,	X3_WHEN,	X3_INIBRW,	X3_GRPSXG,	X3_FOLDER,	X3_PYME})
			aAdd(aSX3Cpos,{"RCM",		aOrden[1,2],	"RCM_TIPSAT", 	"C",		 1,			 0,			 "Tipo SAT",		"Tipo SAT",		"Tipo SAT",		"Tipo Ausentismo SAT",	"Tipo Ausentismo SAT",	"Tipo Ausentismo SAT",	"@!",		'ValidRCC("S032",M->RCM_TIPSAT,1,1)',		"€€€€€€€€€€€€€€ ",		"",				"S32MEX",		0, 			"þA",			"",			"",			"",			"S",			"A",			"R",			"",			"",			"",			"",				"",				"",			"",			"",			"",			"",			"S"} )
			
			aHelpPor	:= {}
			aHelpEng	:= {}
			aHelpSpa	:= {}
			
			AADD(aHelpPor,"Clave agrupadora del ausentismo confor")
			AADD(aHelpPor,"me al código publicado en el portal de")
			AADD(aHelpPor,"l SAT en internet.")
			
			AADD(aHelpSpa,"Clave agrupadora del ausentismo confor")
			AADD(aHelpSpa,"me al código publicado en el portal de")
			AADD(aHelpSpa,"l SAT en internet.")
			
			AADD(aHelpEng,"Clave agrupadora del ausentismo confor")
			AADD(aHelpEng,"me al código publicado en el portal de")
			AADD(aHelpEng,"l SAT en internet.")
		                                                                                                                    
			PutSX1Help("P"+"RCM_TIPSAT", aHelpPor,aHelpEng,aHelpSpa)
		EndIF
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Campo nuevo en Bancos (SA6): A6_TIPSAT						                    	      ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	/* RCM_TIPSAT */
	aOrden      := {{0,""},{0,""},{0,""}}
	nOrden      := 0

	nOrden := ProxOrdem("SA6") //Buscar el siguiente consecutivo para agregar los campos a la tabla SA6
	aOrden[1,1] := AllTrim(Str(nORden)) //Convertir a caracter el valor de consecutivo
	aOrden[1,2] := RetAsc(aOrden[1,1],2,.T.) //Convertir de 100-> A0
	
	SX3-> (dbSelectArea("SX3")) //Seleccionar definicion de campos -SX3
	SX3-> (dbSetOrder(2)) //Ordenar por indice No. 2
		If !SX3->(dbSeek("A6_TIPSAT")) // Validar si ya existe un campo con el nombre A6_TIPSAT
		
			//         X3_ARQUIVO,	X3_ORDEM,	X3_CAMPO,	X3_TIPO, X3_TAMANHO, X3_DECIMAL, X3_TITULO,		X3_TITSPA,		X3_TITENG,		X3_DESCRIC,		X3_DESCSPA,		X3_DESCENG,		X3_PICTURE,	X3_VALID,							X3_USADO, 			X3_RELACAO,		X3_F3,		X3_NIVEL,	X3_RESERV,		X3_CHECK,	X3_TRIGGER,	X3_PROPRI,	X3_BROWSE,	X3_VISUAL,	X3_CONTEXT,	X3_OBRIGAT,	X3_VLDUSER,	X3_CBOX,	X3_CBOXSPA,		X3_CBOXENG,		X3_PICTVAR,	X3_WHEN,	X3_INIBRW,	X3_GRPSXG,	X3_FOLDER,	X3_PYME})
			aAdd(aSX3Cpos,{"SA6",		aOrden[1,2],	"A6_TIPSAT", 	"C",		 3,			 0,			 "Tipo SAT",		"Tipo SAT",		"Tipo SAT",		"Tipo Banco SAT",	"Tipo Banco SAT",	"Tipo Banco SAT",	"@!",		'ValidRCC("S033",M->A6_TIPSAT,1,3)	',		"€€€€€€€€€€€€€€ ",		"",				"S33MEX",		0, 			"þA",			"",			"",			"",			"S",			"A",			"R",			"€",			"",			"",			"",				"",				"",			"",			"",			"",			"",			"S"} )
			
			aHelpPor	:= {}
			aHelpEng	:= {}
			aHelpSpa	:= {}
			
			AADD(aHelpPor,"Clave agrupadora del banco conforme al ")
			AADD(aHelpPor,"código publicado en el portal del SAT")
			AADD(aHelpPor," en internet.")
			
			AADD(aHelpSpa,"Clave agrupadora del banco conforme al ")
			AADD(aHelpSpa,"código publicado en el portal del SAT")
			AADD(aHelpSpa," en internet.")
			
			AADD(aHelpEng,"Clave agrupadora del banco conforme al ")
			AADD(aHelpEng,"código publicado en el portal del SAT")
			AADD(aHelpEng," en internet.")
		                                                                                                                    
			PutSX1Help("P"+"A6_TIPSAT", aHelpPor,aHelpEng,aHelpSpa)
		EndIF	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Modificar campos en Periodos  (RCH): RCH_STATUS						                    	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	SX3-> (dbSelectArea("SX3")) //Seleccionar definicion de campos -SX3
	SX3-> (dbSetOrder(2)) //Ordenar por indice No. 2
		If  SX3->(dbSeek("RCH_STATUS")) // Validar si ya existe un campo con el nombre A6_TIPSAT
			reclock("SX3",.F.)
			SX3->X3_VALID   := 'Pertence ("0123456")'
			SX3->X3_CBOX    := "0=Normal;1=Cerrado Previamente;2=Utilizado por otro usuario;3=Recibos ya impresos;4=En Proceso de Cierre;5=Cerrado;6=RecTimbrado"
			SX3->X3_CBOXSPA  := "0=Normal;1=Cerrado Previamente;2=Utilizado por otro usuario;3=Recibos ya impresos;4=En Proceso de Cierre;5=Cerrado;6=RecTimbrado" 
			SX3->X3_CBOXENG := "0=Normal;1=Cerrado Previamente;2=Utilizado por otro usuario;3=Recibos ya impresos;4=En Proceso de Cierre;5=Cerrado;6=RecTimbrado"  			
			SX3->(MSUNLOCK()) 
		EndIF	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Agregar grupo de preguntas en SX1                   				                    	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

		dbSelectArea("SX1") 
        dbSetOrder(1)
        If  SX1->(dbSeek(PADR("IMPRECXML",10)+"27"))
        	RecLock("SX1",.F.)
			dbDelete()
			MsUnLock("SX1")
		Endif
		
			//		"X1_GRUPO", 	"X1_ORDEM",				"X1_PERGUNT",			"X1_PERSPA",			"X1_PERENG",		"X1_VARIAVL",	"X1_TIPO",	"X1_TAMANHO",		"X1_DECIMAL",	"X1_PRESEL",	"X1_GSC",	"X1_VALID",											"X1_VAR01",		"X1_DEF01",		"X1_DEFSPA1",	"X1_DEFENG1",	"X1_CNT01",		"X1_VAR02",		"X1_DEF02",		"X1_DEFSPA2",	"X1_DEFENG2",	"X1_CNT02",		"X1_VAR03",		"X1_DEF03",		"X1_DEFSPA3",	"X1_DEFENG3",	"X1_CNT03",		"X1_VAR04",		"X1_DEF04",		"X1_DEFSPA4",	"X1_DEFENG4",	"X1_CNT04",		"X1_VAR05",		"X1_DEF05",		"X1_DEFSPA5",	"X1_DEFENG5",	"X1_CNT05",		"X1_F3",	"X1_PYME",	"X1_GRPSXG",	"X1_HELP",		"X1_PICTURE"
			//		Grupo 	  		Ordem Pergunta 			Portugues    			Pergunta Espanhol		Pergunta Ingles		Variavel 	    Tipo       	Tamanho   	 		Decimal       	Presel       	GSC		 	Valid		    									Var01			Def01			DefSPA1			DefEng1			Cnt01			Var02			Def02		 	DefSpa2 	  	DefEng2 	   	Cnt02			Var03			Def03		  	DefSpa3 		DefEng3 	  	Cnt03 			Var04 			Def04 		   	DefSpa4 		DefEng4 		Cnt04			Var05			Def05			DefSpa5			DefEng5			Cnt05			XF3 		cPyme  		cGrpSxg 	  	CHelp   		cPicture
					
		Aadd(aSX1Cpos,{"IMPRECXML",		"01",						"Processo ?",				"¿Proceso ?",				"Process ?",			"MV_CH1", 		"C", 			05, 					0, 				0, 				"G", 		"Gpr040Valid(MV_PAR01)",								"MV_PAR01", 		"",				"",				"", 				"",				"",				"",				"",				"",				"",				"",				"", 				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"",				"RCJ",	 	"",			"S", 				".RHPROCES.",		"@!"})
		Aadd(aSX1Cpos,{"IMPRECXML",		"02",						"Roteiro ?",				"¿Procedimiento ?",			"Procedure ?",			"MV_CH2", 		"C", 			03, 					0, 				0, 				"G", 		"Existcpo('SRY') .and. fSetVarPer(,,,,,,'cRot',MV_PAR02 )",			"MV_PAR02", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"SRY", 		"", 			"S", 				".RHROTEIR.",		"@!" })
		Aadd(aSX1Cpos,{"IMPRECXML",		"03",						"Periodo ?",				"¿Periodo ?",				"Period ?"	,			"MV_CH3", 		"C", 			06, 					0, 				0, 				"G", 		"Gpr040Valid(MV_PAR01 + MV_PAR02 + MV_PAR03)",			"MV_PAR03", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"RCH", 		"", 			"S", 				".RHPERPAG.",		"@!" })
		Aadd(aSX1Cpos,{"IMPRECXML",		"04",						"Numero de Pagamento ?",	"¿Numero de Pago ?",		"Payment number ?",	"MV_CH4", 		"C", 			02, 					0, 				0, 				"G", 		"Gpr040Valid(MV_PAR01 + MV_PAR02 + MV_PAR03 + MV_PAR04)",	"MV_PAR04", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"RCH01", 		"", 			"S", 				".RHSEMAN.",		"@!" })
		Aadd(aSX1Cpos,{"IMPRECXML",		"05",						"Pre Imp/Mail ?",			"¿Pre-imp/Mail ?",			"Pre-prnt/Mail ?",		"MV_CH5", 		"C", 			01, 					0, 				0, 				"C", 			"",													"MV_PAR05", 		"Impresso",		"Impreso"	, 		"Printed", 		"", 				"", 				"e-mail", 			"e-mail", 			"e-mail", 			"", 				"", 				"", 				"",	 			"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"", 			"", 			"S", 				".RHTPREL.",		"@!" })
		Aadd(aSX1Cpos,{"IMPRECXML",		"06",						"Filial De ?",				"¿De Sucursal ?",			"From branch ?",		"MV_CH6", 		"C", 			FWGETTAMFILIAL,			0, 				0, 				"G", 		"",													"MV_PAR06", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"XM0", 		"033", 		"S", 				".RHFILDE.",		"@!" })
		Aadd(aSX1Cpos,{"IMPRECXML",		"07",						"Filial Ate ?",				"¿A Sucursal ?",				"To branch ?",			"MV_CH7", 		"C", 			FWGETTAMFILIAL,			0, 				0, 				"G", 		"NaoVazio()",											"MV_PAR07", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"XM0", 		"033", 		"S", 				".RHFILAT.",		"@!" })
		Aadd(aSX1Cpos,{"IMPRECXML",		"08",						"Matricula De ?",			"¿De Matricula ?",			"From registration ?",	"MV_CH8", 		"C", 			06, 					0, 				0, 				"G", 		"",													"MV_PAR08", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"SRA02", 		"", 			"S", 				".RHMATD.",		"@!" })
		Aadd(aSX1Cpos,{"IMPRECXML",		"09",						"Matricula Ate ?",			"¿A Matricula ?",			"To registration ?",		"MV_CH9", 		"C", 			06, 					0, 				0, 				"G", 		"NaoVazio()",											"MV_PAR09", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"SRA02", 		"", 			"S", 				".RHMATA.",		"@!" })
		Aadd(aSX1Cpos,{"IMPRECXML",		"10",						"Nome De ?",				"¿De Nombre ?",			"From name ?"	,		"MV_CHA", 		"C", 			30, 					0, 				0, 				"G", 		"",													"MV_PAR10", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"", 			"", 			"S", 				".RHNOMED.",		"@!" })
		Aadd(aSX1Cpos,{"IMPRECXML",		"11",						"Nome Ate ?",				"¿A Nombre ?",				"To name ?",			"MV_CHB", 		"C", 			30, 					0, 				0, 				"G", 		"NaoVazio()",											"MV_PAR11", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"", 			"", 			"S", 				".RHNOMEA.",		"@!" })
		Aadd(aSX1Cpos,{"IMPRECXML",		"12",						"Chapa De ?",				"¿De Nº de Tarj. sin Rel. ?",	"?",					"MV_CHC", 		"C", 			05, 					0, 				0, 				"G", 		"",													"MV_PAR12", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"", 			"", 			"S", 				".RHCHAPAD.",		"@!" })
		Aadd(aSX1Cpos,{"IMPRECXML",		"13",						"Chapa Ate ?",				"¿A Nº de Tarj. sin Rel. ?",		"?",					"MV_CHD", 		"C", 			05, 					0, 				0, 				"G", 		"",													"MV_PAR13", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"", 			"", 			"S", 				".RHCHAPAT.",		"@!" })
		Aadd(aSX1Cpos,{"IMPRECXML",		"14",						"Centro de Custo De ?",		"¿De Centro de Costo ?",		"From Cost center ?"	,	"MV_CHE", 		"C", 			09, 					0, 				0, 				"G", 		"",													"MV_PAR14", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"CTT", 		"004", 		"S", 				".RHCCDE.",		"@!" })
		Aadd(aSX1Cpos,{"IMPRECXML",		"15",						"Centro de Custo Ate ?",		"¿A Centro de Costo ? ",		"To Cost center ?",		"MV_CHF", 		"C", 			09, 					0, 				0, 				"G", 		"NaoVazio()",											"MV_PAR15", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"CTT", 		"004", 		"S", 				".RHCCAT.",		"@!" })
		Aadd(aSX1Cpos,{"IMPRECXML",		"16",						"Departamento De ?",		"¿De Departamento?",		"From Departament?",	"MV_CHG", 		"C", 			09, 					0, 				0, 				"G", 		"",													"MV_PAR16", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"SQB", 		"025", 		"S", 				".RHDEPTO.",		"@!" })
		Aadd(aSX1Cpos,{"IMPRECXML",		"17",						"Departamento Ate ?",		"¿A Departamento? ",		"To Departament?",		"MV_CHH", 		"C", 			09, 					0, 				0, 				"G", 		"NaoVazio()",											"MV_PAR17", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"SQB", 		"025", 		"S", 				".RHDEPTO.",		"@!" })
		Aadd(aSX1Cpos,{"IMPRECXML",		"18",						"Situacoes a Impr. ?"	,		"¿Situaciones por Impr. ?",	"Status to print ?",		"MV_CHI", 		"C", 			05, 					0, 				0, 				"G", 		"fSituacao()",											"MV_PAR18", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"", 			"", 			"S", 				".RHSITUA.",		"@!" })
		Aadd(aSX1Cpos,{"IMPRECXML",		"19",						"Categorias a Impr. ?",		"¿Categorias por Impr. ?",		"Categories to print ?",	"MV_CHJ", 		"C", 			15, 					0, 				0, 				"G", 		"fCategoria()",											"MV_PAR19", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"", 			"", 			"S", 				".RHCATEG.",		"@!" })
		Aadd(aSX1Cpos,{"IMPRECXML",		"20",						"Mensagem 1 ?",			"¿Mensaje 1 ?",				"Message 1 ?",			"MV_CHK", 		"C", 			03, 					0, 				0, 				"G", 		"",													"MV_PAR20", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"X06", 		"", 			"S", 				".RHMSG.",		"@!" })
		Aadd(aSX1Cpos,{"IMPRECXML",		"21",						"Mensagem 2 ?",			"¿Mensaje 2 ?",				"Message 2 ?",			"MV_CHL", 		"C", 			03, 					0, 				0, 				"G", 		"",													"MV_PAR21", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"X06", 		"", 			"S", 				".RHMSG.",		"@!" })
		Aadd(aSX1Cpos,{"IMPRECXML",		"22",						"Mensagem 3 ?",			"¿Mensaje 3 ?",				"Message 3 ?",			"MV_CHM", 		"C", 			03, 					0, 				0, 				"G", 		"",													"MV_PAR22", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"X06", 		"", 			"S", 				".RHMSG.",		"@!" })
		Aadd(aSX1Cpos,{"IMPRECXML",		"23",						"Mensagem Rodape ?",		"¿Mensaje Pie de Pag. ?",		"Footnote ?",			"MV_CHN", 		"C", 			04, 					0, 				0, 				"G", 		"",													"MV_PAR23", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"S018", 		"", 			"S", 				".RHMSGRDP.",		"@!" })	
		Aadd(aSX1Cpos,{"IMPRECXML",		"24",						"Local de Pagto De ?",		"¿De Local Pago ?",			" ?",					"MV_CHO", 		"C", 			04, 					0, 				0, 				"G", 		"",													"MV_PAR24", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"RGC", 		"", 			"S", 				".RHLOCPGD.",		"@!" })
		Aadd(aSX1Cpos,{"IMPRECXML",		"25",						"Local de Pagto Ate ?",		"¿A Local Pago ?",			" ?",					"MV_CHP", 		"C", 			04, 					0, 				0, 				"G", 		"",													"MV_PAR25", 		"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"", 				"",				"RGC", 		"", 			"S", 				".RHLOCPGA.",		"@!" })
		Aadd(aSX1Cpos,{"IMPRECXML",		"26",						"Sumariza Verbas ?",			"¿Sumariza Concepto ?",		" ?",					"MV_CHQ", 		"C", 			01, 					0, 				0, 				"C", 			"",													"MV_PAR26", 		"Sim", 			"Si", 			"Yes", 			"", 				"", 				"Não", 			"No", 			"No"	, 			"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"", 			"", 			"S", 				".RHSUMVB.",		"@!" })	
		Aadd(aSX1Cpos,{"IMPRECXML",		"27",						"Envia Timbrar?",			"¿Envia Timbrar?",			"Envia Timbrar?",		"MV_CHR", 		"C", 			01, 					0, 				0, 				"C", 			"",													"MV_PAR27", 		"Sim", 			"Si", 			"Yes", 			"", 				"", 				"Não", 			"No", 			"No"	, 			"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"", 				"",				"", 			"", 			"S", 				"",				"@!" })	


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Agregar grupo de parametros en SX6					                    	         		  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
  
  		// MV_CFDSMAR
        dbSelectArea("SX6")
        dbSetOrder(1)
        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDSMAR"))
        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",								"X6_DSCSPA",								"X6_DSCENG",								"X6_DESC2",					"X6_DSCSPA2",				"X6_DSCENG2",				"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDSMAR",	"C",			"CFDi: Carpeta local en donde se procesaran las fac",	"CFDi: Carpeta local en donde se procesaran las fac",	"CFDi: Carpeta local en donde se procesaran las fac",	"turas para generar el timbre.",		"turas para generar el timbre.",		"turas para generar el timbre.",		"",				"",				"",				"GetClientDir()",		"GetClientDir()",	"GetClientDir()",	"U",				""	})										// "X6_PYME"
		Endif
		
		// MV_CFDRECN
		dbSelectArea("SX6")
        dbSetOrder(1)
        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDRECN"))
        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",								"X6_DSCSPA",								"X6_DSCENG",								"X6_DESC2",										"X6_DSCSPA2",									"X6_DSCENG2",									"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",							"X6_CONTSPA",							"X6_CONTENG",							"X6_PROPRI",	"X6_PYME"
        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDRECN",	"C",			"CFDi: Complemento recibo de nómina, ruta del almac",	"CFDi: Complemento recibo de nómina, ruta del almac",	"CFDi: Complemento recibo de nómina, ruta del almac",	"én de recibos de nómina (\Protheus_data\System\)",		"én de recibos de nómina (\Protheus_data\System\)",		"én de recibos de nómina (\Protheus_data\System\)",		"",				"",				"",				"GetSrvProfString('startpath','')+'\cfd\recibos\'",	"GetSrvProfString('startpath','')+'\cfd\recibos\'",	"GetSrvProfString('startpath','')+'\cfd\recibos\'",	"U",				""	})										
		Endif
		
		// MV_CFDI_US
		dbSelectArea("SX6")
        dbSetOrder(1)
        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_US"))
        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",								"X6_DSCSPA",								"X6_DSCENG",								"X6_DESC2",						"X6_DSCSPA2",					"X6_DSCENG2",					"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDI_US",		"C",			"CFDi: Complemento recibo de nómina, usuario para c",	"CFDi: Complemento recibo de nómina, usuario para c",	"CFDi: Complemento recibo de nómina, usuario para c",	"onectarse al Servicio Web de PAC",		"onectarse al Servicio Web de PAC",		"onectarse al Servicio Web de PAC",		"",				"",				"",				"",					"",				"",				"U",				""	})										
		Endif
		
		// MV_CFDI_CO
		dbSelectArea("SX6")
        dbSetOrder(1)
        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_CO"))
        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",								"X6_DSCSPA",								"X6_DSCENG",								"X6_DESC2",						"X6_DSCSPA2",					"X6_DSCENG2",					"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDI_CO",	"C",			"CFDi: Complemento recibo de nómina, contraseña par",	"CFDi: Complemento recibo de nómina, contraseña par",	"CFDi: Complemento recibo de nómina, contraseña par",	"a conectarse al Servicio Web del PAC",	"a conectarse al Servicio Web del PAC",	"a conectarse al Servicio Web del PAC",	"",				"",				"",				"",					"",				"",				"U",				""	})										
		Endif
		
		// MV_CFDI_PA
		dbSelectArea("SX6")
        dbSetOrder(1)
        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_PA"))
        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",									"X6_DSCSPA",									"X6_DSCENG",									"X6_DESC2",								"X6_DSCSPA2",							"X6_DSCENG2",							"X6_DESC3",			"X6_DSCSPA3",		"X6_DSCENG3",		"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDI_PA",		"C",			"CFDi: Complemento recibo de nómina, nombre del ser",		"CFDi: Complemento recibo de nómina, nombre del ser",		"CFDi: Complemento recibo de nómina, nombre del ser",		"vicio web a utilizar: Ateb, Edicom, DaySoft, Digit",	"vicio web a utilizar: Ateb, Edicom, DaySoft, Digit",	"vicio web a utilizar: Ateb, Edicom, DaySoft, Digit",	"alFactura, FormasDig",	"alFactura, FormasDig",	"alFactura, FormasDig",	"",					"",				"",				"U",				""	})										
		Endif
		
		// MV_CFDI_AM
		dbSelectArea("SX6")
        dbSetOrder(1)
        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_AM"))
        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",									"X6_DSCSPA",									"X6_DSCENG",									"X6_DESC2",									"X6_DSCSPA2",								"X6_DSCENG2",								"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",		"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDI_AM",	"C",			"CFDi: Complemento recibo de nómina, ambiente de tr",		"CFDi: Complemento recibo de nómina, ambiente de tr",		"CFDi: Complemento recibo de nómina, ambiente de tr",		"abajo con el PAC: T=(Teste) Pruebas, P=Producción",	"abajo con el PAC: T=(Teste) Pruebas, P=Producción",	"abajo con el PAC: T=(Teste) Pruebas, P=Producción",	"",				"",				"",					"T",					"T",				"T",				"U",				""	})										
		Endif
		
		// MV_CFDI_CE
		dbSelectArea("SX6")
        dbSetOrder(1)
        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_CE"))
        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",									"X6_DSCSPA",									"X6_DSCENG",									"X6_DESC2",						"X6_DSCSPA2",					"X6_DSCENG2",					"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDI_CE",		"C",			"CFDi: Complemento recibo de nómina, nombre y exten",	"CFDi: Complemento recibo de nómina, nombre y exten",	"CFDi: Complemento recibo de nómina, nombre y exten",	"sión del archivo del certificado (.cer)",	"sión del archivo del certificado (.cer)",	"sión del archivo del certificado (.cer)",	"",				"",				"",				"",					"",				"",				"U",				""	})										
		Endif
		
		// MV_CFDI_PR
		dbSelectArea("SX6")
        dbSetOrder(1)
        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_PR"))
        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",									"X6_DSCSPA",									"X6_DSCENG",									"X6_DESC2",								"X6_DSCSPA2",							"X6_DSCENG2",							"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDI_PR",		"C",			"CFDi: Complemento recibo de nómina, nombre y exten",	"CFDi: Complemento recibo de nómina, nombre y exten",	"CFDi: Complemento recibo de nómina, nombre y exten",	"sión del archivo de la llave privada (.key/.pfx)",	"sión del archivo de la llave privada (.key/.pfx)",	"sión del archivo de la llave privada (.key/.pfx)",	"",				"",				"",				"",					"",				"",				"U",				""	})										
		Endif
		
		// MV_CFDI_CL
		dbSelectArea("SX6")
        dbSetOrder(1)
        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_CL"))
        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",									"X6_DSCSPA",									"X6_DSCENG",									"X6_DESC2",						"X6_DSCSPA2",				"X6_DSCENG2",				"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDI_CL",		"C",			"CFDi: Complemento recibo de nómina, clave de auten",		"CFDi: Complemento recibo de nómina, clave de auten",		"CFDi: Complemento recibo de nómina, clave de auten",		"ticación o de la llave privada",			"ticación o de la llave privada",		"ticación o de la llave privada",		"",				"",				"",				"",					"",				"",				"U",				""	})										
		Endif
		
		// MV_PROXYSR
		dbSelectArea("SX6")
        dbSetOrder(1)
        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_PROXYSR"))
        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",									"X6_DSCSPA",									"X6_DSCENG",									"X6_DESC2",		"X6_DSCSPA2",	"X6_DSCENG2",	"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_PROXYSR",	"L",			"CFDi: Proxy Server para consumo de servicios web?",		"CFDi: Proxy Server para consumo de servicios web?",		"CFDi: Proxy Server para consumo de servicios web?",		"",				"",				"",				"",				"",				"",				".F.",					".F.",				".F.",				"U",				""	})										
		Endif
		
		// MV_PROXYIP
		dbSelectArea("SX6")
        dbSetOrder(1)
        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_PROXYIP"))
        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",				"X6_DSCSPA",				"X6_DSCENG",				"X6_DESC2",		"X6_DSCSPA2",	"X6_DSCENG2",	"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_PROXYIP",	"C",			"CFDi: IP del Proxy Server",		"CFDi: IP del Proxy Server",		"CFDi: IP del Proxy Server",		"",				"",				"",				"",				"",				"",				"",					"",				"",				"U",				""	})										
		Endif
		
		// MV_PROXYPT
		dbSelectArea("SX6")
        dbSetOrder(1)
        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_PROXYPT"))
        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",				"X6_DSCSPA",				"X6_DSCENG",					"X6_DESC2",		"X6_DSCSPA2",	"X6_DSCENG2",	"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_PROXYPT",	"N",			"CFDi: Puerto del Proxy Server",	"CFDi: Puerto del Proxy Server",	"CFDi: Puerto del Proxy Server",		"",				"",				"",				"",				"",				"",				"",					"",				"",				"U",				""	})										
		Endif
		
		// MV_PROXYAW
		dbSelectArea("SX6")
        dbSetOrder(1)
        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_PROXYAW"))
        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",								"X6_DSCSPA",								"X6_DSCENG",									"X6_DESC2",			"X6_DSCSPA2",		"X6_DSCENG2",		"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_PROXYAW",	"L",			"CFDi: Autenticación al Proxy Server con credencial",	"CFDi: Autenticación al Proxy Server con credencial",	"CFDi: Autenticación al Proxy Server con credencial",		"es de Windows?",		"es de Windows?",		"es de Windows?",		"",				"",				"",				".F.",					".F.",				".F.",				"U",				""	})										
		Endif
		
		// MV_PROXYUR
		dbSelectArea("SX6")
        dbSetOrder(1)
        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_PROXYUR"))
        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",								"X6_DSCSPA",								"X6_DSCENG",								"X6_DESC2",		"X6_DSCSPA2",	"X6_DSCENG2",		"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_PROXYUR",	"C",			"CFDi: Usuario para autenticación al Proxy Server",		"CFDi: Usuario para autenticación al Proxy Server",		"CFDi: Usuario para autenticación al Proxy Server",		"",				"",				"",					"",				"",				"",				"",					"",				"",				"U",				""	})										
		Endif
		
		// MV_PROXYPW
		dbSelectArea("SX6")
        dbSetOrder(1)
        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_PROXYPW"))
        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",								"X6_DSCSPA",								"X6_DSCENG",								"X6_DESC2",		"X6_DSCSPA2",	"X6_DSCENG2",		"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_PROXYPW",	"C",			"CFDi: Contraseña para autenticación al Proxy Serve",	"CFDi: Contraseña para autenticación al Proxy Serve",	"CFDi: Contraseña para autenticación al Proxy Serve",	"r",				"r",				"r",					"",				"",				"",				"",					"",				"",				"U",				""	})										
		Endif
		
		// MV_PROXYDM
		dbSelectArea("SX6")
        dbSetOrder(1)
        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_PROXYDM"))
        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",								"X6_DSCSPA",								"X6_DSCENG",								"X6_DESC2",		"X6_DSCSPA2",	"X6_DSCENG2",		"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",		"X6_CONTSPA",	"X6_CONTENG",	"X6_PROPRI",	"X6_PYME"
        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_PROXYDM",	"C",			"CFDi: Dominio para autenticación al Proxy Server",		"CFDi: Dominio para autenticación al Proxy Server",		"CFDi: Dominio para autenticación al Proxy Server",		"",				"",				"",					"",				"",				"",				"",					"",				"",				"U",				""	})										
		Endif
		
		// MV_CFDDIRS
		dbSelectArea("SX6")
        dbSetOrder(1)
        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDDIRS"))
        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",								"X6_DSCSPA",								"X6_DSCENG",							"X6_DESC2",					"X6_DSCSPA2",				"X6_DSCENG2",			"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",							"X6_CONTSPA",							"X6_CONTENG",							"X6_PROPRI",	"X6_PYME"
        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDDIRS",		"C",			"Diretorio onde serao gravados os arquivos com as c",	"Directorio donde se grabaran los archivos con ",		"Directory to save the files containing the ",		"haves privadas e publicas.",		"claves privadas y publicas.",		"private and public keys.",	"",				"",				"",				"GetSrvProfString('startpath','')+'\cfd\llaves\'",		"GetSrvProfString('startpath','')+'\cfd\llaves\'",		"GetSrvProfString('startpath','')+'\cfd\llaves\'",		"S",				"N"	})										
		Endif
		
		// MV_CFDI_CS
		dbSelectArea("SX6")
        dbSetOrder(1)
        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_CS"))
        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",									"X6_DSCSPA",									"X6_DSCENG",										"X6_DESC2",				"X6_DSCSPA2",			"X6_DSCENG2",			"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",		"X6_PROPRI",	"X6_PYME"
        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDI_CS",		"C",			"CFDi: Complemento recibo de nómina, número de cert",	"CFDi: Complemento recibo de nómina, número de cert",	"CFDi: Complemento recibo de nómina, número de cert",		"ificado de sello digital",		"ificado de sello digital",		"ificado de sello digital",		"",				"",				"",				"'",				"'",				"'",					"",				""	})										
		Endif
		
		// MV_CFDI_CP
		dbSelectArea("SX6")
        dbSetOrder(1)
        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_CP"))
        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",									"X6_DSCSPA",									"X6_DSCENG",									"X6_DESC2",							"X6_DSCSPA2",						"X6_DSCENG2",						"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",		"X6_PROPRI",	"X6_PYME"
        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDI_CP",		"C",			"CFDi: Complemento recibo de nómina, nombre y exten",	"CFDi: Complemento recibo de nómina, nombre y exten",	"CFDi: Complemento recibo de nómina, nombre y exten",	"sión del archivo del certificado (.PEM)",		"sión del archivo del certificado (.PEM)",		"sión del archivo del certificado (.PEM)",		"",				"",				"",				"",				"",				"",					"",				""	})										
		Endif
	
		// MV_CFDI_KP
		dbSelectArea("SX6")
        dbSetOrder(1)
        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_KP"))
        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",									"X6_DSCSPA",									"X6_DSCENG",									"X6_DESC2",								"X6_DSCSPA2",							"X6_DSCENG2",							"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",		"X6_PROPRI",	"X6_PYME"
        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDI_KP",		"C",			"CFDi: Complemento recibo de nómina, nombre y exten",	"CFDi: Complemento recibo de nómina, nombre y exten",	"CFDi: Complemento recibo de nómina, nombre y exten",	"sión del archivo de la llave privada (.PEM)",		"sión del archivo de la llave privada (.PEM)",		"sión del archivo de la llave privada (.PEM)",		"",				"",				"",				"",				"",				"",					"",				""	})										
		Endif
		
		// MV_SRVPORT
		dbSelectArea("SX6")
        dbSetOrder(1)
        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_SRVPORT"))
        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",							"X6_DSCSPA",							"X6_DSCENG",							"X6_DESC2",		"X6_DSCSPA2",		"X6_DSCENG2",		"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",		"X6_PROPRI",	"X6_PYME"
        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_SRVPORT",	"N",			"CFDi: Puerto de salida de servidor de correo",		"CFDi: Puerto de salida de servidor de correo",		"CFDi: Puerto de salida de servidor de correo",		"",				"",					"",					"",				"",				"",				"'",				"'",				"'",					"",				""	})										
		Endif 
					
		// MV_ENVTIMB
		/*dbSelectArea("SX6")
        dbSetOrder(1)
        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_ENVTIMB"))
        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",								"X6_DSCSPA",								"X6_DSCENG",								"X6_DESC2",		"X6_DSCSPA2",		"X6_DSCENG2",		"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",		"X6_PROPRI",	"X6_PYME"
        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_ENVTIMB",		"L",			"CFDi: Indica si se envia Timbrar o se imprime ante",		"CFDi: Indica si se envia Timbrar o se imprime ante",		"CFDi: Indica si se envia Timbrar o se imprime ante",		"s de hacer el timbrado. (.T.) Se envia a Timbrar ","s de hacer el timbrado. (.T.) Se envia a Timbrar ","s de hacer el timbrado. (.T.) Se envia a Timbrar ","(.F.) Solo se imprime (sin timbrar).","(.F.) Solo se imprime (sin timbrar).","(.F.) Solo se imprime (sin timbrar).",				".F.",			".F.",			".F.",				"U",				""	})										
		Endif*/
		
		// MV_CFDI_DT: Concepto Dias Pagados (Aplica hasta Marzo/2014)
		dbSelectArea("SX6")
        dbSetOrder(1)
        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_DT"))
        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",								"X6_DSCSPA",								"X6_DSCENG",								"X6_DESC2",		"X6_DSCSPA2",		"X6_DSCENG2",		"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",		"X6_PROPRI",	"X6_PYME"
        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDI_DT",		"C",			"CDFi: Concepto para num. dias Pagados (solo aplica",		"CDFi: Concepto para num. dias Pagados (solo aplica",		"CDFi: Concepto para num. dias Pagados (solo aplica",		" hasta el ultimo periodo de marzo/2014)."," hasta el ultimo periodo de marzo/2014)."," hasta el ultimo periodo de marzo/2014).","","","",				"",			"",			"",				"U",				""	})										
		Endif 
		
		// MV_CFDI_PG: Concepto Total Gravado 142 (Aplica hasta Marzo/2014)
		dbSelectArea("SX6")
        dbSetOrder(1)
        If !SX6->(dbSeek(Space( Len( SX6->X6_FIL ) )+"MV_CFDI_PG"))
        				// "X6_FIL", 		"X6_VAR",		"X6_TIPO",	"X6_DESCRIC",								"X6_DSCSPA",								"X6_DSCENG",								"X6_DESC2",		"X6_DSCSPA2",		"X6_DSCENG2",		"X6_DESC3",		"X6_DSCSPA3",	"X6_DSCENG3",	"X6_CONTEUD",	"X6_CONTSPA",	"X6_CONTENG",		"X6_PROPRI",	"X6_PYME"
        	aAdd(aSX6Cpos,{ Space(Len(SX6->X6_FIL)),	"MV_CFDI_PG",		"C",			"CDFi: Concepto para Total Gravado-142 (solo aplica",		"CDFi: Concepto para Total Gravado-142 (solo aplica",		"CDFi: Concepto para Total Gravado-142 (solo aplica",		" hasta el ultimo periodo de marzo/2014)."," hasta el ultimo periodo de marzo/2014)."," hasta el ultimo periodo de marzo/2014).","","","",				"",			"",			"",				"U",				""	})										
		Endif
		
		
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Agregar consultas estandar SXB					                    	  					  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	dbSelectArea("SXB")
	dbSetOrder(1)
	If !SXB->(dbSeek(PADR("S27MEX", Len(SXB->XB_ALIAS))))		
			//		"XB_ALIAS",	"XB_TIPO",	"XB_SEQ",	"XB_COLUNA",	"XB_DESCRI",		"XB_DESCSPA",		"XB_DESCENG",		"XB_CONTEM"
		aAdd(aSXBCpos,{"S27MEX",		"1", 			"01", 		"RE",				"Tipo Régimen SAT", 	"Tipo Régimen SAT", 	"Tipo Régimen SAT", 	"RCC" })
		aAdd(aSXBCpos,{"S27MEX", 	"2", 			"01",   		"01", 			"", 					"",					"",					'GP310SXB("S027","Clave")' })		
		aAdd(aSXBCpos,{"S27MEX", 	"5",			"01",			"", 				"",					"",					"",					"VAR_IXB" })
	EndIf	

	dbSelectArea("SXB")
	dbSetOrder(1)
	If !SXB->(dbSeek(PADR("S28MEX", Len(SXB->XB_ALIAS))))		
			//		"XB_ALIAS",	"XB_TIPO",	"XB_SEQ",	"XB_COLUNA",	"XB_DESCRI",		"XB_DESCSPA",		"XB_DESCENG",		"XB_CONTEM"
		aAdd(aSXBCpos,{"S28MEX",		"1", 			"01", 		"RE",				"Tipo Contrato SAT", 	"Tipo Contrato SAT", 	"Tipo Contrato SAT", 	"RCC" })
		aAdd(aSXBCpos,{"S28MEX", 	"2", 			"01",   		"01", 			"", 					"",					"",					'GP310SXB("S028","Clave")' })		
		aAdd(aSXBCpos,{"S28MEX", 	"5",			"01",			"", 				"",					"",					"",					"VAR_IXB" })
	EndIf	
	
	dbSelectArea("SXB")
	dbSetOrder(1)
	If !SXB->(dbSeek(PADR("S29MEX", Len(SXB->XB_ALIAS))))		
			//		"XB_ALIAS",	"XB_TIPO",	"XB_SEQ",	"XB_COLUNA",	"XB_DESCRI",		"XB_DESCSPA",		"XB_DESCENG",		"XB_CONTEM"
		aAdd(aSXBCpos,{"S29MEX",		"1", 			"01", 		"RE",				"Periodicidad SAT", 		"Periodicidad SAT", 		"Periodicidad SAT",		"RCC" })
		aAdd(aSXBCpos,{"S29MEX", 	"2", 			"01",   		"01", 			"", 					"",					"",					'GP310SXB("S029","Clave")' })		
		aAdd(aSXBCpos,{"S29MEX", 	"5",			"01",			"", 				"",					"",					"",					"VAR_IXB" })
	EndIf	
	
	dbSelectArea("SXB")
	dbSetOrder(1)
	If !SXB->(dbSeek(PADR("S30MEX", Len(SXB->XB_ALIAS))))		
			//		"XB_ALIAS",	"XB_TIPO",	"XB_SEQ",	"XB_COLUNA",	"XB_DESCRI",		"XB_DESCSPA",		"XB_DESCENG",		"XB_CONTEM"
		aAdd(aSXBCpos,{"S30MEX",		"1", 			"01", 		"RE",				"Riesgo Puesto SAT", 	"Riesgo Puesto SAT", 	"Riesgo Puesto SAT",		"RCC" })
		aAdd(aSXBCpos,{"S30MEX", 	"2", 			"01",   		"01", 			"", 					"",					"",					'GP310SXB("S030","Clave")' })		
		aAdd(aSXBCpos,{"S30MEX", 	"5",			"01",			"", 				"",					"",					"",					"VAR_IXB" })
	EndIf	
	
	dbSelectArea("SXB")
	dbSetOrder(1)
	If !SXB->(dbSeek(PADR("S31MEX", Len(SXB->XB_ALIAS))))		
			//		"XB_ALIAS",	"XB_TIPO",	"XB_SEQ",	"XB_COLUNA",	"XB_DESCRI",		"XB_DESCSPA",		"XB_DESCENG",		"XB_CONTEM"
		aAdd(aSXBCpos,{"S31MEX",		"1", 			"01", 		"RE",				"Tipo Concepto SAT", 	"Tipo Concepto SAT", 	"Tipo Concepto SAT",	"RCC" })
		aAdd(aSXBCpos,{"S31MEX", 	"2", 			"01",   		"01", 			"", 					"",					"",					'GP310SXB("S031","Clave")' })		
		aAdd(aSXBCpos,{"S31MEX", 	"5",			"01",			"", 				"",					"",					"",					"VAR_IXB" })
	EndIf	
	
	dbSelectArea("SXB")
	dbSetOrder(1)
	If !SXB->(dbSeek(PADR("S32MEX", Len(SXB->XB_ALIAS))))		
			//		"XB_ALIAS",	"XB_TIPO",	"XB_SEQ",	"XB_COLUNA",	"XB_DESCRI",		"XB_DESCSPA",		"XB_DESCENG",		"XB_CONTEM"
		aAdd(aSXBCpos,{"S32MEX",		"1", 			"01", 		"RE",				"Tipo Incapacidad SAT", 	"Tipo Incapacidad SAT", 	"Tipo Incapacidad SAT",	"RCC" })
		aAdd(aSXBCpos,{"S32MEX", 	"2", 			"01",   		"01", 			"", 					"",					"",					'GP310SXB("S032","Clave")' })		
		aAdd(aSXBCpos,{"S32MEX", 	"5",			"01",			"", 				"",					"",					"",					"VAR_IXB" })
	EndIf	
	
	dbSelectArea("SXB")
	dbSetOrder(1)
	If !SXB->(dbSeek(PADR("S33MEX", Len(SXB->XB_ALIAS))))		
			//		"XB_ALIAS",	"XB_TIPO",	"XB_SEQ",	"XB_COLUNA",	"XB_DESCRI",		"XB_DESCSPA",		"XB_DESCENG",		"XB_CONTEM"
		aAdd(aSXBCpos,{"S33MEX",		"1", 			"01", 		"RE",				"Tipo Banco SAT", 		"Tipo Banco SAT", 		"Tipo Banco SAT",		"RCC" })
		aAdd(aSXBCpos,{"S33MEX", 	"2", 			"01",   		"01", 			"", 					"",					"",					'GP310SXB("S033","Clave")' })		
		aAdd(aSXBCpos,{"S33MEX", 	"5",			"01",			"", 				"",					"",					"",					"VAR_IXB" })
	EndIf	
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Crear gatillos en SX7					                    	  					  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

/*	
	dbSelectarea("SX7")
	dbSetOrder(1)
	If !SX7->(dbSeek(PADR("RA_TIPCON", Len(SX7->X7_CAMPO))))	
	  	  //       "X7_CAMPO",		"X7_SEQUENC",	"X7_REGRA",											"X7_CDOMIN",	"X7_TIPO",		"X7_SEEK",		"X7_ALIAS",		"X7_ORDEM",		"X7_CHAVE",		"X7_CONDIC",	"X7_PROPRI"
		aAdd(aSX7Cpos,{"RA_TIPCON",		"001",			'M->RA_DESCONT := fDescRCC("S028",M->RA_TIPCON, 1,2,3,50)',	"RA_DESCONT",	"P",				"N",				"",				"0",				"",				"", 				"U"})
	EndIf	
*/	

EndIf

RestArea(aArea)

Return (Nil)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fRhUpdMsgm³ Autor ³ Claudinei Soares      ³ Data ³ 05/10/12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Retorna informacoes do compatibilizador                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Retornar informacao sobre a atualizacao conforme o indice  ³±±
±±³          ³ Ver exemplo no fonte GPEM020 - Folha Nova                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
Function fRhUpdMsgm( nUpd )

Local cMsg := ""

DEFAULT nUpd := 0

If nUpd > 0

	Do Case
		Case nUpd == 2 ; cMsg := "2 - " + STR0002
		Case nUpd == 4 ; cMsg := "4 - " + STR0005
	EndCase
	
	If !Empty(cMsg)
		cMsg := STR0003 + CRLF + CRLF + cMsg  //#"Para acessar esta rotina atualize o sistema com o compatibilizador RHUPDMOD, executando a(s) opcao(es) abaixo:"
	EndIf

EndIf

Return(cMsg) 


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ProxOrdem ºAutor  ³Laura Medina        º Data ³  24/07/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Verifica a proxima orden en la SX3 para la creación de nue- º±±
±±º          ³vos campos.                                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Sigafis                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function ProxOrdem(cTabSA2,cOrden)

Local nProxOrdem:= 0
Local aAreaSX3  := SX3->(GetArea())     
Local nOrden    := 0

Default cOrden	:= ""

// Verificando a ultima ordem utilizada
If  Empty(cOrden)
	dbSelectArea("SX3")
	dbSetOrder(1)
	If MsSeek(cTabSA2)
		Do While SX3->X3_ARQUIVO == cTabSA2  .And. !SX3->(Eof())
			cOrden := SX3->X3_ORDEM
			SX3->(dbSkip())
		Enddo
	Else
		cOrden := "00"
	EndIf
Endif

SX3->(RestArea(aAreaSX3))

nOrden    := RetAsc(cOrden,3,.F.)   //A0 -> 100
nProxOrdem:= VAL(nOrden)+ 1

Return nProxOrdem

