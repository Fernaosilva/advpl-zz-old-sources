#INCLUDE "ACAR085.ch"
#include "protheus.ch"   
#include "TOPCONN.ch"    
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa ³ACAR085    ³ Autor ³ ROBERTO R. MEZZALIRA  ³ Data ³ 21/03/05 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o³RELATORIO -  RELACAO DE ALUNOS QUE FALTARAM NO SIMULADO      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso      ³Especifico SALGADO                                           ³±±
±±ÀÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Function ACAR085() 

Local cDesc1 := STR0001 //"Imprime a relacao dos alunos "
Local cDesc2 := STR0002 //"que faltaram no simulado"
Local cDesc3 := ""
Private titulo  :=STR0003 //"RELACAO DE ALUNOS QUE FALTARAM NO SIMULADO"
Private cabec1  :=""
Private cabec2  :=""
Private wnrel	 	:= "ACAR085"
Private cPerg   	:= "ACR085"
Private nomeprog	:= "ACAR085"
Private m_pag		:= 1
Private tamanho      := "G"
Private nTipo        := 18
Private nLastKey     := 0
Private aReturn      := { "Zebrado", 1, "Administracao", 2, 1, 1, "", 1}
cString :="JEB"
AjustaSX1(cPerg)
Pergunte(cPerg,.F.)

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Variaveis utilizadas para parametros                         ³
//³ mv_par01     // periodo do ano/ano letivo                    ³
//³ mv_par02     // simulado de                                  ³
//³ mv_par03     // simulado ate                                 ³
//³ mv_par04     // Prova de                                     ³
//³ mv_par05     // Prova ate                                    ³
//³ mv_par06     // Curso padrao de                              ³
//³ mv_par07     // Curso padrao ate                             ³
//³ mv_par08     // Curso vigente de                             ³
//³ mv_par09     // Curso vigente ate                            ³
//³ mv_par10     // Periodo letivo de                            ³
//³ mv_par11     // Periodo letivo ate                           ³
//³ mv_par12     // Habilitacao de                               ³
//³ mv_par13     // Habilitacao ate                              ³
//³ mv_par14     // turma de                                     ³
//³ mv_par15     // turma ate                                    ³
//³ mv_par16     // turno de                                     ³
//³ mv_par17     // turno ate                                    ³
//³ mv_par18     // unidade de                                   ³
//³ mv_par19     // unidade ate                                  ³
//³ mv_par20     // tipo                                         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

aOrd :={	STR0004 ,;	   //"RA do aluno /Simulado /prova "
        	STR0005,;    //"Nome aluno /Simulado /prova"
	        STR0006,;   //"Simulado/Prova/RA aluno"
	        STR0007 }  //"Simulado/Prova/Nome do aluno"

wnrel:=SetPrint(cString,wnrel,cPerg,@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,,Tamanho)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,cString)

RptStatus({|lEnd| ACA085Imp(@lEnd,wnRel,cString)},titulo)  // Chamada do Relatorio

Return


Static Function ACA085Imp(lEnd,WnRel,cString) 
Local nOrdem
nOrdem := aReturn[8] 
_nLin  := 80 
_aCoef := {}  
_nTotalu := 1
_nAntalu := ""
_nAntSim := ""        


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Define a ordem do relatorio ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

IF nOrdem = 1
//	cOrder :=  "JED.JED_NUMRA,JEB.JEB_CODSIM,JEC.JEC_PROVA" //RA DO ALUNO+SIMULADO+PROVA
	cOrder :=  "JEB.JEB_CODSIM,JEC.JEC_PROVA,JED.JED_NUMRA" //RA DO ALUNO+SIMULADO+PROVA
Elseif nOrdem = 2
	cOrder := "JEB.JEB_CODSIM,JEC.JEC_PROVA,JA2.JA2_NOME" // NOME DO ALUNO+SIMULADO+PROVA
Elseif nOrdem = 3
	cOrder :=  "JEB.JEB_CODSIM,JEC.JEC_PROVA,JED.JED_NUMRA" //SIMULADO+PROVA+RA ALUNO
Elseif nOrdem = 4
	cOrder :=  "JEB.JEB_CODSIM,JEC.JEC_PROVA,JA2.JA2_NOME " //SIMULADO+PROVA+NOME DO ALUNO
Endif        

