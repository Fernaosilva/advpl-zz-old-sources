#INCLUDE "PROTHEUS.CH"
#INCLUDE "DBTREE.CH"
#include "MSGRAPHI.CH"
#include "SIGAWIN.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "RWMAKE.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#INCLUDE "TBICONN.CH"

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ALUFAT67  ³ Autor ³ Luiz Cesar                 ³ Data ³ 22/07/10 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Programa de Exclusao de Notas Fiscais                           ³±±
±±³          ³ Operador Logistico                                              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ ALUFAT67()                                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Crown                                                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA ³23/02/2011³ Correcao para excluir PB5 na exclusao da nota     ³±±
±±³             ³          ³ Chamado: 213703                                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luis Alberto ³18/03/2011³ Alteracao do tamanho da tela.                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luis Alberto ³18/03/2011³ Antes de excluir a nota,verificar    o status     ³±±
±±³             ³          ³ da etiqueta na tabela PB5. Se for diferente de    ³±±
±±³             ³          ³ "T" ,nao permite a exclusao.                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luis Alberto ³21/03/2011³ Alteracao do momento da atualizacao da tabela PAH ³±±
±±³             ³          ³ e PB5. Efetuar atualizacao somente se nao ocorreu ³±±
±±³             ³          ³ erro na exclusao da nota.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Cristiane    ³25/05/2011³ Tirei a exclusao do contas a Pagar                ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luis Alberto ³23/09/2011³ Correcao na chamada da funcao de exclusao, pois o ³±±
±±³             ³          ³ sistema estava deixando pendente um registro na   ³±±
±±³             ³          ³ tabela SDA.                                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luis Alberto ³23/09/2011³ Correcao na chamada da funcao de exclusao dos     ³±±
±±³             ³          ³ pedidos de venda, que estava excluindo apenas o   ³±±
±±³             ³          ³ pedido da embalagem e deixando em aberto o pedido ³±±
±±³             ³          ³ da lata.                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luis Alberto ³25/04/2013³ Chamado 264820-tramento para exclusao de nf       ³±±
±±³             ³          ³ gerada em emergencia.                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luis Alberto ³02/05/2013³ Chamado 264820-tramento para exclusao de nf       ³±±
±±³             ³          ³ gerada em contingencia                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luis Alberto ³02/10/2013³ Chamado 280605-Revisao da rotina de fat.emergencia³±±
±±³             ³          ³ e fat.em contingencia. Na exclusao de uma nota    ³±±
±±³             ³          ³ faturada em emergencia,verificar se ja houve o    ³±±
±±³             ³          ³ o retorno da nota da KMC. Nesse caso deve ser     ³±±
±±³             ³          ³ estornada a mov.interna da nota de retorno criada ³±±
±±³             ³          ³ para zerar o saldo do produto no fechamento do    ³±±
±±³             ³          ³ processo de emergencia.                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Ricardo Lima ³05/10/2015³ Chamado:332471- Declarado Variavel que gerava     ³±±
±±³             ³          ³ error.log na exclusao de nota para cliente        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges  ³03/08/2016³ Projeto A025/15. Chamado 350242. Qdo for operação ³±±
±±³             ³          ³ Triangular, excluir as duas notas fiscais.        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges  ³03/07/17  ³ Chamado 362811. Ajuste Layout de tela Protheus 12 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Edson Novaes |13/04/18  |Chamado 377878								       ³±±
±±³			    |		   |A025/17 Implementação PIA Carteira de Pedidos	   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function ALUFAT67()

Private _nOpca1	:= 0
Private _aOldArea :=GetArea()
Private nUsado	:= 0
Private aHeader	:= {}
Private aCols   := {}
Private _nItens:=0
Private _lInverte	:= .F.
Private _cMarca    := Getmark()
Private lMarca := .F.
Private aRotina := {{"","",0,1},{"","",0,2},{"","",0,3},{"","",0,4},{"","",0,5},{"","",0,6},{"","",0,7}}
Private aSize  	:= MsAdvSize(,.F.,400)
Private aObjects:= { { 50, 25, .T., .F. } , { 250, 900, .T., .T. }}
Private aInfo   := { aSize[ 1 ], aSize[ 2 ], aSize[ 3 ], aSize[ 4 ], 5, 5 }
Private aPosObj := MsObjSize( aInfo, aObjects, .T. )
Private _aButton := {}
Private _aCores := {{'PAH_A_OK = "  "', 'BR_AMARELO' }}

Private _cCodArm := space(8)

PRIVATE N  // Ricardo Lima - 05/10/2015

// Cria Arquivo de Trabalho
_cxCodArm := " "

