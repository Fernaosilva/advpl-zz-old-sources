#include "apvt100.ch" 

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ CRWACD02 ³ Autor ³ Felipe Geraldo        ³ Data ³ 18/04/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Pesquisa etiquetas na rua digitada						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Estoque/Custos - Crown Tampas                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€ŽO INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luis Alberto   ³14/06/11³Projeto Controle Material Embalagem.          ³±±
±±³               ³        ³Chamado 213.421.                              ³±±
±±³               ³        ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/  
User Function CRWACD02

Local _cMenTop      := "Consulta Rua"
Local _cEti         := space(10)

Private _aEtiqueta  := {}

VTCLEAR
@ 0,0 VTSAY _cMenTop
@ 2,0 VTSAY 'Rua:'
@ 3,0 VTGET _cEti PICT "@!" VALID CRC130VldEt(@_cEti)
VTREAD                             

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³CRC130VldEt³ Autor ³ Felipe Geraldo        ³ Data ³ 18/04/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Realiza o filtro das etiquetas aptas na rua digitada		   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaACD                                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe      ³12.05.06³Mostra o total antes de listar as etquitas        ³±±
±±³Felipe      ³10.08.06³Gera string com 3 (tres) digitos                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function CRC130VldEt(_cEti)

Local _aTela
Local _nCont := 0

_aEtiqueta := CBRetEti(_cEti,"02")

If Empty(_aEtiqueta)
	VTBEEP(2)
	VTALERT("Endereco invalido.","AVISO",.T.,4000)	
    VtKeyboard(Chr(20))  // zera o get
	Return .f.
EndIf

_aTela:=VTSave()

VTMSG("Aguarde...",1)       

//_cQuery  := "SELECT CB0_CODETI,CB0_CODPRO "
_cQuery  := "SELECT CB0_CODETI,CB0_CODPRO,CB0_A_TPEM "  //Alberto - 14/06/11 - Projeto controle material de embalagem
_cQuery  += "FROM CB0"+SUBSTR(cnumemp,1,2)+"0 "
_cQuery  += "WHERE CB0_FILIAL = '"+xFilial("CB0")+" ' AND "
_cQuery  += "CB0_LOCALI = '"+ALLTRIM(_cEti)+"       ' AND "
_cQuery  += "CB0_TIPO   = '01'                        AND "
_cQuery  += "CB0_NFSAI  = ' '  AND D_E_L_E_T_ <> '*'      "
_cQuery  += "ORDER BY CB0_CODETI"
_cQuery  := ChangeQuery(_cQuery)

DBUseArea(.T., "TOPCONN", TCGENQRY(,,_cQuery), "TCQ", .F.)                  

DBSelectArea("TCQ")            
DBGotop()
If EOF()
	VTBEEP(2)
	VTALERT("Endereco vazio.","AVISO",.T.,4000)	
	VtKeyboard(Chr(20))  // zera o get
	DBSelectArea("TCQ") 
	Dbclosearea()     
	Return .f.
Endif   

_cNomeArq := ""
_aCampos  := {}                                    
AADD(_aCampos, { "ETIQUETA" , "C",10,0})
AADD(_aCampos, { "PRODUTO"  , "C",15,0})
AADD(_aCampos, { "EMBALAGEM"  , "C",2,0}) //Alberto - 14/06/11 - Projeto controle material de embalagem

_cNomeArq := CriaTrab(_aCampos)
MsCreate(_cNomeArq,_aCampos,"DBFCDXADS")
dbUseArea(.T.,"DBFCDXADS", _cNomeArq, "ETIQS" ,.F.,.F.)

DbSelectArea("ETIQS")
Reclock("ETIQS",.T.)
ETIQUETA  := SPACE(10)
PRODUTO   := SPACE(06)
EMBALAGEM := SPACE(02) //Alberto - 14/06/11 - Projeto controle material de embalagem
MsUnlock()

DBSelectArea("TCQ")
DBGotop()
DO WHILE !EOF()   
    Reclock("ETIQS",.T.)
    ETIQUETA  := TCQ->CB0_CODETI
    PRODUTO   := TCQ->CB0_CODPRO
    EMBALAGEM := TCQ->CB0_A_TPEM //Alberto - 14/06/11 - Projeto controle material de embalagem
	MsUnlock()

	_nCont := _nCont + 1

	DBSelectArea("TCQ")
	DBSkip()
ENDDO

DbSelectArea("ETIQS")
DbGoTop()
Reclock("ETIQS",.F.)
ETIQUETA  := "TOTAL"
PRODUTO   := strzero(_nCont,3)
MsUnlock()

_aTela := VTSave()
VTClear()
//_aFields := {"ETIQUETA","PRODUTO"}
_aFields := {"ETIQUETA","PRODUTO","EMBALAGEM"} //Alberto - 14/06/11 - Projeto controle material de embalagem
_aSize   := {10,20,30}
_aHeader := {"Etiqueta","Produto","Embalagem"}
ETIQS->(DBGOTOP())
_nRecno  := VTDBBrowse(0,0,7,19,"ETIQS",_aHeader,_aFields,_aSize)
vtRestore(,,,,_aTela)

DBSelectArea("TCQ") 
Dbclosearea()     
DBSelectArea("ETIQS") 
Use
Ferase(_cNomeArq+".DBF")         // Elimina arquivos de Trabalho
Ferase(_cNomeArq+".DTC")
Ferase(_cNomeArq+OrdBagExt())  

Return