Dbselectarea("JEB")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³POSICIONA NA TABELA JEB (HEADER SIMULADO)e JEC (SIMULADO x PROVAS),     ³
//³SELECIONA OS REGISTROS CONFORME OS PARAMETROS                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

cQuery := "SELECT JED.JED_NUMRA,JED.JED_FALTA,JA2.JA2_NOME, JEB.JEB_CODSIM,JEB.JEB_DESSIM,JEC.JEC_PROVA,JEC.JEC_CURVIG" 
cQuery := cQuery + " FROM "+retsqlname("JEB")+" JEB ,"+retsqlname("JEC")+" JEC "
cQuery := cQuery + ","+retsqlname("JED")+" JED ,"+retsqlname("JA2")+" JA2 ,"+retsqlname("JAH")+" JAH "
cQuery := cQuery + " WHERE JEB.JEB_CODSIM=JEC.JEC_CODSIM AND "
cQuery := cQuery + " JED.JED_CODSIM=JEB.JEB_CODSIM AND"
cQuery := cQuery + " JA2.JA2_NUMRA=JED.JED_NUMRA AND " 
cQuery := cQuery + " JAH.JAH_CODIGO=JEC.JEC_CURVIG AND "
cQuery := cQuery + "  JEC.JEC_PROVA = JED.JED_NUMPRO AND "
cQuery := cQuery + " JED.JED_FALTA = '1'  AND "
cQuery := cQuery + " JEB.JEB_PERIOD = '"+SUBSTR(MV_PAR01,1,2)+"' AND " 
cQuery := cQuery + " JEB.JEB_ANOLET = '"+SUBSTR(MV_PAR01,3,4)+"' AND "
cQuery := cQuery + " JEB.JEB_CODSIM BETWEEN '" + MV_PAR02 + "' And '"+ MV_PAR03 + "' AND " 
cQuery := cQuery + " JEC.JEC_PROVA BETWEEN '" + MV_PAR04 + "' And '"+ MV_PAR05 + "' AND "
cQuery := cQuery + " JEB.JEB_CURPAD BETWEEN '" + MV_PAR06 + "' And '"+ MV_PAR07 + "' AND "
cQuery := cQuery + " JEC.JEC_CURVIG BETWEEN '" + MV_PAR08 + "' And '"+ MV_PAR09 + "' AND "
cQuery := cQuery + " JEC.JEC_PERLET BETWEEN '" + MV_PAR10 + "' And '"+ MV_PAR11 + "' AND "
cQuery := cQuery + " JEC.JEC_HABILI BETWEEN '" + MV_PAR12 + "' And '"+ MV_PAR13 + "' AND "
cQuery := cQuery + " JEC.JEC_TURMA BETWEEN '" + MV_PAR14 + "' And '"+ MV_PAR15  + "' AND "
cQuery := cQuery + " JAH.JAH_TURNO BETWEEN '" + MV_PAR16 + "' And '"+ MV_PAR17  + "' AND "
cQuery := cQuery + " JAH.JAH_UNIDAD BETWEEN '" + MV_PAR18 + "' And '"+ MV_PAR19 + "' AND "
cQuery := cQuery + " JEB_FILIAL = '"+xFilial("JEB")+"' And"
cQuery := cQuery + " JEC_FILIAL = '"+xFilial("JEC")+"' And"
cQuery := cQuery + " JED_FILIAL = '"+xFilial("JED")+"' And"
cQuery := cQuery + " JA2_FILIAL = '"+xFilial("JA2")+"' And"
cQuery := cQuery + " JAH_FILIAL = '"+xFilial("JAH")+"' And"
cQuery := cQuery + " JEB.D_E_L_E_T_ = ' ' And "
cQuery := cQuery + " JEC.D_E_L_E_T_ = ' ' And "
cQuery := cQuery + " JED.D_E_L_E_T_ = ' ' And " 
cQuery := cQuery + " JA2.D_E_L_E_T_ = ' ' And "
cQuery := cQuery + " JAH.D_E_L_E_T_ = ' ' "
cQuery := cQuery + " ORDER BY "+cOrder
  
cQuery := ChangeQuery(cQuery)

//Verifica se o Alias TMP esta em uso
If Select("TMP") > 0
   DbSelectArea("TMP")
   DbCloseArea()