cPerg := "ALUF67PERG"

VldPerg()

While .t.
	if !pergunte(cPerg,.T.)
		Return
	endif
	
	_ddatai   := MV_PAR01
	_ddataf   := MV_PAR02
	
	if alltrim(dtos(_ddataf))<>''
		exit
	else
		Alert("Favor Informar data para identificar movimentos")
	endif
	
end

define msDialog _oDlg title 'Exclusao Deposito Externo (PIA)' from 00,00 to 480,980 pixel

// Criacao da tabela de Trabalho para mostrar os processos gerados
lQuery := .T.

_aCampos2 := {}

_cQuery := " SELECT DISTINCT PAH_A_OK,PAH_A_PRFT,PAH_A_NFFT,PAH_A_SERF,PAH_A_DTFT,PAH_A_PROD,SUM(PAH_A_QTD) PAH_A_QTD "
_cQuery += "   FROM "+RETSQLNAME('PAH')
_cQuery += "  WHERE PAH_FILIAL='"+xFilial("PAH")+"' "
_cQuery += "    AND PAH_A_ST IN ('F','M','G') "    //Alberto - 02/05/13- considerar etiquetas geradas em emergencia e contingencia
_cQuery += "    AND PAH_A_DTFT BETWEEN '" + Dtos(_ddatai) + "' AND '" + Dtos(_ddataf) +"'"
_cQuery += "    AND  D_E_L_E_T_<>'*' "
_cQuery += " GROUP BY PAH_A_OK,PAH_A_PRFT,PAH_A_NFFT,PAH_A_SERF,PAH_A_DTFT,PAH_A_PROD "
_cQuery += "  ORDER BY PAH_A_OK,PAH_A_PRFT "
memowrite("TABEXPAH.SQL",_cQuery)

If ( Select ( "TRBEXPAH" ) <> 0 )
	dbSelectArea ("TRBEXPAH")
	dbCloseArea ()
Endif

_aStru := PAH->(dbstruct())
_cArqTrab := Criatrab(_aStru,.T.)

dbUseArea(.T.,__LocalDriver,_cArqTrab,"TRBEXPAH",.T.,.F.)
Processa({||SqlToTrb(_cQuery, _aStru, "TRBEXPAH")}) // Cria arquivo temporario

TRBEXPAH->(dbgotop())

_aCpo := {"PAH_A_OK","PAH_A_PRFT","PAH_A_NFFT","PAH_A_SERF","PAH_A_DTFT","PAH_A_PROD","PAH_A_QTD"}

For _ni:=1 to Len(_aCpo)
	SX3->(dbsetorder(2))
	IF SX3->(dbseek(_aCpo[_ni]))
		aadd(_aCampos2,{SX3->X3_CAMPO,,SX3->X3_TITULO,SX3->X3_PICTURE,""}) // Formatacao Browse
	endif
next

TRBEXPAH->(DbGotop())
_oMark:=MsSelect():New("TRBEXPAH","PAH_A_OK","",_aCampos2,_lInverte,@_cMarca,{034, 005, 240, 490},,,,,_aCores) //Alberto - 18/03/11 - Alteracao do tamanho da tela
_oMark:bMark:= {|| FECHMark(_cMarca)}
_oMark:oBrowse:bAllMark := {||RdMarkAll("TRBEXPAH", _oMark, _cMarca,"PAH_A_OK")}
_oMark:oBrowse:lhasMark = .T.
_oMark:oBrowse:lCanAllmark := .F.

_nOpca1    := 0

ACTIVATE MSDIALOG _oDlg ON INIT EnchoiceBar(_oDlg,{||iif(VldTela(),(_nOpca1:=1,_oDlg:End()),_oDlg:refresh())},{||(_nOpca1:=2, _oDlg:End())},,_aButton)

If _nOpca1 == 1 // Se confirmado o processamento
	Processa({|| ExclNF()},"Aguarde, Gerando dados!.")
Endif

If SELECT("TRBEXPAH")<>0
	TRBEXPAH->(dbclosearea())
EndIf
RestArea(_aOldArea)
Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ExclNF    ºAutor  ³Luiz Cesar          º Data ³  22/07/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exclui NF                                                  º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function ExclNF()

Begin Transaction

TRBEXPAH->(dbgotop())

