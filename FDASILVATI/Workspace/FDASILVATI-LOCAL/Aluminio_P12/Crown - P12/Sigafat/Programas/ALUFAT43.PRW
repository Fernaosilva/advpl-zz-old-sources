#INCLUDE "PROTHEUS.CH"
#INCLUDE "DBTREE.CH"
#include "MSGRAPHI.CH"
#include "SIGAWIN.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "RWMAKE.CH"        // incluido pelo assistente de conversao do AP5 IDE em 09/09/99
#include "topconn.ch"
#include 'Ap5Mail.ch'

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ALUFAT43  ºAutor  ³Luiz Cesar Silva    º Data ³  10/06/08   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Geracao de arquivo EDI - Armazem Externo                   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ Especifico Crown                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºLuiz Cesar³13102008³Correcao tamanho de Nota Fiscal                    º±±
±±ÌÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¹±±
±±ºLuiz Cesar³13052008³Revisao NFE                                        º±±
±±ÌÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¹±±
±±ºLuiz Cesar³16062010³Correcao envio arquivo via FTP                     º±±
±±ÌÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¹±±
±±ºFelipe MRC³09/04/13³Ajuste para envio de e-mails com autenticacao con- º±±
±±º          ³        ³forme chamado 266412 							  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User function ALUFAT43(_cNota,_cSerie)

Local _cxFilial:=xFilial("CB0")

Local _cQuery := ""

Local _aHd0 := {}  // Header Arquivo   0 EDI
Local _aHd1 := {}  // Header Documento 1 EDI  
Local _aDet := {}  // Detalhe EDI
Local _aTr1 := {}  // Trailler EDI

Local _aHdpr0  := {} // Header Arquivo de Produto
Local _aDetPr1 := {} // Detalhe de Produto

Local _cCliArm := GETMV("CE_CLIARM") 
Local _cCliSF2 := ""
                        
Local _cNomeEDI := ""
Local _cxData := ""

Local _nxSeq := 0


// Luiz Cesar - 13/05/2009 - Retirado ajuste do tamanho da NF
SF2->(dbSetOrder(1))
SF2->(dbSeek(xFilial("SF2")+_cNota+_cSERIE))

_cCliSF2 := SF2->F2_CLIENTE+SF2->F2_LOJA

// EXECUTA APENAS PARA O ARMAZEM COLUMBIA

if _cCliSF2 <> _cCliArm
   return 
endif      
           
SA1->(dbsetorder(1))
SA1->(dbseek(xfilial("SA1")+SF2->F2_CLIENTE+SF2->F2_LOJA))

// GERA PROXIMO NUMERO DE PROCESSO

If SELECT("TRBXPR")<>0
   TRBXPR->(dbclosearea())
EndIf

_cQuery := "SELECT MAX(PAB_A_PROC) PAB_A_PROC FROM " + RetSqlName("PAB")
_cQuery += " WHERE PAB_FILIAL = '" + xFilial("PAB") + "'"
_cQuery += " AND   PAB_A_ARM = '" + _cCliSF2 + "'"
_cQuery += " AND   D_E_L_E_T_ <> '*' "
DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBXPR", .F., .F. )

TRBXPR->(dbgotop())

_cPRDEP := STRZERO(VAL(TRBXPR->PAB_A_PROC)+1,6)

// GRAVA NUMERO DO PROCESSO NA NOTA FISCAL GERADA
if Reclock("SF2",.F.)                   
   SF2->F2_A_PRDEP := _cPRDEP
   SF2->(MsUnlock())
endif

_cxData := substr(dtos(SF2->F2_EMISSAO),3,6)

// GERA NOME DO ARQUIVO EDI
_cNomeEDI := U_CalcNomeEDI(".DES",_cCliSF2,_cxData)
     
// GERA ARRAY CABECALHO ARQUIVO EDI      

