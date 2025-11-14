#include "SIGAWIN.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "RWMAKE.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "protheus.ch"
#include "topconn.ch"  
   
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ALUFAT24  ³AUTOR: ³Antonio Domingos       ³DATA: ³ 07/10/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Gera NF Venda e Remessa Automaticamente 				      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ Faturamento - Crown Embalagens                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar     ³14/06/08³ Correcao calculo de devolucao e sucata		  ³±±
±±³Luiz Cesar     ³30/06/08³ Checagem se gerou devolucao na tabela PBB    ³±±
±±³Marion	      ³22/07/08³ Acerto no SC9							      ³±±
±±³Luiz Cesar     ³03/02/09³ Correcao tratamento de serie			      ³±±
±±³Luiz Cesar     ³02/04/09³ Correcao especie da nota (NF eletronica)     ³±±
±±³			      ³		   ³ eliminar impressao automatica da Nota Fiscal ³±±
±±³Luiz Cesar     ³03/04/09³ Retirada dos parametros que estao no SX1     ³±±
±±³Luis Alberto   ³04/06/09³ Inclusao do campo C5_GERWMS na geracao do    ³±±
±±³			      ³		   ³ pedido									      ³±±
±±³Luiz Cesar     ³08/09/09³ Correcao Local Padrao					      ³±±
±±³Luis Alberto   ³14/10/09³ Considerar o campo PB5_ORIGEM na geracao da  ³±±
±±³			      ³		   ³ nota fiscal de venda para diferenciar as     ³±±
±±³			      ³		   ³ etiquetas originarias do deposito da Crown e ³±±
±±³			      ³		   ³ as etiquetas originarias de armazem externo. ³±±
±±³			      ³		   ³ O sistema passara a gerar dois itens na nota ³±±
±±³			      ³		   ³ com TES diferentes.Projeto on site Jaguariuna³±±
±±³Katia (JMJ)    ³24/02/10³ Retirada da funcao NxtSx5Nota() pois a Totvs ³±±
±±³			      ³		   ³ nao recomenda o uso da mesma, pois é 	      ³±±
±±³			      ³		   ³ utilizada na execauto.					      ³±±
±±³Luiz Cesar     ³29/03/10³ Projeto importacao de latas			      ³±±
±±³Allan Bonfim   ³04/02/11³ Tratamento para faturar ambas etiquetas com o³±±
±±³			      ³		   ³ PB5_ORIGEM interno e externo e com TES iguais³±±
±±³			      ³		   ³ Fatura apenas 01 item - Chamado 211120 	  ³±±
±±³Allan Bonfim   ³08/02/11³ Tratamento segunda unidade de medida -       ³±±
±±³			      ³		   ³ Chamado 212580						          ³±±
±±³Luis Alberto   ³24/03/11³ Considerar o campo PB5_ORIGEM com conteudo   ³±±
±±³			      ³		   ³ igual a "P", identificando as etiquetas com  ³±±
±±³			      ³		   ³ no projeto PIA.                              ³±±
±±³Luis Alberto   ³11/04/11³ Considerar o campo PB5_ORIGEM com conteudo   ³±±
±±³			      ³		   ³ igual a "P", para os produtos importados,    ³±±
±±³			      ³		   ³ identificando as etiquetas com origem no     ³±±
±±³			      ³		   ³ projeto PIA.                                 ³±±
±±³Luis Alberto   ³17/05/11³ Projeto SPED PIS COFINS. Utilizar TES        ³±±
±±³			      ³		   ³ diferentes para produtos com PIS/COFINS de   ³±±
±±³			      ³		   ³ pauta e produtos com PIS/COFINS por aliquota ³±±  
±±³ Cristiane     |25/07/11| Acertar a tabela de numeracao da nota fiscal ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)   ³20/09/11³ Atualiza a variavel ddatabase com a funcao   ³±±
±±³			      ³		   ³ date() para evitar o faturamento com data    ³±±
±±³			      ³		   ³ errada se o usuario estiver conectado desde  ³±±
±±³			      ³		   ³ o dia anterior								  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)   ³27/10/11³ Chamado 230982: Adiciona na mensagem para NF ³±±
±±³			      ³		   ³ o texto que esta na tabela de Preco		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Fabricio (MRC) ³03/11/11³ Chamado 231208: Tratamento Cond.Pag. virada  ³±±
±±³			      ³		   ³ do mês.                            		  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe (MRC)   ³18/11/11³ Chamado 229389: Na baixa do almoxarifado do  ³±±
±±³               ³        ³ deposito fechado passa a utilizar um TM valo-³±±
±±³               ³        ³ rizado com o mesmo custo da NF de retorno    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Fernando Avelar|27/06/12| Projeto de Migracao PROTHEUS 11              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±  
±±³Cristiane      ³27/11/12³Busca o tipo do frete na tabela PBS e nao mais³±±
±±³               ³        ³na tabela SZR (257637)                        ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±  
±±³Alex Borges    ³09/06/14³Validação p/ verificar se tem saldo disponivel³±±
±±³               ³        ³chamado 298390.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±  
±±³Alex Borges    ³18/06/14³Error correção do Error Log chamado 298390    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³01/10/14³ Projeto A010/14 - CHAMADO 306119 			  ³±±
±±³               ³        ³ Calcula o preco em reais utilizando a valor  ³±±
±±³               ³        ³ da PTAX D-1 conforme o cliente				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±  
±±³Alex Borges    ³05/11/14³Chamado 308848. Verifica se a etiqueta gerou  ³±±
±±³               ³        ³sucata, se gerou verifica se a sucata é de    ³±±
±±³               ³        ³outro processo. 						      ³±±
±±³               ³07/11/14³Melhorias na validação de consistencias das   ³±±
±±³               ³        ³informações.                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³03/12/14³Chamado 310816. Problema na comparação da     ³±±
±±³               ³        ³sucata de processos anteriores .              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luis Alberto   ³12/12/14³ Projeto A007/13 - CHAMADO 279402 	          ³±±
±±³               ³        ³ Alteracao do nome do campo NOT para NOTA para³±±
±±³               ³        ³ evitar conflito de criacao de indice no ctre ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³24/02/15³Chamado 314747. Gerar movimento de saída em   ³±±
±±³               ³        ³moeda 2.                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Felipe Geraldo ³06/03/15³ Projeto A005/15 - CHAMADO 316822: 			  ³±±
±±³		 	      ³        ³ Grava campo F1_HORA						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³03/09/15³ CHAMADO 330366: Melhorias na mensagem qdo    ³±±
±±³		 	      ³        ³ ocorre um erro.    						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³RICARDO LIMA   ³01/09/16³ Chamado: 354705, inclui a quantidade de      ³±±
±±³               ³        ³ pallet no pedido para ingressar na nota      ³±±
±±³               ³        ³ fiscal como unitizador que sera usado no GFE ³±±
±±³               ³        ³ para calculo de frete por pallet.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Luiz Cesar     ³10/03/17³ CHAMADO 361475: Atualizar tabela de preco no ³±±
±±³		 	      ³        ³ Cadastro de Clientes.       				  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Alex Borges    ³03/07/17³CHAMADO 362811, Ajuste de Layout Protheus 12  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

User function ALUFAT24()

Local _oDlg
Local _cQuery	    := ""
Local _nSaldo       := 0

Private _ccli,_clja := ""
Private  _lInverte	:= .F.
private _cArqTrb3   := CriaTrab(NIL,.F.)
private _cArqTrb2   := CriaTrab(NIL,.F.)
Private _cArqM      := CriaTrab(NIL,.F.)
Private _cArq       := CriaTrab(NIL,.F.)
Private _nOpca	    := 0
Private _nRecProd	:= 0
Private _aButton    := {}
Private nUsado	    := 0
Private _cMarca     := Getmark()
Private aHeader	    := {}
Private aCols
Private _nItens     :=0
Private _aSize  	:= MsAdvSize(,.F.,400)
Private _aObjects   := { { 50, 25, .T., .F. } , { 250, 900, .T., .T. }}
Private _aInfo      := { _aSize[ 1 ], _aSize[ 2 ], _aSize[ 3 ], _aSize[ 4 ], 5, 5 }
Private aPosObj     := MsObjSize( _aInfo, _aObjects, .T. )
Private _aCores     := {{'PB8_STATUS = "E"', 'BR_AMARELO'}}    //AGUARDANDO FATURAR - E=ESPERA
Private _aCampos	:= {{"PB8_OK"        ,"C",02,0 },;
				    {"PB8_STATUS"  ,"C",01,0 },;
				    {"PB8_NUMPRC"  ,"C",06,0 },;
				    {"PB8_CODLIN"  ,"C",06,0 },;
				    {"PB8_CODONS"  ,"C",08,0 },;
					{"PB8_CODPRO " ,"C",15,0 },;
					{"PB8_DESCRI"  ,"C",30,0 },;
					{"PB8_DTPREP"  ,"D",8,0 },;
					{"PB8_DTFATU"  ,"D",8,0 },;					
					{"PB8_HRPREP"  ,"C",10,0 },;
				    {"PB8_NUMPRE"  ,"C",06,0 },;
					{"PB8_QTDENV" ,"N",14,3 },;
					{"PB8_QTDSUC" ,"N",14,3 },;
					{"PB8_QTDCON" ,"N",14,3 }}

Private _aCampos2 := {{"PB8_OK",,"Ok",""},;
                    {"PB8_CODONS" ,,"Cod. OnSite","@X"} ,;					
					{"PB8_NUMPRE" ,,"Num.Proc.Fat.","@X"} ,;
					{"PB8_DTPREP" ,,"Data Fechto","@X"}    ,;
					{"PB8_HRPREP" ,,"Hora Fechto","@X"},;
					{"PB8_QTDCON" ,,"Qtd Consumida","@E 999999.999"}}

aadd(_aButton , {"BAR",{ || _fLegFech()}, "Legenda"} )

While .t.
  
  CrwFFil()
  define msDialog _oDlg title 'Faturamento' from 00,00 to 480,980 pixel
  _cChave  := "PB8_NUMPRE+PB8_CODLIN+PB8_CODPRO"
  dbcreate(_cArqTrb3,_aCampos)
  dbUseArea(.T.,,_cArqTrb3,"TFAT",.F.,.F.)
  IndRegua("TFAT",CriaTrab(NIL,.F.),_cChave,,,"Indexando Bancos")
  PB8->(dbgotop())
  Do while PB8->(!eof())
     DbSelectArea("TFAT")
     IF !DbSeek(PB8->PB8_NUMPRE)	
	    TFAT->(RecLock("TFAT",.T.))
	    TFAT->PB8_CODONS 	:= PB8->PB8_CODONS
	    TFAT->PB8_STATUS 	:= PB8->PB8_STATUS
	    TFAT->PB8_CODLIN 	:= PB8->PB8_CODLIN
	    TFAT->PB8_CODPRO 	:= PB8->PB8_CODPRO
	    TFAT->PB8_DESCRI	:= POSICIONE("SB1",1,xFilial("SB1")+PB8->PB8_CODPROD,"B1_DESC")
	    TFAT->PB8_DTFATU    := PB8->PB8_DTFATU
	    TFAT->PB8_QTDENV 	:= PB8->PB8_QTDENV
	    TFAT->PB8_QTDSUC	:= PB8->PB8_QTDSUC
	    TFAT->PB8_QTDCON 	:= PB8->PB8_QTDCON //PB8->PB8_QTDENV
	    TFAT->PB8_NUMPRC 	:= PB8->PB8_NUMPRC
	    TFAT->PB8_NUMPRE 	:= PB8->PB8_NUMPRE
	    TFAT->PB8_HRPREP 	:= PB8->PB8_HRPREP
	    TFAT->PB8_DTPREP 	:= PB8->PB8_DTPREP	
	    TFAT->(MsUnlock())
	 Endif
     DbSelectArea("PB8")
	 PB8->(dbskip())
  Enddo
  TFAT->(DbGotop())
  oMark:=MsSelect():New("TFAT","PB8_OK","",_aCampos2,_lInverte,@_cMarca,{035, 005, 240, 470},,,,,_aCores)
  oMark:bMark:= {|| FECHMark(_cMarca)}
  oMark:oBrowse:bAllMark := {||RdMarkAll("TFAT", oMark, _cMarca,"PB8_OK")}
  oMark:oBrowse:lhasMark = .T.
  oMark:oBrowse:lCanAllmark := .F.
  _nOpca    := 0
  ACTIVATE MSDIALOG _oDlg ON INIT EnchoiceBar(_oDlg,{||iif(VldTela(),(_nOpca:=1,_oDlg:End()),_oDlg:refresh())},{||(_nOpca:=2, _oDlg:End())},,_aButton)
  If _nOpca == 1 // Se confirmado o processamento
     If _nItens<>0
        Processa({|| _fCRWPROC()},"Aguarde, Gerando dados!.")
        _nItens:=0
     Endif
  EndIf
  If SELECT("TFAT")<>0
	 TFAT->(dbclosearea())
  EndIf
  If _nOpca == 2 // Saida
     Exit
  EndIf

End