While TRBEXPAH->(!eof())
	
	if !empty(TRBEXPAH->PAH_A_OK)
		
		_aPedido := eNFVDepf(TRBEXPAH->PAH_A_NFFT,TRBEXPAH->PAH_A_SERF)
		IF Len(_aPedido)>0
			//Alberto - 23/09/11- Correcao na exclusao do pedido de venda
			//Edson Novaes (MRC) 21/03/2018
			//	Chamado..: 377878
			//	Projeto..: A025/17 Implementação PIA Carteira de Pedido
			//	Descric..: Retirada função de exclusão de pedidos (pedido será reutilizado)
			//For _n := 1 to Len(_aPedido)
			//	_cPedido:=_aPedido[_n][1]
			//	ePVDepf(_cPedido)
			//Next
		Endif
		
	endif
	
	TRBEXPAH->(dbskip())
End

End Transaction

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Funcao    ³VldPerg    ³ Autor ³Luiz Cesar             ³ Data ³ 05/08/2010 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descricao ³Inclui Perguntas no SX1                                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³Nenhum                                                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³.T.                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³                                                               ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function VldPerg()

_sAlias := Alias()
dbSelectArea("SX1")
dbSetOrder(1)
cPerg := PADR(cPerg,10)
aRegs := {}
//
AADD(aRegs,{cPerg,"01","Data de"             ,"","","mv_ch1","D",08,0,0,"G","","mv_par01",""   ,"" ,"","","",""   ,"","","","","","","","","","","","","","","","","","","",""})
AADD(aRegs,{cPerg,"02","Data ate"            ,"","","mv_ch2","D",08,0,0,"G","","mv_par02",""   ,"" ,"","","",""   ,"","","","","","","","","","","","","","","","","","","",""})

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



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ALUFAT67  ºAutor  ³Microsiga           º Data ³  03/18/11   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


Static Function eNFVDepf(_cNota,_cSerie)


Local aRegSD2 := {}
Local aRegSE1 := {}
Local aRegSE2 := {}
Local aPedido  := {}
Local cQuery	:= ""
Local cAlias	:= GetNextAlias()

Private  _cDocTri := "" //Alex Borges - 03/08/2016 - Chamado 350242
Private  _cSerTri := ""//Alex Borges - 03/08/2016 - Chamado 350242

lMSErroAuto := .f.

dbSelectArea("SD2")
SD2->(dbSetOrder(3))
IF SD2->(DbSeek(xFilial("SD2")+subs(_cNota,1,9)+_cSERIE))
	While SD2->D2_DOC = subs(_cNota,1,9) .AND. SD2->D2_SERIE = _cSerie
		//Alberto - 23/09/11 - Verificar se o pedido jah foi incluido no array
		//				nPosAliq := Ascan(aAliqs,{|x| x[1]==TRB->ALIQ})
		//				If nPosAliq > 0
		_nPos := Ascan( aPedido, {|x| x[1]==SD2->D2_PEDIDO} )
		If _nPos =0
			AADD(aPedido,{SD2->D2_PEDIDO})
		Endif
		AADD(aRegSD2,Recno())
		SD2->(DbSkip())
		Loop
	End
Else
	Alert("Não existe nota relacionada! "+_cNota)
	return{}
ENDIF


dbSelectArea("SF2")
SF2->(dbSetOrder(1))
SF2->(DbSeek(xFilial("SF2")+subs(_cNota,1,9)+_cSerie))

//Alex Borges - 03/08/2016 - Chamado 350242
If !EMPTY(SF2->F2_A_DOCTRI)
   _cDocTri := SF2->F2_A_DOCTRI
   _cSerTri := SF2->F2_A_SERTRI 
Endif


// Alberto - 18/03/2011- Nao permitir a exclusao se a etiqueta *
//                       foi utiliza no on site (tabela PB5)   *