aadd(_aHd0,{"0",;                     // Tipo de Registro - tam. 1
           STRZERO(VAL(SM0->M0_CGC),15),;            // CNPJ de Origem   - tam. 15
           STRZERO(VAL(SA1->A1_CGC),15),;       // CNPJ do Destino  - tam. 15
           SM0->M0_INSC+SPACE(20-LEN(SM0->M0_INSC)),;           // Inscricao Estadual - tam. 20
           "02"})                  // Identificacao do tipo de Lay-out - 02 Prev. Descarga NFA

// GERA ARRAY CABECALHO DOCUMENTO

// Luiz Cesar - Correcao tamanho da nota (SF2->F2_DOC) considera apenas 6 digitos - 08/06/2010

aadd(_aHd1,{"1",;                              // Tipo de Registro - tam. 1
           SF2->F2_SERIE,;                     // Serie do Documento - tam. 3
           substr(SF2->F2_DOC,4,6),;                       // Documento          - tam. 6
           gravadata(SF2->F2_EMISSAO,.f.,5),;  // Emissao            - tam. 8
           " ",;                               // Indicador Transportadora - tam. 1
           space(15),;                         // CNPJ da Transportadora - tam. 15
           "I",;                               // Indicador Inclusao - tam. 1
           space(9),;
           space(9),;
           space(10),;
           space(30),;
           space(15),;
           space(40),;
           space(50),;
           space(15),;
           space(20),;
           " ",;
           space(50),;
           space(50),;
           space(2),;
           space(8)})

If SELECT("TRBDF")<>0
   TRBDF->(dbclosearea())
EndIf

// BUSCA ETIQUETAS GERADAS PELA NOTA FISCAL

_cQuery := "SELECT * FROM "+RetSqlName("CB0")+" " 
_cQuery += "WHERE CB0_FILIAL = '"+xFilial("CB0") + "' "
_cQuery += "  AND CB0_NFSAI = '" + SF2->F2_DOC+ "' AND CB0_SERIES = '" +SF2->F2_SERIE+ "' "
_cQuery += "  AND D_E_L_E_T_ <> '*' "
_cQuery += "ORDER BY CB0_FILIAL,CB0_CODPRO "

_cQuery := ChangeQuery(_cQuery)

DbUseArea(.T., "TOPCONN", TCGenQry(,,_cQuery), 'TRBDF', .F., .T.)

TRBDF->(Dbgotop())            

