#include "SIGAWIN.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "RWMAKE.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "protheus.ch"
#include "topconn.ch"
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ALUQDO08  º Autor ³ Luiz Cesar         º Data ³  07/07/09            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescricao ³ Relatório de Documentos por pasta                                   º±±
±±º          ³                                                                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Qualidade                                                           º±±   
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador   ³ Data   ³ BOPS ³  Motivo da Alteracao                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cristiane     ³28/04/10³195085³ alterei campo QDH_DTCAD p/ QDH_DTIMPL           ³±±
±±³Cristiane     ³24/05/11³214498³ Nao imprimir pastas inativas                    ³±±
±±³Adriano Guedes³27/01/14³288001³ Ajuste duplicidade e pastas na query            ³±±
±±³Adriano Guedes³18/06/14³297018³ Ajuste na query parametros por docto            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA  ³24/07/14³301501³INCLUIDO ORDENACAO NA CONSULTA AO BANCO DE DADOS ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

User Function ALUQDO08()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaracao de Variaveis                                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

Local _cdesc1       := "Este programa tem como objetivo imprimir relatorio "
Local _cdesc2       := "de acordo com os parametros informados pelo usuario."
Local _cdesc3       := "Relatório de Documentos por Pasta "
Local _cPict        := ""
Local _ctitulo       := "Relatório de Documentos por Pasta "
Local _nlin         := 80
Local _ccabec1       := "Nome da Pasta    Cod Doc   Rev   Titulo     Dt Emissao"
Local _ccabec2       := ""                   

Local _aOrd := {}
Private _cCabec      := ""
Private lEnd       := .F.
Private lAbortPrint:= .F.
Private _CbTxt      := ""
Private _nlimite     := 132
Private _ctamanho    := "M"
Private _cnomeprog   := "ALUQDO08" // Coloque aqui o nome do programa para impressao no cabecalho
Private _nTipo      := 18
Private aReturn    := { "Zebrado", 1, "Administracao", 2, 2, 1, "", 1}
Private nLastKey   := 0

Private _cPerg      := "ALUQDO08PX"
Private _cbtxt      := Space(10)
Private _cbcont     := 00
Private _CONTFL     := 01
Private m_pag      := 01
Private _wnrel      := "ALUQDO08" // Coloque aqui o nome do arquivo usado para impressao em disco

Private _cString := "QDG"

dbSelectArea("QDG")
dbSetOrder(1)

VerPerg()
pergunte(_cPerg,.F.)

Private _apos        := {}
Private _aDados      := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta a interface padrao com o usuario...                           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

_wnrel := SetPrint(_cString,_cNomeProg,_cPerg,@_ctitulo,_cdesc1,_cdesc2,_cdesc3,.F.,_aOrd,.T.,_cTamanho,,.T.)

If nLastKey == 27
	Return
Endif

SetDefault(aReturn,_cString)

If nLastKey == 27
   Return
Endif

_nTipo := If(aReturn[4]==1,15,18)

_cCabec := "Cod. Nome Pasta;Descr Nome Pasta;Codigo;Rev;Titulo;Emissao"
      
		   //0         1         2         3         4         5         6         7         8         9        10        11        12        13        14        15        16        17        18        19        20        21        22
           //01234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890123456789012345678901234567890
if MV_PAR09=2 // ORDEM POR TITULO
   _ccabec1 :="Titulo                                                          Codigo              Rev    Emissao"   
//           XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX    XXXXXXXXXXXXXXXX    XXX    xx/xx/xxxx
   _apos  :={00,                                                            64,                 84,   91}
ELSE
   _ccabec1 :="Codigo              Rev    Titulo                                                          Emissao"   
//           XXXXXXXXXXXXXXXX    XXX    XXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXXX    xx/xx/xxxx
   _apos  :={00,               20,    27,                                                             91}
ENDIF
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Processamento. RPTSTATUS monta janela com a regua de processamento. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

RptStatus({|| RunReport(_ccabec1,_ccabec2,_cTitulo,_nlin) },_cTitulo)
Return

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºFun‡„o    ³RUNREPORT º Autor ³ AP6 IDE            º Data ³  30/11/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDescri‡„o ³ Funcao auxiliar chamada pela RPTSTATUS. A funcao RPTSTATUS º±±
±±º          ³ monta a janela com a regua de processamento.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Programa principal                                         º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/

Static Function RunReport(_cCabec1,_cCabec2,_cTitulo,_nlin)

Local _nOrdem

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ MONTA ARQUIVO DE TRABALHO ATRAVES DE QUERY                          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
MQUERYQDG()

dbSelectArea("QDO08")

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ SETREGUA -> Indica quantos registros serao processados para a regua ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

QDO08->(dbGoTop())