If found()
	dbSelectArea("PB5")
	dbSetOrder(2)
	dbSeek(xFilial("PB5")+SF2->F2_CLIENTE+SF2->F2_LOJA+SF2->F2_DOC+SF2->F2_SERIE)
	_cCliente:= SF2->F2_CLIENTE
	_cLoja := SF2->F2_LOJA
	_cEtiq:=" "
	While !Eof() .And. (PB5->PB5_CODONS+PB5->PB5_NFORI+PB5->PB5_SERORI) == (SF2->F2_CLIENTE+SF2->F2_LOJA+SF2->F2_DOC+SF2->F2_SERIE)
		If PB5->PB5_STATUS <>"T"
			_cEtiq += ALLTRIM(PB5->PB5_CODETI)+","
		Endif
		dbSkip()
	End
	If !empty(_cEtiq)
		Alert("Nota fiscal nao pode ser excluida pois as etiquetas "+_cEtiq + " não estão com o status em trânsito no on site! ")
		return{}
	Endif
	
	dbSelectArea("SF2")
	
	//Alberto - 23/09/2011 - Correcao na chamada na funcao, pois o sistema estava deixando um registro pendente na tabela SDA
	aRegSD2 := {}
	aRegSE1 := {}
	aRegSE2 := {}
	_lMostraCTB := .F. 	// Mostra Lancamento Contabil
	_lAglCTB    := .F. 	// Aglutina Lancamento Contabil
	_lContab    := .T. 	// Contabilizacao Online
	_lCarteira  := .T. 	// Retornar Pedido de Venda para Carteira
	// (Se indicar .F. a opcao seria apto a faturar, retornando registros no SC9 e SDC
	// e desta forma gerando empenho para o produto movimentado.
	
	
	If MACANDELF2("SF2",RECNO(),@aRegSD2,@aRegSE1,@aRegSE2)  //VALIDA A EXCLUSAO
		// Estorna o documento de saida
		//Alberto - 23/09/2011 - Correcao na chamada na funcao, pois o sistema estava deixando um registro pendente na tabela SDA
		SF2->(MaDelNFS(aRegSD2,aRegSE1,aRegSE2,_lMostraCTB,_lAglCTB,_lContab,_lCarteira))
		//	   MADELNFS(aRegSD2,aRegSE1,aRegSE2,.F.,.F.,.T.)         //EFETUA A EXCLUSAO
		
		If lMSErroAuto
			MostraErro()
			DisarmTransaction()
		Else
			//Alberto - 21/03/11 - Alteracao no momento da atualizacao da tabela PAH E PB5. Efetuar a atualizacao somente se nao ocorreu erro na exclusao da nota
			
			If ( Select ( "TRBX2" ) <> 0 )
				dbSelectArea ("TRBX2")
				dbCloseArea ()
			Endif
			
			_cQuery := " SELECT PAH_FILIAL,PAH_A_ETIQ "
			_cQuery += "   FROM " +RETSQLNAME('PAH')
			_cQuery += "  WHERE PAH_FILIAL='"+xfilial("PAH")+"'"
			_cQuery += "    AND PAH_A_PRFT='"+TRBEXPAH->PAH_A_PRFT+"'"
			_cQuery += "  AND D_E_L_E_T_<>'*' "
			
			DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBX2", .F., .F. )
			
			_nxQtd := 0
			_lEstorna:= .f.  //Alberto - 02/10/13 -Chamado 280605. Estorna mov. interna ref.nota de retorno da KMC
            _cOrigem := " "  //Alberto - 02/10/13 -Chamado 280605. Estorna mov. interna ref.nota de retorno da KMC
			TRBX2->(dbgotop())
			While !TRBX2->(eof())
				
				PAH->(dbsetorder(1))
				if PAH->(dbseek(TRBX2->PAH_FILIAL+TRBX2->PAH_A_ETIQ))
					if PAH->(Reclock("PAH",.F.))
						PAH->PAH_A_DTFT := ctod(' ')
						PAH->PAH_A_NFFT := space(len(PAH->PAH_A_NFFT))
						PAH->PAH_A_SERF := space(len(PAH->PAH_A_SERF))
						//Alberto - 25/04/13- chamado 264820- Tratamento para exclusao nf gerada em emergencia (status M), deve voltar ao status "E"
						If  PAH->PAH_A_ST ='F'
							If PAH->PAH_A_CONT='EME' .AND. !EMPTY(PAH->PAH_A_NFRT) //Alberto - 02/10/13 -Chamado 280605. Se a etiqueta foi faturada em emergencia 
																					//	e a nota a KMC jah efetuou a nota de retorno, estornar mov. interna ref.nota de retorno da KMC
								_lEstorna:= .t.
								_cOrigem := XFILIAL("SD3")+PAH->PAH_A_NFRT+SUBSTR(PAH->PAH_A_SRRT,1,1)+PAH->PAH_A_PRFT
							Endif
							PAH->PAH_A_ST   := "L"
						Elseif PAH->PAH_A_ST ='M'
							PAH->PAH_A_ST   := "E"
							PAH->PAH_A_PRFT := " "
							PAH->PAH_A_CONT := " "
						Elseif PAH->PAH_A_ST ='G'  //Alberto -02/05/13- Tratamento para etiqueta faturada em contingencia
							PAH->PAH_A_ST   := "C"
						Endif
						_nxQtd += PAH->PAH_A_QTD
						PAH->(msunlock())
					endif
					//Edson Novaes (MRC) 20/03/2018
					//	Chamado..: 377878
					//	Projeto..: A025/17 Implementação PIA Carteira de Pedido
					//	Descric..: Limpa informações nos detalhes das Ordens de Embarque
					cQuery := "SELECT ZZJ.R_E_C_N_O_ RECNOZZJ" + CRLF
					cQuery += "  FROM " + RetSQLName('ZZJ') + " ZZJ" + CRLF
					cQuery += " WHERE ZZJ.ZZJ_FILIAL  = '" + PAH->PAH_FILIAL + "'" + CRLF
					cQuery += "   AND ZZJ.ZZJ_A_PRPE  = '" + PAH->PAH_A_PROD + "'" + CRLF
					cQuery += "   AND ZZJ.ZZJ_LOCAL   = '" + PAH->PAH_A_ARM  + "'" + CRLF
					cQuery += "   AND ZZJ.ZZJ_PRFT    = '" + TRBEXPAH->PAH_A_PRFT + "'" + CRLF
					cQuery += "   AND ZZJ.ZZJ_A_NF    = '" + _cNota + "'" + CRLF
					cQuery += "   AND ZZJ.ZZJ_A_SER   = '" + _cSerie + "'" + CRLF
					cQuery += "   AND ZZJ.D_E_L_E_T_  = ' '" + CRLF
		
					memowrite("ALUFAT67LimpaZZJ.SQL",cQuery)
					cQuery  := ChangeQuery(cQuery)
					DbUseArea( .T., "TopConn", TCGenQry(,,cQuery), cAlias, .F., .F. )

					dbSelectArea("ZZJ")
					Do While !(cAlias)->(EOF())
						// limpa info dos itens da OE
						ZZJ->(dbGoTo( (cAlias)->RECNOZZJ ))
						if !ZZJ->(eof()) .and. ZZJ->( RecLock("ZZJ", .F.) )
							ZZJ->ZZJ_PRFT	:= CriaVar("ZZJ_PRFT",.F.)
							ZZJ->ZZJ_A_NF	:= CriaVar("ZZJ_A_NF",.F.)
							ZZJ->ZZJ_A_SER	:= CriaVar("ZZJ_A_SER",.F.)
							ZZJ->ZZJ_QUJE	:= 0
							MsUnLock()
						EndIf
						// volta status dos cabeçalho da OE (Liberando Ordem de Embarque para ser selecionada novamente)
						If ZZC->(dbSeek( xFilial("ZZC") + AllTrim( STR( ZZJ->ZZJ_A_OE ) ) )) .and. RecLock("ZZC", .F. )
							ZZC->ZZC_A_STCA := "0"
							ZZC->(MsUnLock())
						EndIf
						(cAlias)->(dbskip())
					EndDo
					(cAlias)->(dbCloseArea())
				EndIf
				TRBX2->(dbskip())
			End
			
			//Alberto - 25/04/13- chamado 264820- Excluir o movimento de entrada gerado no SD3 para gerar saldo para a nf de emergencia
			eMOVSD3(TRBEXPAH->PAH_A_PRFT,_nxQtd,TRBEXPAH->PAH_A_PROD)

			//Alberto - 02/10/13 -Chamado 280605. Estorna mov. interna ref.nota de retorno da KMC
			If _lEstorna
				//Alberto - 02/10/13- Excluir a movimentacao interna gerada quando da inclusao do xml para encerrar o processo de emergencia do PIA
				DbSelectArea("SD3")
				DBOrderNickName("D3ORIGEM")
				If DbSeek(xFilial("SD3") + _cOrigem)
					While !eof() .and. D3_FILIAL+D3_ORIGEM = XFILIAL("SD3")+_cOrigem
						
						If SD3->D3_ESTORNO = "S"
							dbskip()
							Loop
						Endif
						
						aVetor:= {{"D3_FILIAL"     ,SD3->(xFilial("SD3")),nil},;
						{"D3_DOC"        ,SD3->D3_DOC ,nil},;
						{"D3_COD"        ,SD3->D3_COD ,nil},;
						{"INDEX"         ,2   	    	,nil}}
						
						lMsErroAuto := .F.
						//				aVetor:={ {"D3_ORIGEM",_cOpD1,NIL}}
						MsgRun("Estorno mov.interna ",,{|| MSExecAuto({|x,y| Mata240(x,y)},aVetor,5) })
						Dbskip()
					Enddo
				Endif
			Endif
			
			//RICARDO LIMA - 23/02/2011                                 
			
			
			dbSelectArea("PB5")
			dbSetOrder(2)
			dbSeek(xFilial("PB5")+_cCliente+_cLoja+_cNota+_cSerie)
			
			While !Eof() .And. (PB5->PB5_CODONS+PB5->PB5_NFORI+PB5->PB5_SERORI) == (_cCliente+_cLoja+_cNota+_cSerie)
				RecLock("PB5",.F.)
				Dbdelete()
				MsUnLock()
				dbSkip()
				DbSelectArea("PB5")
			End
			
			
			
			//Alex Borges - 03/08/2016 - Chamado 350242
		    If !empty(_cDocTri)
				aRegSD2 := {}
				aRegSE1 := {}
				aRegSE2 := {}
				dbSelectArea("SF2")
				SF2->(dbSetOrder(1))
				If SF2->(dbSeek(xFilial("SF2")+_cDocTri+_cSerTri))
					If MaCanDelF2("SF2",SF2->(RecNo()),@aRegSD2,@aRegSE1,@aRegSE2)
						// Estorna o documento de saida
						SF2->(MaDelNFS(aRegSD2,aRegSE1,aRegSE2,_lMostraCTB,_lAglCTB,_lContab,_lCarteira))
						SF2->(dbSetOrder(1))
						IF SF2->(dbSeek(xFilial("SF2")+_cDocTri+_cSerTri))
							Alert("Erro no estorno da NF Triangular: "+cvaltochar(_cDocTri)+" da Serie "+cvaltochar(_cSerTri)+" verifique.")
							DisarmTransaction() //Alex Borges - 03/08/2016 - Chamado 350242
							return{}
						Endif
						SD2->(dbSetOrder(12))
						IF SD2->(dbSeek(xFilial("SD2")+_cDocTri+_cSerTri))
						   	Alert("Erro no estorno da NF Triangular: "+cvaltochar(_cDocTri)+" da Serie "+cvaltochar(_cSerTri)+" verifique.")
						   	DisarmTransaction() //Alex Borges - 03/08/2016 - Chamado 350242
						   	return{}
						EndIf
					ELSE
						Alert("Falha na exclusao da Nota")
						DisarmTransaction() //Alex Borges - 03/08/2016 - Chamado 350242
						return{}					
		    	    Endif
			    Endif
			Endif	
			
		EndIf
	Else
		Alert("Nota nao pode ser excluida","Aviso",.T.,4000)
		DisarmTransaction() //Alex Borges - 03/08/2016 - Chamado 350242
		return{}
	Endif