_nseq := 0
While !TRBDF->(eof()) 

   _cCodpro := TRBDF->CB0_CODPRO       
   
   SD2->(dbsetorder(3))   
   SD2->(dbseek(xfilial("SD2")+SF2->F2_DOC+SF2->F2_SERIE+SF2->F2_CLIENTE+SF2->F2_LOJA+TRBDF->CB0_CODPRO))  
   
   SB1->(dbsetorder(1))
   SB1->(dbseek(xfilial("SB1")+TRBDF->CB0_CODPRO))        
           
   SB5->(dbsetorder(1))
   SB5->(dbseek(xfilial("SB5")+TRBDF->CB0_CODPRO))        
              
   // VERIFICAR TIPO DE MERCADORIA E TIPO DE EMBALAGEM
   _cUnid  := "0037"
   _cTpEmb := "0014"
   // VERIFICAR TABELA ESPECIFICA DE CLASSIFICACAO FISCAL
   _cClsFis := "0459"
   
   PAB->(dbsetorder(2))
   if !PAB->(dbseek(xFilial("PAB")+_cCliSF2+_cCodPro))

      // GERA ARRAY CABECALHO ARQUIVO EDI DO PRODUTO     

      aadd(_aHdPr0,{"0",;           // Tipo de Registro - tam. 1
           STRZERO(VAL(SM0->M0_CGC),15),;            // CNPJ de Origem   - tam. 15
           STRZERO(VAL(SA1->A1_CGC),15),;       // CNPJ do Destino  - tam. 15
           ALLTRIM(SM0->M0_INSC)+SPACE(20-LEN(ALLTRIM(SM0->M0_INSC))),;           // Inscricao Estadual - tam. 20
           "01"})                   // Identificacao do tipo de Lay-out - 01 CADASTRO DE PRODUTOS
           
      aadd(_aDetPr1,{"1",;               // Tipo de Registro      - tam 1
           ALLTRIM(SB1->B1_COD)+SPACE(25-LEN(ALLTRIM(SB1->B1_COD))),;                 // Codigo do Produto     - tam 25
           _cUnid,;                      // Unidade de Medida     - tam 4 
           _cTpEmb,;                     // Tipo de Embalagem     - tam 4
           space(7),;                    // Codigo ONU            - tam 7
           substr(SB1->B1_DESC,1,60),;   // Descricao do Produto  - tam 60
           "0",;                         // Indicador de Romaneio - tam 1 - 
           _cClsfis+SPACE(16),;                    // Classificacao Fiscal  - tam 20
           "00000",;                     // Aliquota IPI          - tam 5
           "00000",;                     // Aliquota ICMS            - tam 5
           strzero(SB5->B5_QPA*10000,8),;                 // Quantidade por embalagem - tam 8
           space(9),;
           space(4),;
           space(4),;
           space(4),;
           space(5),;
           space(5),;
           "I",;                         // Objetivo - tam 1 - I-Inclusao
           "0",;                         // Indicador de Controle detalhado
           "1",;                         // Indicador de controle de Lote - tam 1 - 1 Obrigatorio
           "0",;                         // Indicador fracionar
           "0",;                         // Sem identificacao de saida
           "0",;                         // Identificacao de data de validade
           "0",;                         // FEFO rigido
           space(20),;                   // Codigo EAN
           space(20),;                   // Codigo EAN 128
           space(60)})                   // Divisao do Produto

   endif
        
   While !TRBDF->(eof()) .and. _ccodpro=TRBDF->CB0_CODPRO
            
      // TRATAR TABELA ESPECIFICA UNIDADE DE MEDIDA
      // TRATAR TABELA ESPECIFICA ORIGEM DA MERCADORIA
         
      _cOrigMerc := "00"

      _nseq := _nseq + 1
                                   
      // GERA DETALHE POR DOCUMENTO
      aadd(_adet,{"2",;                          // TIPO DE REGISTRO 2 DETALHE - TAM 1
                 ALLTRIM(TRBDF->CB0_CODPRO)+SPACE(25-LEN(ALLTRIM(TRBDF->CB0_CODPRO))),;               // CODIGO DO PRODUTO - TAM 25
                 _cUnid,;                        // UNIDADE DE MEDIDA - TAM 04
                 strzero(TRBDF->CB0_QTDE*10000,12),;                 // QUANTIDADE - TAM 12
                 strzero(SD2->D2_PRCVEN*10000,19),;                // PRECO UNITARIO - TAM 19    
                 strzero(TRBDF->CB0_QTDE*SD2->D2_PRCVEN*10000,19),;  // PRECO TOTAL - TAM 19          
                 "00000",;                       // PERCENTUAL ICMS - TAM 5 - PREENCHER COM ZERO
                 "00000",;                       // PERCENTUAL IPI - TAM 5 - PREENCHER COM ZERO
                 repl("0",19),;                  // VALOR DO IPI - TAM 19 - PREENCHER COM ZERO  
                 ALLTRIM(TRBDF->CB0_CODETI)+SPACE(20-LEN(ALLTRIM(TRBDF->CB0_CODETI))),;               // NUMERO DO LOTE DO CLIENTE - TAM 20 
                 space(8),;                      // DATA DE VALIDADE - TAM 8    
                 SPACE(12),;                     // CLASSIFICACAO FISCAL - TAM 12
                 _cOrigMerc,;                    // ORIGEM DA MERCADORIA - TAM 2
                 " ",;                           // INDICADOR DE SAIDA IDENTIFICADA 0 NAO 1 SIM - TAM 1
                 strzero(_nseq,6,0),;            // SEQUENCIA
                 space(30)})                     // CODIGO DO ESTOQUE DO CLIENTE  

      PAB->(dbsetorder(1))
      IF !PAB->(dbseek(xfilial("PAB")+SF2->F2_CLIENTE+SF2->F2_LOJA+TRBDF->CB0_CODETI)) .AND. ;
         PAB->(Reclock("PAB",.T.))

         // GERA REGISTRO NA TABELA PAB
         PAB->PAB_FILIAL := xFilial("PAB")
         PAB->PAB_A_ARM    := SF2->F2_CLIENTE+SF2->F2_LOJA
         PAB->PAB_A_ETIQ   := TRBDF->CB0_CODETI
         PAB->PAB_A_DNFO   := SF2->F2_EMISSAO
         PAB->PAB_A_NFOR   := SF2->F2_DOC   
         PAB->PAB_A_SERO   := SF2->F2_SERIE
         PAB->PAB_A_PROC   := SF2->F2_A_PRDEP
         PAB->PAB_IDENTB   := SD2->D2_IDENTB6
         PAB->PAB_A_PROD   := TRBDF->CB0_CODPRO
         PAB->PAB_A_QTD    := TRBDF->CB0_QTDE
         PAB->PAB_A_US     := Substr(cUsername,1,len(PAB->PAB_A_US)) 
         PAB->PAB_A_ST     := "T" 
         PAB->(MsUnlock())
      
      Endif

      TRBDF->(dbskip())
   end // FIM DA LEITURA DAS ETIQUETAS                                                                          
                                                       