dbSelectArea("PB8")
RetIndex("PB8")
dbSetOrder(1)
Ferase(_cArqTrb3+OrdBagExt())

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³_fCRWPROC ºAutor  ³Antonio Domingos    º Data ³  01/10/07   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Processamento da Rotina de Faturamento                     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Crown                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
Static Function _fCRWPROC()

//Felipe - 20/09/11 - Parametro que permite ou nao faturamento com data retroativa
Local _cCRWDFAT := GetMV("MV_CRWDFAT")

_aFatu:={{},{}}

//Felipe - 20/09/11 - Atualiza a variavel ddatabase para nao permitir faturamento com data incorreta
If _cCRWDFAT == "N"
	DDATABASE := Date()
Endif

U_fAltdBase(.t.)
u_ALUFAT11(.F.)      
DbselectArea("PB8")
RetIndex("PB8")
_xEndter:=Alltrim(MV_PAR08)
Private _cTabPre := ""
Private _cNumReq :=""
Private _cCondPg := ""
Private _cLocpad := ""
Private _cTransp :=""
Private _aCampos3:= {{"PBB_CODONS","C",08,0},;
                    {"PBB_CODETI","C",10,0},;
                    {"PBB_CODPRO","C",15,0},;
                    {"PBB_NFORI" ,"C",09,0},;
                    {"PBB_SERORI","C",03,0},;
                    {"PBB_NFFAT" ,"C",09,0},;
                    {"PBB_SERFAT","C",03,0},;
                    {"PBB_NFRET" ,"C",09,0},;
                    {"PBB_SERRET","C",03,0},;
                    {"PBB_NUMREQ","C",06,0},;
                    {"PBB_NUMPRE","C",06,0},;
                    {"PBB_TESFAT","C",03,0},;
                    {"PBB_TESRET","C",03,0},;
                    {"PBB_TESSUC","C",03,0},;
                    {"PBB_MENFAT","C",03,0},;
                    {"PBB_MENRET","C",03,0},;
                    {"PBB_MENSUC","C",03,0},;
                    {"PBB_IDENTB","C",06,0},;
                    {"PBB_DTORI" ,"D",08,0},;
                    {"PBB_DTFATU" ,"D",08,0},;
                    {"PBB_DTRET" ,"D",08,0},;
                    {"PBB_QTDORI","N",12,3},;
                    {"PBB_QTDCON","N",12,3},;
                    {"PBB_PRCVEN","N",14,5},;
                    {"PBB_ORIGEM","C",1,0},;  //Alberto - 14/10/09 - Projeto on site Jaguariuna.Considerar o campo PB5_ORIGEM 
                    {"PBB_QTDSUC","N",12,3}}

_fCriaT2()

_fCriaT3()

DbSelectArea("TFAT")
PROCREGUA(RECCOUNT())
DbGoTop()

While !TFAT->(EOF())


   If !Empty(TFAT->PB8_OK) .and.!TFAT2->(DbSeek(TFAT->PB8_NUMPRE))

      _cEol := CHR(13)+CHR(10)

      _cQuery:="SELECT "
      _cQuery:=_cQuery+" PB5.PB5_CODONS AS PBB_CODONS,PB5.PB5_CODETI AS PBB_CODETI, PB5.PB5_SALDO AS PBB_QTDSAL, " + _cEol
      _cQuery:=_cQuery+" PB5.PB5_CODPRO AS PBB_CODPRO,PB5.PB5_IDENTB AS PBB_IDENTB, PB5.PB5_QTDORI AS PBB_QTDORI, " + _cEol
      _cQuery:=_cQuery+" PB5.PB5_NFORI  AS PBB_NFORI, PB5.PB5_SERORI AS PBB_SERORI, " + _cEol
      _cQuery:=_cQuery+" PB5.PB5_DTORI  AS PBB_DTORI, PB8.PB8_NFFAT  AS PBB_NFFAT, " + _cEol
      _cQuery:=_cQuery+" PB8.PB8_SERFAT AS PBB_SERFAT,PB8.PB8_DTFATU  AS PBB_DTFATU, " + _cEol
      _cQuery:=_cQuery+" PB8.PB8_NFRET  AS PBB_NFRET, PB8.PB8_SERRET AS PBB_SERRET, " + _cEol
      _cQuery:=_cQuery+"  PB8.PB8_NUMPRC AS PBB_NUMPRC, " + _cEol
      _cQuery:=_cQuery+"  PB6.PB6_NUMREQ AS PBB_NUMREQ, " + _cEol
      _cQuery:=_cQuery+" PB8.PB8_NUMPRE AS PBB_NUMPRE,PB6.PB6_QUANT  AS PBB_QTDCON, " + _cEol
      _cQuery:=_cQuery+" PB5.PB5_QTDSUC AS PBB_QTDSUC,PB5.PB5_QTDREQ AS PBB_QTDREQ, " + _cEol
      
      // Alberto - 14/10/09                                       
      // Projeto on site Jaguariuna.Considerar o campo PB5_ORIGEM       
      _cQuery:=_cQuery+" PB5.PB5_ORIGEM AS PBB_ORIGEM " + _cEol
      
      _cQuery:=_cQuery+" FROM "+RetSQLName('PB5')+' PB5 INNER JOIN '+RetSQLName('PB8')+' PB8 ON ' + _cEol
      _cQuery:=_cQuery+" PB5.PB5_FILIAL  =  PB8.PB8_FILIAL AND " + _cEol
      _cQuery:=_cQuery+" PB5.PB5_CODONS  =  PB8.PB8_CODONS AND " + _cEol
      _cQuery:=_cQuery+" PB5.PB5_CODPRO  =  PB8.PB8_CODPRO AND " + _cEol
      _cQuery:=_cQuery+" PB8.PB8_NUMPRE = '"+TFAT->PB8_NUMPRE+"'  AND " + _cEol
      _cQuery:=_cQuery+" PB8.D_E_L_E_T_   <> '*' " + _cEol
      _cQuery:=_cQuery+" INNER JOIN "+RetSQLName('PB6')+" PB6 ON " + _cEol
      _cQuery:=_cQuery+" PB5.PB5_FILIAL  =  PB6.PB6_FILIAL AND " + _cEol
      _cQuery:=_cQuery+" PB6.PB6_CODONS  =  PB5.PB5_CODONS AND " + _cEol
      _cQuery:=_cQuery+" PB6.PB6_CODPRO  =  PB5.PB5_CODPRO AND " + _cEol
      _cQuery:=_cQuery+" PB6.PB6_CODETI  =  PB5.PB5_CODETI  " + _cEol
      _cQuery:=_cQuery+" WHERE  PB6.D_E_L_E_T_   <> '*' AND " + _cEol
      _cQuery:=_cQuery+" PB6.PB6_NUMPRC = PB8.PB8_NUMPRC AND " + _cEol
      _cQuery:=_cQuery+" PB6.PB6_TIPOMV = 'REQ' AND " + _cEol
      _cQuery:=_cQuery+" PB6.PB6_FLAGRE <> 'S' AND " + _cEol      
      _cQuery:=_cQuery+" RTRIM(PB6.PB6_DESTIN) = 'W'  AND " + _cEol
      _cQuery:=_cQuery+" PB5.D_E_L_E_T_  <> '*'  AND " + _cEol
      _cQuery:=_cQuery+" PB5.PB5_FILIAL  =  '"+xFilial("PB5")+"' " + _cEol
      _cQuery+= "ORDER BY PBB_CODPRO,PBB_NFORI" + _cEol
      _cQuery:= CHANGEQUERY(_cQuery)

      memowrite("ALUFAT24.SQL",_cQuery)

      If SELECT("TFAT3")<>0
	     TFAT3->(DbCloseArea())
      EndIf
      TcQuery _cQuery ALIAS TFAT3 NEW
      TcSetField("TFAT3","PBB_DTORI" ,"D",08,0)
      TcSetField("TFAT3","PBB_DTFATU" ,"D",08,0)
      TcSetField("TFAT3","PBB_QTDORI","N",12,3)
      TcSetField("TFAT3","PBB_QTDCON","N",12,3)
      TcSetField("TFAT3","PBB_QTDSUC","N",12,3)
      // CESAR
      TcSetField("TFAT3","PBB_NFORI" ,"C",09,0)
      TcSetField("TFAT3","PBB_NFFAT" ,"C",09,0)
      TcSetField("TFAT3","PBB_NFRET" ,"C",09,0)

      DbSelectArea("TFAT3")  
      DbGotop()
     
      While !TFAT3->(EOF())

         _cxCodPro := TFAT3->PBB_CODPRO
         _nxNfori  := TFAT3->PBB_NFORI
         _nxSerOri := TFAT3->PBB_NFORI
         _xQtdCon  := 0

         While !TFAT3->(EOF()) .AND. TFAT3->PBB_CODPRO=_cxCodpro 

            _nxNfori  := TFAT3->PBB_NFORI

            // Luiz Cesar - 03/02/2009 - Correcao tratamento da serie
            _cxSerOri := TFAT3->PBB_SERORI

            _xQtdCon := 0   
            
            While !TFAT3->(eof()) .and. TFAT3->PBB_NFORI=_nxNFORI .AND. TFAT3->PBB_SERORI=_cxSERORI   
         
               _xCODONS := TFAT3->PBB_CODONS
               _xCODPRO := TFAT3->PBB_CODPRO
               _xNFORI  := TFAT3->PBB_NFORI
               _xSERORI := TFAT3->PBB_SERORI
               _xNFFAT  := TFAT3->PBB_NFFAT
               _xSERFAT := TFAT3->PBB_SERFAT
               _xNFRET  := TFAT3->PBB_NFRET  
               _xSERRET := TFAT3->PBB_SERRET
               _xNUMREQ := TFAT3->PBB_NUMREQ
               _xNUMPRE := TFAT3->PBB_NUMPRE
               _xDTORI  := TFAT3->PBB_DTORI
               _xDTFATU := TFAT3->PBB_DTFATU
               _xIDENTB := TFAT3->PBB_IDENTB
			   
		       //* Alberto - 14/10/09                                       *
		       //* Projeto on site Jaguariuna.Considerar o campo PB5_ORIGEM *
		       
               _cOrigem := TFAT3->PBB_ORIGEM
		       
