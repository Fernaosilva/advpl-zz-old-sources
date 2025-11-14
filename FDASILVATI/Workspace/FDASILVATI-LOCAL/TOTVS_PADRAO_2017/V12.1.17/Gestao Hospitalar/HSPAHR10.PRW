#INCLUDE "HSPAHR10.ch"
#include "rwmake.ch"
#include "TopConn.ch"

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ HSPAHR10 บ Autor ณ Rogerio Faro       บ Data ณOutubro/2003 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ MAPA DE LEITOS                                             บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GESTAO HOSPITALAR                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Function HSPAHR10()

 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Declaracao de Variaveis Locais                                      ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 Local cDesc1         := STR0001 //"Este programa tem como objetivo imprimir relatorio "
 Local cDesc2         := STR0002 //"de acordo com os parametros informados pelo usuario."
 Local cDesc3         := ""
 Local cPict          := ""
 Local titulo         := STR0003 //"Mapa de leitos."
 Local nLin           := 80
 Local Cabec1         := ""
 Local Cabec2         := ""
 Local imprime        := .T.
 Local aOrd           := {}
 Local nInt           := 0
 Local nInt2          := 0 
 Local cMes           := ""
 Local cMeses         := ""

 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Declaracao de Variaveis Privadas                                    ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู 
 Private lEnd         := .F.
 Private lAbortPrint  := .F.
 Private limite       := 132
 Private tamanho      := "M"
 Private nomeprog     := "HSPAHR10"
 Private nTipo        := 18
 Private aReturn      := { STR0004, 1, STR0005, 2, 2, 1, "", 1} //"Zebrado"###"Administracao"
 Private nLastKey     := 0
 Private cbtxt        := Space(10)
 Private cbcont       := 00
 Private CONTFL       := 01
 Private m_pag        := 01
 Private wnrel        := "HSPAHR10"
 Private cString      := "GAV"
 Private aRegistros   := {}

 cPerg := "HSPR10"
 GeraX1()
 If !Pergunte(cPerg,.T.)
  return
 EndIf            
 
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Monta o cabecalho de impressao.                                     ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู                                     
 //                             1         2         3         4         5         6         7         8         9        10        11        12        13
 //                   0123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012
 Cabec1 := STR0006 //"QUA/LEI  REG.INT.  PACIENTE                      DT INTER.  CONVENIO              PADRAO    ESPECIALID.  MEDICO                    "

 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Monta a interface padrao com o usuario...                           ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 wnrel := SetPrint(cString,NomeProg,"",@titulo,cDesc1,cDesc2,cDesc3,.F.,aOrd,.T.,Tamanho,,.F.)
 If nLastKey == 27
  Return
 Endif
 SetDefault(aReturn,cString)
 If nLastKey == 27
  Return
 Endif
 nTipo := If(aReturn[4]==1,15,18)

 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Processamento. RPTSTATUS monta janela com a regua de processamento. ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 RptStatus({|| RunReport(Cabec1,Cabec2,Titulo,nLin) },Titulo)
Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบFuno    ณRUNREPORT บ Autor ณ Rogerio Faro       บ Data ณOutubro/2003 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescrio ณ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS บฑฑ
ฑฑบ          ณ monta a janela com a regua de processamento.               บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GESTAO HOSPITALAR                                          บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/