Endif

Return aPedido


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ePVDepf   ºAutor  ³Cesar               º Data ³  22/07/10   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/


Static Function ePVDepf(_cVem)

Local _aCabPV := {}
Local _aItePV := {}

Private lMsHelpAuto := .T.  // se .t. direciona as mensagens de help
Private lMsErroAuto := .F.  // necessario a criacao, pois sera
_Sai:="C5_KM"
DbSelectArea("SC5")
IF !DbSeek(xFilial("SC5")+_cVem)
	Alert("Não existe pedido relacionado! "+_cVem)
	Return
Endif
U_AcertaSC9(SC5->C5_NUM)
DbSelectArea("SX3")
DbSetOrder(1)
If Dbseek('SC5')
	Do While !Eof() .And. SX3->X3_ARQUIVO=='SC5'
		If X3USO(SX3->X3_USADO) .And. cNivel>=SX3->X3_NIVEL .AND. SX3->X3_VISUAL<>'V'  .And.!Alltrim(SX3->X3_CAMPO)$_Sai
			nY := aScan(_aCabPV,{|x| AllTrim(x[1])==Alltrim(SX3->X3_CAMPO)})
			If nY == 0
				aAdd(_aCabPV, {SX3->X3_CAMPO, &('SC5->'+ALLTRIM(SX3->X3_CAMPO)) , NIL})
			EndIf
		EndIf
		SX3->(dbSkip())
	End