/*
   Luiz Cesar - 14/06/2008 - Correcao do calculo leitura da tabela PBB
*/

               PBB->(DbSetOrder(1))
               IF PBB->(dbseek(xFilial("PBB")+TFAT3->PBB_CODONS+TFAT3->PBB_CODETI+TFAT3->PBB_NUMPRC))

					_xQTDCON += TFAT3->PBB_QTDCON 

					// Alex Borges - 05/11/2014 - Chamado 308848 
					//Se a etiqueta ja foi utilizada para sucata ira verificar se foi utilizada para processo anterior
					nQtdSuc := 0
					If PBB->PBB_QTDSUC <> 0
						
						cNumPrcSuc := ""
						
						_cQuery  := " SELECT PB6_NUMPRC " 
					  	_cQuery  += "   FROM "+RetSQLName('PB6')+" "
						_cQuery  += "  WHERE PB6_FILIAL = '"+xFilial("PB6")+"' " 
						_cQuery  += "    AND PB6_CODETI = '"+PBB->PBB_CODETI+"' "
						_cQuery  += "    AND PB6_PRCSUC <> ' ' "
						_cQuery  += "    AND D_E_L_E_T_ <> '*' " 
						_cQuery  += " ORDER BY R_E_C_N_O_ DESC "
	                    
						_cQuery  := ChangeQuery(_cQuery)
						DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TEMP", .F., .F. )
						DbSelectArea("TEMP")
						Do While !Eof()
							cNumPrcSuc := TEMP->PB6_NUMPRC
							TEMP->(dbSkip())
						EndDo
	                    TEMP->(dbCloseArea())
	     				
	     				nQtdSuc := PBB->PBB_QTDSUC
	     				
	     				// Alex Borges 03/12/2014 - Chamado 310816
	     				If !Empty(cNumPrcSuc)
	     					// Se for da mesmo processo considera a sucata
		     				If TFAT3->PBB_NUMPRC <> cNumPrcSuc
								nQtdSuc := 0  	                
							EndIf
						EndIf
					EndIf
						
					//_xQTDCON -= (PBB->PBB_QTDDEV+PBB->PBB_QTDSUC) // Alex Borges - 05/11/2014 - Chamado 308848                    
					_xQTDCON -= (PBB->PBB_QTDDEV+nQtdSuc)

               ELSE
                  
				  	// Alex Borges - 17/11/2014 - Chamado 308848 
					//Se a etiqueta ja foi utilizada para sucata ira verificar se foi utilizada para processo anterior
					nQtdSuc := 0
					If TFAT3->PBB_QTDSUC <> 0
						
						cNumPrcSuc := ""
						
						_cQuery  := " SELECT PB6_NUMPRC " 
					  	_cQuery  += "   FROM "+RetSQLName('PB6')+" "
						_cQuery  += "  WHERE PB6_FILIAL = '"+xFilial("PB6")+"' " 
						_cQuery  += "    AND PB6_CODETI = '"+TFAT3->PBB_CODETI+"' "
						_cQuery  += "    AND PB6_PRCSUC <> ' ' "
						_cQuery  += "    AND D_E_L_E_T_ <> '*' " 
						_cQuery  += " ORDER BY R_E_C_N_O_ DESC "
						
						_cQuery  := ChangeQuery(_cQuery)
						DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TEMP", .F., .F. )
						DbSelectArea("TEMP")
						Do While !Eof()
							cNumPrcSuc := TEMP->PB6_NUMPRC
							TEMP->(dbSkip())
						EndDo
	                    TEMP->(dbCloseArea())
	     				
	     				nQtdSuc := TFAT3->PBB_QTDSUC
	     				
	     				// Alex Borges 03/12/2014 - Chamado 310816
	     				If !Empty(cNumPrcSuc)
		     				// Se for da mesmo processo considera a sucata
		     				If TFAT3->PBB_NUMPRC <> cNumPrcSuc
								nQtdSuc := 0  	                
							EndIf
						EndIf                        
						
						_xQTDCON += TFAT3->PBB_QTDCON - nQtdSuc - TFAT3->PBB_QTDSAL 
					Else
						_xQTDCON += TFAT3->PBB_QTDCON - TFAT3->PBB_QTDSAL 					
					EndIf
						                             
                  	//_xQTDCON += TFAT3->PBB_QTDCON - TFAT3->PBB_QTDREQ - TFAT3->PBB_QTDSAL 
               
               ENDIF   

         	
               TFAT3->(dbskip())

            End   
                                
            IF _XQTDCON<>0
           
               DbSelectArea("SA1")
               dbSetOrder(1)
               DbSeek(xFilial("SA1")+_xCODONS)
               If Empty(Substr(A1_A_FATUR,1,6)) .or. Empty(Substr(A1_A_FATUR,7,2))
           	      Alert("A Configuração do Cliente p/ Faturamento não esta correto!")
           	      U_fAltdBase(.f.)
           	      Return
               Endif

               DbSelectArea("SA1")
               DbSetOrder(1)
               DbSeek(xFilial("SA1")+SA1->A1_A_FATUR)
               If SELECT( "TRBNUM")<>0
      	   	      TRBNUM->(DbCloseArea())
               EndIf                                                   

               // Luiz Cesar - 29/03/2010 - Considerar SZS
               _cQueryN  := "SELECT MAX(ZR_CODTAB) ZR_CODTAB FROM " + RetSqlName("SZR") + " ZR, " + RetSqlName("SZS") + " ZS"
               _cQueryN  += " WHERE ZR_FILIAL = '" + xFilial("SZR") + "'"
               _cQueryN  += " AND   ZR.D_E_L_E_T_ <> '*' "
               _cQueryN  += " AND   ZR_CLIENTE = '" + SA1->A1_COD + "'"
               _cQueryN  += " AND   ZR_LOJACLI = '" + SA1->A1_LOJA + "'"
               _cQueryN  += " AND    SubStr(ZR_DATADE,1,6) = '" + Str(Year(dDatabase),4)+Strzero(Month(dDatabase),2)+ "'" 
               _cQueryN  += " AND   ZR_CODTAB = ZS_CODTAB "    
               _cQueryN  += " AND   ZS_CODPRO = '" +_XCODPRO + "'"
               _cQueryN  += " AND   ZS.D_E_L_E_T_ <> '*' "
               DbUseArea( .T., "TopConn", TCGenQry(,,_cQueryN), "TRBNUM", .F., .F. )
	           _cTabPre  :=       Alltrim(TRBNUM->ZR_CODTAB)

	           memowrite("TAMBEV.SQL",_cQueryN)
      
               If Empty(_cTabPre)
           	      Alert("Tabela de preco nao encontrada!!!")
           	      U_fAltdBase(.f.)
           	      Return
               Endif

               If !TabPrc(_cTabPre)
           	      return
               Endif
         
               _lPrc:=AtuPrc(_XCODPRO)
               If !_lPrc[1]
           	      Return
               Endif                      

               // Luiz Cesar - CH 361475 - Atualização cadastro de Cliente - 10/03/2017
               SZR->(dbsetorder(1))
               SZR->(dbseek(xFilial("SZR")+_cTabPre))

		       IF ALLTRIM(SA1->A1_TABELA) <> ALLTRIM(_cTabPre)
			      Reclock("SA1",.F.)
			      SA1->A1_TABELA := _cTabPre         
			      SA1->A1_COND   := SZR->ZR_CONDPAG
			      MsUnlock()
		       ENDIF

               RECLOCK("TFAT2",.T.)
               TFAT2->PBB_CODONS := _XCODONS
               TFAT2->PBB_CODPRO := _XCODPRO
               TFAT2->PBB_NFORI  := _XNFORI
               TFAT2->PBB_SERORI := _XSERORI
               TFAT2->PBB_NFFAT  := _XNFFAT
               TFAT2->PBB_SERFAT := _XSERFAT
               TFAT2->PBB_NFRET  := _XNFRET  
               TFAT2->PBB_SERRET := _XSERRET
               TFAT2->PBB_NUMREQ := _XNUMREQ
               TFAT2->PBB_NUMPRE := _XNUMPRE
               TFAT2->PBB_DTORI  := _XDTORI
               TFAT2->PBB_DTFATU  := _XDTFATU
               TFAT2->PBB_QTDCON := _XQTDCON
               TFAT2->PBB_PRCVEN :=  _lPrc[2]
               TFAT2->PBB_IDENTB := _XIDENTB
			   
		       //* Alberto - 14/09/09                                       *
		       //* Projeto on site Jaguariuna.Considerar o campo PB5_ORIGEM *
		       
               TFAT2->PBB_ORIGEM := _cOrigem
		       
               MsUnlock()
               cALMOX   := POSICIONE("SB1",1,xFilial("SB1")+TFAT2->PBB_CODPRO,"B1_LOCPAD")
               cLOCALIZ := Space(15)
               cPLACA   := Space(8)
               
               AtuCab(Space(2),TFAT2->PBB_CODPRO,TFAT2->PBB_NUMPRE,TFAT2->PBB_QTDCON*_lPrc[2],TFAT2->PBB_QTDCON)
			   
		       //* Alberto - 14/10/09                                       *
		       //* Projeto on site Jaguariuna.Considerar o campo PB5_ORIGEM *		       

               AtuItem(TFAT2->PBB_NUMPRE,Space(6),Space(20),TFAT2->PBB_CODPRO,TFAT2->PBB_QTDCON,cLOCALIZ,cALMOX,cPLACA,_lPrc[2],TFAT2->PBB_ORIGEM)
		       
            ENDIF
        
         End                  
      END
   Endif                  
   
   DbSelectArea("TFAT") 
   IncProc()
   DbSkip()
End

_lPrimeiro:=.t.
_cNumReq:=""
DbSelectArea("TFAT2")
DbGotop()
_cPBB_NUMPRE:=TFAT2->PBB_NUMPRE

// Luiz Cesar - 03/02/2009 - Correcao tratamento da serie
// _cSerie :=""
_cSerie:=GetMv("CE_SERNFS")

// Luiz Cesar - 03/04/2009 - Troca do parametro que estava no SX1
_cTesret:=GetMv("CE_TESRDEP")

While !TFAT2->(Eof())
   DbSelectArea("SA1")
   DbSetOrder(1)
   DbSeek(xFilial("SA1")+TFAT2->PBB_CODONS)
   
// Luiz Cesar - 08/09/2009 - Carrega local padrao
   _cLocDFec :=  SA1->A1_DEPFECH
   
   _xcCF:=NIL
   DbSelectArea("SF4")
   DbSetOrder(1)
   If DbSeek(xFilial("SF4")+_cTesret)
      _xcCF:=SF4->F4_CF
   Endif
   DbSelectArea("SD2")
   DbsetOrder(3)
   DbSeek(xFilial("SD2")+TFAT2->PBB_NFORI+TFAT2->PBB_SERORI+SA1->A1_COD+SA1->A1_LOJA)
   While !Eof() .and.( xFilial("SD2")+TFAT2->PBB_NFORI+TFAT2->PBB_SERORI+SA1->A1_COD+SA1->A1_LOJA)=;
                            (SD2->D2_FILIAL+SD2->D2_DOC+SD2->D2_SERIE+SD2->D2_CLIENTE+SD2->D2_LOJA)
      If SD2->D2_IDENTB6=TFAT2->PBB_IDENTB
         Exit
      Endif
      DbSelectArea("SD2")
      DbSkip()
   End

   DbSelectArea("SB6")
   DbSetOrder(1)
   DbSeek(xFilial("SB6")+TFAT2->PBB_CODPRO+TFAT2->PBB_CODONS+TFAT2->PBB_IDENTB)
   While !Eof() .and.(xFilial("SB6")+TFAT2->PBB_CODPRO+TFAT2->PBB_CODONS+TFAT2->PBB_IDENTB)= (SB6->B6_FILIAL+SB6->B6_PRODUTO+SB6->B6_CLIFOR+SB6->B6_LOJA+SB6->B6_IDENT)
      If SB6->B6_PODER3='R'
         EXIT
      Endif
      DbSkip()
   End
   DbSelectArea("SB1")
   DbSetOrder(1)
   DbSeek(xFilial("SB1")+TFAT2->PBB_CODPRO)
   DbSelectArea("TFAT2")
   
   If  _lPrimeiro                                                 
      _aItens := {}
      _nValMer :=0
      _lPrimeiro := .F.

     // Luiz Cesar - 03/02/2009 - Correcao tratamento da serie
     // cSerieNFS:=Criavar("D1_SERIE")
     //cSerieNFS:=GetMv("CE_SERNFS")
     //_cNota:=NxtSX5Nota( cSerieNFS,.T.,SuperGetMv("MV_TPNRNFS"))      
     //RollBAckSx8()  
          
     //* Katia - 24/02/2010                                       *
     //* Retirada da função NxtSX5Nota()                          *
     //* Cristiane - 25/07/11  Bloquea a tabela de numeracao      

     //*                      da nota fiscal                      *     
    
     _cSerieNFS:=GetMv("CE_SERNFS")
     _cNota := strzero(9)
        
     DbSelectArea("SX5")
     If DbSeek(xFilial("SX5")+'01'+_cSerieNFS)
        _cNota := SX5->X5_DESCRI
       	RecLock("SX5",.F.) 
     Endif
          
     DbSelectArea("TFAT2")     
               
     _cNumReq:="REQ. "
     _lPrimeiro:=.F.           
     
   Endif
   
   _nValMer := _nValMer  + SD2->D2_PRCVEN*TFAT2->PBB_QTDCON
   // *************
    _aLinha := {}
	aadd(_aLinha,{"D1_ITEM",       Strzero(Len(_aItens)+1,4),                                NIL})
	aadd(_aLInha,{"D1_FORMUL",     "S"                      ,                                NIL})
	aadd(_aLInha,{"D1_COD",        TFAT2->PBB_CODPRO,                                        NIL})
	aadd(_aLInha,{"D1_A_NCM",      SB1->B1_POSIPI,                                           NIL})
	aadd(_aLInha,{"D1_CDESCRI",    SB1->B1_DESC,                                             NIL})
	aadd(_aLInha,{"D1_TES",        _cTesRet                                                 ,NIL})
	aadd(_aLInha,{"D1_QUANT",      TFAT2->PBB_QTDCON                                        ,NIL})
	aadd(_aLInha,{"D1_UM",         SB1->B1_UM                                               ,NIL})
	aadd(_aLInha,{"D1_VUNIT",      SD2->D2_PRCVEN                                           ,NIL})
	aadd(_aLInha,{"D1_TOTAL",      ROUND(SD2->D2_PRCVEN*TFAT2->PBB_QTDCON,2)                ,NIL})
	aadd(_aLInha,{"D1_CF",         _xcCF                                                    ,NIL})
	aadd(_aLInha,{"D1_CUSTO",      ROUND(SD2->D2_PRCVEN*TFAT2->PBB_QTDCON,2)                ,NIL})
	If SF4->F4_PODER3 ='D'
		aadd(_aLInha,{"D1_NFORI",    IIF(SF4->F4_PODER3 ='D',TFAT2->PBB_NFORI,""),           NIL})
		aadd(_aLInha,{"D1_SERIORI",  IIF(SF4->F4_PODER3 ='D',TFAT2->PBB_SERORI,""),          NIL})
		aadd(_aLInha,{"D1_ITEMORI",  IIF(SF4->F4_PODER3 ='D',SD2->D2_ITEM,""),               NIL})
	EndIF
	aadd(_aLInha,{"D1_LOCAL",SB6->B6_LOCAL       ,                                           NIL}) 
	aadd(_aLInha,{"D1_PETVALI",     "X",                                                     NIL})
	aadd(_aLInha,{"D1_CRWVANF",     "X",                                                     NIL})
	aadd(_aLInha,{"D1_IDENTB6",     IIF(SF4->F4_PODER3 ='D',TFAT2->PBB_IDENTB,""),           NIL})
	aadd(_aLInha,{"D1_FORNECE",     SA1->A1_COD,                                             NIL})
	aadd(_aLInha,{"D1_LOJA",        SA1->A1_LOJA,                                            NIL})
	aadd(_aLInha,{"D1_EMISSAO",     ddatabase,                                               NIL})
	aadd(_aLInha,{"D1_DTDIGIT",     ddatabase,                                               NIL})
	aadd(_aLInha,{"D1_TIPO",        "B",                                                     NIL})
	aadd(_aLInha,{"D1_TP",          SB1->B1_TIPO,                                            NIL})
	aadd(_aLInha,{"D1_CLASFIS",     (SB1->B1_ORIGEM +SB1->B1_CLASFIS) ,                      NIL})
	aadd(_aLInha,{"D1_CPESOLQ",     SB1->B1_PESO*TFAT2->PBB_QTDCON,                          NIL})
	aadd(_aLInha,{"D1_CONTA",       SB1->B1_CONTA,                                           NIL})
	aadd(_aLInha,{"D1_PESO",        SB1->B1_PESO*TFAT2->PBB_QTDCON,                          NIL})
	aadd(_aLInha,{"D1_BASEICM",     0,                                                       NIL})
	aadd(_aLInha,{"D1_PICM",        0,                                                       NIL})
	aadd(_aLInha,{"D1_VALICM",      0,                                                       NIL})
	aadd(_aLInha,{"D1_BASEIPI",     0,                                                       NIL})
	aadd(_aLInha,{"D1_IPI",         0,                                                       NIL})
	aadd(_aLInha,{"D1_VALIPI",      0,                                                       NIL})
	aadd(_aLInha,{"D1_DOC",         _cNota,                                                  NIL})
	aadd(_aLInha,{"D1_SERIE",       _cSerieNFS ,                                             NIL})
	aadd(_aLInha,{"D1_NUMSEQ",      ProxNum(),                                               NIL})  
   
    If SB1->B1_CONV <> 0
	   AADD(_aLInha,{"D1_QTSEGUM",SB1->B1_CONV * TFAT2->PBB_QTDCON ,NIL}) 
    EndIf   
   
    aadd(_aItens,_aLinha)                               
   
   // **************
