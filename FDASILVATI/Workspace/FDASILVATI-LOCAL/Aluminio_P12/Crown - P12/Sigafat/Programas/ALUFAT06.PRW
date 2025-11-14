#include "rwmake.ch"

User Function Alufat06()

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ ALUFAT06 ³ Autor ³ Luiz Cesar Silva      ³ Data ³ 24.09.07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta browse inicial para Manutencao de Placas.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaFAT                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ Motivo da Alteracao                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar  ³07/11/07³Considera nome fornecedor para notas tipo D ou B ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
 
Local _cQuery
Local _aCampos
Local _aCpoBrw
Local _aStru
Local _cperiodo:=GetMV("CE_DTPLACA")

Local _cEol := CHR(13)+CHR(10)

Private CCADASTRO,AROTINA


_cQuery :="SELECT F2_DOC,F2_SERIE,F2_TIPO,F2_CLIENTE,F2_LOJA," + _cEol
/* 
  Luiz Cesar - 07/11/2007 - Montada estrutura CASE WHEN para buscar nome do Cliente ou Fornecedor de acordo com o tipo da Nota
                          - Nos tipos D ou B a descricao deve ser do fornecedor 
*/
_cQuery +="      (CASE WHEN F2_TIPO IN('D','B') THEN A2_NOME WHEN F2_TIPO NOT IN('D','B') THEN A1_NOME END) NOME," + _cEol

_cQuery +="       F2_EMISSAO,F2_A_PLACA" + _cEol
_cQuery +="  FROM "+RetSqlName("SF2") +" F2," +RetSqlName("SA1")+" A1," +RetSqlName("SA2")+" A2 "+ _cEol
_cQuery +=" WHERE F2.F2_FILIAL='"+xFilial("SF2")+"'" + _cEol
_cQuery +="   AND F2.F2_EMISSAO > '"+_cperiodo+"'" + _cEol
_cQuery +="   AND F2.F2_A_PLACA=' '" + _cEol
_cQuery +="   AND F2.D_E_L_E_T_<>'*'" + _cEol
_cQuery +="   AND A1.A1_FILIAL=F2.F2_FILIAL" + _cEol
_cQuery +="   AND A1.A1_COD=F2.F2_CLIENTE" + _cEol
_cQuery +="   AND A1.A1_LOJA=F2.F2_LOJA" + _cEol
_cQuery +="   AND A1.D_E_L_E_T_<>'*'" + _cEol
_cQuery +="   AND A2.A2_FILIAL=F2.F2_FILIAL" + _cEol
_cQuery +="   AND A2.A2_COD=F2.F2_CLIENTE" + _cEol
_cQuery +="   AND A2.A2_LOJA=F2.F2_LOJA" + _cEol
_cQuery +="   AND A2.D_E_L_E_T_<>'*'" + _cEol

_aCampos := {"F2_DOC","F2_SERIE","F2_TIPO","F2_CLIENTE","F2_LOJA","NOME","F2_EMISSAO","F2_A_PLACA"} // Array com Campos a serem verificados no SX3
_aCpoBrw := {} // array contendo a formatação dos campos que serão vistos no mbrowse
_aStru   := {} // array contendo os campos que serão criados no arquivo de trabalho