Endif

_Sai:="C6_OPER"
DbSelectArea("SC6")
DbSetOrder(1)
DbSeek(xFilial("SC6")+SC5->C5_NUM)
While !Eof() .and. SC6->C6_NUM=SC5->C5_NUM
	//   If Reclock("SC6",.f.)
	SC6->C6_QTDEMP:=0
	//      DbUnlock()
	//   Endif
	
	DbSelectArea("SF4")
	DbSetOrder(1)
	DbSeeK(xFilial("SF4")+SC6->C6_TES)
	DbSelectArea("SB1")
	DbsetOrder(1)
	DbSeek(xFilial("SB1")+SC6->C6_PRODUTO)
	DbSelectArea("SX3")
	DbSetOrder(1)
	If Dbseek('SC6')
		Do While !Eof() .And. SX3->X3_ARQUIVO=='SC6'
			If X3USO(SX3->X3_USADO) .And. cNivel>=SX3->X3_NIVEL .AND. SX3->X3_CONTEXT<>'V' .And.!Alltrim(SX3->X3_CAMPO)$_Sai // Alex Borges - 03/07/17
				aAdd(_aItePV, {SX3->X3_CAMPO, &('SC6->'+ALLTRIM(SX3->X3_CAMPO)) , NIL})
			EndIf
			SX3->(dbSkip())
		End
	Endif
	DbSelectArea("SC6")
	DbSkip()