//   Aadd( _aItens,{ {Substr("D1_FILIAL"+Space(10),1,10),xFilial("SD1"),NIL},;
//   {Substr("D1_ITEM"+Space(10),1,10),Strzero(Len(_aItens)+1,4),NIL},;   
//   {Substr("D1_FORMUL"+Space(10),1,10),"S",NIL},;
//   {Substr("D1_COD"+Space(10),1,10),TFAT2->PBB_CODPRO,NIL},;
//   {Substr("D1_A_NCM"+Space(10),1,10),SB1->B1_POSIPI,NIL},;
 //  {Substr("D1_UM"+Space(10),1,10),SB1->B1_UM,NIL},;
 //  {Substr("D1_CDESCRI"+Space(10),1,10),SB1->B1_DESC,NIL},;
//   {Substr("D1_QUANT"+Space(10),1,10),TFAT2->PBB_QTDCON,NIL},;
//   {Substr("D1_CF"+Space(10),1,10),_xcCF,NIL},;
//   {Substr("D1_VUNIT"+Space(10),1,10),SD2->D2_PRCVEN,NIL},;
//   {Substr("D1_TOTAL"+Space(10),1,10),ROUND(SD2->D2_PRCVEN*TFAT2->PBB_QTDCON,2),NIL},;
//   {Substr("D1_CUSTO"+Space(10),1,10),ROUND(SD2->D2_PRCVEN*TFAT2->PBB_QTDCON,2),NIL},;
//   {Substr("D1_TES"+Space(10),1,10),_cTesRet,NIL},;
//   {Substr("D1_LOCAL"+Space(10),1,10),SB6->B6_LOCAL,NIL},;   
//   {Substr("D1_NFORI"+Space(10),1,10),TFAT2->PBB_NFORI,NIL},;
//   {Substr("D1_SERIORI"+Space(10),1,10),TFAT2->PBB_SERORI,NIL},;
//   {Substr("D1_ITEMORI"+Space(10),1,10),SD2->D2_ITEM,NIL},;
//   {Substr("D1_PETVALI"+Space(10),1,10),"X",NIL},;      
//   {Substr("D1_CRWVANF"+Space(10),1,10),"X",NIL},;      
  // {Substr("D1_IDENTB6"+Space(10),1,10),TFAT2->PBB_IDENTB,NIL},;   
//   {Substr("D1_FORNECE"+Space(10),1,10),SA1->A1_COD,NIL},;
 //  {Substr("D1_LOJA"+Space(10),1,10),SA1->A1_LOJA,NIL},;
 //  {Substr("D1_EMISSAO"+Space(10),1,10),ddatabase,NIL},;
 //  {Substr("D1_DTDIGIT"+Space(10),1,10),ddatabase,NIL},;
 //  {Substr("D1_TIPO"+Space(10),1,10),"B",NIL},;
 //  {Substr("D1_TP"+Space(10),1,10),SB1->B1_TIPO,NIL},;
//   {Substr("D1_CLASFIS"+Space(10),1,10),(SB1->B1_ORIGEM +SB1->B1_CLASFIS) ,NIL},;
//   {Substr("D1_CPESOLQ"+Space(10),1,10),SB1->B1_PESO*TFAT2->PBB_QTDCON,NIL},;
 //  {Substr("D1_CONTA"+Space(10),1,10),SB1->B1_CONTA,NIL},;
//   {Substr("D1_PESO"+Space(10),1,10),SB1->B1_PESO*TFAT2->PBB_QTDCON,NIL},;
  // {Substr("D1_BASEICM"+Space(10),1,10),0,NIL},;
 //  {Substr("D1_PICM"+Space(10),1,10),0,NIL},;
 //  {Substr("D1_VALICM"+Space(10),1,10),0,NIL},;
 //  {Substr("D1_BASEIPI"+Space(10),1,10),0,NIL},;
 //  {Substr("D1_IPI"+Space(10),1,10),0,NIL},;
 //  {Substr("D1_VALIPI"+Space(10),1,10),0,NIL},;
 //  {Substr("D1_DOC"+Space(10),1,10),_cNota,NIL},;
 //  {Substr("D1_VFCPDIF"+Space(10),1,10),0,NIL},;
 //  {Substr("D1_SERIE"+Space(10),1,10),_cSerieNFS,NIL},;
 //  {Substr("D1_CODNOR"+Space(10),1,10),"000001",NIL},; //Alterado por Fernando Avelar - Migracao Protheus 11 - 27/06/2012
 //  {Substr("D1_NUMSEQ"+Space(10),1,10),ProxNum(),NIL}})


   If Empty(_cSerie)
      _cSerie:=SD2->D2_SERIE
   Endif
   If !Empty(TFAT2->PBB_NUMREQ) .and. !TFAT2->PBB_NUMREQ$_cNumReq
      _cNumReq:=_cNumReq+TFAT2->PBB_NUMREQ+" "
   Endif
   TFAT2->(DbSkip())
   If TFAT2->PBB_NUMPRE<>_cPBB_NUMPRE

// Luiz Cesar - 02/04/2009 - Troca da especie de NFE para SPED

       _cEspecieNF:=GetMv("CE_ESPDEP")

      _aCabec :=  {{Substr("F1_FILIAL"+Space(10),1,10), xFilial("SF1"),NIL},;
                  {Substr("F1_RECBMTO"+Space(10),1,10), ddatabase,NIL},;
                  {Substr("F1_FORNECE"+Space(10),1,10), SA1->A1_COD,NIL},;
                  {Substr("F1_LOJA"+Space(10),1,10), SA1->A1_LOJA ,NIL},;
                  {Substr("F1_EMISSAO"+Space(10),1,10), ddatabase,NIL},;
                  {Substr("F1_DTDIGIT"+Space(10),1,10), ddatabase,NIL},;
                  {Substr("F1_EST"+Space(10),1,10), SA1->A1_EST,NIL},;
                  {Substr("F1_VALMERC"+Space(10),1,10), _nValMer,NIL},;
                  {Substr("F1_VALBRUT"+Space(10),1,10), _nValMer,NIL},;
                  {Substr("F1_TIPO"+Space(10),1,10), "B",NIL},;
                  {Substr("F1_FORMUL"+Space(10),1,10), "S",NIL},;
                  {Substr("F1_ESPECIE"+Space(10),1,10), _cEspecieNF,NIL},;
				  {Substr("F1_HORA"+Space(10),1,10),Substr(Time(),1,5),Nil},;
                  {Substr("F1_DOC"+Space(10),1,10), _cNota,NIL},;      
                  {Substr("F1_SERIE"+Space(10),1,10), _cSerieNFS,NIL}}     
                                         
         
      Begin transaction
      
   /* If !NFENTR(_aCabec,_aItens)
         U_fAltdBase(.f.)
         Return
         Endif
      _cNota  :=SF1->F1_DOC
      _dDtNFE :=SF1->F1_EMISSAO
      _cSerie :=SF1->F1_SERIE 
      _CCLI:=SF1->F1_FORNECE
      _CLJA:=SF1->F1_LOJA

      If !Distribui(_cNota,_cPBB_NUMPRE,_xEndter)
         U_fAltdBase(.f.)
         Return
      Endif
      
      if !GerInternos(SC5->C5_DEPOSIT,_xEndter)
         U_fAltdBase(.f.)
         Return
      endif
      
      DbSelectArea("SA1")
      DbSeek(xFilial("SA1")+A1_A_FATUR)
      _cTransp := SA1->A1_TRANSP
      cCliente:= SA1->A1_COD  
  
      If !GeraPv(_cPBB_NUMPRE)
          U_fAltdBase(.f.)
          DisarmTransaction()
          Return
      Endif

      _cPedido:=SC5->C5_NUM
      fTrocaP(_cPBB_NUMPRE,_cPedido,Space(2),Space(20))
      _aFatu:=GerFat(_cPedido)
      */ 
       //Alex Borges 07/11/2014 - Chamado 308848

   	  //End Transaction
      
      // Alex Borges - 07/11/2014 - Chamado 308848
      //Melhorias  das consistencias das informações
	  //Efetua o retorno da Nota fiscal de Remessa
	  If !NFENTR(_aCabec,_aItens)
		U_fAltdBase(.f.)
  		DisarmTransaction()
  		Return
      Else
	  	_cNota  := SF1->F1_DOC
	    _dDtNFE := SF1->F1_EMISSAO
	    _cSerie := SF1->F1_SERIE 
	    _CCLI   := SF1->F1_FORNECE
	    _CLJA   := SF1->F1_LOJA
        
		//Efetua a distribuição/Enderecamento da Nota Fiscal de Entrada
	    If !Distribui(_cNota,_cPBB_NUMPRE,_xEndter)
	    	U_fAltdBase(.f.)
	    	DisarmTransaction()
	        Return
	    Else
			//Gera um movimento Interno de requisição do almoxarifado 08
			If !GerInternos(SC5->C5_DEPOSIT,_xEndter)
         		U_fAltdBase(.f.)
         		DisarmTransaction()
         		Return
		 	Else
		 		_aAliasSA1 := GetArea()
		 		DbSelectArea("SA1")
			    DbSeek(xFilial("SA1")+A1_A_FATUR)
			    _cTransp := SA1->A1_TRANSP
			    cCliente:= SA1->A1_COD  
			  	RestArea(_aAliasSA1)
			  
			    //Gera o Pedido de venda pelo Almoxarifado 01
			    If !GeraPv(_cPBB_NUMPRE)
			    	U_fAltdBase(.f.)
			    	DisarmTransaction()
			        Return
			    Else
			    	// Emite nota fiscal de Venda
			    	_cPedido:=SC5->C5_NUM
			    	fTrocaP(_cPBB_NUMPRE,_cPedido,Space(2),Space(20))
      				_aFatu:=GerFat(_cPedido)	
			    Endif	
		 	Endif	
	    EndIf
      EndIf
      
      //Continua se existir o numero de Nota Fiscal
      If Len(_aFatu) > 0
	      _lPrimeiro       := .T.
	      _cNumReq         := "REQ. "
	      _nValMer         := 0   
	
	      // Luiz Cesar - 02/04/09 - Retirada emissao de Nota fiscal automatica
	      //Alert("Nota de Retorno Gerada : " + _cNota + " " + _cSerie)
	      //Alert("Nota de Venda : " + _aFatu[1] + " " +_aFatu[2] )
	      MsgInfo("Nota de Retorno Gerada : " + _cNota + " " + _cSerie) // Alex Borges 07/11/2014 - Chamado 308848
	      MsgInfo("Nota de Venda : " + _aFatu[1] + " " +_aFatu[2] ) // Alex Borges 07/11/2014 - Chamado 308848
	  
	      DbSelectArea("PB8")
	      DbSetOrder(2)
	      DbSeek(xFilial("PB8")+_cPBB_NUMPRE)
	      While !EOF() .and. PB8->PB8_FILIAL+PB8->PB8_NUMPRE=xFilial("PB8")+_cPBB_NUMPRE
	         If Reclock("PB8",.F.)
	            PB8->PB8_DTFATU  := dDataBase
	            PB8->PB8_HRFATU  := Time()
	            PB8->PB8_USUFAT  := Substr(cUsuario,7,15)
	            PB8->PB8_NFFAT   := _aFatu[1]
	            PB8->PB8_SERFAT  := _aFatu[2]
	            PB8->PB8_NFRET   := _cNota
	            PB8->PB8_SERRET  := _cSerie
	            PB8->PB8_STATUS  := "F"
	            MsUnlock()
	         Endif
	         
	         //Marion - Grava Status de "Faturado" no PB5
	         DbSelectArea("PB6")
	         DbSetOrder(4)
	         DbSeek(xFilial("PB6")+PB8->PB8_NUMPRC)
	         Do While !EOF() .and. xFilial("PB6")+PB6->PB6_NUMPRC == xFilial("PB8")+PB8->PB8_NUMPRC
	            If PB6->PB6_TIPOMV == 'REQ'                                                                                        
	            /*
	              Luiz Cesar - 30/06/2008 - Checagem se gerou devolucao na tabela PBB
	            */
	            
	               PBB->(dbsetorder(1))
	               PBB->(dbseek(xfilial("PBB")+PB6->PB6_CODONS+PB6->PB6_CODETI+PB8->PB8_NUMPRC))
	               _nxQtdDEV := PBB->PBB_QTDDEV                             
	               
	               DbSelectArea("PB5")
	               DbSetOrder(1)
	               If DbSeek(xFilial("PB5") + PB6->PB6_CODONS + PB6->PB6_CODETI) .AND. _nxQtdDEV=0
	                  If PB5->PB5_STATUS == 'W'
	                     Reclock("PB5",.F.)
	                     PB5->PB5_STATUS := 'F'
	                     PB5->PB5_NFFAT  := PB8->PB8_NFFAT
	                     PB5->PB5_SERFAT := PB8->PB8_SERFAT
	                     PB5->PB5_NFRET  := PB8->PB8_NFRET
	                     PB5->PB5_SERRET := PB8->PB8_SERRET
	                     Msunlock()
	                  Endif
	               Endif
	            Endif
	            DbSelectArea("PB6")
	            DbSkip()
	         Enddo
	    
	         DbSelectArea("PB8")
	         DbSkip()
	      End         
	      
	      _cPBB_NUMPRE:=TFAT2->PBB_NUMPRE
	  Else
	  	//Alex Borges - 03/09/15 - CHAMADO 330366
	  	MsgAlert("Houve um problema na geração do cabeçalho do pedido de venda!")
	  	DisarmTransaction()
	    Return	 			
	  EndIf
	   
	  End Transaction   
	   
   Endif
   DbSelectArea("TFAT2")