Endif
dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "TMP", .T., .T. )


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³VERIFICAR A QUANTIDADE DE ALUNOS CASO A ORDENACAO NAO SEJA POR RA DO ALUNO     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOrdem = 2 .Or. nOrdem = 3 .Or. nOrdem = 4 
	cQuery := "SELECT COUNT(distinct JED.JED_NUMRA) QTD " 
	cQuery := cQuery + " FROM "+retsqlname("JEB")+" JEB ,"+retsqlname("JEC")+" JEC "
	cQuery := cQuery + ","+retsqlname("JED")+" JED ,"+retsqlname("JA2")+" JA2 ,"+retsqlname("JAH")+" JAH "
	cQuery := cQuery + " WHERE JEB.JEB_CODSIM=JEC.JEC_CODSIM AND "
	cQuery := cQuery + " JED.JED_CODSIM=JEB.JEB_CODSIM AND"
	cQuery := cQuery + " JA2.JA2_NUMRA=JED.JED_NUMRA AND " 
	cQuery := cQuery + " JAH.JAH_CODIGO=JEC.JEC_CURVIG AND "
	cQuery := cQuery + " JED.JED_FALTA = '1'  AND "
	cQuery := cQuery + " JEB.JEB_PERIOD = '"+SUBSTR(MV_PAR01,1,2)+"' AND " 
	cQuery := cQuery + " JEB.JEB_ANOLET = '"+SUBSTR(MV_PAR01,3,4)+"' AND "
	cQuery := cQuery + " JEB.JEB_CODSIM BETWEEN '" + MV_PAR02 + "' And '"+ MV_PAR03 + "' AND " 
	cQuery := cQuery + " JEC.JEC_PROVA BETWEEN '" + MV_PAR04 + "' And '"+ MV_PAR05 + "' AND "
	cQuery := cQuery + " JEB.JEB_CURPAD BETWEEN '" + MV_PAR06 + "' And '"+ MV_PAR07 + "' AND "
	cQuery := cQuery + " JEC.JEC_CURVIG BETWEEN '" + MV_PAR08 + "' And '"+ MV_PAR09 + "' AND "
	cQuery := cQuery + " JEC.JEC_PERLET BETWEEN '" + MV_PAR10 + "' And '"+ MV_PAR11 + "' AND "
	cQuery := cQuery + " JEC.JEC_HABILI BETWEEN '" + MV_PAR12 + "' And '"+ MV_PAR13 + "' AND "
	cQuery := cQuery + " JEC.JEC_TURMA BETWEEN '" + MV_PAR14 + "' And '"+ MV_PAR15  + "' AND "
	cQuery := cQuery + " JAH.JAH_TURNO BETWEEN '" + MV_PAR16 + "' And '"+ MV_PAR17  + "' AND "
	cQuery := cQuery + " JAH.JAH_UNIDAD BETWEEN '" + MV_PAR18 + "' And '"+ MV_PAR19 + "' AND "   
	cQuery := cQuery + " JEB_FILIAL = '"+xFilial("JEB")+"' And"
	cQuery := cQuery + " JEC_FILIAL = '"+xFilial("JEC")+"' And"
	cQuery := cQuery + " JED_FILIAL = '"+xFilial("JED")+"' And"
	cQuery := cQuery + " JA2_FILIAL = '"+xFilial("JA2")+"' And"
	cQuery := cQuery + " JAH_FILIAL = '"+xFilial("JAH")+"' And"
	cQuery := cQuery + " JEB.D_E_L_E_T_ = ' ' And "
	cQuery := cQuery + " JEC.D_E_L_E_T_ = ' ' And "
	cQuery := cQuery + " JED.D_E_L_E_T_ = ' ' And " 
	cQuery := cQuery + " JA2.D_E_L_E_T_ = ' ' And "
	cQuery := cQuery + " JAH.D_E_L_E_T_ = ' ' "
	  
	cQuery := ChangeQuery(cQuery)
	
	//Verifica se o Alias TMP2 esta em uso
	If Select("TMP2") > 0
	   DbSelectArea("TMP2")
	   DbCloseArea()
	Endif
	dbUseArea( .T., 'TOPCONN', TCGENQRY(,, cQuery), "TMP2", .T., .T. )
EndIf
	
//TCQUERY cQuery NEW ALIAS "TMP"

DbSelectArea("TMP")
Dbgotop()
_nAntalu := TMP->JED_NUMRA