End
//MSExecAuto({|x,y,z| MATA410(x,y,z)},_aCabPV,_aItePV,5)
MATA410(_aCabPV,_aItePV,5)

If lMsErroAuto
	MostraErro()
	DisarmTransaction()
	Break
	_lReturn	:=	.f.
Else
	_lReturn	:=	.t.
EndIf
Return _lReturn

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³VldTela   ºAutor  ³Antonio Domingos    º Data ³  01/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Valida a tela toda na Transferencia de FECHueta            º±±
±±º          ³                                                            º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
static function VldTela()
local _lRet := .T.


If !(lMarca .or. _nItens>0)
	MsgStop("Não há itens marcados!!","ATENÇÃO!!!")
	_lRet:=.f.
EndIf
If _lRet
	If MsgYesNo("CONFIRMA ?","AVISO")
	ELSE
		_lRet:=.F.
	ENDIF
	
Endif
return(_lRet)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³FECHMark  ºAutor  ³Antonio Domingos    º Data ³  01/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Marca ou desmarca as FECHuetas de selecao                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
static Function FECHMark(_cMarca,_lInverte)


If IsMark("PAH_A_OK",_cMarca,_linverte)
	lMarca:=.T.
	_nItens++
Else
	_nItens--
Endif

_oMark:oBrowse:Refresh()

Return( .T. )



/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³eMOVSD3   ºAutor  ³Alberto             º Data ³  25/04/13   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exclui mov.interno no sd3                                  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
static Function eMOVSD3(_cProcesso,_nxQtd,_cCodPro)

If Localiza(_cCodPro)
	
	//Estorna o enderecamento do almoxarifado fechado:
	
	lMSErroAuto := .F.
//	SD3->(DbSetOrder(15))  //D3_FILIAL+D3_ORIGEM+D3_COD+D3_LOCAL+DTOS(D3_EMISSAO)
	SD3->(DBOrderNickName("D3ORIGEM"))  //D3_FILIAL+D3_ORIGEM+D3_COD+D3_LOCAL+DTOS(D3_EMISSAO)
	_cChaveOri := 'PIA'+_cProcesso
	If SD3->(DbSeek(xFilial("SD3")+_cChaveOri)) //.AND. (SD3->D3_ESTORNO <> "S")
       //Alberto - 02/10/13- Chamado 280605 - Desconsidera o movimento jah estornado
	   While !SD3->(eof()) .and. SD3->D3_FILIAL+SD3->D3_ORIGEM = XFILIAL("SD3")+_cChaveOri
	       If SD3->D3_ESTORNO = "S"
    	      SD3->(DBSKIP())
	          Loop
    	   Endif
		
			SDA->(DbSetOrder(2))
			If SDA->(DbSeek(xFilial("SDA")+SD3->D3_DOC))
				cItem := CRCITEM(.T.,_cCodPro,SD3->D3_LOCAL,SDA->DA_NUMSEQ)
				aCAB  := {	{"DA_PRODUTO",SD3->D3_COD  		, nil},;
				{"DA_LOCAL"  ,SD3->D3_LOCAL     , nil},;
				{"DA_NUMSEQ" ,SDA->DA_NUMSEQ    , nil},; //relacionado ao campo D1_NUMSEQ
				{"DA_DOC"    ,SD3->D3_DOC       , nil}} //Relacionado ao campo F1_DOC ou D1_DOC
			
				aITENS:={{	{"DB_ITEM"   ,cItem             , nil},;
				{"DB_LOCALIZ","0008"            , nil},;
				{"DB_QUANT"  ,_nxQtd            , nil},;
				{"DB_DATA"   ,dDataBase       	, nil},;
				{"DB_ESTORNO","S"       		, nil}}}
			
				nModuloOld  := nModulo
				nModulo     := 4
				lMSHelpAuto := .T.
				msExecAuto({|x,y,z|mata265(x,y,z)},aCab,aItens,4)// 4=estorno 3=distribuicao
				nModulo := nModuloOld
				lMSHelpAuto := .F.
				If lMsErroAuto
					cFileLog := ""
					cPath    := ""
				
					AutoGrLog("INICIANDO O LOG")
					AutoGrLog("---------------")
					AutoGrLog("DATABASE...........: "+Dtoc(dDataBase))
					AutoGrLog("DATA...............: "+Dtoc(MsDate()))
					AutoGrLog("HORA...............: "+Time())
					AutoGrLog("ENVIRONMENT........: "+GetEnvServer())
					AutoGrLog("PATCH..............: "+GetSrvProfString("Startpath",""))
					AutoGrLog("ROOT...............: "+GetSrvProfString("SourcePath",""))
					AutoGrLog("VERSÃO.............: "+GetVersao())
					AutoGrLog("MÓDULO.............: "+"SIGA"+cModulo)
					AutoGrLog("EMPRESA / FILIAL...: "+SM0->M0_CODIGO+"/"+SM0->M0_CODFIL)
					AutoGrLog("NOME EMPRESA.......: "+Capital(Trim(SM0->M0_NOME)))
					AutoGrLog("NOME FILIAL........: "+Capital(Trim(SM0->M0_FILIAL)))
					AutoGrLog("USUÁRIO............: "+cUsername)
					
					cFileLog := NomeAutoLog()
				
					If cFileLog <> ""
						MostraErro(cPath,cFileLog)
					Endif
					DisarmTransaction()
					Break
				EndIf
			Endif
            SD3->(DBSKIP())
    	Enddo 
	Endif