End
U_fAltdBase(.f.)
Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³GERAPV  ºAutor  ³Antonio Domingos    º Data ³  01/10/07     º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Geracao de Pedido de Venda                                 º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Crown                                           º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Alex Borges    ³09/06/14³chamado 298390 - Reorganização do cod Fonte.  ³±±
±±³               ³        ³                                              ³±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function GERAPV(_cVem)

Local _aCabPV  := {}
Local _aItePV  := {}
Local _cTesven := ""
Local _lReturn := .T. // Alex Borges 09/06/2014 - Chamado 298390

//Felipe - 01/10/14 - Variaveis para PTAX D-1 e PTAX Medio
Local _nPtxTab := 0  //PTAX da tabela de precos utilizada
Local _cPtaxD1 := "" //Flag se usa PTAX D-1 Sim, Nao ou Medio
Local _nPerPtx := 0  //Percentual da PTAX da tabela de preco que PTAX D-1 eh Medio
Local _nUltPtx := 0  //PTAX a ser utilizado
Local _nNewPrc := 0  //Novo Preco em reais
Local _nPrcUGrp := 0 //Preco em dolar sem impostos
Local _nPrcRGrp := 0 //Preco em reais sem impostos

Local nQtdVol := 0  // Ricardo Lima - 01/09/16 

IncProc("Gerando o Pedido de Venda ...")

//Felipe - 27/10/2011 - Adiciona na Mensagem para NF o texto que esta na tabela de Preco
dbSelectArea("SZR")
dbSetOrder(1)
If dbSeek( xFilial("SZR") + _cTabPre )
	_cNumReq := _cNumReq + "- " + Alltrim(SZR->ZR_A_MENNF)
	_nPtxTab := SZR->ZR_PTAX //Felipe Geraldo - 01/10/14 - PTax da tabela de precos utilizada
Else
	Alert("Tabela de preços não localizada!")	
	Return .F.
EndIf

u_ALUFAT11(.F.)
Private _cLocaliz    :=(MV_PAR08)
Private lMsHelpAuto  := .T.  // se .t. direciona as mensagens de help
Private lMsErroAuto  := .F.  // necessario a criacao, pois sera
_cNum                := GETSX8NUM("SC5","C5_NUM")
ConfirmSx8()

//Fabricio - 03/11/11 - Estava gerando erro na virada do mês quando a nova tabela tinha condição de pagamento diferente
/*  If SA1->A1_COND <> _cCondPg
	RecLock("SA1",.F.)
	SA1->A1_COND := _cCondPg
	SA1->(MsUnLock())
EndIf   */
/////////////////////////////  

//Felipe - 01/10/14 - Variaveis para PTAX D-1 e PTAX Medio
_cPTaxD1 := SA1->A1_A_PTXD1
_nPerPtx := SA1->A1_A_PEPTX

//Cristiane - 27/11/12 - Posiciona PBS para busca do tipo do frete na tabela PBS e nao mais na tabela SZR
PBS->(DbSetOrder(1))
PBS->(dbseek(xFilial("PBS")+_cTabPre+SB1->B1_GRUPO))
_cTpFre   := PBS->PBS_A_TPFR  //Tipo do frete C=CIF F=FOB
_nPrcUGrp := PBS->PBS_A_PVUS //Preco em dolar sem impostos
_nPrcRGrp := PBS->PBS_A_PVRL //Preco em reais sem impostos
IF Empty(Alltrim(_cTpFre))
   _cTpFre := "C"
ENDIF
/////////////////////////////  

_aCabPV := {{"C5_FILIAL ", xFilial("SC5")   ,NIL},;
			{"C5_TIPO   ", "N"              ,NIL},;                                               
			{"C5_NUM    ", _cNum            ,NIL},;                                                                                                         
			{"C5_CLIENTE", SA1->A1_COD      ,NIL},;
			{"C5_CLIENT ", SA1->A1_COD      ,NIL},;
			{"C5_LOJACLI", SA1->A1_LOJA     ,NIL},;
			{"C5_LOJAENT", SA1->A1_LOJA		,NIL},;
			{"C5_CRWTIPO", "V"				,NIL},;
			{"C5_PEDCLIE", _cNum			,NIL},;
			{"C5_TIPOCLI" ,SA1->A1_TIPO		,Nil},;
			{"C5_CONDPAG", _cCondPg			,NIL},; 
			{"C5_TPFRETE", _cTpFre			,NIL},;
			{"C5_FRETE  ", 0				,NIL},;
			{"C5_FRETAUT", 0				,NIL},;
			{"C5_CRNOME ", SA1->A1_NREDUZ	,NIL},;
			{"C5_EMISSAO", ddatabase		,NIL},;
			{"C5_MOEDA  ", 1				,NIL},;
			{"C5_MENNOTA", _cNumReq			,NIL},;
			{"C5_TIPLIB ", "1"				,NIL},;
			{"C5_TPCARGA", "2"				,NIL},;
			{"C5_TXMOEDA", 1				,NIL},;
			{"C5_TABELA ", _cTabPre			,NIL},; 
			{"C5_LIBEROK", "S"				,NIL},;
			{"C5_INCISS ", " "				,NIL},; 
			{"C5_DESC   ", 0				,NIL},; 
			{"C5_VEND1  ",SA1->A1_VEND		,NIL}}

//*Alberto - 04/06/09 - Inclusao do campo C5_GERAWMS) 
   AADD(_aCabPV,{"C5_GERAWMS ","1",NIL})

If !Empty(_cTransp)
   AADD(_aCabPV,{"C5_TRANSP ", _cTransp,NIL})
Endif

If !Empty(_cTransp)
   AADD(_aCabPV,{"C5_TRANSP ", _cTransp,NIL})
Endif
/*
_Sai:="C5_TRANSP/C5_NATUREZ/C5_CONDPAG/C5_CRWTIPO/C5_LOJACLI"
DbSelectArea("SX3")
DbSetOrder(1)
If Dbseek('SC5')
	Do While !Eof() .And. SX3->X3_ARQUIVO=='SC5'
    	If X3USO(SX3->X3_USADO) .And. cNivel>=SX3->X3_NIVEL .AND. SX3->X3_VISUAL<>'V' .And.!Alltrim(SX3->X3_CAMPO)$_Sai
			nY := aScan(_aCabPV,{|x| AllTrim(x[1])==Alltrim(SX3->X3_CAMPO)})
			If nY == 0
		       aAdd(_aCabPV, {SX3->X3_CAMPO, CriaVar(ALLTRIM(SX3->X3_CAMPO),.F.) , NIL})
			EndIf
		EndIf 
  		dbSkip()
    End
Endif                              
  */
_cItem:=1

// Luiz Cesar - 03/04/2009 - Troca do parametro que estava no SX1
_cTesven := GetMv("CE_TESVDEP")

//Felipe - 01/10/14 - Busca a PTAX da data e valida se nao eh 0
_nUltPtx := U_GETPTAX2(Date()) 
If _nUltPtx <= 0 .AND. ( _cPTaxD1 == "S" .OR. _cPTaxD1 == "M" )
	Alert("Taxa do dólar não cadastrado para a data. Entrar em contato com depto financeiro!")
	Return .F.
EndIf

DbSelectArea("NOT")
DbGotop()
While !Eof()
	If _cVem = NOT->PEDIDO
    	
		// Alberto - 17/05/11 - Projeto SPED PIS/COFINS
	    _cGrupo   := Posicione("SB1",1,xFilial("SB1")+NOT->PRODUTO, "B1_GRUPO")
    	_cPauta   := Posicione("SBM",1,xFilial("SBM")+SB1->B1_GRUPO, "BM_A_PCPTA")
   
		// Luiz Cesar - 29/03/2010 - Tratamento para venda de produto externo
        _cProdExt := GETMV("CE_PRODEXT")
       	if SUBSTR(NOT->PRODUTO,1,2)$ _cProdExt
        	If NOT->ORIGEM $ 'I/ ' //Nota fiscal original remessa do deposito Crown
				// Alberto - 17/05/11 - Projeto SPED PIS/COFINS
				If _cPauta = "S"
			         _cTesven:=GetMv("CE_TESVEDP")
			    Else
			         _cTesven:=GetMv("CE_TESVED")
			    Endif
	        //Alberto - 11/04/2011 - Considerar etiquetas com origem no PIA
	        Elseif NOT->ORIGEM $ 'E/P'//Nota fiscal original remessa de armazem externo
				// Alberto - 17/05/11 - Projeto SPED PIS/COFINS
				If _cPauta = "S"
				     _cTesven:=GetMv("CE_TESVEEP")
				Else
				     _cTesven:=GetMv("CE_TESVEE")
				Endif
	   		Endif        
        else 
			//Alberto - 14/10/09
			//Projeto on site Jaguariuna.Considerar o campo PB5_ORIGEM
			If NOT->ORIGEM $ 'I/ ' //Nota fiscal original remessa do deposito Crown
				// Alberto - 17/05/11 - Projeto SPED PIS/COFINS
				If _cPauta = "S"
					_cTesven:=GetMv("CE_TESVDE2")
				Else
					_cTesven:=GetMv("CE_TESVDEP")
				Endif
			//Alberto - 24/03/2011 - Considerar etiquetas com origem no PIA
			Elseif NOT->ORIGEM $ 'E/P'//Nota fiscal original remessa de armazem externo
				// Alberto - 17/05/11 - Projeto SPED PIS/COFINS
				If _cPauta = "S"
					_cTesven:=GetMv("CE_TESVDE3")
				Else
					_cTesven:=GetMv("CE_TESVDE1")
				Endif
			Endif
		endif   

		//Felipe - 01/10/14 - Calculos para clientes que utilizam PTAX D-1
		If _cPTaxD1 == "S" .OR. _cPTaxD1 == "M" //Usa PTAX D-1 ou D-1 Medio
			_nNewPrc := U_ALUFATA4(SB1->B1_COD,SB1->B1_GRUPO,_nPrcUGrp,_nPrcRGrp,_nUltPtx,_cTesven,_nPtxTab) //Calcula o preco em reais com base na PTAX do dia			
		Else  //"N" ou Vazio
		    _nNewPrc := NOT->PRECO
		EndIf
		
		//_nPreVen := NOT->PRECO
		_nPreVen := _nNewPrc //Felipe - 01/10/14 - Preco recalculado em reais
	    _nQTDENV := NOT->QTDE
    	_nTotC6  := Round( NOT->QTDE * _nPreVen ,2 )
	   
	    DbSelectArea("SF4")
	    DbSetOrder(1)
	    DbSeeK(xFilial("SF4")+_cTesven)
	   
	    DbSelectArea("SB1")
	    DbsetOrder(1)
	    DbSeek(xFilial("SB1")+NOT->PRODUTO)
	    
	    // Alex Borges 09/06/2014 - Chamado 298390 - Validaçao do Saldo Disponivel  
        dbSelectArea("SB2")
	    dbSetOrder(1)
	    If dbSeek(xFilial("SB2")+NOT->PRODUTO+SB1->B1_LOCPAD) // Alex Borges 18/06/2014 - Chamado  298390
	    //If dbSeek(xFilial("SB2")+PADR(cProduto,LEN(NOT->PRODUTO))+B1->B1_LOCPAD)
   	    	nEstDisponivel := SaldoSb2(,GetNewPar("MV_QEMPV",.T.)) 
	    EndIf
	   
	    If _nQTDENV > nEstDisponivel
	    	//Alex Borges - 03/09/15 - CHAMADO 330366
		  	MsgAlert("O produto "+Alltrim(NOT->PRODUTO)+" não possui saldo disponivel para faturar!")
	    	DisarmTransaction()
	    	_lReturn :=	.f.
	    	Break
		EndIf
		
	   	Aadd( _aItePV,{{"C6_FILIAL ",xFilial("SC6")			,NIL},;
					   {"C6_PRODUTO",SB1->B1_COD			,NIL},;
					   {"C6_UM     ",SB1->B1_UM				,NIL},;
					   {"C6_NUM    ",_cNum					,NIL},;
					   {"C6_ITEM   ",StrZero(_cItem,2)		,NIL},;
					   {"C6_ENTREG ",dDatabase				,NIL},;
					   {"C6_QTDLIB ",0						,NIL},;
					   {"C6_QTDEMP ",0						,NIL},;
					   {"C6_QTDENT ",0						,NIL},;
					   {"C6_QTDVEN ",_nQTDENV				,NIL},;
					   {"C6_PRUNIT ",_nPreVen				,NIL},;
					   {"C6_PRCVEN ",_nPreVen				,NIL},;
					   {"C6_VALOR  ",_nTotC6				,NIL},;
					   {"C6_TES    ",SF4->F4_CODIGO			,NIL},;
					   {"C6_CF     ",SF4->F4_CF				,NIL},;
					   {"C6_LOCAL  ",SB1->B1_LOCPAD			,NIL},;
					   {"C6_DESCRI ",SB1->B1_DESC			,NIL},;
					   {"C6_CLI    ",SA1->A1_COD			,NIL},;
					   {"C6_DESCONT",0						,NIL},;
					   {"C6_VALDESC",0						,NIL},;
					   {"C6_LOTECTL",""						,NIL},;
					   {"C6_NUMLOTE",""						,NIL},;      
					   {"C6_COMIS1 ",0        				,Nil},; // Comissao Vendedor
					   {"C6_CLASFIS",(SB1->B1_ORIGEM +SB1->B1_CLASFIS) ,Nil},; // Classificação
					   {"C6_LOJA   ",SA1->A1_LOJA			,NIL}})

	   	// Ricardo Lima - 01/09/16
		if SB1->B1_COD = '032093007' .OR. SB1->B1_COD = '032093004'            
		  nQtdVol := _nQTDENV
		endif
	   	
	   	DbSelectArea("NOT")   
	   	//Alberto - 17/05/11 - Projeto SPED PIS COFINS
	   	Reclock("NOT",.F.)  
	   	NOT->TES  := SF4->F4_CODIGO
	   	NOT->ITEM := StrZero(_cItem,2)
	   	MsUnlock()
	   	_cItem++
    Endif
 
    DbSelectArea("NOT")   
    DbSkip()