End
         
// GERA TRAILLER DO DOCUMENTO
aadd(_atr1,{"9",;                                     // TIPO DE REGISTRO 9 RODAPE - TAM 1
           if(_nseq<99,strzero(_nseq,2,0),"99"),;     // NUMERO DE ITENS DO DOCUMENTO  - TAM 2
           STRZERO(SF2->F2_VALBRUT*10000,19),;        // TOTAL DO DOCUMENTO - TAM 19
           STRZERO(SF2->F2_VALMERC*10000,19),;        // TOTAL DAS MERCADORIAS - TAM 19
           repl("0",19)})                             // VALOR BASE DE ICMS - TAM 19

// GRAVA EDI
_cArqRem := _cNomeEDI
U_GRVARQ(_aHd0,_aHd1,_aDet,_aTr1,_cNomeEDI)

_cArqPro := ""
// GRAVA ARQUIVO DE PRODUTO
IF !EMPTY(_aDetpr1)                   
   _cNomeEDI := substr(_cNomeEDI,1,6)+".PRO"
   U_GRVPRO(_aHdpr0,_aDetpr1,_cNomeEDI)
   _cArqPro := _cNomeEDI
endif

PAB->(dbsetorder(3))
if PAB->(dbseek(xfilial("PAB")+SF2->F2_CLIENTE+SF2->F2_LOJA+SF2->F2_SERIE+SF2->F2_DOC))   
   While !PAB->(eof()) .AND. SF2->F2_A_PRDEP = PAB->PAB_A_PROC            
         if PAB->(Reclock("PAB",.F.))            
            PAB->PAB_A_EDIR := _cArqRem            
            PAB->(MsUnlock())
         endif      
         PAB->(dbskip())
   end      
endif

// Luiz Cesar - Correção envio do FTP - 16/06/2010
EnvEDI(_cArqRem,_cArqPro)

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³    ENVEDI ³ Autor ³ Luiz Cesar           ³ Data ³ 01-12-2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Envio Arquivo EDI                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso                                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±³Luiz Cesar³16/06/2010³Revisao Conexao FTP, p/qualquer falha envia email³  ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function EnvEDI(_cArqRem, _cArqPro)

