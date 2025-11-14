#include "PROTHEUS.CH"
#include "MATR143.CH"
#include "report.ch"
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MATR143   ºAutor  ³ FSW Argentina      º Data ³  11/02/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Reporte Lista de Despachos                                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³                                        ºModulo ³ Compras    º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ºModificado³                                        º       ³            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Function MATR143()
Local oReport
Local oDBA
Local cNomeRel := "MATR143"
Local cPerg    := "MTR143"         

AjustaSX1(cPerg)

Pergunte(cPerg,.F.)

DEFINE REPORT oReport NAME "MATR143" TITLE STR0001 PARAMETER cPerg ACTION {|oReport| PrintReport(oReport)}

oReport:SetLandScape()

DEFINE SECTION oDBA OF oReport TITLE STR0002 TABLES "DBA"

DEFINE CELL NAME "DBA_HAWB"   OF oDBA ALIAS "DBA" Size TamSx3("DBA_HAWB")[1]
DEFINE CELL NAME "ESTADO"     OF oDBA SIZE 	10 block {||BuEstado()}
DEFINE CELL NAME "DBA_DTRECD" OF oDBA ALIAS "DBA" Size TamSx3("DBA_DTRECD")[1]
DEFINE CELL NAME "DBA_DT_ETA" OF oDBA ALIAS "DBA" Size TamSx3("DBA_DT_ETA")[1]
DEFINE CELL NAME "DBA_PRVDES" OF oDBA ALIAS "DBA" Size TamSx3("DBA_PRVDES")[1]
DEFINE CELL NAME "DBA_DT_DTA" OF oDBA ALIAS "DBA" Size TamSx3("DBA_DT_DTA")[1]
DEFINE CELL NAME "DBA_DT_EMB" OF oDBA ALIAS "DBA" Size TamSx3("DBA_DT_EMB")[1]
DEFINE CELL NAME "DBA_DT_AVE" OF oDBA ALIAS "DBA" Size TamSx3("DBA_DT_AVE")[1]
DEFINE CELL NAME "DBA_CHEG"   OF oDBA ALIAS "DBA" Size TamSx3("DBA_CHEG")[1]
DEFINE CELL NAME "DBA_ORIGEM" OF oDBA ALIAS "DBA" Size TamSx3("DBA_ORIGEM")[1]
DEFINE CELL NAME "DBA_DEST"   OF oDBA ALIAS "DBA" Size TamSx3("DBA_DEST")[1]
DEFINE CELL NAME "DBA_PAISPR" OF oDBA ALIAS "DBA" Size TamSx3("DBA_PAISPR")[1]
DEFINE CELL NAME "DBA_IDENTV" OF oDBA ALIAS "DBA" Size TamSx3("DBA_IDENTV")[1]
DEFINE CELL NAME "DBA_VIAGEM" OF oDBA ALIAS "DBA" Size TamSx3("DBA_VIAGEM")[1]
DEFINE CELL NAME "DBA_MT3"    OF oDBA ALIAS "DBA" Size TamSx3("DBA_MT3")[1]
DEFINE CELL NAME "DBA_PESOTT" OF oDBA ALIAS "DBA" Size TamSx3("DBA_PESOTT")[1]

oReport:PrintDialog()
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcion   ³ PrintReport³ Autor ³ FSW Argentina         ³ Data ³ 02/12/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrip.  ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function PrintReport(oReport)
#IFDEF TOP
   Local cAlias := GetNextAlias()
   Local cSQL := ""

   IF !Empty(MV_PAR05) .AND. MV_PAR05 == 1
      cSQL += "DBA_OK = '3' AND DBA_DT_ENC <>' '" /* Si */
   ElseIF !Empty(MV_PAR05)
      cSQL += "DBA_OK <> '3' AND DBA_DT_ENC =' '" /* No */
   Else
      cSQL += "1 = 1"
   EndIF

   cSql := "%"+cSql+"%"

   MakeSqlExp("REPORT")

   BEGIN REPORT QUERY oReport:Section(1)

   BeginSql alias cAlias
      SELECT DBA_HAWB, DBA_DTHAWB, DBA_OK,
         DBA_DTRECD, DBA_DT_ETA, DBA_PRVDES,
         DBA_DT_DTA, DBA_DT_EMB, DBA_DT_AVE,
         DBA_CHEG, DBA_DT_ENC, DBA_ORIGEM, DBA_DEST,
         DBA_PAISPR, DBA_IDENTV, DBA_VIAGEM,
         DBA_MT3, DBA_PESOTT
      FROM %table:DBA% DBA
      WHERE DBA_HAWB BETWEEN %Exp:MV_PAR01% AND %Exp:MV_PAR02%
            AND DBA_DTHAWB BETWEEN %Exp:MV_PAR03% AND %Exp:MV_PAR04%
            AND %exp:cSql%
   EndSql

   END REPORT QUERY oReport:Section(1)

   oReport:Section(1):Print()     