While !TMP->(eof())

    IF MV_PAR20 = 1
        cabec1  := STR0008 //"Matricula               Nome                                                         Simulado                                   Prova     Coeficiente"
        cabec2  :=""
    Else
       cabec1  := "" 
       cabec2  := ""
    ENDIF          

    IF _nLin > 58
		cabec(titulo,cabec1,cabec2,nomeprog,tamanho,)//GetMv("MV_COMP"))
        IF MV_PAR20 = 1 
           _nLin := 9
        Else
           _nLin := 6
        Endif
    
    EndIF
  
   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³Funcao que efetua o calculo de rendimento acumulado para cada aluno³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   _aCoef := AcCoefRend(TMP->JED_NUMRA,TMP->JEC_CURVIG,"","ZZ",.T.)
    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua o contagem de alunos que tiveram faltas caso a ordenacao seja por RA  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
	If nOrdem = 1
	    IF _nAntalu <> TMP->JED_NUMRA
	       _nTotalu = _nTotalu + 1
	       _nAntalu :=  TMP->JED_NUMRA
	    ENDIF
	EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Efetua a quebra de simulado por pagina³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
    IF MV_PAR20 = 2 .and. _nAntSim <> TMP->(JEB_CODSIM+JEC_PROVA)
       @_nLin,000 psay STR0009+TMP->JEB_CODSIM+" - "+TMP->JEB_DESSIM+STR0010+TMP->JEC_PROVA   //"Simulado: "###"Prova: "
        _nLin :=  _nLin + 1
       @_nLin,000 psay STR0011 //"Matricula           Nome                                                          Coeficiente"
        _nLin :=  _nLin + 1
        _nAntSim := TMP->(JEB_CODSIM+JEC_PROVA)
    ENDIF          


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³Imprime o detalhe do relatorio conforme o layout selecionado       ³
//³atraves do paramentro mv_par20 onde :                              ³
//³1 - Por aluno                                                      ³
//³2-  Por simulado                                                   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

    IF MV_PAR20 = 1 
   
        @_nLin,000 PSAY   TMP->JED_NUMRA
        @_nLin,024 PSAY   TMP->JA2_NOME
        @_nLin,085 PSAY   TMP->JEB_CODSIM
        @_nLin,095 PSAY   TMP->JEB_DESSIM
        @_nLin,130 PSAY   TMP->JEC_PROVA 
        @_nLin,147 PSAY   _aCoef[1][2]      
      
        _nLin :=  _nLin + 1
  
    ELSE    
   
       @_nLin,000 PSAY   TMP->JED_NUMRA
       @_nLin,020 PSAY   TMP->JA2_NOME
       @_nLin,085 PSAY    _aCoef[1][2]            
       _nLin :=  _nLin + 1
  
    ENDIF
    DbSelectArea("TMP")
    DBSKIP()
    
ENDDO

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³VERIFICAR A QUANTIDADE DE ALUNOS CASO A ORDENACAO NAO SEJA POR RA       ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If nOrdem = 2 .Or. nOrdem = 3 .Or. nOrdem = 4 
	DbSelectArea("TMP2")
	Dbgotop()     
	_nTotalu := TMP2->QTD
Endif
	
_nLin :=  _nLin + 1
@_nLin,000 PSAY "Número de alunos com falta no simulado: "
@_nLin,045 PSAY _nTotalu 

Roda() //cbcont,cbtxt,"G")
Set Device To Screen
If aReturn[5] = 1
	Set Printer TO
	dbCommitAll()
	Ourspool(wnrel)
Endif

MS_FLUSH()
	
RETURN

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³AjustaSX1 ³ Autor ³Cristiane Moreto       ³ Data ³18.05.2005³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Monta perguntas no SX1.                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function AjustaSx1(cPerg)