Local _cServer  := GETMV("CE_SRVRES")   //"ftpang.mclaneco.com.br" - Servidor FTP Resende
Local _cUser    := GETMV("CE_USRES")   //"crown" - Usuario FTP Resende
Local _cPass    := GETMV("CE_PASSRES") //"na61tdtx" - Senha FTP Resende    
Local _cDir     := GETMV("CE_DIRRESR") //"RECEBE" - Diretorio Recebimento dos Arquivos pelo FTP Resende    
Local _cDirGrav := GETMV("CE_LOCARQ") //"SYSTEM" - Diretorio Gravacao dos arquivos EDI Resende    
Local _cArqOrig := ""
Local _cArqDest := ""

FTPDisconnect()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Variável Global identificadora da existência de um FireWall ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

lFireWall := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Conecta ao Servidor FTP ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ            

_lConnected := FTPConnect ( _cServer,, _cUser, _cPass )

If !_lConnected
   //	Alert( "", "Falha de conexão ao servidor FTP...", {"OK"} )

    if EnvTxt(Alltrim(_cArqRem))
       _lConnected := .t.
    endif

Else

   if FTPDirChange(_cDir) 
   
      if !empty(Alltrim(_cArqRem))
         _cArqDest := _cArqRem
         _cArqOrig := _cDirGrav+alltrim(_cArqRem)

// Luiz Cesar - 16/06/2010 - Correcao para erro de conexao FTP 
         if !FTPUPLOAD(_cArqOrig,_cArqDest)
            // Alert('Problemas ao copiar arquivo!')	
            _lConnected := .f.

            if EnvTxt(Alltrim(_cArqRem))
               _lConnected := .t.
            endif
         endif            
      endif   

      if !empty(Alltrim(_cArqPro))
         _cArqDest := _cArqPro
         _cArqOrig := _cDirGrav+alltrim(_cArqPro)

// Luiz Cesar - 16/06/2010 - Correcao para erro de conexao FTP 
         if !FTPUPLOAD(_cArqOrig,_cArqDest)
            // Alert('Problemas ao copiar arquivo!')	            
            _lConnected := .f.                          
            
            if EnvTxt(Alltrim(_cArqRem))
               _lConnected := .t.
            endif
         endif                      
      endif   
   else

// Luiz Cesar - 16/06/2010 - Correcao para erro de conexao FTP 
       if EnvTxt(Alltrim(_cArqRem))
          _lConnected := .t.
       endif
   Endif

Endif

Return _lConnected

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³PROGRAMA: ³ EnvTxt   ³ Autor ³ Luiz Cesar Silva      ³ Data ³ 01/12/08 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³DESCRI€O:³ Funcao para Enviar Arquivo Texto                           ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³SINTAXE:  ³ Chamada padr„o para programas em RDMake. 		          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³USADO EM: ³ ACD / Crown CBV                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³	        ATUALIZACOES SOFRIDAS DESDE A CONSTRU€O INICIAL.		      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³  PROGRAMADOR  ³  DATA  ³ ALTERACAO OCORRIDA 				          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³				  ³		   ³                                              ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

Static Function EnvTxt(_cArqTxt)

Local _cServer   := GETMV("MV_RELSERV")
Local _cAccount  := GETMV("MV_RELACNT")
Local _cEnvia    := GETMV("CE_ENVRES")  // 'informatica@crowncork.com.br'
Local _cRecebe   := GETMV("CE_RECRES")  // "salmeida@crowncork.com.br;jpizarro@mclaneco.com.br"   
Local _cPassword := GETMV("MV_RELPSW")
Local _cLocArq   := GETMV("CE_LOCARQ")

//Felipe - 09/04/2013 - envio de e-mails com autenticacao - Chamado 266412 ----------
Local _lAuth     := GetMV( 'MV_RELAUTH',, .F. ) // Tem Autenticacao ?
Local _lConectou := .T.                         // Informa se conectou servidor SMTP
Local _lRet2     := .T.                         // Controle da autenticacao
//-----------------------------------------------------------------------------------
    