While !QDO08->(EOF())

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Verifica o cancelamento pelo usuario...                             ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   If lAbortPrint
      @_nlin,00 PSAY "*** CANCELADO PELO OPERADOR ***"
      Exit
   Endif

   //ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
   //³ Impressao do cabecalho do relatorio. . .                            ³
   //ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

   If _nlin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
        Cabec(_cTitulo,_ccabec1,_ccabec2,_cNomeProg,_cTamanho,_nTipo)
        _nlin := 08
        @_nlin,_apos[1] PSAY "Pasta: " + alltrim(QDO08->QDG_CODMAN) + " - " + QDO08->QDC_DESC
   else   
        _nlin := _nlin + 1 
        @_nlin,_apos[1] PSAY "Pasta: " + alltrim(QDO08->QDG_CODMAN) + " - " + QDO08->QDC_DESC
   Endif
            
   _nlin := _nlin + 2 // Avanca a linha de impressao   
     
   _cCodMan := QDO08->QDG_CODMAN
   
   While !QDO08->(EOF()) .and. QDO08->QDG_CODMAN=_cCodMan

         If _nlin > 55 // Salto de Página. Neste caso o formulario tem 55 linhas...
            Cabec(_cTitulo,_ccabec1,_ccabec2,_cNomeProg,_cTamanho,_nTipo)
            _nlin := 08
            @_nlin,_apos[1] PSAY "Pasta: " + alltrim(QDO08->QDG_CODMAN) + " - " + QDO08->QDC_DESC
            _nlin := _nlin + 2 
         endif
*--------------------------------------------------------*
* Alterado por Cristiane em 28/04/10 QDH_DTIMPL para QDH_DTCAD  *
*--------------------------------------------------------*
       
         IF MV_PAR09=2 // Layout conforme a ordem - ordenacao por titulo
            @_nlin,_apos[1] PSAY SUBSTR(QDO08->QDH_TITULO,1,60)
            @_nlin,_apos[2] PSAY QDO08->QDG_DOCTO
            @_nlin,_apos[3] PSAY QDO08->QDG_RV
            @_nlin,_apos[4] PSAY QDO08->QDH_DTIMPL
         else         
            @_nlin,_apos[1] PSAY QDO08->QDG_DOCTO
            @_nlin,_apos[2] PSAY QDO08->QDG_RV
            @_nlin,_apos[3] PSAY SUBSTR(QDO08->QDH_TITULO,1,60)
            @_nlin,_apos[4] PSAY QDO08->QDH_DTIMPL //QDH_DTCAD
         endif
*--------------------------------------------------------*         
         
         _nlin := _nlin + 1 // Avanca a linha de impressao   

         if MV_PAR07=1
            aadd(_aDados,{QDO08->QDG_CODMAN,;
                     QDO08->QDC_DESC,;
                     QDO08->QDG_DOCTO,;
                     QDO08->QDG_RV,;
                     ALLTRIM(QDO08->QDH_TITULO),;
                     QDO08->QDH_DTIMPL})
         endif

         QDO08->(dbskip())   
   End     
      
End

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Finaliza a execucao do relatorio...                                 ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
QDO08->(DBCLOSEAREA())

SET DEVICE TO SCREEN

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Se impressao em disco, chama o gerenciador de impressao...          ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If aReturn[5]==1
   dbCommitAll()
   SET PRINTER TO
   OurSpool(_wnrel)
Endif

MS_FLUSH()

If len(_aDados) > 0
	Processa( { || ProcExQ(_aDados,_ccabec,1) } )
Endif


Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±ÍÍ±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³MQueryQDG ºAutor  ³Luiz Cesar          º Data ³  07/07/09     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Monta query do Arquivo QDG/QDH - Documentos qualidade        º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³Generico                                                      º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function MQueryQDG()
*--------------------------------------------------------*
* Alterado por Cristiane em 24/05/11 -   QDC_STATUS='1'         *
*--------------------------------------------------------*


Local _cQuery := " "

If SELECT("QDO08") <> 0
	QDO08->(dbCloseArea())
EndIf