End

If _lReturn // Alex Borges - 09/06/2014 - Chamado 298390 - Caso encontrar algum erro não gerar o pedido de venda

	// Rciardo Lima - 01/09/16
	aadd(_aCabPV,{"C5_VOLUME1" , nQtdVol , nil })	
	
	//MATA410(_aCabPV,_aItePV,3) Alex Borges 10/11/2014 - Chamado 308848
	MSExecAuto({|x,y,z| MATA410(x,y,z)},_aCabPV,_aItePV,3)	 
	 // Cristiane - 25/07/11  Acerta a tabela de numeracao*	 
	If lMsErroAuto 
	    SX5->(MsUnlock())
		MostraErro()
		DisarmTransaction()
		_lReturn :=	.f.
		//Break - Alex Borges 09/06/2014 - Chamado 298390
	Else     
		/*dbSelectArea("SX5")
	    _nTamNF := TamSX3("F2_DOC")[1] 
	    DbSeek(xFilial("SX5")+'01'+_cSerieNFS)
	    SX5->(MsUnlock())
		RecLock("SX5",.F.)         
	    X5_DESCRI  :=  StrZero(Val(_cNota)+1,_nTamNf)
		X5_DESCSPA :=  StrZero(Val(_cNota)+1,_nTamNf)
		X5_DESCENG :=  StrZero(Val(_cNota)+1,_nTamNf)
	    SX5->(MsUnlock()) */ //Alex Borges 07/11/204 - Chamado 308848  //Este trecho foi passado para a função NFENTR
	    
	    DbSelectArea("SC5")
	    DbSetOrder(1)
		IF !DbSeek(xFilial("SC5")+_cNum)
		    Alert("Houve problema na geração do pedido de venda!")
		    Return .F.
		EndIf
	    	     
		_lReturn	:=	.t.
		
	EndIf            
EndIf

Return _lReturn