Endif

//Estorna a movimentacao de entrada do almoxarifado fechado:

_aVetor := {}
lMsErroAuto := .F.
SD3->(DBOrderNickName("D3ORIGEM"))  //D3_FILIAL+D3_ORIGEM+D3_COD+D3_LOCAL+DTOS(D3_EMISSAO)
	
_cChaveOri := 'PIA'+_cProcesso
If SD3->(DbSeek(xFilial("SD3")+_cChaveOri)) //.AND. (SD3->D3_ESTORNO <> "S")
   //Alberto - 02/10/13- Chamado 280605 - Desconsidera o movimento jah estornado
   While !SD3->(eof()) .and. SD3->D3_FILIAL+SD3->D3_ORIGEM = XFILIAL("SD3")+_cChaveOri
        If SD3->D3_ESTORNO = "S"
    	      SD3->(DBSKIP())
	          Loop
   	    Endif
		aVetor:={ 	{"D3_COD" 	, SD3->D3_COD  	, NIL},;
		{"D3_DOC"   , SD3->D3_DOC   , NIL},;
		{"INDEX"    , 2  			, NIL}}
		MSExecAuto({|x,y| Mata240(x,y)},aVetor,5)
		If lMsErroAuto
			cFileLog := ""
			cPath := ""
			
			AutoGrLog("INICIANDO O LOG")
			AutoGrLog("---------------")
			AutoGrLog("DATABASE...........: "+Dtoc(dDataBase))
			AutoGrLog("DATA...............: "+Dtoc(MsDate()))
			AutoGrLog("HORA...............: "+Time())
			AutoGrLog("ENVIRONMENT........: "+GetEnvServer())
			AutoGrLog("PATCH..............: "+GetSrvProfString("Startpath",""))
			AutoGrLog("ROOT...............: "+GetSrvProfString("SourcePath",""))
			AutoGrLog("VERSÃO.............: "+GetVersao())
			AutoGrLog("MÓDULO.............: "+"SIGA"+cModulo)
			AutoGrLog("EMPRESA / FILIAL...: "+SM0->M0_CODIGO+"/"+SM0->M0_CODFIL)
			AutoGrLog("NOME EMPRESA.......: "+Capital(Trim(SM0->M0_NOME)))
			AutoGrLog("NOME FILIAL........: "+Capital(Trim(SM0->M0_FILIAL)))
			AutoGrLog("USUÁRIO............: "+cUsername)
			
			cFileLog := NomeAutoLog()
		
			If cFileLog <> ""
				MostraErro(cPath,cFileLog)
			Endif
			DisarmTransaction()
	 		Break
		EndIf
		SD3->(DBSKIP())
		Loop
	Enddo
Endif

Return

//Funcao auxiliar para retorno do item:
Static Function CRCITEM(lEstorno,cProduto,cAlmox,cNumSeq)

Local cItem     := "0001"
Local cChavPesq := ""

lEstorno := If (lEstorno == nil,.F.,lEstorno)
cChavPesq := xFilial("SDB")+cProduto+cAlmox+cNumSeq

SDB->(dbSetOrder(1))
SDB->(dbSeek(cChavPesq))
While SDB->(!EOF() .and. cChavPesq == SDB->DB_FILIAL+SDB->DB_PRODUTO+SDB->DB_LOCAL+SDB->DB_NUMSEQ)
	If lEstorno .AND. Empty(SDB->DB_ESTORNO)
		cItem := SDB->DB_ITEM
		Exit
	EndIf
	cItem := StrZero(Val(SDB->DB_ITEM)+1,4)
	SDB->(dbSkip())
End

Return cItem