Local _nI        := 1
Local _cMensagem := ''
Local _cTos
Local _cRet := .f.            
Local _cFiles := ''

_cMensagem := 'Em anexo EDI (REMESSA) da  Nota Fiscal '+ SF2->F2_DOC + ' Serie ' + SF2->F2_SERIE

CONNECT SMTP SERVER _cServer ACCOUNT _cAccount PASSWORD _cPassword Result _lConectou

If _lConectou
	
	//Felipe - 09/04/2013 - envio de e-mails com autenticacao - Chamado 266412
	If _lAuth
		// Primeiro tenta fazer a Autenticacao de E-mail utilizando o e-mail completo
		If ! ( _lRet2 := MailAuth( _cAccount, _cPassword )	 )
			// Se nao conseguiu fazer a Autenticacao usando o E-mail completo,
			// tenta fazer a autenticacao usando apenas o nome de usuario do E-mail
			If !_lRet2
				nA := At( '@', _cAccount )
				_cAccount := If( nA > 0, SubStr( _cAccount, 1, nA - 1 ), _cAccount )
				If !( _lRet2  := MailAuth( _cAccount, _cPassword ) )
					ApMsgAlert( 'Não conseguiu autenticar conta ( ' + _cAccount + ' ) ')
					DISCONNECT SMTP SERVER
					Return  .F.
				EndIf			
			EndIf
		EndIf
	EndIf
	//------------------------------------------------------------------------------------
	
	_cFiles :=  _cLocArq+_cArqTxt
	
	SEND MAIL FROM _cEnvia;
	TO _cRecebe;
	SUBJECT 'EDI da (REMESSA) NF '+ SF2->F2_DOC + ' Serie ' + SF2->F2_SERIE ;
	BODY _cMensagem ;
	ATTACHMENT _cFiles;
	RESULT _lEnviado
   	
	DISCONNECT SMTP SERVER Result _lDisConectou
	
Endif

Return(.t.)

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³  ERASEEDI ³ Autor ³ Luiz Cesar           ³ Data ³ 01-12-2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Envio Arquivo EDI                                             ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso                                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function EraseEDI(_cArqRem, _cArqPro)

Local _cServer  := GETMV("CE_SRVRES")   //"ftpedi.columbia.com.br" - Servidor FTP Resende
Local _cUser    := GETMV("CE_USRES")   //"crown" - Usuario FTP Resende
Local _cPass    := GETMV("CE_PASSRES") //"na61tdtx" - Senha FTP Resende    
Local _cDir     := GETMV("CE_DIRRESR") //"RECEBE" - Diretorio Recebimento dos Arquivos pelo FTP Resende    
Local _cArqDest := ""

FTPDisconnect()

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Variável Global identificadora da existência de um FireWall ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

lFireWall := .F.

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³  Conecta ao Servidor FTP ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ            

_lConnected := FTPConnect ( _cServer,, _cUser, _cPass )

If !_lConnected
	Aviso( "", "Falha de conexão ao servidor FTP...", {"OK"} )
Else

   if FTPDirChange(_cDir) 
   
      if !empty(Alltrim(_cArqRem))
         _cArqDest := _cArqRem

         if !FTPERASE(_cArqDest)
            ApMsgInfo('Problemas ao excluir arquivo!')	
            _lConnected := .f.
         endif
      endif   

      if !empty(Alltrim(_cArqPro))
         _cArqDest := _cArqPro

         if !FTPERASE(_cArqDest)
            ApMsgInfo('Problemas ao excluir arquivo!')	
            _lConnected := .f.
         endif
      endif   
   
   Endif

Endif

Return _lConnected

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³    GRVDES ³ Autor ³ Luiz Cesar           ³ Data ³ 12-06-2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Processa a gravacao do texto                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso                                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß

//Local cArquivo := CriaTrab(,.F.)