/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Programa  ³  NFENTR  ³ Autor ³   Antonio Domingos    ³ Data ³ 07/10/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Rotina para gerar Nota Fiscal de Entrada conforme total    ³±±
±±³          ³ Fechamento de Linhas de Producao                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Uso       ³ Exclusivo Cliente Crown                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
/*/
Static Function NFENTR(_aCabec,_aItens)
Local    _lReturn	 :=	.t. // Alex Borges 09/06/2014 - Chamado 298390
Private  lMsHelpAuto := .T.  // se .t. direciona as mensagens de help
Private  lMsErroAuto := .F.  // necessario a criacao, pois sera

IncProc("Processando o Retorno da Nota fiscal de Remessa...")

DbSelectArea("SF1")
DbSetOrder(1)
MSExecAuto({|x,y,z| MATA103(x,y,z)},_aCabec,_aItens,3)
If lMsErroAuto
	MostraErro()
	DisarmTransaction()
	_lReturn	:=	.f.
	//Break - Alex Borges 09/06/2014 - Chamado 298390
Else
	_lReturn	:=	.t.
	
	//Alex Borges 07/11/2014 - Chamado 308848
	//Valida se o Documento de entrada foi gerada normalmente
	_aAliasSF1 := GetArea()
	_nTamNFF1 := TamSX3("F1_DOC")[1]
	_nTamSRF1 := TamSX3("F1_SERIE")[1]
	DbSelectArea("SF1")
	DbSetOrder(1)
	If !dbSeek(xFilial("SF1")+Alltrim(_cNota)+SPACE(_nTamNFF1- Len(Alltrim(_cNota)))+_cSerieNfs+SPACE(_nTamSRF1- Len(Alltrim(_cSerieNfs)))+SA1->A1_COD+SA1->A1_LOJA)
		Alert("Houve um problema na geração da Nota Fiscal de Retorno da Remessa!")
		DisarmTransaction()
		Return .F.
	Else
		//Verifica se os itens da Nota Fiscal foi gerada 
		dbSelectArea("SD1")
		_nTamNFD1 := TamSX3("D1_DOC")[1]
		_nTamSRD1 := TamSX3("D1_SERIE")[1]
		SD1->(dbSetOrder(1))
		IF !dbSeek(xFilial("SD1")+Alltrim(_cNota)+SPACE(_nTamNFD1- Len(Alltrim(_cNota)))+_cSerieNfs+SPACE(_nTamSRD1- Len(Alltrim(_cSerieNfs)))+SA1->A1_COD+SA1->A1_LOJA)
			Alert("Houve um problema na geração dos itens da Nota Fiscal de Retorno da Remessa!")
			DisarmTransaction()
			Return .F.
		Endif
				
		//Atualiza a numeração da Nota Fiscal
		_nTamNF := TamSX3("F2_DOC")[1] 
		dbSelectArea("SX5")  //Alex Borges 07/11/2014 - Chamado 308848
		DbSeek(xFilial("SX5")+'01'+_cSerieNFS)
		SX5->(MsUnlock())
		If Reclock("SX5",.F.)         
			X5_DESCRI  :=  StrZero(Val(_cNota)+1,_nTamNf)
			X5_DESCSPA :=  StrZero(Val(_cNota)+1,_nTamNf)
			X5_DESCENG :=  StrZero(Val(_cNota)+1,_nTamNf)
			SX5->(MsUnlock())
		EndIf 
	EndIf  
	RestArea(_aAliasSF1)
  
EndIf

Return _lReturn
  

/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ RDMarkAll³ Autor ³ Antonio Domingos      ³ Data ³ 01/10/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inverter a marca para todos regitros marcados/desmarcados. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ bAllMark:={|| RdMarkAll(cAlias,_oMark, _cMarca, cCp_oMark)}³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias := Alias do arquivo utilizado no RDMarkBrow.        ³±±
±±³          ³ _oMark  := Objeto RDMarkBrowse.                            ³±±
±±³          ³ _cMarca := _cMarca ( _cMarca:=GetMark() ).                 ³±±
±±³          ³ cCp_oMark := Campo de controle ex: E1_OK.                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ _oMark:obrowse:bAllMark                                    ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso    ³ RDSelect()					                                  ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function RDMarkAll( cAlias, _oMark, _cMarca, cCp_oMark )
Local nRecno    := TFAT->(Recno())

TFAT->(DbGoTop())
Do While !TFAT->(Eof())

	TFAT->(RecLock("TFAT",.F.))
	If Empty(TFAT->PB8_OK)
//	   if _nitens=0	   
		  TFAT->PB8_OK := _cMarca
          _nItens++
//       endif   
	Else
        _nItens--
		TFAT->PB8_OK := " "
	EndIf
	TFAT->(MsUnlock())

	TFAT->(DbSkip())
EndDo
TFAT->(DbGoTo(nRecno))

_oMark:obrowse:Refresh()

Return( .T. )


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡„o    ³ RCrwEFil ³ Autor ³ Antonio Domingos      ³ Data ³ 01/07/07 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Inverter a marca para todos regitros marcados/desmarcados. ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Sintaxe   ³ bAllMark:={|| RdMarkAll(cAlias, oMark, cMarca, cCpoMark)}  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cAlias := Alias do arquivo utilizado no RDMarkBrow.        ³±±
±±³          ³ oMark  := Objeto RDMarkBrowse.                             ³±±
±±³          ³ cMarca := cMarca ( cMarca:=GetMark() ).                    ³±±
±±³          ³ cCpoMark := Campo de controle ex: E1_OK.                   ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Retorno   ³ oMark:oBrowse:bAllMark                                     ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Crown                                                      ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function CrwFFil()

Local _cFilter1

dbSelectArea("PB8")

_cFilter1 := ' PB8_STATUS ==  "E" .and. PB8_QTDCON<>0 .and. PB8_FILIAL==xFilial("PB8")  '   

dbSelectarea("PB8")
Retindex("PB8")
_cArq	  := CriaTrab(NIL,.f.)
_cKey     := IndexKey()
_nIndex   :=  RetIndex("PB8")
IndRegua("PB8",_cArq,_cKey,,_cFilter1,"Selecionando Registros...")
_nIndex  := RetIndex("PB8")
DbSetOrder(_nIndex+1)
DbGotop()

DlgRefresh()

Return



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
Static Function FECHMark(_cMarca)
    
// Desmarca o registro ja marcado


If !Empty(TFAT->PB8_OK)
   _lMarcart:=.f.
   if _nItens=0
      _nItens++
      IsMark("PB8_OK",_cMarca,_lInverte)   
   endif   

Else
   _lMarcart:=.t.
   _nItens--
Endif

Return( .F. )




Static Function _fLegFech()

BrwLegenda("FECHAMENTO","legenda",{{"BR_AMARELO","AGUARDANDO FATURAR"}})
Return(.T.)

Static Function _fCriaT2()

If SELECT("TFAT2")<>0
	TFAT2->(DbCloseArea())
EndIf
_cChave2  := "PBB_NUMPRE+PBB_CODPRO"
dbcreate(_cArqTrb2,_aCampos3)             

dbUseArea(.T.,,_cArqTrb2,"TFAT2",.F.,.F.)
IndRegua("TFAT2",CriaTrab(NIL,.F.),_cChave2,,,"Indexando Seleção")
Return



Static Function _fCriaT3()

Local aStru
aStru :={{"NOTA"    ,"C",02,00},;  //Alberto -12/12/14-Alteracao do campo de NOT para NOTA para evitar conflito na cricao de indice no ctre
		{"PEDIDO"  ,"C",06,00},;
		{"PRODUTO" ,"C",15,00},;
		{"VALOR" ,"N",15,05},;		
		{"QTDE"    ,"N",15,03}}

If SELECT("CABNOT")<>0
	CABNOT->(DbCloseArea())
EndIf
DbCreate( _cArqm, aStru)
dbUseArea(.T.,,_cArqM,'CABNOT',.t.,.F.) // COMPARTILHADO
_cChave4 := 'NOTA+PEDIDO+PRODUTO'  //Alberto -12/12/14-Alteracao do campo de NOT para NOTA para evitar conflito na cricao de indice no ctre 
IndRegua("CABNOT",CriaTrab(NIL,.F.),_cChave4,,,"Indexando Cabecalho de itens")
aStru :={{"PEDIDO"  ,"C",06,00},;
		{"TRANSP"  ,"C",06,00},;
		{"IDETIQ"  ,"C",20,00},;
		{"PRODUTO" ,"C",15,00},;
		{"QTDE"    ,"N",15,03},;
		{"LOCALIZ" ,"C",15,00},;
		{"ALMOX"   ,"C",02,00},;
		{"ALMO2"   ,"C",02,00},;		
		{"PLACA"   ,"C",08,00},;
		{"ORIGEM"   ,"C",01,00},; //Alberto - 14/10/09 - Projeto on site Jaguariuna.Considerar o campo PB5_ORIGEM 
		{"PRECO"   ,"N",14,05},;
		{"TES" ,"C",3,0},; //Alberto - 17/05/11 - Projeto SPED PIS COFINS
		{"ITEM","C",2,0}}		
If SELECT("NOT")<>0
	NOT->(DbCloseArea())
EndIf
DBCreate( _cArq, aStru)
dbUseArea(.T.,,_cArq,'NOT',.t.,.F.) 

//* Alberto - 14/10/09                                       *
//* Projeto on site Jaguariuna.Considerar o campo PB5_ORIGEM *

//_cChave3:= 'IDETIQ+PRODUTO+PEDIDO+LOCALIZ+ALMOX' 
_cChave3:= 'ORIGEM+IDETIQ+PRODUTO+PEDIDO+LOCALIZ+ALMOX' 

IndRegua("NOT",CriaTrab(NIL,.F.),_cChave3,,,"Indexando Itens")
Return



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


If  _nItens<=0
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



Static Function AtuPrc(_cCodPro)

Local _aAliasAnt := GetArea()
Local _cPrecVen := 0
DbSelectArea("DA0")
DbSetOrder(1)
DbSeek(xFilial("DA0")+_cTabPre)
dbSelectArea("DA1")
dbSetorder(1)
If dbSeek(xFilial("DA1")+DA0->DA0_CODTAB+_cCodPro)
   _cPrecVen := DA1->DA1_PRCVEN
Else
   Alert("Tabela de precos nao localizada.Do Produto:"+_cCodPro)
   Return {.f.,0}
Endif
RestArea(_aAliasAnt)
Return {.t.,_cPrecVen}

                                                                                                     

Static Function TabPrc(_cTabPre)

Local _aAliasAnt := GetArea()
Local _lReturn:= .f.
cDatHoje:=dDataBase
DbSelectArea("DA0")
DbSetOrder(1)
IF DbSeek(xFilial()+_cTabPre)
	If DA0_DATATE >= cDatHoje
		_cCondPg := DA0_CONDPG
		_lReturn:= .T.
	ELSE
		IF cDatHoje - DA0_DATATE = 1 .AND. _nHrTabPrc < 6
			_cCondPg := DA0_CONDPG
			_lReturn:= .T.
		ELSE
			_cTabCliVen := SA1->A1_TABELA
			_dDtVenCli  := DA0->DA0_DATATE

			If SA1->A1_TABELA <> _cTabCliVen
				DbSelectArea("DA0")
				DbSetOrder(1)
				If DbSeek(xFilial("DA0")+SA1->A1_TABELA)
					If DA0->DA0_DATATE > _dDtVenCli .AND. DA0->DA0_DATATE >= cDatHoje

							_cTabPre := SA1->A1_TABELA
							_cCondPg := DA0->DA0_CONDPG
							_lReturn:= .T.

					Else

						Alert("Tabela de Preco cadastrada no cliente esta vencida")
						RestArea (_aAliasAnt)
						Return
					EndIf
				EndIf	
			Else
				Alert("Tabela de Preco cadastrada no cliente esta vencida")
				RestArea (_aAliasAnt)
				Return
			EndIf
			RestArea (_aAliasAnt)
		ENDIF
	ENDIF
Else
   Alert("Tabela de preço não cadastrada!")
Endif
RestArea (_aAliasAnt)
Return(_lReturn)

Static Function GerFat(_cpPedido)

Private nValor   := 0
Private nQtde    := 0  //quantidade atual
Private aPvlNfs:={}
Private cNota
Private lMSErroAuto := .F.
Private SERIE:=GetMv("CE_SERNFS")
Padr(Serie,3)
Private lCredOK := .f.

IncProc("Gerando Nota Fiscal de Saida ...")

If GetMV("MV_CRWCRED") # "S" .OR. SF4->F4_DUPLIC # "S"
	lCredOK:= .t.
Endif

If ! lCredOK

	If ! Credito(_cpPedido)  
	   	MostraErro()
		DisarmTransaction()
		// Break - Alex Borges 09/06/2014 - Chamado 298390
		Return .F.
	Endif
Endif
IF Empty(SERIE)
   SERIE:=Space(3)
Endif     

Libera(_cpPedido) // liberando pedido e empenhando
//End Transaction

cNota := MaPvlNfs(aPvlNfs,SERIE, .F., .F., .F., .T., .F., 0, 0, .T., .F.)

//********************************
// Incluido por Marion em 22/07/08
//********************************
//U_AcertaSC9(_cpedido) //Alberto 14/10/09
//********************************

// Alex Borges 07/11/2014 - Chamado 308848
If Empty(cNota)
	Alert("Houve Problema na Geração da Nota Fiscal de Venda!")
	RETURN({})
EndIf 

//Verifica se a Nota Fiscal de Saida foi gerada
_aAreaSF2  := SF2->(GetArea())
_nTamNFF2 := TamSX3("F2_DOC")[1]
_nTamSRF2 := TamSX3("F2_SERIE")[1]
dbSelectArea("SF2")
dbSetOrder(1)
If !dbSeek( xFilial("SF2") +Alltrim(cNota)+Space(_nTamNFF2- Len(Alltrim(cNota)))+Alltrim(SERIE)+Space(_nTamSRF2- Len(Alltrim(SERIE))) )
	Alert("Houve Problema na Geração da Nota Fiscal de Venda!")
	RETURN({})
EndIf

//Verifica se os itens da Nota fiscal foi gerada normalmente
_aAreaSD2  := SD2->(GetArea())
_nTamNFD2 := TamSX3("D2_DOC")[1]
_nTamSRD2 := TamSX3("D2_SERIE")[1]
dbSelectArea("SD2")
dbSetOrder(1)
If dbSeek( xFilial("SD2") +Alltrim(cNota)+Space(_nTamNFD2- Len(Alltrim(cNota)))+Alltrim(SERIE)+Space(_nTamSRD2- Len(Alltrim(SERIE))) )
	Alert("Houve Problema na Geração da Nota Fiscal de Venda!")
	RETURN({})
EndIf

RETURN({cNota,SERIE})



Static Function Credito(cPedido)

Local cBlqCred:= " "
Local lCredito:= .f.

nValor:= ValorNOT(cPedido)

SC5->(dbSetOrder(1))
If SC5->(DbSeek(xFilial("SC5")+cPedido))
		lCredito := MaAvalCred(SC5->C5_CLIENTE,SC5->C5_LOJACLI,nValor,SC5->C5_MOEDA,.T.,@cBlqCred)
EndIf

If ! lCredito
	If cBlqCred == "04"
		Alert("Cliente com limite de credito vencido.")
	Else
		Alert("Excedeu o limite de credito do cliente.")
	Endif
	Return .f.
Endif  

Return(lCredito)


Static Function Libera(cNumped)                                                                                

Local aProduto:={}
Local aEmp:={}
Local nX
Local cAlmox

NOT->(DbGotop())
// CESAR
//cNumPed := NOT->PEDIDO
cAlmox  := NOT->ALMOX

aPvlNfs  :={}
SC5->(dbSetOrder(1))
SC5->(DbSeek(xFilial("SC5")+cNumPed))
aProduto := aClone(ProdNOT())
For nX:=1 to Len(aProduto)
	aEmp     := aClone(CarregaEmpenho(aProduto[nx,1]))
    
    //* Alberto - 14/10/09                                       *
    //* Projeto on site Jaguariuna.Considerar o campo PB5_ORIGEM *
    
//	LibPed(cNumPed,aProduto[nx,1],aEmp[1],aEmp[2])  
//	aadd(aPvlNfs,Prepara(cNumped,aProduto[nx,1],cAlmox))  

//* Alterado por Allan Bonfim - 04/02/2011 									   				   *

//	aadd(aPvlNfs,Prepara(cNumped,aProduto[nx,1],cAlmox,aProduto[nx,3],nX))
	aadd(aPvlNfs,Prepara(cNumped,aProduto[nx,1],cAlmox,aProduto[nx,3],aProduto[nx,4],aProduto[nx,5])) //Alberto - 17/05/11- Projeto PIS COFINS, adicionado os campos NOT->ITEM E NOT->TES
    
Next  

Return    

/*/
********************************************************************************
Static Function LibPed(cNumPed,cProd,nQtde,aEmp,_cOrigem) //Alberto -14/10/09 - Projeto on site Ambev Jaguariuna
********************************************************************************
SC6->(DBSetOrder(2))
SC6->(DbSeek(xFilial("SC6")+cProd+cNumPed))
SC6->(DBSetOrder(1))
*----------------------------------------------------*
* Alberto - 14/10/09                                       *
* Projeto on site Jaguariuna.Considerar o campo PB5_ORIGEM *
* Incluido o while no SC6                                  *
*----------------------------------------------------*
_cTes1 := getmv("CE_TESVDEP") 
_cTes2 := getmv("CE_TESVDE1") 

// Luiz Cesar - 29/03/2010 - Tratamento para venda de produto externo
if substr(cprod,1,2)$Alltrim(GetMv("CE_PRODEXT"))
   _cTes1  :=GetMv("CE_TESVED")
   _cTes2  :=GetMv("CE_TESVEE")
endif

While !SC6->(eof()) .and. SC6->C6_FILIAL+SC6->C6_PRODUTO+SC6->C6_NUM = xFilial("SC6")+cProd+cNumPed
//  If (_cOrigem $"I/ " .AND. SC6->C6_TES $ _cTes1) .or. (_cOrigem =="E" .AND. SC6->C6_TES $ _cTes2)
    If (_cOrigem $"I/ " .AND. SC6->C6_TES $ _cTes1) .or. (_cOrigem $"E/P" .AND. SC6->C6_TES $ _cTes2)//Alberto - 11/04/11 - Consider a origem "P" do projeto PIA
    
		MaLibDoFat(SC6->(Recno()),;
		    SC6->C6_QTDVEN,; //nQTDE,;
	    	.T.,;
		    .T.,;
	    	.F.,;
		    .F.,;
	    	.F.,;
		    .F.,;
	    	NIL,;
		    NIL,;
		  aEmp)
    Endif
    SC6->(dbskip())
Enddo
*----------------------------------------------------*   