_cQuery := " SELECT QDG_CODMAN,QDG_DOCTO,QDG_RV,QDH_TITULO,QDH_DTIMPL,QDC_DESC"
_cQuery += "   FROM "   +RETSQLNAME('QDG')+" DG, "+RETSQLNAME('QDH')+" DH ,"+RETSQLNAME('QDC')+" DC "
_cQuery += " WHERE QDG_FILIAL='"+xFilial("QDG")+"'" 
_cQuery += "   AND QDG_TIPO='P' " 
//--------------------------------------------------------------------------------------
// Alterado por Adriano Guedes em 27/01/2014 tratar pastas que nao receberam o arquivo 
// Chamado 288001 
//_cQuery += "   AND QDG_RECEB<>'N' "  
//--------------------------------------------------------------------------------------
_cQuery += "   AND QDG_CODMAN BETWEEN '"+MV_PAR01+"' AND '"+MV_PAR02+"'" 
_cQuery += "   AND QDG_DEPTO  BETWEEN '"+MV_PAR10+"' AND '"+MV_PAR11+"'"
_cQuery += "   AND QDG_DOCTO  BETWEEN '"+MV_PAR03+"' AND '"+MV_PAR04+"'" 
_cQuery += "   AND DG.D_E_L_E_T_<>'*' "
_cQuery += "   AND QDG_FILIAL = QDH_FILIAL "
_cQuery += "   AND QDG_DOCTO  = QDH_DOCTO "
_cQuery += "   AND QDG_RV = QDH_RV "
_cQuery += "   AND QDG_SIT <> 'I' "
_cQuery += "   AND DH.D_E_L_E_T_<>'*' "
_cQuery += "   AND QDC_FILIAL = QDG_FILIAL "
_cQuery += "   AND QDC_CODMAN = QDG_CODMAN "
_cQuery += "   AND QDH_STATUS IN "+formatin(mv_par05,"",3)+ " "  
_cQuery += "   AND QDC_STATUS='1' "
If mv_par06	= 1   // Vigente
	_cQuery += " AND QDH_CANCEL<>'S' AND QDH_OBSOL<>'S' AND QDH_STATUS = 'L' "
Elseif mv_par06 = 2   // Obsoleto
	_cQuery += " AND QDH_CANCEL <> 'S'  AND QDH_OBSOL = 'S' "	
Elseif mv_par06 = 3   // Cancelado
	_cQuery += " AND QDH_CANCEL = 'S'"
ElseIf mv_par06 = 4   // Todas Revisoes
	_cQuery += " AND QDH_CANCEL <> 'S' "
EndIf
_cQuery += "   AND DC.D_E_L_E_T_<>'*' "

if MV_PAR09=2 
//---------------------------------------------------------------------------------------
// Alterado por Adriano Guedes em 27/01/2014 tratar duplicidade nas informaçoes
// Efetuei o agrupamento das informaçoes na Query 
// Chamado 288001
     _cQuery += "   GROUP BY QDG_CODMAN,QDH_TITULO,QDG_DOCTO,QDG_RV,QDH_DTIMPL,QDC_DESC "
     
     //-------------------------------------------------------------------------
     //RICARDO LIMA - 24/07/14 - INCLUIDO ORDENACAO NA CONSULTA AO BANCO DE DADOS
     _cQuery += "   ORDER BY QDC_DESC, QDH_TITULO "
     //--------------------------------------------------------------------------
     
else
     _cQuery += "   GROUP BY QDG_CODMAN,QDG_DOCTO,QDG_RV,QDH_TITULO,QDH_DTIMPL,QDC_DESC "
//---------------------------------------------------------------------------------------
     //-------------------------------------------------------------------------
     //RICARDO LIMA - 24/07/14 - INCLUIDO ORDENACAO NA CONSULTA AO BANCO DE DADOS
     _cQuery += "   ORDER BY QDC_DESC, QDG_DOCTO "
     //--------------------------------------------------------------------------
     
endif
memowrite("ALUQDO08.SQL",_cQuery)

_cQuery := ChangeQuery(_cQuery)
DbUseArea(.T., "TOPCONN", TCGENQRY(,,_cQuery), "QDO08", .F.)                  

TcSetField("QDO08", "QDH_DTIMPL", "D", 8, 0)
*--------------------------------------------------------*
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³    Verperg³ Autor ³ Luiz Cesar           ³ Data ³ 06-07-2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Criacao de Pergunta do relatorio                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso                                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

*
 Static Function VerPerg()