PutSx1(cPerg,"01",STR0013," "," ","mv_ch0","C",					 06,0,0,"G","NaoVazio()"                                        ,""    ,     ,,"mv_par01")   //"Periodo do Ano/Ano Letivo ?"
PutSx1(cPerg,"02",STR0014," "," ","mv_ch1","C",					 06,0,0,"G","Vazio() .OR. ExistCpo('JEB')"                      ,"JEB" ,     ,,"mv_par02")   //"Simulado de?"
PutSx1(cPerg,"03",STR0015," "," ","mv_ch2","C",					 06,0,0,"G","'Z' $ MV_PAR03 .OR. ExistCpo('JEB')"               ,"JEB" ,     ,,"mv_par03")   //"Simulado ate ?"
PutSx1(cPerg,"04",STR0016," "," ","mv_ch3","C",					 02,0,0,"G",""                                                  ,""    ,     ,,"mv_par04")   //"Prova de ?"
PutSx1(cPerg,"05",STR0017," "," ","mv_ch4","C",					 02,0,0,"G","NaoVazio()"                                        ,""    ,     ,,"mv_par05")   //"Prova ate ?"
PutSx1(cPerg,"06",STR0018," "," ","mv_ch5","C",					 06,0,0,"G","Vazio() .OR. ExistCpo('JAF')"                      ,"JAF" ,     ,,"mv_par06")   //"Curso Padrao de ?"
PutSx1(cPerg,"07",STR0019," "," ","mv_ch6","C",					 06,0,0,"G","'Z' $ MV_PAR07 .OR. ExistCpo('JAF')"               ,"JAF" ,     ,,"mv_par07")   //"Curso Padrao ate ?"
PutSx1(cPerg,"08",STR0020," "," ","mv_ch7","C",TamSX3("JAH_CODIGO")[1],0,0,"G","Vazio() .OR. ExistCpo('JAH')"                      ,"JAH" ,"015",,"mv_par08")   //"Curso Vigente de ?"
PutSx1(cPerg,"09",STR0021," "," ","mv_ch8","C",TamSX3("JAH_CODIGO")[1],0,0,"G","'Z' $ MV_PAR09 .OR. ExistCpo('JAH')"               ,"JAH" ,"015",,"mv_par09")   //"Curso Vigente ate ?"
PutSx1(cPerg,"10",STR0022," "," ","mv_ch9","C",					 02,0,0,"G",""                                                  ,""    ,     ,,"mv_par10")   //"Periodo Letivo de ?"
PutSx1(cPerg,"11",STR0023," "," ","mv_cha","C",					 02,0,0,"G","NaoVazio()"                                        ,""    ,     ,,"mv_par11")   //"Periodo Letivo ate ?"
PutSx1(cPerg,"12",STR0024," "," ","mv_chb","C",					 06,0,0,"G","Vazio().Or. ExistCpo('JDK')"                       ,"J50" ,     ,,"mv_par12")   //"Habilitacao de ?"
PutSx1(cPerg,"13",STR0025," "," ","mv_chc","C",					 06,0,0,"G","'Z' $ MV_PAR13 .OR. ExistCpo('JDK')"               ,"J50" ,     ,,"mv_par13")   //"Habilitacao ate ?"
PutSx1(cPerg,"14",STR0026," "," ","mv_chd","C",TamSX3("JBO_TURMA")[1] ,0,0,"G",""                                                  ,""    ,"016",,"mv_par14")   //"Turma de ?"
PutSx1(cPerg,"15",STR0027," "," ","mv_che","C",TamSX3("JBO_TURMA")[1] ,0,0,"G","naovazio()"                                        ,""    ,"016",,"mv_par15")   //"Turma ate ?"
PutSx1(cPerg,"16",STR0028," "," ","mv_chf","C",					 03,0,0,"G","Vazio() .OR. ExistCpo('SX5','F5'+MV_PAR16)"        ,"F5"  ,     ,,"mv_par16")   //"Turno de ?"
PutSx1(cPerg,"17",STR0029," "," ","mv_chg","C",					 03,0,0,"G","'Z' $ MV_PAR17 .OR. ExistCpo('SX5','F5'+MV_PAR17)" ,"F5"  ,     ,,"mv_par17")   //"Turno ate ?"
PutSx1(cPerg,"18",STR0030," "," ","mv_chh","C",					 06,0,0,"G","Vazio() .OR. ExistCpo('JA3')"                      ,"JA3" ,     ,,"mv_par18")   //"Unidade de ?"
PutSx1(cPerg,"19",STR0031," "," ","mv_chi","C",					 06,0,0,"G","'Z' $ MV_PAR19 .OR. ExistCpo('JA3')"               ,"JA3" ,     ,,"mv_par19")   //"Unidade ate ?"
PutSx1(cPerg,"20",STR0032 ," "," ","mv_chj","C",					 01,0,0,"C","naovazio"                                          ,""    ,     ,,"mv_par20","1-Por Aluno",""   ,""   ,"","2-Por Simulado",""  ,"")  //"Tipo"

Return