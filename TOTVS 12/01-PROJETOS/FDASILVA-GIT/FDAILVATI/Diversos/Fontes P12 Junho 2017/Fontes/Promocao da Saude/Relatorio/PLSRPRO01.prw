#INCLUDE "PLSRPRO01.ch"
#INCLUDE "PROTHEUS.CH"

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัอออออออออออหอออออออัอออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณPLSRPRO    บAutor  ณ 					 บ Data ณ  20/12/12   บฑฑ
ฑฑฬออออออออออุอออออออออออสอออออออฯอออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณImprime listagem dos pacientes odontologico por idade.      บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ AP                                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Function PLSRPRO01()
Local wnrel
Local cDesc1 := STR0001 //"Este programa tem como objetivo imprimir o relat๓rio Odontol๓gico por idade"
Local cDesc2 := ""
Local cDesc3 := ""
Local cString := "GCY"

PRIVATE cTitulo:= STR0002 //"Listagem de Pacientes por idade"
PRIVATE cabec1
PRIVATE cabec2
Private aReturn := { "Zebrado", 1,"Administracao", 2, 2, 1, "",1 }
Private cPerg   := "PLRPRO"
Private nomeprog:= "PLSRPRO" 
Private nLastKey:=0
Private Tamanho := "G"
Private nTipo

cabec1:= STR0003 //"Nome                                              Agendamento Atendimento Espera     Nascimento Idade        CRM     Medico                         Especialidade Descri็ใo                                         Local"
cabec2:= "" 
//        1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//                 1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21
wnrel := "PLRPRO"

Pergunte(cPerg,.F.)
AjustaSX1()  

wnrel := SetPrint(cString,nomeprog,cPerg,@cTitulo,cDesc1,cDesc2,cDesc3,.F.,,,Tamanho,,.F.)

If nLastKey == 27
   Return
End

SetDefault(aReturn,cString)

If nLastKey == 27
   Return ( NIL )
End

RptStatus({|lEnd| PLSRPROImp(@lEnd,wnRel,cString)},cTitulo)

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑฺฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤยฤฤฤฤฤฤยฤฤฤฤฤฤฤฤฤฤฟฑฑ
ฑฑณ Fun…o    ณPLSRPROImpณ Autor ณ  				     ณ Data ณ 20/12/12 ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤมฤฤฤฤฤฤมฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Descri…o ณImpressao Odontologica por idade					           ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Sintaxe   ณPLSRPROImp(lEnd,wnRel,cString)                              ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
ฑฑณ Uso       ณ                                                            ณฑฑ
ฑฑรฤฤฤฤฤฤฤฤฤฤฤลฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤดฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function PLSRPROImp(lEnd,wnRel,cString)
LOCAL cSQL 
LOCAL nTemEsp := 0
LOCAL nIdade  := 0

li       := 80
m_pag    := 1

cSQL := "SELECT GCY_CODCRM, GCY_CODLOC, GCY_DTNASC, GCY_DATATE, GCY_IDADE, RA_NOME, GBJ_ESPEC1, GFR_DSESPE, GM8_DATCAD, GM8_NOMPAC  "
cSQL += "  FROM " + RetSQLName("GCY")+" GCY "
cSQL += " INNER JOIN " + RetSQLName("GM8")+" GM8 "
cSQL += "    ON GM8_FILAGE = GCY_FILIAL  "
cSQL += "   AND GM8_REGATE = GCY_REGATE  "
cSQL += "   AND GM8.D_E_L_E_T_ = ' '

cSQL += " INNER JOIN " + RetSQLName("GBJ")+" GBJ "
cSQL += "   ON GBJ_FILIAL = GCY_FILIAL  "
cSQL += "  AND GBJ_CRM    = GCY_CODCRM  "

If !Empty(MV_PAR01)
	cSQL += "  AND GBJ_ESPEC1 = '"+MV_PAR01+"' "
	cSQL += "  AND GBJ.D_E_L_E_T_ = ' ' "
EndIf

cSQL += " INNER JOIN " + RetSQLName("SRA")+" SRA "
cSQL += "   ON RA_CODIGO = GBJ_CRM  "
cSQL += "  AND SRA.D_E_L_E_T_ = ' ' " 

cSQL += " INNER JOIN " + RetSQLName("GFR")+" GFR "
cSQL += "   ON GFR_FILIAL = ' ' "
cSQL += "  AND GFR_CDESPE =  GBJ_ESPEC1 "
cSQL += "  AND GFR.D_E_L_E_T_ = ' '  "
cSQL += " WHERE GCY.D_E_L_E_T_ = ' '  "

If !Empty(MV_PAR04) .Or. !Empty(MV_PAR05)
	cSQL += " AND GCY_DATATE BETWEEN '"+DTOS(MV_PAR04)+"' AND '"+DTOS(MV_PAR05)+"' " //Data de Atendimento
EndIf

cSQL += " ORDER BY GCY_CODLOC, GCY_CODCRM, GM8_DATCAD, GCY_DATATE"

PLSQuery(cSQL,"QRYPRO")

