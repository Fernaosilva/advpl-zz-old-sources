#include "rwmake.ch"
#include "Topconn.ch"
#include "fivewin.ch"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³ PETR11   ³ Autor ³ Nilza                 ³ Data ³ 29.01.99 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡„o ³ Monta browse inicial para Liberacao de divergencias Niv 2. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ Chamada padr„o para programas em RDMake.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ SigaCom                                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³         ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data   ³ BOPS ³  Motivo da Alteracao                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Katia Bugov ³18112005³      ³Melhorias Solicitadas no projeto tit man. ³±±
±±³Katia Bugov ³08052006³      ³Ajustes tela de filtro.                   ³±± 
±±³            ³        ³      ³                                          ³±±
±±³Marcos Cesar³16/07/08³      ³Compatibilizacao Plastico/Aluminio.       ³±±  
±±³Katia Bugov ³22/04/09³      ³Retirado o Filtro Titulos/NF.             ³±±
±±³Katia Bugov ³27/04/09³      ³Alterado o titulo de libera para baixa    ³±±
±±³J.Francisco ³04/05/10³      ³Alteracao para tratar nota de credito NCC ³±±
±±³            ³        ³      ³Tambem foi efetuado padronizacao do fonte ³±±
±±³Fernando    ³09/11/12³256699³Ajuste na descrição do nivel de aprovacao ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³24/07/13³275364³ PROJETO A009/13 SEA - Filtra as divergen-³±±
±±³            ³		³      ³ cias pelos grupos do aprovador 		  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Alex Borges ³02/09/14³301935³ PROJETO A025/13 SEA II - Considera a     ³±±
±±³            ³		³      ³ hierarquia qdo aprovar uma divergencia   ³±±
±±³            ³17/10/14³      ³ Problema no filtro do N2 por hierarquia  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Alex Borges ³14/01/15³313004³ Problema na aprovação N2 após atualização³±±
±±³            ³		³      ³ da build.                                ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Alex Borges ³22/01/15³311310³ Correcao de quando o usuario que esta    ³±±
±±³            ³		³      ³ acessando nao pertence a um grupo Aprov. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)³08/07/15³326129³PROJETO A002/15 RECUSA SOLUCAO DIVERGENCIA³±±
±±³            ³		³      ³ Adiciona botao para recusar solucao      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                    

User Function Petr11()                                                        
                                         
Local _lContAlc := GetNewPar("CE_CONTALC",.T.)

SetPrvt("cCADASTRO,aROTINA, _cAprov")
_cAprov := '"'

DbSelectArea("SZD")
DbGotop()

_cIndex	:= CriaTrab(nil,.f.)
_cChave	:= IndexKey()
_cGrupos := Iif(_lContAlc,U_RetGrupo(__cUserId),"")
_cFiltro := ''
//Felipe - 24/07/13 - Filtra as divergencias pelos grupos do aprovador 
If Empty(_cGrupos)
   	_cFiltro :=           " ZD_LIBERA  == 'S' .and. "
	_cFiltro := _cFiltro + " ZD_LIBFIN  <> 'S' .and. "
	_cFiltro := ' !Empty(ZD_SOLUCAO)  .and.  ZD_LIBERA == "S" .and. ZD_LIBFIN <> "S" .and. ZD_CRWCONF <> "S".and. ZD_FILIAL = "'+XFILIAL("SZD")+'"'   // Alex Borges - 22/01/15 - 311310 

Else
   	_cFiltro := " !Empty(ZD_SOLUCAO)  .and.  ZD_LIBERA == 'S' .and. ZD_LIBFIN <> 'S' .and. ZD_CRWCONF <> 'S' .and. ZD_FILIAL = '" + xFilial("SZD") + "' .AND. ( Empty(ZD_A_GAPR) .OR. ZD_A_GAPR $ '" +  _cGrupos + "') " 
EndIf

IndRegua("SZD",_cIndex,_cChave,,_cFiltro,"Selecionando Registros...")
DbGoTop()

cCadastro := ""
aRotina := { {"Pesquisa"	  ,"AxPesqui"        ,0, 1 } ,;
             {"Visualiza"	  ,"AxVisual"        ,0, 2 } ,;
             {"Baixa Nivel 2" ,"U_Petr11aa()"    ,0, 4 } ,;  // Alterado por Fernando Avelar 09/11/12 CH 256699
             {"Recusa Solucao","U_ALUCOM63()"    ,0, 4 } ,;  //Felipe - 08/07/15 - Adiciona botao para recusar solucao             
             {"Legenda"   	  ,"U_Legen_DIVCQ()" ,0, 5 }}

_aCores := { {" SZD->ZD_DIVERG='6'.and. SZD->ZD_TIPO<>'NCC' ", "BR_VERDE"},;
             {" SZD->ZD_DIVERG='6'.and. SZD->ZD_TIPO=='NCC' ", "BR_AMARELO"},;
		  	 {" SZD->ZD_DIVERG<>'6' ", "BR_AZUL"}}

mBrowse(6,1,22,75,"SZD",,,,,,_aCores)
RetIndex("SZD")
FErase(_cIndex+OrdBagExt())

Return 

User Function HPetr11()

lRet := .F.

cHierN1 := POSICIONE("SAK",2,XFILIAL("SAK")+SZD->ZD_A_CDUS1,"AK_A_HIERA")
cHierN2 := POSICIONE("SAK",2,XFILIAL("SAK")+__cUserID,"AK_A_HIERA")

//Para diretoria pode aprovar mesmo nivel
If cHierN2 = '2' .and. cHierN1 = '2'
	lRet := .F.
	Return lRet
EndIf

If cHierN2 <= cHierN1 
	lRet := .T.
	Return lRet
EndIf

Return lRet