*/
User Function GRVARQ(_aHd0,_aHd1,_aDet,_aTr1,_cNomeEDI)
LOCAL cDirDocs   := MsDocPath()
Local nHandle
Local cCrLf 	:= Chr(13) + Chr(10)
Local nX
Local _aCont
Local _nCabec

//ProcRegua(Len(_aDET)+2)     

//nHandle := MsfCreate(cDirDocs+"\"+_cNomeEDI,0)

nHandle := MsfCreate(_cNomeEDI,0)


If nHandle > 0
	
	// Grava o cabecalho do arquivo
//	IncProc("Aguarde! Gerando arquivo de integração EDI...") //

    // GRAVANDO CABECALHO DO ARQUIVO EDI
    _aLinha := _aHd0[1]
    FOR _nlinha := 1 to Len(_aLinha)                                
        fWrite(nHandle, _aHd0[1,_nlinha] )
    Next
  	fWrite(nHandle, cCrLf ) // Pula linha    

    // GRAVANDO CABECALHO DO DOCUMENTO
    _aLinha := _aHd1[1]    
    FOR _nlinha := 1 to Len(_aLinha)                                
        fWrite(nHandle, _aHd1[1,_nlinha] )
    Next
  	fWrite(nHandle, cCrLf ) // Pula linha    
	
    // GRAVANDO LINHAS DE DE DETALHE
    _aLinha := _aDet[1]   
    For _nx := 1 to Len(_aDet)   
        FOR _nlinha := 1 to Len(_aLinha)                                
            fWrite(nHandle, _aDet[_nx,_nlinha] )
        Next
  	    fWrite(nHandle, cCrLf ) // Pula linha    
  	Next

    // GRAVANDO TRAILLER DO DOCUMENTO
    _aLinha := _aTr1[1]    
    FOR _nl := 1 to Len(_aLinha)                                
        fWrite(nHandle, _aTr1[1,_nl] )
    Next
  	fWrite(nHandle, cCrLf ) // Pula linha    

	fClose(nHandle)
	
Else
	MsgAlert( "Falha na criação do arquivo" ) //
Endif

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³    GRVPRO ³ Autor ³ Luiz Cesar           ³ Data ³ 12-06-2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Processa a gravacao do texto                                  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso                                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/
User Function GRVPRO(_aHdPr0,_aDetPR1,_cNomeEDI)
LOCAL cDirDocs   := MsDocPath()
//Local cArquivo := CriaTrab(,.F.)
Local nHandle
Local cCrLf 	:= Chr(13) + Chr(10)
Local nX
Local _aCont
Local _nCabec

//ProcRegua(Len(_aDETPR1)+2)