dbSelectArea("QRYPRO")
QRYPRO->(DbGoTop())

SetRegua(RecCount())

While QRYPRO->(! Eof())

	IncRegua()  
	
	If li > 55
		cabec(cTitulo,cabec1,cabec2,nomeprog,tamanho,nTipo)
	EndIf
	
	nTemEsp := VAL(DTOC(QRYPRO->GCY_DATATE)) - VAL(DTOC(QRYPRO->GM8_DATCAD)) 
	nIdade  := Val(SUBSTR(DTOC(dDataBase),7,4)) - Val(SUBSTR(DTOC(QRYPRO->GCY_DTNASC),7,4))
	
//		  "Nome                                              Agendamento Atendimento Espera     Nascimento Idade        CRM     Medico                         Especialidade Descri็ใo                                         Local"
//        1234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
//                 1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21
	If !Empty(MV_PAR02) .And. !Empty(MV_PAR03) 
		If nIdade >= MV_PAR02 .And. nIdade <= MV_PAR03
			@ li, 000 PSay QRYPRO->GM8_NOMPAC //NOME
			@ li, 050 PSay QRYPRO->GM8_DATCAD //AGENDAMENTO
			@ li, 062 PSay QRYPRO->GCY_DATATE //ATENDIMENTO
			@ li, 074 PSay nTemEsp            //ESPERA
			@ li, 085 PSay QRYPRO->GCY_DTNASC //NASCIMENTO
			@ li, 096 PSay nIdade			  //IDADE
			@ li, 109 Psay QRYPRO->GCY_CODCRM //CRM
			@ li, 117 Psay QRYPRO->RA_NOME    //MEDICO
			@ li, 148 Psay QRYPRO->GBJ_ESPEC1 //ESPECIALIDADE
			@ li, 162 Psay QRYPRO->GFR_DSESPE //DESCRIวรO
			@ li, 212 Psay QRYPRO->GCY_CODLOC //LOCAL 
			li++
		EndIf 
	
	ElseIf !Empty(MV_PAR02) .And. nIdade >= MV_PAR02    
		@ li, 000 PSay QRYPRO->GM8_NOMPAC //NOME
		@ li, 050 PSay QRYPRO->GM8_DATCAD //AGENDAMENTO
		@ li, 062 PSay QRYPRO->GCY_DATATE //ATENDIMENTO
		@ li, 074 PSay nTemEsp            //ESPERA
		@ li, 085 PSay QRYPRO->GCY_DTNASC //NASCIMENTO
		@ li, 096 PSay nIdade			  //IDADE
		@ li, 109 Psay QRYPRO->GCY_CODCRM //CRM
		@ li, 117 Psay QRYPRO->RA_NOME    //MEDICO
		@ li, 148 Psay QRYPRO->GBJ_ESPEC1 //ESPECIALIDADE
		@ li, 162 Psay QRYPRO->GFR_DSESPE //DESCRIวรO
		@ li, 212 Psay QRYPRO->GCY_CODLOC //LOCAL 
		li++
	EndIf	

	QRYPRO->(DbSkip())

EndDo

//ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
//ณ Recupera a Integridade dos dados                             ณ
//ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
dbSelectArea("QRYPRO")
dbCloseArea()

dbSelectArea("GCY")

Set Device To Screen

If aReturn[5] = 1
   Set Printer To
	dbCommitAll()
   OurSpool(wnrel)
Endif

MS_FLUSH()

Return

/*ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณAjustaSX1 บAutor  ณMicrosiga           บ Data ณ  20/12/12   บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDesc.     ณ Cria as perguntas dos parametros do Relatorio no SX1       บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ SEGMENTO SAUDE                                             บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿*/
Static Function AjustaSX1()    
Local cPerg	  := "PLRPRO"
  
PutSX1(cPerg,"01",STR0004,STR0004,STR0004,"mv_ch1","C",3,0,0,"G"," ","GBJPRO"," "," ","mv_par01"," "," "," "," "," "," "," "," "," "," "," "," "," "," "," "," ",,,) //"Especialidade?"
PutSX1(cPerg,"02",STR0005,STR0005,STR0005,"mv_ch2","N",3,0,0,"G"," "," "," "," ","mv_par02","","","","","","","","","","","",""," "," "," "," ",,,) //"Idade Inicial"
PutSX1(cPerg,"03",STR0006,STR0006,STR0006,"mv_ch3","N",3,0,0,"G","","",""," ","mv_par03","","","","","","","","",""," "," "," "," ","","","",,,) //"Idade Final"
PutSX1(cPerg,"04",STR0007,STR0007,STR0007,"mv_ch4","D",8,0,2,"G"," "," "," "," ","mv_par04","","","","","","","","","","","",""," "," "," "," ",,,) //"Data Atendimento De"
PutSX1(cPerg,"05",STR0008,STR0008,STR0008,"mv_ch5","D",8,0,2,"G"," "," "," "," ","mv_par05","","","","","","","","","","","",""," "," "," "," ",,,) //"Data Atendimento Ate"

Return .T.