Return
/*/


Static Function CarregaEmpenho(cProduto)

Local aEmp:={}
Local nPos:= 0
Local nTQtde:=0  

NOT->(dbGotop())
While ! NOT->(Eof())
	If NOT->Produto == cProduto
		nPos :=ascan(aEmp,{|x| x[3] == NOT->LOCALIZ})
		If  nPos ==0
			aadd(aEmp,{"","",NOT->LOCALIZ,"",NOT->QTDE,0,ctod(""),"","","",NOT->ALMOX,CRIAVAR("C9_POTENCI")})
		Else
			aEmp[nPos,5] +=NOT->QTDE
		EndIF
		nTQtde +=NOT->QTDE
	Endif
	NOT->(DbSkip())
End   

Return {nTQtde,aEmp}



//* Alterado por Allan Bonfim - 04/02/2011 									   				   *

//Static Function Prepara(cNumped,cProd,cLocal)
//Static Function Prepara(cNumped,cProd,cLocal,_cOrigem,nItem)
Static Function Prepara(cNumped,cProd,cLocal,_cOrigem,nItem,_cTES)


//posiciona cabecalho
SC5->(DbSetOrder(1))
SC5->(DbSeek(xFilial("SC5")+cNumPed) ) //FILIAL+NUMERO 

//posiciona item
SC6->(DBSetOrder(2))
SC6->(DbSeek(xFilial("SC6")+cProd+cNumPed+nItem))

//posiciona itens liberados
SC9->(DbSetOrder(1))
SC9->(DbSeek(xFilial("SC9")+cNumPed+SC6->C6_ITEM) ) //FILIAL+NUMERO+ITEM
While ! SC9->(Eof()) .and.  SC9->C9_FILIAL==xFilial("SC9") .and.;
	SC9->C9_PEDIDO==cNumPed .and. SC9->C9_ITEM == SC6->C6_ITEM
	If Empty(SC9->C9_NFISCAL)
		EXIT
	EndIf
	SC9->(DbSkip())
EndDo
SE4->(DbSetOrder(1))
SE4->(DbSeek(xFilial("SE4")+SC5->C5_CONDPAG))
SB1->(DbSetOrder(1))
SB1->(DbSeek(xFilial("SB1")+cProd )) //FILIAL+PRODUTO
SB2->(DbSetOrder(1))
SB2->(DbSeek(xFilial("SB2")+cProd+cLocal) ) //FILIAL+PRODUTO+LOCAL
SF4->(DbSetOrder(1))
SF4->(DbSeek(xFilial("SF4")+SC6->C6_TES) ) //FILIAL+CODIGO
Return { SC9->C9_PEDIDO,;
SC9->C9_ITEM,;
SC9->C9_SEQUEN,;
SC9->C9_QTDLIB,;
SC9->C9_PRCVEN,;
SC9->C9_PRODUTO,;
(SF4->F4_ISS=="S"),;
SC9->(RecNo()),;
SC5->(RecNo()),;
SC6->(RecNo()),;
SE4->(RecNo()),;
SB1->(RecNo()),;
SB2->(RecNo()),;
SF4->(RecNo())}    

return

Static function ProdNOT()

Local aProduto:={}
Local aQtd:={}
Local nPos:=0
NOT->(DBGoTop())
While ! NOT->(Eof())
	nPos:= ascan(aProduto,{|x| x[1]==NOT->PRODUTO.and. x[3]==NOT->ORIGEM} ) //Alberto - 14/10/09 - projeto on site Ambev Jaguariuna
	If  nPos==0
//		AADD(aProduto,{NOT->PRODUTO,NOT->QTDE,NOT->ORIGEM}) //Alberto - 14/10/09 - Projeto on site Ambev Jaguariuna
		AADD(aProduto,{NOT->PRODUTO,NOT->QTDE,NOT->ORIGEM,NOT->ITEM,NOT->TES}) //Alberto - 17/05/11 - Projeto SPED PIS/COFINS
	Else
		aProduto[nPos,2]+=NOT->QTDE
	EndIf
	NOT->(DbSkip())
End
Return aProduto

Static Function ValorNOT(cPedido)

Local nValor:= 0
DbSelectArea("NOT")
NOT->(DBGOTOP())
	While ! NOT->(Eof()) 
	    If  NOT->PEDIDO==cPedido
		   SC6->(dbSetOrder(2))
		   If SC6->(DbSeek(xFilial("SC6")+NOT->PRODUTO+NOT->PEDIDO))
			  nValor:= nValor+(NOT->QTDE*SC6->C6_PRCVEN)
		   Endif
	    Endif
		NOT->(DbSkip())
	Enddo
Return(nValor)

                         
Static Function AtuCab(cNot,cProduto,cPedido,nValor,nQTD)

DbSelectArea("CABNOT")
If RecLock("CABNOT",!DbSeek(cNOT+cPEDIDO))
   CABNOT->NOTA    := cNot  //Alberto -12/12/14-Alteracao do campo de NOT para NOTA para evitar conflito na cricao de indice no ctre
   CABNOT->PEDIDO := cPedido
   CABNOT->PRODUTO:= cProduto
   CABNOT->VALOR  := CABNOT->VALOR+nValor
   CABNOT->QTDE   := CABNOT->QTDE+nQTD
   MsUnlock()
Endif
Return


Static Function AtuItem(cPEDIDO,_cTransp,cIDETIQ,cPRODUTO,nQTDE,cLOCALIZ,cALMOX,cPLACA,nPRECO,_cOrigem)

DbSelectArea("NOT")

//* Alberto - 14/10/09                                       *
//* Projeto on site Jaguariuna.Considerar o campo PB5_ORIGEM *

If RecLock("NOT",!DbSeek(_cOrigem+cIDETIQ+cPRODUTO+cPEDIDO+cLOCALIZ+cALMOX ))

   NOT->PEDIDO  := cPEDIDO
   NOT->TRANSP  := _cTransp
   NOT->IDETIQ  := cIDETIQ
   NOT->PRODUTO := cPRODUTO
   NOT->QTDE    := NOT->QTDE+nQTDE
   NOT->LOCALIZ := cLOCALIZ
   NOT->ALMOX   := cALMOX
   NOT->PLACA   := cPLACA
   NOT->PRECO   := nPRECO
   
   //* Alberto - 14/10/09                                       *
   //* Projeto on site Jaguariuna.Considerar o campo PB5_ORIGEM *
   
   NOT->ORIGEM  := _cOrigem
   
   MsUnlock()
Endif
Return



Static Function fTrocaP(cNumProc,cPedido,cNot,cIDETIQ)

DbSelectArea("CABNOT")
While Dbseek(cNot+cNumProc)     
   If RecLock("CABNOT",.f.)
      CABNOT->PEDIDO := cPedido
      MsUnlock()
   Endif
   DbSelectArea("CABNOT")
End
DbSelectArea("NOT")
DbGotop()      
While !Eof()
   If      NOT->PEDIDO=cNumProc
         If RecLock("NOT",.f.)      
            NOT->PEDIDO:=cPedido
            MsUnlock()
         Endif
   Endif
   Dbskip()
End

Return


Static Function Distribui(_cDoc,_cPedido,_xEndter)


IncProc("Efetuando o Enderecamento da Nota fiscal de Remessa...")

DbSelectArea("NOT")
DbGotop()

While !EOF()
   If NOT->PEDIDO=_cPedido
   DbSelectArea("SB1")
   DbSetOrder(1)
   Dbseek(xFilial("SB1")+NOT->PRODUTO)
   IF SB1->B1_LOCALIZ == "S"
	   DBSELECTAREA("SDA")
	   //DBSETORDER(2)
	   dbOrderNickName("SDADOC") //Alex Borges 20/02/2018 - Chamado 362811
	   IF DBSEEK(XFILIAL("SDA")+_cDoc)
	       While !Eof() .and. SDA->DA_DOC=_cDoc
                        If SDA->DA_PRODUTO=SB1->B1_COD .and. SDA->DA_SALDO>0
                            _nTrans:=SDA->DA_SALDO
							cItem := '0001'

                            DbSelectArea("NOT")
                            If Reclock("NOT",.f.)
                               NOT->ALMO2:=SDA->DA_LOCAL
                               NOT->LOCALIZ:=_xEndter
                               MsUnlock()
                            Endif
                            DbSelectArea("SDA")
							aCAB  :={{"DA_PRODUTO",SDA->DA_PRODUTO				, nil},;
					 		         {"DA_LOCAL"  ,SDA->DA_LOCAL 				, nil},;
									 {"DA_NUMSEQ" ,SDA->DA_NUMSEQ				, nil},;
									 {"DA_DOC"    ,SDA->DA_DOC					, nil}}
									  
							aITENS:={{{"DB_ITEM"   ,cItem   					, nil},;
									  {"DB_LOCALIZ", _xEndter                 	, nil},;
				                      {"DB_QUANT"  ,_nTrans             		, nil},;
						 			  {"DB_DATA"   ,dDataBase     				, nil}}}
							 
							nModuloOld  := nModulo
							nModulo     := 4
							lMSHelpAuto := .T.
							lMSErroAuto := .F.
							SX3->(DbSetOrder(1))
							msExecAuto({|x,y,z|mata265(x,y,z)},aCab,aItens,3)
							nModulo := nModuloOld
                            If lMsErroAuto
   	                           MostraErro()
	                           DisarmTransaction()
	                           Return .F. 
	                           //Break  - Alex Borges 09/06/2014 - Chamado 298390           
                            EndIf

                      Endif
                      DbSelectArea("SDA")
                      DbSetOrder(2)
                      DbSkip()
           End   
        Endif
     Endif
     Endif
     DbSelectArea("NOT")
     DbSkip()     
End   
Return(.t.)



Static function GerInternos(_cDeposit,_xEndTer)

Local _aMata := {}

//Felipe (MRC) - 18/11/11 - Novo TM valorizado especifico para baixa do saldo no almoxarifado do deposito fechado
Local _xTmSai := GetNewPar("CE_BXAMZEX","") //(Tipo de Movimentação Remessa Valorizada - Armazem Externo)
//Felipe (MRC) - 18/11/11 - Variavel de controle se eh mesmo mes da saida
Local _lMesmoMes := .T.

IncProc("Gerando os movimentos internos...")

PBA->(dbSetorder(1))
PBA->(DbSeek(xFilial("PBA")+TFAT2->PBB_CODONS+__cUserID))

SD1->(dbsetorder(3))
SD1->(dbseek(xfilial("SD1")+dtos(_ddtnfe)+_cNota+_cSerie+_cCli+_cLja))

While !SD1->(eof())  .and. SD1->D1_DOC=_cNota    .and. SD1->D1_SERIE=_cSerie ;
                      .and. SD1->D1_FORNECE=_cCli .and. SD1->D1_LOJA=_cLja ;
                      .and. SD1->D1_EMISSAO=_dDtnfe
      
	//Felipe (MRC) - 18/11/11 - Verifica se o retorno e de outro mes
	_lMesmoMes := .T.
	_aAreaSF2  := SF2->(GetArea())
	dbSelectArea("SF2")
	dbSetOrder(1)
	If dbSeek( xFilial("SF2") + SD1->D1_NFORI + SD1->D1_SERIORI )
		If Alltrim(Str(Month(SF2->F2_EMISSAO))) + Alltrim(Str(Year(SF2->F2_EMISSAO))) <> Alltrim(Str(Month(SD1->D1_DTDIGIT))) + Alltrim(Str(Year(SD1->D1_DTDIGIT)))
			_lMesmoMes := .F.
		EndIf
	EndIf
	RestArea(_aAreaSF2)
	
	SB1->(dbsetorder(1))
 	SB1->(DbSeek(xFilial("SB1")+SD1->D1_COD))
      
	IF SB1->B1_LOCALIZ == "S"
		//Felipe (MRC) - 18/11/11 - Se o TM estiver no parametro e for mes diferente da siada executa movimento valorizado, senao executa como antes (custo pelo medio)					
		// Alex Borges - 24/02/15 - Chamado 314747 - Acrescentado no array _aMata o campo D3_CUSTO2
		If !Empty(_xTmSai) .AND. !_lMesmoMes    	
	         _aMata:= {{"D3_TM"     ,_xTmSai         ,nil},;
                      {"D3_COD"     ,SD1->D1_COD     ,nil},;
                      {"D3_QUANT"   ,SD1->D1_QUANT   ,nil},;
					  {"D3_CUSTO1"  ,SD1->D1_CUSTO   ,NIL},;					                      
                      {"D3_CUSTO2"  ,SD1->D1_CUSTO2  ,NIL},;					                      
                      {"D3_LOCAL"   ,_cLocDfec       ,nil},;
                      {"D3_LOCALIZ" ,_xEndTer 		 ,nil},;
		              {"D3_ORIGEM"  , XFILIAL("SD3")+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_ITEM, NIL},;
                      {"D3_EMISSAO" ,dDataBase		 ,nil}}    	
		Else
	         _aMata:= {{"D3_TM"     ,"503",nil},;
                      {"D3_COD"    ,SD1->D1_COD ,nil},;
                      {"D3_QUANT"  ,SD1->D1_QUANT,nil},;
                      {"D3_LOCAL"  ,_cLocDfec,nil},;
                      {"D3_LOCALIZ",_xEndTer 		,nil},;
		              {"D3_ORIGEM"  , XFILIAL("SD3")+SD1->D1_DOC+SD1->D1_SERIE+SD1->D1_ITEM, NIL},;
                      {"D3_EMISSAO",dDataBase		,nil}}
        
		EndIf
		
		lMSErroAuto := .F.
		lMSHelpAuto := .T.
		MSEXECAUTO({|x|MATA240(x)},_aMata)

         If lMsErroAuto
   	        MostraErro()
   	        DisarmTransaction() // Alex Borges 09/06/2014 - Chamado 298390
	        Return .F.
	        Exit // Alex Borges 09/06/2014 - Chamado 298390
         EndIf

         /*If lMSErroAuto // Alex Borges 09/06/2014 - Chamado 298390
	        Return (.F.)
         EndIf*/
      endif   

      SD1->(DbSkip())
End
                 
Return (.T.)



Static Function  fTransf(_cDoc,_cPedido,_xEndter)

Local aTransf:={}

Aadd(aTransf ,  {_cDoc,dDataBase})
       
DbSelectArea("NOT")
DbGotop()

While !EOF()
   DbSelectArea("SB1")
   DbSeek(xFilial("SB1")+NOT->PRODUTO)
   IF SB1->B1_LOCALIZ == "S" .and. NOT->PEDIDO=_cPedido
       Aadd(aTransf , {NOT->PRODUTO,;
       SB1->B1_DESC,;
       SB1->B1_UM,;
       NOT->ALMO2,;
       _xEndter,;
       NOT->PRODUTO,;
       SB1->B1_DESC,;
       SB1->B1_UM,;
       NOT->ALMOX,;
       _xEndter,;
       criavar('D3_NUMSERI'),;
       criavar('D3_LOTECTL'),; //lote
       criavar('D3_NUMLOTE'),; //sublote
       dDataBase,;
       criavar("D3_POTENCI"),; //potencia do lote
       NOT->QTDE,;
       criavar("D3_QTSEGUM"),; //Qtde2.Un.Medida
       criavar("D3_ESTORNO"),; //Estorno?
       criavar("D3_NUMSEQ"),;
       criavar('D3_LOTECTL') }) //lote

    Endif
    DbSelectArea("NOT")
    DbSkip()
End	

lMSHelpAuto := .T.
lMSErroAuto := .F.
SX3->(DbSetOrder(1))
MSExecAuto({|x| MATA261(x)},aTransf)
	
If lMsErroAuto                     
   Return(.f.)
EndIf       
Return (.t.)     