nHandle := MsfCreate("\"+_cNomeEDI,0)

If nHandle > 0
	
	// Grava o cabecalho do arquivo

    // GRAVANDO CABECALHO DO ARQUIVO EDI
    _aLinha := _aHdPr0[1]
    FOR _nlinha := 1 to Len(_aLinha)                                
        fWrite(nHandle, _aHdPr0[1,_nlinha] )
    Next
  	fWrite(nHandle, cCrLf ) // Pula linha    

    // GRAVANDO LINHAS DE DE DETALHE
    _aLinha := _aDetPr1[1]   
    For _nx := 1 to Len(_aDetPr1)   
        FOR _nlinha := 1 to Len(_aLinha)                                
            fWrite(nHandle, _aDetPr1[_nx,_nlinha] )
        Next
  	    fWrite(nHandle, cCrLf ) // Pula linha    
  	Next

	fClose(nHandle)
	
Else
	MsgAlert( "Falha na criação do arquivo" ) //
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡ao    ³CalcNomeEDI³ Autor ³ Luiz Cesar           ³ Data ³ 12-06-2008 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡ao ³Calcula o Nome do Arquivo EDI                                 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso                                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/

                 
User Function CalcNomeEdi(_cExt,_cCliSF2,_cxData)

Local _cQuery   := ""
Local _cNomeEDI := ""
Local _nxSeq    := 0


If SELECT("TRBXNUM")<>0
   TRBXNUM->(dbclosearea())
EndIf

// CALCULA O NOME DO ARQUIVO EDI COM BASE NA DATA exemplo: 08060101.DES

IF   _cExt = ".DES"    // EDI REMESSA
     _cQuery := "SELECT MAX(PAB_A_EDIR) PAB_A_EDIR FROM " + RetSqlName("PAB")
ELSEIF _cExt = ".VEN"  // EDI VENDA
     _cQuery := "SELECT MAX(PAB_A_EDIV) PAB_A_EDIV FROM " + RetSqlName("PAB")
ENDIF

_cQuery += " WHERE PAB_FILIAL = '" + xFilial("PAB") + "'"
_cQuery += " AND   PAB_A_ARM = '" + _cCliSF2 + "'"
// LUIZ CESAR - Considerar registros deletados para nao repetir o nome do arquivo
//_cQuery += " AND   D_E_L_E_T_ <> '*' "
DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBXNUM", .F., .F. )

TRBXNUM->(dbgotop())

IF     _cExt =".DES"
   _cNomeEDI := TRBXNUM->PAB_A_EDIR
elseif _cExt =".VEN"
   _cNomeEDI := TRBXNUM->PAB_A_EDIV
endif   

if     ALLTRIM(_cxData) > ALLTRIM(substr(_cnomeEDI,1,6))    
                    
       _cNomeEDI := _cxData + "01" + _cExt
elseif ALLTRIM(_cxDATA) = ALLTRIM(substr(_cnomeEDI,1,6))

       _nxSeq := val(substr(_cNomeEDI,7,2)) + 1
       _nxSeq := strzero(_nxSeq,2)
       _cNomeEDI := _cxData + _nxSeq + _cExt  
elseif ALLTRIM(_cxDATA) < ALLTRIM(substr(_cnomeEDI,1,6))

       If SELECT("TRBXNUM")<>0
          TRBXNUM->(dbclosearea())
       EndIf

       IF     _cExt = ".DES"    // EDI REMESSA
              _cQuery := "SELECT MAX(PAB_A_EDIR) PAB_A_EDIR FROM " + RetSqlName("PAB")
       ELSEIF _cExt = ".VEN"  // EDI VENDA
              _cQuery := "SELECT MAX(PAB_A_EDIV) PAB_A_EDIV FROM " + RetSqlName("PAB")
       ENDIF  
       
       _cQuery += " WHERE PAB_FILIAL = '" + xFilial("PAB") + "'"
       _cQuery += " AND   PAB_A_ARM = '" + _cCliSF2 + "'"
       
       IF     _cExt = ".DES"    // EDI REMESSA
              _CQuery += " AND   SUBSTR(PAB_A_EDIR,1,6)='"+_cxData+"'"
       ELSEIF _cExt = ".VEN"  // EDI VENDA      
              _CQuery += " AND   SUBSTR(PAB_A_EDIV,1,6)='"+_cxData+"'"
       ENDIF       
       
       _cQuery += " AND   D_E_L_E_T_ <> '*' "
       DbUseArea( .T., "TopConn", TCGenQry(,,_cQuery), "TRBXNUM", .F., .F. )
       
       TRBXNUM->(dbgotop())
       if !TRBXNUM->(EOF())

          IF     _cExt =".DES"
                 _cNomeEDI := TRBXNUM->PAB_A_EDIR
          elseif _cExt =".VEN"
                 _cNomeEDI := TRBXNUM->PAB_A_EDIV
          endif   
          
          _nxSeq := val(substr(_cNomeEDI,7,2)) + 1
          _nxSeq := strzero(_nxSeq,2)
          _cNomeEDI := _cxData + _nxSeq + _cExt  
       else 
          _cNomeEDI := _cxData + "01" +_cExt
       endif                             
endif       
       
Return(_cNomeEDI)