// cGrupo,cOrdem,cPergunt,cPerSpa,cPerEng,cVar,cTipo ,nTamanho,nDecimal,nPresel,cGSC,cValid,cF3, cGrpSxg,cPyme,;
// cVar01,cDef01,cDefSpa1,cDefEng1,cCnt01,cDef02,cDefSpa2,cDefEng2,cDef03,cDefSpa3,cDefEng3,cDef04,cDefSpa4,cDefEng4, cDef05,cDefSpa5,cDefEng5
PutSX1(_cperg,"01","Pasta    de       ?","","","mv_ch1","C",15,0,0,"G","",""	,"QDC",,"mv_par01","","","","","","","","","","","","","","","","",{"",""})
PutSX1(_cperg,"02","Pasta    ate      ?","","","mv_ch2","C",15,0,0,"G","",""	,"QDC",,"mv_par02","","","","","","","","","","","","","","","","",{"",""})
PutSX1(_cperg,"03","Codigo Doc. de    ?","","","mv_ch3","C",16,0,0,"G","",""	,"",,"mv_par03","","","","","","","","","","","","","","","","",{"",""})
PutSX1(_cperg,"04","Codigo Doc. ate   ?","","","mv_ch4","C",16,0,0,"G","",""	,"",,"mv_par04","","","","","","","","","","","","","","","","",{"",""})
PutSX1(_cperg,"05","Situacao Documento?","","","mv_ch5","C",30,0,0,"G","fselecpar",""	,"",,"mv_par05","","","","","","","","","","","","","","","","",{"",""})
PutSx1(_cPerg,"06","Impr. Documento    ?","","","mv_ch6","N",01,0,0,"C","","   ","","","mv_par06","Vigente","","","","Obsoleto","","","","Cancelado","","","","Todas Revisoes","","","",{"",""},{},{})
PutSx1(_cPerg,"07","Gera planilha Excel?","","","mv_ch7","N",01,0,0,"C","","   ","","","mv_par07","Sim","","","","Nao","","","","","","","","","","","",{"",""},{},{})
PutSX1(_cperg,"08","Nome Arquivo Excel?","","","mv_ch8","C",20,0,0,"G","",""	,"",,"mv_par08","","","","","","","","","","","","","","","","",{"",""})
PutSx1(_cPerg,"09","Ordenacao          ?","","","mv_ch9","N",01,0,0,"C","","   ","","","mv_par09","Codigo","","","","Titulo","","","","","","","","","","","",{"",""},{},{})
//Adriano Guedes chamado 297018 --------------------------------------
PutSX1(_cperg,"10","Codigo DEPTO. de   ?","","","mv_cha","C",16,0,0,"G","",""	,"",,"mv_par10","","","","","","","","","","","","","","","","",{"",""})
PutSX1(_cperg,"11","Codigo DEPTO. ate  ?","","","mv_chb","C",16,0,0,"G","",""	,"",,"mv_par11","","","","","","","","","","","","","","","","",{"",""})
//---------------------------------------------------------------------
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³    ProcExQ³ Autor ³ Luiz Cesar           ³ Data ³ 06-07-2007 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Processa a exportacao da planilha de trabalho para o Excel.   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso                                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ProcExQ(_aCont,_cCabec,_nOpcao)
LOCAL _cDirDocs   := MsDocPath()

Local _cArquivo := alltrim(MV_PAR08)
Local _cPath		:= AllTrim(GetTempPath())

Local _cFileName := Alltrim(MV_PAR08)
Local _cDirPad	 := ""

Local _oExcelApp
Local _nHandle
Local _cCrLf 	:= Chr(13) + Chr(10)
Local _nX
Local _aCont
Local _nCabec

ProcRegua(Len(_aDados)+2)

_cArquivo := cGetFile(_cDirPad, "Selecione o diretório para salvar o arquivo EXCEL...",,,,GETF_RETDIRECTORY+GETF_LOCALHARD+GETF_LOCALFLOPPY+GETF_NETWORKDRIVE)

_cArquivo += _cFileName

_nHandle := MsfCreate(_cArquivo+".CSV",0)

If _nHandle > 0
	
	// Grava o cabecalho do arquivo
	IncProc("Aguarde! Gerando arquivo de integração com Excel...") //

    fWrite(_nHandle,_cCabec)
	fWrite(_nHandle, _cCrLf ) // Pula linha
	
	For _nX := 1 to Len(_aCont)
		IncProc("Aguarde! Gerando arquivo Excel ...") 

			fWrite(_nHandle, Transform(_aCont[_nX,1],"@!") + ";" )                           // QDG_CODMAN
			fWrite(_nHandle, Transform(_aCont[_nX,2],"@!") + ";" )                           // QDC_DESC
			fWrite(_nHandle, Transform(_aCont[_nX,3],"@!") + ";" )                           // QDG_DOCTO
			fWrite(_nHandle, Transform(_aCont[_nX,4],"@!") + ";" )                           // QDG_RV
			fWrite(_nHandle, Transform(_aCont[_nx,5],"@!") + ";" )                           // QDH_TITULO
			fWrite(_nHandle, Transform(_aCont[_nx,6],"@D") + ";" )                          //  QDH_DTIMPL 
			fWrite(_nHandle, _cCrLf ) // Pula linha

	Next
	
	IncProc("Aguarde! Gerando Arquivo Excel ...") //
	
	fClose(_nHandle)
	
	If ! ApOleClient( 'MsExcel' )
		MsgAlert('Falha ao Abrir Excel') //
		Return
	EndIf

    alert("Gerada Planilha em " + _cArquivo)
	
	_oExcelApp := MsExcel():New()
	_oExcelApp:WorkBooks:Open( _cArquivo+".CSV" ) // Abre uma planilha
	_oExcelApp:SetVisible(.T.)
Else
	MsgAlert( "Falha na criação do arquivo excel" ) //
Endif

Return