For i:=1 to Len(_aCampos)
    SX3->(dbsetorder(2))
    _cCampo := if(_acampos[i]="NOME","A1_NOME",_aCampos[i]) // artificio para buscar estrutura do campo no SX3
    IF SX3->(dbseek(_cCampo))       
       if _cCampo="A1_NOME"  
          aadd(_aCpoBrw,{"Nome","NOME",SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_PICTURE})
          aadd(_aStru,{"NOME",SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
       else
          aadd(_aCpoBrw,{SX3->X3_TITULO,SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL,SX3->X3_PICTURE})
          aadd(_aStru,{SX3->X3_CAMPO,SX3->X3_TIPO,SX3->X3_TAMANHO,SX3->X3_DECIMAL})
       endif
    endif   
Next

If ( Select ( "TRPLACA" ) <> 0 )
     dbSelectArea ("TRPLACA")
   	 dbCloseArea ()
Endif
                                            
_cArqTrab := CriaTrab(_aStru,.T.) // Nome do arquivo temporario
dbUseArea(.T.,__LocalDriver,_cArqTrab,"TRPLACA",.T.,.F.)

 Processa({||SqlToTrb(_cQuery, _aStru, "TRPLACA")}) // Cria arquivo temporario

_cArqind := CriaTrab(,.F.)

IndRegua ("TRPLACA",_cArqind,"F2_DOC+F2_SERIE",,,"Selecionando Registros...")  // Montagem de indice para pesquisa

dbsetorder(1)
dbgotop()

cCadastro := ""
aRotina := { {"Pesquisa"     ,   "U_AFAT06A", 0, 1 },;
              {"Grava Placa" ,   "U_AFAT06B", 0, 2 }}
mBrowse(8,03,16,75,"TRPLACA",_aCpoBrw)

dbSelectArea ("TRPLACA")
dbCloseArea ()

Return                                    

User Function AFAT06A()
Private cChave := Space(09)
@ 150,10 to 250,250 DIALOG JanelaPQ TITLE "Pesquisa Nota Fiscal"
@ 012,010 SAY "Digite Nota + Serie: " 
@ 012,070 Get cChave Size 30,10
@ 032,050 BMPBUTTON TYPE 1 ACTION Run_Pesq()
ACTIVATE DIALOG JanelaPQ CENTERED
return

Static Function Run_Pesq()
DbSelectArea("TRPLACA")
DbSeek(cChave,.t.)
Close(JanelaPQ)
Return
           
User Function AFAT06B()

Local _cMascara,cLocal

SF2->(dbsetorder(1))
SF2->(dbseek(xFilial("SF2")+TRPLACA->F2_DOC+TRPLACA->F2_SERIE))

IF SF2->F2_TIPO $ 'DB'
   SA2->(dbsetorder(1))
   SA2->(dbseek(xFilial("SA2")+SF2->F2_CLIENTE+SF2->F2_LOJA))
   _cMascara := "Fornecedor  : "
   _cNome := Subs(SA2->A2_NOME,1,30)
else
   SA1->(dbsetorder(1))
   SA1->(dbseek(xFilial("SA1")+SF2->F2_CLIENTE+SF2->F2_LOJA))
   _cMascara := "Cliente     : "                                                        
   _cNome := Subs(SA1->A1_NOME,1,30)
endif   

Private _cPlaca := SF2->F2_A_PLACA

@ 150,10 to 350,450 DIALOG JanelaNF TITLE "Manutencao da Placa"
@ 012,010 Say "Nota Fiscal: "   + SF2->F2_DOC + " " + SF2->F2_SERIE
@ 022,010 Say "Emissao  : "     + DtoC(SF2->F2_EMISSAO)
@ 032,010 Say _cMascara  + SF2->F2_CLIENTE + "/" + SF2->F2_LOJA + "-" + _cNome 
@ 042,010 Say "Placa       : "
@ 042,040 GET _cPlaca Picture "@N NNN-NNNN" Valid Eval({|| _cPlaca:=upper(_cPlaca),.t.})

DEFINE SBUTTON oBut2 FROM 70,145 TYPE 1 ENABLE OF JanelaNF PIXEL ACTION(GrvPlaca(), JanelaNF:End())
DEFINE SBUTTON oBut3 FROM 70,185 TYPE 2 ENABLE OF JanelaNF PIXEL ACTION(JanelaNF:End())

ACTIVATE DIALOG JanelaNF CENTERED

Return (.t.)

Static Function GrvPlaca()

if Alltrim(_cPlaca)<>''
	if MsgYesNo("Confirma a Gravacao da Placa?", "Confirmacao")

	  if Reclock("SF2",.f.)
   	     SF2->F2_A_PLACA := UPPER(_cPlaca)
   		 MsUnlock()
	  Endif

	  if  Reclock("TRPLACA",.f.)
   	      TRPLACA->(dbdelete())
   		  MsUnlock()
	  Endif
   endif		
Endif

Return(.t.)