#ELSE
	Aviso(STR0001,STR0003,{STR0004})//"Relatório disponível apenas para ambiente TopConnect." 

#ENDIF   
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcion   ³ AjustaSX1  ³ Autor ³FS                     ³ Data ³ 02/12/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrip.  ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSX1(cPerg)
Local aArea := GetArea() 
Local aHelpPor :={} 
Local aHelpEng :={} 
Local aHelpSpa :={} 

DbSelectArea("SX1")
DbSetOrder(1)
/*-----------------------MV_PAR01--------------------------*/
aHelpPor := {"Número inicial do processo a ser "  ,"considerado na filtragem do cadastro."}
aHelpEng := {"Initial number of the process to be","consider in the filtering of","file." }
aHelpSpa := {"Número inicial del proceso a ser"   ,"considerado en filtro del archivo."}
PutSx1(cPerg ,"01"  ,"Processo De","De Proceso"   ,"From Process ","mv_ch1","C"    ,17     ,0       ,0      ,"G"  ,""   ,"" ,""      ,""   ,"mv_par01",""     ,""      ,""      ,""    ,""     ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,aHelpPor,aHelpEng,aHelpSpa)
/*-----------------------MV_PAR02--------------------------*/                        
aHelpPor := {"Número final do processo a ser "    ,	"considerado na filtragem do cadastro."}
aHelpEng := {"Number end of the process to be"    ,"consider in the filtering of","file." }
aHelpSpa := {"Número de finales del proceso a ser",	"considerado en filtro del archivo."}
PutSx1(cPerg ,"02"  ,"Proceso Até","A Proceso    ","To Proceso   ","mv_ch2","C"    ,17     ,0       ,0      ,"G"  ,""   ,"" ,""      ,""   ,"mv_par02",""     ,""      ,""      ,""    ,""     ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,aHelpPor,aHelpEng,aHelpSpa)
/*-----------------------MV_PAR03--------------------------*/                        
aHelpPor := {"Data de emissao inicial a ser ",	"considerada na filtragem do cadastro."}
aHelpEng := {"Initial issue date to ","consider in the filtering of","file." }
aHelpSpa := {"Fecha de emision inicial a ser ",	"considerado en filtro del archivo."}
PutSx1(cPerg ,"03"  ,"Data de "   ,"De Fecha     ","From Date    ","mv_ch3","D"    ,08     ,0       ,0      ,"G"  ,""   ,"" ,""      ,""   ,"mv_par03",""     ,""      ,""      ,""    ,""     ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,aHelpPor,aHelpEng,aHelpSpa)
/*-----------------------MV_PAR04--------------------------*/                        
aHelpPor := {"Data de emissao final a ser ",	"considerada na filtragem do cadastro."}
aHelpEng := {"Date of issue to be final ","consider in the filtering of","file." }
aHelpSpa := {"Fecha de emision final a ser ",	"considerado en filtro del archivo."}
PutSx1(cPerg ,"04"  ,"Data Até "  ,"A Fecha      ","To Date      ","mv_ch4","D"    ,08     ,0       ,0      ,"G"  ,""   ,"" ,""      ,""   ,"mv_par04",""     ,""      ,""      ,""    ,""     ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,aHelpPor,aHelpEng,aHelpSpa)
/*-----------------------MV_PAR05--------------------------*/                        
aHelpPor := {"Informe se considera status ",	" de finalizado."}
aHelpEng := {"Tell status is considered ","finalized." }
aHelpSpa := {"Dile a condición de que se ",	"considera finalizado."}
PutSx1(cPerg ,"05"  ,"Finalizado" ,"Finalizado   ","Finalized    ","mv_ch5","N"    ,01     ,0       ,0      ,"C"  ,""   ,"" ,""      ,""   ,"mv_par05","1-Sim","1-Si"  ,"1-Yes" ,""    ,"2-Não","2-No"  ,"2-No"  ,""    ,""      ,""      ,""    ,""      ,""      ,""    ,""      ,""      ,aHelpPor,aHelpEng,aHelpSpa)

RestArea(aArea)

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcion   ³ BuEstado   ³ Autor ³FS                     ³ Data ³ 02/12/11 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descrip.  ³                                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function BuEstado()
Local estado := ''

If DBA_OK== '1' .AND. Empty(DBA_DT_ENC)
      estado:= STR0005
EndIf

If DBA_OK== '2' .AND. Empty(DBA_DT_ENC)
      estado:= STR0006
EndIf

If DBA_OK== '3' .AND. Empty(DBA_DT_ENC)
   estado:= STR0007
EndIf

If DBA_OK== '3' .AND. !Empty(DBA_DT_ENC)
   estado:= STR0008
EndIf

Return estado