Static Function RunReport(Cabec1,Cabec2,Titulo,nLin)
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Definicao das variแveis locais.                                     ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 Local cCodClinica := ""
 Local cEspec      := ""
 Local cPadrao     := ""
 Local cGAV_CODLOC := ""
 Local nPacient    := 0
 Local nPerc       := 0
 Local nPacientTot := 0
 Local nLeitos     := 0
 Local nLeitosTot  := 0
 Local nDesativ    := 0
 Local nInt	:= 0

  //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  //ณ Seleciona a tabela de leitos.                                       ณ
  //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
  dbSelectArea("GAV")
  dbSetOrder(1)
  dbSeek(xFilial("GAV") + Mv_Par01, .T.)   

  //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  //ณ Carrega o vetor aRegistros com todos os dados a serem impressos.    ณ
  //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
  While !EOF() .And. GAV->GAV_FILIAL == xFilial("GAV") .And. GAV->GAV_CODLOC >= Mv_Par01 .And. GAV->GAV_CODLOC <= Mv_Par02

   dbSelectArea("GCZ")
   dbSetOrder(2)
   dbSeek(xFilial("GCZ") + GAV->GAV_REGATE)   
   
   dbSelectArea("GAV")
   
   IF MV_PAR03 == 4
    AADD(aRegistros,{"","","","","","","","",""})
    cCodClinica := POSICIONE("GCY",1,xFilial("GCY")+GAV->GAV_REGATE,"GCY_CODCLI")
    // Verifica o tipo da especialidade
    If cCodClinica == "0"
     cEspec := STR0007 //"MEDICA"
    ElseIf cCodClinica == "1"
     cEspec := STR0008 //"CIRURGICA"
    ElseIf cCodClinica == "2"
     cEspec := STR0009 //"OBSTETRICA"
    ElseIf cCodClinica == "3"
     cEspec := STR0010 //"PEDIATRICA"
    Endif                 
                         
    cPadrao := PadR(AllTrim(HS_DesPla(GCZ->GCZ_CODCON, GCZ->GCZ_CODPLA)), 08)
    
    //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
    //ณ Atribui os valores ao vetor aRegistros.                             ณ
    //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
    aRegistros[Len(aRegistros),1] := GAV->GAV_QUARTO + "/" + GAV->GAV_LEITO
    aRegistros[Len(aRegistros),2] := GAV->GAV_REGATE
    aRegistros[Len(aRegistros),3] := SUBSTR(POSICIONE("GCY",1,xFilial("GCY")+GAV->GAV_REGATE,"GCY_NOME"),1,28)
    aRegistros[Len(aRegistros),4] := DTOC(POSICIONE("GCY",1,xFilial("GCY")+GAV->GAV_REGATE,"GCY_DATATE"))
    aRegistros[Len(aRegistros),5] := POSICIONE("GA9",1,xFilial("GA9")+GCZ->GCZ_CODCON,"GA9_NREDUZ")
    If !Empty(GAV->GAV_REGATE)
     aRegistros[Len(aRegistros),6] := cPadrao 
     aRegistros[Len(aRegistros),7] := cEspec
     aRegistros[Len(aRegistros),8] := SUBSTR(POSICIONE("SRA",11,xFilial("SRA")+GCY->GCY_CODCRM,"RA_NOME"),1,26)
    EndIf  
    aRegistros[Len(aRegistros),9] := GAV->GAV_CODLOC
   ElseIF MV_PAR03 == 1
    IF !Empty(GAV->GAV_REGATE) .and. GAV->GAV_REGATE # 'DESATI'
     AADD(aRegistros,{"","","","","","","","",""})
     cCodClinica := POSICIONE("GCY",1,xFilial("GCY")+GAV->GAV_REGATE,"GCY_CODCLI")
     // Verifica o tipo da especialidade
     If cCodClinica == "0"
      cEspec := STR0007 //"MEDICA"
     ElseIf cCodClinica == "1"
      cEspec := STR0008 //"CIRURGICA"
     ElseIf cCodClinica == "2"
      cEspec := STR0009 //"OBSTETRICA"
     ElseIf cCodClinica == "3"
      cEspec := STR0010 //"PEDIATRICA"
     Endif                                     
     
     cPadrao := PadR(AllTrim(HS_DesPla(GCZ->GCZ_CODCON, GCZ->GCZ_CODPLA)), 08)
     
     //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
     //ณ Atribui os valores ao vetor aRegistros.                             ณ
     //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
     aRegistros[Len(aRegistros),1] := GAV->GAV_QUARTO + "/" + GAV->GAV_LEITO
     aRegistros[Len(aRegistros),2] := GAV->GAV_REGATE
     aRegistros[Len(aRegistros),3] := SUBSTR(POSICIONE("GCY",1,xFilial("GCY")+GAV->GAV_REGATE,"GCY_NOME"),1,28)
     aRegistros[Len(aRegistros),4] := DTOC(POSICIONE("GCY",1,xFilial("GCY")+GAV->GAV_REGATE,"GCY_DATATE"))
     aRegistros[Len(aRegistros),5] := POSICIONE("GA9",1,xFilial("GA9")+GCY->GCY_CODCON,"GA9_NREDUZ")
     aRegistros[Len(aRegistros),6] := cPadrao 
     aRegistros[Len(aRegistros),7] := cEspec
     aRegistros[Len(aRegistros),8] := SUBSTR(POSICIONE("SRA",11,xFilial("SRA")+GCY->GCY_CODCRM,"RA_NOME"),1,26)
     aRegistros[Len(aRegistros),9] := GAV->GAV_CODLOC
    Endif
   ElseIF MV_PAR03 == 2
    if Empty(GAV->GAV_REGATE)
     AADD(aRegistros,{"","","","","","","","",""})
     cCodClinica := POSICIONE("GCY",1,xFilial("GCY")+GAV->GAV_REGATE,"GCY_CODCLI")
     //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
     //ณ Atribui os valores ao vetor aRegistros.                             ณ
     //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
     aRegistros[Len(aRegistros),1] := GAV->GAV_QUARTO + "/" + GAV->GAV_LEITO
     aRegistros[Len(aRegistros),2] := GAV->GAV_REGATE
     aRegistros[Len(aRegistros),9] := GAV->GAV_CODLOC
    Endif
   ElseIF MV_PAR03 == 3
    if ALLTRIM(GAV->GAV_REGATE) == 'DESATI'
     AADD(aRegistros,{"","","","","","","","",""})
     cCodClinica := POSICIONE("GCY",1,xFilial("GCY")+GAV->GAV_REGATE,"GCY_CODCLI")
     //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
     //ณ Atribui os valores ao vetor aRegistros.                             ณ
     //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
     aRegistros[Len(aRegistros),1] := GAV->GAV_QUARTO + "/" + GAV->GAV_LEITO
     aRegistros[Len(aRegistros),2] := GAV->GAV_REGATE
     aRegistros[Len(aRegistros),9] := GAV->GAV_CODLOC
    Endif
   Endif

   IF ALLTRIM(GAV->GAV_REGATE) == 'DESATI'
    nDesativ++
   ENDIF
   nLeitosTot++
   dbskip()
  EndDo 
 SetRegua(len(aRegistros))
 
 For nInt := 1 to Len(aRegistros)
  IncRegua()
  //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  //ณ Verifica o cancelamento pelo usuario...                             ณ
  //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
  If lAbortPrint
   @nLin,000 PSAY STR0013 //"*** CANCELADO PELO OPERADOR ***"
   Exit
  Endif

  //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
  //ณ Impressao do cabecalho do relatorio. . .                            ณ
  //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
  If nLin > 55 // Salto de Pแgina. Neste caso o formulario tem 55 linhas...
   Cabec(Titulo,Cabec1,Cabec2,NomeProg,Tamanho,nTipo)
   nLin := 8  
   If cGAV_CODLOC == aRegistros[nInt,9]
    @nLin,000 PSAY STR0014 + HS_RDescCC(aRegistros[nInt,9])   //"continuacao: "
    nLin += 2
   EndIf
  Endif     
  
  If cGAV_CODLOC <> aRegistros[nInt,9]
   If !Empty(cGAV_CODLOC)  
    nPerc := (100*nPacient)/nLeitos
    nLin++
    @nLin,000 PSAY Replicate("-",limite)
    nLin++
    IF MV_PAR03 == 4
     @nLin,000 PSAY STR0015 + TRANSFORM(nLeitos,"@E 9,999")    + STR0016 + TRANSFORM(nPacient,"@E 9,999") + STR0017 + TRANSFORM(nPerc,"@E 999.99") + "%" //"TOTAL DE LEITOS NO SETOR ---> "###"      OCUPADOS ---> "###"      % de OCUPACAO: ---> "
     nLin++
     @nLin,000 PSAY Replicate("-",limite)
     nLin++
    ENDIF
   Endif
   @nLin,000 PSAY HS_RDescCC(aRegistros[nInt,9])
   nLin += 2
   cGAV_CODLOC := aRegistros[nInt,9]
   nPacient := 0
   nLeitos := 0
  EndIf
  If !Empty(aRegistros[nInt,2])
   nPacient++
   nPacientTot++
  EndIf
  nLeitos++
  @nLin,000 PSAY aRegistros[nInt,1]
  @nLin,009 PSAY aRegistros[nInt,2]
  @nLin,019 PSAY aRegistros[nInt,3]
  @nLin,049 PSAY aRegistros[nInt,4]
  @nLin,060 PSAY aRegistros[nInt,5]
  @nLin,082 PSAY aRegistros[nInt,6]
  @nLin,092 PSAY aRegistros[nInt,7]
  @nLin,105 PSAY aRegistros[nInt,8]
  nLin++ // Avanca a linha de impressao
 Next                            
 If Len(aRegistros) > 0
  nPerc := (100*nPacient)/nLeitos
  nLin++
  @nLin,000 PSAY Replicate("-",limite)
  nLin++
  IF MV_PAR03 == 4
   @nLin,000 PSAY STR0015 + TRANSFORM(nLeitos,"@E 9,999")    + STR0016 + TRANSFORM(nPacient,"@E 9,999") + STR0017 + TRANSFORM(nPerc,"@E 999.99") + "%" //"TOTAL DE LEITOS NO SETOR ---> "###"      OCUPADOS ---> "###"      % de OCUPACAO: ---> "
   nLin += 2
   nPerc := (100*nPacientTot)/nLeitosTot
   @nLin,000 PSAY Replicate("=",limite)
   nLin++
   @nLin,000 PSAY STR0018 + TRANSFORM(nLeitosTot,"@E 9,999") + STR0016 + TRANSFORM(nPacientTot,"@E 9,999") + STR0019 + TRANSFORM(nDesativ,"@E 9,999") + STR0017 + TRANSFORM(nPerc,"@E 999.99") + "%" //"TOTAL GERAL DE LEITOS  -----> "###"      OCUPADOS ---> "###"      DESATIVADOS ---> "###"      % de OCUPACAO: ---> "
   nLin++
   @nLin,000 PSAY Replicate("=",limite)
  Endif
 Endif
 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Finaliza a execucao do relatorio...                                 ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 SET DEVICE TO SCREEN

 //ฺฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฟ
 //ณ Se impressao em disco, chama o gerenciador de impressao...          ณ
 //ภฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤฤู
 If aReturn[5]==1
  dbCommitAll()
  SET PRINTER TO
  OurSpool(wnrel)
 Endif

 MS_FLUSH()
 DBCloseArea()

Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
ฑฑษออออออออออัออออออออออหอออออออัออออออออออออออออออออหออออออัอออออออออออออปฑฑ
ฑฑบPrograma  ณ GeraX1   บ Autor ณ Rogerio Faro       บ Data ณOutubro/2003 บฑฑ
ฑฑฬออออออออออุออออออออออสอออออออฯออออออออออออออออออออสออออออฯอออออออออออออนฑฑ
ฑฑบDescricao ณ FUNCAO QUE MANIPULA O SX1.                                 บฑฑ
ฑฑบ          ณ                                                            บฑฑ
ฑฑฬออออออออออุออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออนฑฑ
ฑฑบUso       ณ GESTAO HOSPITALAR.                                         บฑฑ
ฑฑศออออออออออฯออออออออออออออออออออออออออออออออออออออออออออออออออออออออออออผฑฑ
ฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑฑ
฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿฿
/*/   

Static Function GeraX1()
 Local i:=0, j:=0
 _sAlias := Alias()
 dbSelectArea("SX1")
 dbSetOrder(1)
 cPerg := PADR(cPerg,6)
 aRegs:={}

 AADD(aRegs,{cPerg,"01",STR0020,"","","mv_ch1","C",02,0,0,"G","","mv_par01","","","","","","","","","","","","","","","","","","","","","","","","","GCS","N",""})  //"Do setor           ?"
 AADD(aRegs,{cPerg,"02",STR0021,"","","mv_ch2","C",02,0,0,"G","","mv_par02","","","","","","","","","","","","","","","","","","","","","","","","","GCS","N",""})  //"Ate o setor        ?"
 AADD(aRegs,{cPerg,"03",STR0022,"","","mv_ch3","N",01,0,0,"C","","mv_par03",STR0023,"","","","",STR0024,"","","","",STR0025,"","","","",STR0026,"","","","","","","","","","N",""})   //"Status do Quarto   ?"###"Ocupados"###"Desocupados"###"Desativados"###"Todos"


 For i:=1 to Len(aRegs)
  If !dbSeek(cPerg+aRegs[i,2])
   RecLock("SX1",.T.)
   For j:=1 to FCount()
    If j <= Len(aRegs[i])
	 FieldPut(j,aRegs[i,j])
	Endif
   Next
   MsUnlock()
  Endif
 Next

 dbSelectArea(_sAlias)

Return