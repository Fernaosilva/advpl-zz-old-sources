#Include "fileio.ch"
#Include "Protheus.ch"
#Include "GPEM1700.CH"
#define CRLF Chr(13)+Chr(10)                       

/*                                                                            
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ GPEM700  ºAutor  ³Kelly Soares               ³  05/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc      ³ Consignicao em folha de pagamento (Generico)				  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±³			ATUALIZACOES SOFRIDAS DESDE A CONSTRU€AO INICIAL.			  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Programador ³ Data	³ BOPS ³  Motivo da Alteracao 					  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±|Kelly S.    |24/05/06|------| Tratamento para decimais do campo VALOR. ³±±
±±|Kelly S.    |24/05/06|------| Nova pergunta na importacao,para usuario ³±±
±±|            |        |      | informar o tipo do valor no layout.	  ³±±
±±|Kelly S.    |12/06/06|------| Novo campo para informar verba de desc.  ³±±
±±|            |        |      | na rescisao.                             ³±±
±±|Kelly S.    |14/06/06|------| Criar novos campos automaticamente.      ³±±
±±|Kelly S.    |10/07/06|------| Novas perguntas para informar conteudo de³±±
±±|            |        |      | codigo remessa/retorno e tipo de pagto,  ³±±
±±|            |        |      | a ser enviados no arquivo remessa.       ³±±
±±³Luiz Gustavo|12/01/07³Melhor³Inclusao da funcao MenuDef() para versao  ³±± 
±±³      	   ³--------³------³9.12.                                     ³±±
±±|Kelly S.    |23/01/07|104692| Alteradas as funcoes fImpFolha, fBuscaSRC³±±
±±|            |        |      | e fVlrParc p/ tratar todas as matriculas ³±±
±±|            |        |      | de cada CPF.                             ³±±
±±|Kelly S.    |29/01/07|105471| Alteradas as funcoes Gpm700processa,     ³±±
±±|            |        |      | fManutTRB e fGeraArq para tratar qtdes   ³±±
±±|            |        |      | e valores de parcelas consignadas e nao  ³±±
±±|            |        |      | consignadas e enviar no arquivo remessa. ³±±
±±³Erika       ³26/05/08³------³Alteracao do CH e nome do pergunte para   ³±±
±±³            ³        ³      ³compatibilizar dicionarios Mexico e R 1.2.³±±
±±|Marcelo     |23/04/09|006022| Alteradas as funcoes Gpm700processa e    ³±±
±±|            |        |  2009| fGeraArq, e incluida a funcao GP700ALT p/³±±
±±|            |        |      | inserir no arquivo de saida conteudos    ³±±
±±|            |        |      | especificos do arquivo de configuracao.  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³      COMPATILIZACAO - Ajustes realizados a partir de FNCS Brasil      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±|Renata E.   |26/04/07|123986| Ajuste na funcao fBuscaSrc	para tratar	  ³±±
±±|            |        |      | varios emprest. de um mesmo funcionario  ³±±
±±|			   |	    |      | no arquivo de envio da remessa			  ³±±
±±|Renata E.   |29/05/07|123986| Incluido Help nas Perguntas e ajuste     ³±±
±±|            |        |      | nos parametros em espanhol               ³±±
±±|Renata E.   |20/06/07|127723| Ajuste na funcao fImpFolha, para tratar  ³±±
±±|            |        |      | varios emprestimos de um mesmo funcion.  ³±±
±±|            |        |      | nos lactos futuros.                      ³±±
±±|Renata E.   |06/07/07|126845| Inclusao help no campo de Codigo Remessa ³±±
±±|            |        |      | e Tipo de Pagamento em Gerar Remessa     ³±±
±±|Renata E.   |10/06/07|146118| * Ajuste em fGeraArq(), no HEADER LOTE,  ³±±
±±|            |        |      |  p/paginar o Tipo de Pagto informado nos ³±±
±±|			   |        |      | parametros da geracao da remessa, na     ³±±
±±|            |        |      | posicao informado no cadastro da remessa.³±±
±±|            |        |      | * Ajuste em fGeraArq(), na geracao do    ³±±
±±|            |        |      | TRAILER ARQUIVO, pois este registro      ³±±
±±|            |        |      | estava sendo paginado identico ao do     ³±±
±±|            |        |      | TRAILER de LOTE.                         ³±±
±±|Renata E.   |12/06/07|146118| * Incluida pergunta "Consistir Valores"  ³±±
±±|            |        |      |  na geracao da remessa (retorno p\banco).³±±
±±|            |        |      | * Ajuste em fBuscaSrc(), para quando     ³±±
±±|            |        |      | pergunta acima for preenchida com SIM e  ³±±
±±|			   |        |      | valor calculado no SRC->RC_VALOR, for    ³±±
±±|            |        |      | maior que o valor da parcela do arquivo  ³±±
±±|            |        |      | de retorno do Banco, apresentar pergunta ³±±
±±|            |        |      | para usuario decidir se envia na remessa ³±±
±±|            |        |      | valor da parcela ou zero.                ³±±
±±|Renata E.   |18/06/08|147820| Ajuste em fGeraArq(), TRAILER DE LOTE,   ³±±
±±|			   |        |      | nos campos de valor total consignado e   ³±±
±±|            |        |      | valor total nao consignado (casas        ³±±
±±|            |        |      | decimais )                               ³±±
±±|Marcelo     |01/09/08|151901| Ajuste em Gpm700processa() para fechar as³±±
±±|            |        |      | tabelas SRC e SRK apos a geracao do log  ³±±
±±|            |        |      | de ocorrencias.                          ³±±
±±|Luciana S.  |27/11/08|155302| Ajuste em Gpm700processa() para gerar o  ³±± 
±±|            |        |      | registro tipo 5 no CNAB modelo 2 para    ³±±
±±|            |        |      | arquivo de retorno de emprestimo         ³±±
±±|            |        |      | consignado.                              ³±±
±±|Leandro Dr. |12/01/09|155056| Incluido Ponto de Entrada GPM70001 para  ³±± 
±±|            |        |      | manipulacao dos dados gravados nas       ³±±
±±|            |        |      | tabelas SRC e SRK.                       ³±±
±±|Renata E.   |31/07/09|19195/| Ajuste em fImpFolha, incluindo tratamento³±±
±±|            |        |  2009| para gravacao no SRC qdo selecionada     ³±±
±±|            |        |      | opcao de "Adicionar"					  ³±±
±±|Tiago Malta |07/01/10|00280/| Alterado o conteudo da variavel cFilDesc ³±±
±±|            |        |  2010| para space(FWGETTAMFILIAL).		      ³±±
±±|            |        |      | Retirado a criação dos grupo de perguntas³±±
±±|            |        |      | GPE700A e GPE700B.                       ³±±
±±|Christiane V|16/04/10|08448/|Inclusão do tratamento de Item Contábil e ³±±
±±|            |        |2010  |Classe de Valor                           ³±±
±±|Rodrigo L.  |14/01/11|00145/|Ajuste para nova interface 11. Com        ³±±
±±|            |        |2011  |E reescrita das janelas que ainda         ³±±
±±|            |        |      |possuem Barra de botões, para             ³±±
±±|	           |	    |	   |utilização da Enchoicebar.                ³±±
±±|Tiago Malta |06/07/11|15115/|Alterado as telas para a versao p11.5.    ³±±
±±|	           |	    |2011  |                                          ³±±
±±|Tiago Malta |08/07/11|14528/|Alterado a chamada das funções fcopia     ³±±
±±|	           |	    |2011  |e fcolar.                                 ³±±
±±|A. Shibao   |08/05/13|THB669|Replica do ajuste na busca da tabela SRC  ³±±
±±|			   |		|      |e da tabela SRK, ajuste no processo de    ³±±
±±|            |        |      |no processo de substituicao e adicionar   ³±± 
±±|            |        |      |registros durante a importacao, feito  o  ³±±
±±|            |        |      |tratamento para o numero da parcela 	  ³±±
±±|Mariana M.  |07/03/14|TILDV4|Ajuste na rotina de empréstimo consignado ³±±
±±|            |        |      |para funcionários que possuam mais que 3  ³±± 
±±|            |        |      |lançamentos.          			          ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß/*/
Function GPEM700()

Local aArea			

Local cPath		:= ""
Local cPath1	:= ""
Local cPath2	:= ""
Local cArqBkp	:= ""
Local cArquivo	:= "RHLAYOUT"
Local cArqDbf  	:= cArquivo+GetDBExtension()
Local cArqNtx	:= cArquivo+OrdBagExt()
Local cIndCond	:= "TRB_BANCO+TRB_LAYOUT"
Local cDriver 	:= "DBF"
Local aFixe		:= {}
Local aFields	:= {}

Private cBanco, cNome, nLayout, cArqConf, cRemRet, cTipoPag, cCPF, cParcela, cValor, cVerba, cConsQtd, cNConsQtd, cConsVal, cNConsVal

Private aRotina := MenuDef() // ajuste para versao 9.12 - chamada da funcao MenuDef() que contem aRotina
     				  
Private cCadastro := OemToAnsi(STR0024) //"Consignacao em Folha de Pagamento"

Private cArqDados := ""

Private aModelo	:= {}
Private aCores	:= { { "TRB->TRB_BANCO<>''" , 'BR_VERDE' } }

DBSELECTAREA('SRA')
AAREA := GetArea()

AADD( aModelo , { "1" , oEmToAnsi(STR0017) } ) // Cnab Padrao
AADD( aModelo , { "2" , oEmToAnsi(STR0018) } ) // Cnab Modelo 2
AADD( aModelo , { "3" , oEmToAnsi(STR0019) } ) // Sispag

AADD( aFields , { 'TRB_BANCO' , 'C',  03, 0 } ) 
AADD( aFields , { 'TRB_NOME'  , 'C',  20, 0 } )
AADD( aFields , { 'TRB_LAYOUT', 'C',  01, 0 } )
AADD( aFields , { 'TRB_CONFIG', 'C', 150, 0 } )
AADD( aFields , { 'TRB_POSCPF', 'C',  03, 0 } ) // Posicao CPF
AADD( aFields , { 'TRB_POSPAR', 'C',  03, 0 } ) // Posicao Parcela
AADD( aFields , { 'TRB_POSVAL', 'C',  03, 0 } ) // Posicao Valor da Parcela
AADD( aFields , { 'TRB_VERBA' , 'C',  03, 0 } ) // Verba para desconto em folha
AADD( aFields , { 'TRB_VERRES', 'C',  03, 0 } ) // Verba para desconto em rescisao
AADD( aFields , { 'TRB_REMRET', 'C',  03, 0 } ) // Remessa/Retorno
AADD( aFields , { 'TRB_TIPOPG', 'C',  03, 0 } ) // Tipo de Pagamento (Averbacao, Manutencao, Consignacao)
AADD( aFields , { 'TRB_QTCON' , 'C',  03, 0 } ) // Posicao Qtde Total Consignado (Parcelas)
AADD( aFields , { 'TRB_QTNCON', 'C',  03, 0 } ) // Posicao Qtde Total Nao Consignado (Parcelas)
AADD( aFields , { 'TRB_VLCON' , 'C',  03, 0 } ) // Posicao Valor Total Consignado
AADD( aFields , { 'TRB_VLNCON', 'C',  03, 0 } ) // Posicao Valor Total Nao Consignado

AADD( aFixe   , { STR0025 , 'TRB_BANCO' , 'C',  03, 0 , '!@' } )
AADD( aFixe   , { STR0026 , 'TRB_NOME'  , 'C',  20, 0 , '!@' } )
AADD( aFixe   , { STR0027 , 'TRB_LAYOUT', 'C',  01, 0 , '!@' } )
AADD( aFixe   , { STR0028 , 'TRB_CONFIG', 'C', 150, 0 , '!@' } )
AADD( aFixe   , { STR0055 , 'TRB_POSCPF', 'C',  03, 0 , '!@' } )
AADD( aFixe   , { STR0084 , 'TRB_POSPAR', 'C',  03, 0 , '!@' } )
AADD( aFixe   , { STR0029 , 'TRB_POSVAL', 'C',  03, 0 , '!@' } )
AADD( aFixe   , { STR0030 , 'TRB_VERBA' , 'C',  03, 0 , '!@' } )
AADD( aFixe   , { STR0141 , 'TRB_VERRES', 'C',  03, 0 , '!@' } )
AADD( aFixe   , { STR0146 , 'TRB_REMRET', 'C',  03, 0 , '!@' } )
AADD( aFixe   , { STR0147 , 'TRB_TIPOPG', 'C',  03, 0 , '!@' } )
AADD( aFixe   , { STR0150 , 'TRB_QTCON' , 'C',  03, 0 , '!@' } )
AADD( aFixe   , { STR0151 , 'TRB_QTNCON', 'C',  03, 0 , '!@' } )
AADD( aFixe   , { STR0152 , 'TRB_VLCON' , 'C',  03, 0 , '!@' } )
AADD( aFixe   , { STR0153 , 'TRB_VLNCON', 'C',  03, 0 , '!@' } )

If !File(cArqDbf)

	DbCreate(cArqDbf,aFields)        
	dbUseArea(.T.,__LocalDriver,cArqDbf,"TRB")	
		
Else
	
	// Monta o path do arquivo de acordo com Mp8Srv.ini
	cPath1 := GetPvProfString( GetEnvServer(),"RootPath","",GetAdv97() )
	cPath2 := GetPvProfString( GetEnvServer(),"StartPath","",GetAdv97() )
	cPath  := cPath1 + cPath2
	
	nPos  := At("\\",cPath)
	If nPos > 0
		cPath := SubStr(cPath,1,nPos-1) + SubStr(cPath,nPos+1)
	Endif
	If Right(cPath,1) != "\"
		cPath += "\"
	Endif

	MsOpenDbf(.T.,__LocalDriver,cArqDbf,"TRB", .T., .F.)
	If TRB->( Type("TRB_VERRES") ) == "U" .OR. ;
	   TRB->( Type("TRB_REMRET") ) == "U" .OR. ;
	   TRB->( Type("TRB_TIPOPG") ) == "U" .OR. ;
	   TRB->( Type("TRB_QTCON" ) ) == "U" .OR. ;
	   TRB->( Type("TRB_QTNCON") ) == "U" .OR. ;
	   TRB->( Type("TRB_VLCON" ) ) == "U" .OR. ;
	   TRB->( Type("TRB_VLNCON") ) == "U"
	
		TRB->( DbCloseArea() )
		
		cArqBkp := RetArq(cDriver,cArquivo+".#DB",.F.)

		FErase(cArqBkp)

		FRename(cPath+cArqDbf,cPath+cArqBkp)

		FErase(cArqNtx)
			
		// Cria o novo arquivo
		DbCreate(cArqDbf,aFields)        
			
		// Abre o novo arquivo e faz append do backup
		MsOpenDbf(.T.,__LocalDriver,cArqDbf,"TRB",.T.,.F.)
		DbSelectArea("TRB")
		MyAppend("TRB",cArqBkp)
			    
	Endif	
	
Endif
                     
If !File( cArqNtx )
	IndRegua( "TRB", cArqNtx, cIndCond,,, STR0048 )  //"Aguarde"
Else 
	Set Index To (cArqNtx)
Endif

mBrowse( 6 , 1 , 22 , 75 , 'TRB' , aFixe , 'TRB_BANCO' ,,, 2 , aCores )

TRB->( DbCloseArea() )

RestArea( aArea )
	
Return


/*                                                                            
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ fManutTRB    º Autor ³ Kelly Soares          ³  06/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Inclusao e alteracao de registro na tabela rhlayout.dbf    º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEM700                                          		  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fManutTRB(cAlias,nReg,nOpcx)
                   
Local aArea 	:= GetArea()

Local oDlg
Local oMain
Local oGroup
Local oLayout       
Local oVerba
Local oVerbaRes
Local oBtn

Local nX
Local nOpca		:= 0	  
Local nPos1		:= 0
Local lAppend	:= .F.
Local aCombo	:= {}

Local cTitulo	:= If( nOpcx = 1 , STR0031 , If( nOpcx = 2 , STR0032 , STR0033 ) ) 

Local bSet15   := {||}
Local bSet24   := {||}
Local aButtons := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaração de arrays para dimensionar tela		         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}

Private aVerbas := {}

Private cBanco		:= space(003)
Private cNome		:= space(025)
Private cLayout		:= space(001)
Private cArqConf	:= space(150)
Private cPosCPF		:= space(003)
Private cPosPar		:= space(003)
Private cPosVal		:= space(003)
Private cPosCod		:= space(003)
Private cPosPag		:= space(003)
Private cVerba		:= space(003)
Private cDVerba		:= space(050)
Private cVerbaRes	:= space(003)
Private cDVerbaRes	:= space(050)
Private cQtdeCon	:= space(003)
Private cQtdeNCon	:= space(003)
Private cValorCon	:= space(003)
Private cValorNCon	:= space(003)

SRV->( DbSelectArea("SRV") )
SRV->( DbSetOrder(1) )
SRV->( DbGoTop() )

While !SRV->( Eof() )
	aAdd( aVerbas , { SRV->RV_COD , SRV->RV_DESC } )
	SRV->( DbSkip() )
Enddo

For nX := 1 to len(aModelo)
	aAdd( aCombo , aModelo[nX,1] + "=" + aModelo[nX,2] )
Next nX   

If nOpcx = 2
	cBanco	 	:= TRB->TRB_BANCO
	cNome	 	:= TRB->TRB_NOME
	cArqConf 	:= TRB->TRB_CONFIG
	cPosCPF	 	:= TRB->TRB_POSCPF
	cPosPar	 	:= TRB->TRB_POSPAR
	cPosVal	 	:= TRB->TRB_POSVAL
	cPosCod	 	:= TRB->TRB_REMRET
	cPosPag	 	:= TRB->TRB_TIPOPG
	cVerba	 	:= TRB->TRB_VERBA
	cVerbaRes 	:= TRB->TRB_VERRES
	cQtdeCon 	:= TRB->TRB_QTCON
	cQtdeNCon 	:= TRB->TRB_QTNCON
	cValorCon 	:= TRB->TRB_VLCON
	cValorNCon 	:= TRB->TRB_VLNCON
	fSelVerba(@cVerba,@cDVerba,1)
	fSelVerba(@cVerbaRes,@cDVerbaRes,1)
Endif
 
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta as Dimensoes dos Objetos         					   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aAdvSize		:= MsAdvSize()
aAdvSize[5]		:=	550 //horizontal
aAdvSize[3]		:=	278 // LARGURA
aAdvSize[4]		:=	220  // ALTURA	
aAdvSize[6]		:=  460 //Vertical
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 3 , 3 }
aAdd( aObjCoords , { 000 , 030 , .T. , .F. } )
aAdd( aObjCoords , { 000 , 015 , .T. , .F. } )
aAdd( aObjCoords , { 000 , 045 , .T. , .F. } )	
aAdd( aObjCoords , { 000 , 035 , .T. , .F. } )		
aAdd( aObjCoords , { 000 , 035 , .T. , .F. } )			
aAdd( aObjCoords , { 000 , 035 , .T. , .F. } )				
aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )
	
DEFINE MSDIALOG oDlg TITLE cTitulo FROM aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMain PIXEL
	
	@aObjSize[1][1]+5,aObjSize[1][2]+5 Say OemToAnsi(STR0025)+":" OF oDlg PIXEL 
	@aObjSize[1][1]+15,aObjSize[1][2]+5 MSGET cBanco SIZE 30,10 OF oDlg PIXEL 

	@aObjSize[1][1]+5,aObjSize[1][2]+55 Say OemToAnsi(STR0026)+":" OF oDlg PIXEL 
	@aObjSize[1][1]+15,aObjSize[1][2]+55 MSGET cNome SIZE 100,10 OF oDlg PIXEL 

	@aObjSize[1][1]+5,aObjSize[1][2]+180 Say OemToAnsi(STR0027)+":" OF oDlg PIXEL 
	@aObjSize[1][1]+15,aObjSize[1][2]+180 MSCOMBOBOX oLayout VAR cLayout ITEMS aCombo SIZE 60,10 OF oDlg PIXEL	
	
	If nOpcx = 2
		nPos1 := Ascan( aCombo , { |x| Left(x,1) = TRB->TRB_LAYOUT } )
		If nPos1 > 0
			oLayout:nAt := nPos1
		Endif	
	Endif

	@aObjSize[2][1]+5,aObjSize[2][2]+5  Say OemToAnsi(STR0028)+":" OF oDlg PIXEL 
	@aObjSize[2][1]+5,aObjSize[2][2]+80  MSGET cArqConf SIZE 80,10 OF oDlg PIXEL 
	@aObjSize[2][1]+5,aObjSize[2][2]+170  BUTTON "..." SIZE 12,10 ACTION ( fGetArqDados(@cArqConf) ) OF oDlg PIXEL 
    
	// ----- Verbas para desconto -----
	@aObjSize[3][1],aObjSize[3][2] GROUP oGroup TO aObjSize[3][3],aObjSize[3][4] PROMPT oEmToAnsi(STR0142) OF oDlg PIXEL 
	
	// FOLHA
	@aObjSize[3][1]+10,aObjSize[3][2]+10 Say OemToAnsi(STR0143) OF oDlg PIXEL 		
	@aObjSize[3][1]+10,aObjSize[3][2]+40 MSGET cVerba SIZE 30,10 ON CHANGE ( fSelVerba(@cVerba,@cDVerba,1) ) OF oDlg PIXEL 
	@aObjSize[3][1]+77,aObjSize[3][2]+150 BTNBMP oBtn RESOURCE "btpesq" NO BORDER SIZE 025,025 ACTION fSelVerba(@cVerba,@cDVerba,2)  OF oDlg PIXEL ADJUST
	@aObjSize[3][1]+10,aObjSize[3][2]+100 MSGET oVerba VAR cDVerba SIZE 120,10 OF oDlg PIXEL WHEN .F.

	// RESCISAO
	@aObjSize[3][1]+25,aObjSize[3][2]+10 Say OemToAnsi(STR0144) OF oDlg PIXEL 	
	@aObjSize[3][1]+25,aObjSize[3][2]+40 MSGET cVerbaRes SIZE 30,10 ON CHANGE ( fSelVerba(@cVerbaRes,@cDVerbaRes,1) )  OF oDlg PIXEL
	@aObjSize[3][1]+107,aObjSize[3][2]+150 BTNBMP oBtn RESOURCE "btpesq"  NO BORDER SIZE 025,025 ACTION fSelVerba(@cVerbaRes,@cDVerbaRes,2) OF oDlg PIXEL ADJUST
	@aObjSize[3][1]+25,aObjSize[3][2]+100 MSGET oVerbaRes VAR cDVerbaRes SIZE 120,10 OF oDlg PIXEL WHEN .F.
   
	// ----- Posicoes no Layout -----
	@aObjSize[4][1],aObjSize[4][2] GROUP oGroup TO aObjSize[4][3],aObjSize[4][4] PROMPT oEmToAnsi(STR0056) OF oDlg PIXEL
             
	// REMESSA/RETORNO
	@aObjSize[4][1]+10,aObjSize[4][2]+10 Say OemToAnsi(STR0148)+":"  OF oDlg PIXEL
	@aObjSize[4][1]+20,aObjSize[4][2]+10 MSGET cPosCod SIZE 35,7	 OF oDlg PIXEL

	// TIPO PAGTO
	@aObjSize[4][1]+10,aObjSize[4][2]+80 Say OemToAnsi(STR0149)+":"  OF oDlg PIXEL
	@aObjSize[4][1]+20,aObjSize[4][2]+80 MSGET cPosPag SIZE 35,7	 OF oDlg PIXEL

	// CPF
	@aObjSize[4][1]+10,aObjSize[4][2]+150 Say OemToAnsi(STR0057)+":"  OF oDlg PIXEL
	@aObjSize[4][1]+20,aObjSize[4][2]+150 MSGET cPosCPF SIZE 35,7  OF oDlg PIXEL
           
	// ----- Parcela(s) -------------
	@aObjSize[5][1],aObjSize[5][2] GROUP oGroup TO aObjSize[5][3],aObjSize[5][4] PROMPT oEmToAnsi(STR0154) OF oDlg PIXEL

	// NUMERO
	@aObjSize[5][1]+10,aObjSize[5][2]+10 Say OemToAnsi(STR0155)+":"  OF oDlg PIXEL
	@aObjSize[5][1]+20,aObjSize[5][2]+10 MSGET cPosPar SIZE 35,7  OF oDlg PIXEL

	// QTDE CONSIG.
	@aObjSize[5][1]+10,aObjSize[5][2]+80 Say OemToAnsi(STR0150)+":"  OF oDlg PIXEL
	@aObjSize[5][1]+20,aObjSize[5][2]+80 MSGET cQtdeCon SIZE 35,7  OF oDlg PIXEL

	// QTDE NAO CONSIG.
	@aObjSize[5][1]+10,aObjSize[5][2]+150 Say OemToAnsi(STR0151)+":"  OF oDlg PIXEL
	@aObjSize[5][1]+20,aObjSize[5][2]+150 MSGET cQtdeNCon SIZE 35,7  OF oDlg PIXEL
                     
	// ----- Valor(es) --------------
	@aObjSize[6][1],aObjSize[6][2] GROUP oGroup TO aObjSize[6][3],aObjSize[6][4] PROMPT oEmToAnsi(STR0158) OF oDlg PIXEL

	// VALOR
	@aObjSize[6][1]+10,aObjSize[6][2]+10 Say OemToAnsi(STR0058)+":" OF oDlg PIXEL
	@aObjSize[6][1]+20,aObjSize[6][2]+10 MSGET cPosVal SIZE 35,7 OF oDlg PIXEL

	// TOTAL CONSIG.
	@aObjSize[6][1]+10,aObjSize[6][2]+80 Say OemToAnsi(STR0152)+":" OF oDlg PIXEL
	@aObjSize[6][1]+20,aObjSize[6][2]+80 MSGET cValorCon SIZE 35,7 OF oDlg PIXEL

	// TOTAL NAO CONSIG.
	@aObjSize[6][1]+10,aObjSize[6][2]+150 Say OemToAnsi(STR0153)+":" OF oDlg PIXEL
	@aObjSize[6][1]+20,aObjSize[6][2]+150 MSGET cValorNCon SIZE 35,7 OF oDlg PIXEL
               
	bSet15	:= {|| If (fTRBTudoOk(cAlias,nReg,nOpcx),oDlg:End(),) }
	bSet24	:= {|| oDlg:End()}
	
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, bSet15, bSet24) CENTERED

RestArea(aArea)

Return


/*                                                                            
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ fTRBTudoOk   º Autor ³ Kelly Soares          ³  09/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Checa os dados informados e grava na tabela.               º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEM700                                          		  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fTRBTudoOk(cAlias,nReg,nOpcx)

Local lOk  := .T.         
Local cMsg := ""


	If Empty(AllTrim(cBanco))
		cMsg := STR0025                                          	
	ELseif Empty(AllTrim(cNome))
		cMsg := STR0026
	ELseif Empty(AllTrim(cArqConf))
		cMsg := STR0028
	ELseif Empty(AllTrim(cPosCPF))
		cMsg := STR0055
	ELseif Empty(AllTrim(cPosVal))
		cMsg := STR0029
	ELseif Empty(AllTrim(cVerba))
		cMsg := STR0145
	Endif

	If !( cMsg == '' )

		lOk := .F.
		Alert(oEmToAnsi(STR0049)+oEmToAnsi(cMsg))

	Else

		lAppEnd := If (nOpcx == 1,.T.,.F.)
		RecLock(cAlias,lAppEnd)
	
		TRB->TRB_BANCO	:= cBanco
		TRB->TRB_NOME	:= cNome
		TRB->TRB_LAYOUT	:= cLayout
		TRB->TRB_CONFIG	:= cArqConf
		TRB->TRB_POSCPF	:= StrZero(Val(cPosCPF),3)
		TRB->TRB_POSPAR	:= StrZero(Val(cPosPar),3)
		TRB->TRB_POSVAL	:= StrZero(Val(cPosVal),3)
		TRB->TRB_REMRET	:= StrZero(Val(cPosCod),3)
		TRB->TRB_TIPOPG	:= StrZero(Val(cPosPag),3)
		TRB->TRB_VERBA	:= cVerba
		TRB->TRB_VERRES	:= cVerbaRes
		TRB->TRB_QTCON	:= cQtdeCon
		TRB->TRB_QTNCON	:= cQtdeNCon
		TRB->TRB_VLCON	:= cValorCon
		TRB->TRB_VLNCON	:= cValorNCon
	
		MsUnlock()
		
	Endif

Return lOk

/*                                                                            
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ fSelVerba    º Autor ³ Kelly Soares          ³  06/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Dialogo para escolha da verba.                             º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEM700                                          		  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fSelVerba(cCodigo		,;	// Codigo da Verba
						  cDescricao	,;	// Descricao da Verba
						  nTipo)			// 1 = Digitacao, 2 = Dialogo para escolha
Local oDlg
Local oFont1
Local oLbx
Local cLbx
Local oBtn1
Local oBtn2
Local bSet15   := {||}
Local bSet24   := {||}

Local nX
Local nPos	  := 0 

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaração de arrays para dimensionar tela		         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {} 

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta as Dimensoes dos Objetos         					   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aAdvSize	 := MsAdvSize()
aAdvSize[5]		:=	550 //horizontal
aAdvSize[3]		:=	278 // LARGURA
aAdvSize[4]		:=	125  // ALTURA	
aAdvSize[6]		:=  280 //Vertical
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 3 , 3 }
aAdd( aObjCoords , { 000 , 010 , .T. , .F. } )
aAdd( aObjCoords , { 000 , 000 , .T. , .T. , .T. } )
aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )
  
If nTipo = 1

	nPos := Ascan( aVerbas , { |x| x[1] == AllTrim(cCodigo) } )	
	If nPos > 0
		cDescricao := aVerbas[nPos,2]	
	Else
		cDescricao := ""		
	Endif

Else

	DEFINE FONT oFont1  NAME "Arial"        SIZE 7,16 BOLD
    DEFINE MSDIALOG oDlg FROM aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] TITLE OemToAnsi(STR0043) PIXEL 
			
		@ aObjSize[1][1],aObjSize[1][2] SAY oEmToAnsi(STR0044)SIZE 200,007 OF oDlg PIXEL FONT oFont1

		@ aObjSize[2][1],aObjSize[2][2] LISTBOX oLbx VAR cLbx FIELDS HEADER oEmToAnsi(STR0045), oEmToAnsi(STR0046) ;
		ON DBLCLICK ( cCodigo := aVerbas[oLbx:nAt,1] , cDescricao := aVerbas[oLbx:nAt,2] , oDlg:End() );
		SIZE aObjSize[2][3],aObjSize[2][4] OF oDlg PIXEL 
	 		oLbx:SetArray(aVerbas)
			oLbx:LHSCROLL := .F.
			oLbx:LVSCROLL := .T.						
	
			// Posiciona o listbox na verba atual 
			For nX := 1 to len(aVerbas)
				If aVerbas[nX,1] == AllTrim(cCodigo)
					oLbx:nAt := nX   
					nX := len(aVerbas)
				Endif
			Next nX
	
			oLbx:bLine := { || { aVerbas[oLbx:nAt,1] , aVerbas[oLbx:nAt,2] } }
	
		bSet15 := {||cCodigo := aVerbas[oLbx:nAt,1] , cDescricao := aVerbas[oLbx:nAt,2] , oDlg:End()}
		bSet24 := {||oDlg:End()}
		
	ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg, bSet15, bSet24) CENTERED

Endif

Return


/*                                                                            
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ fExcTRB      º Autor ³ Kelly Soares          ³  06/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Exclui um registro da tabela rhlayout.dbf                  º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEM700                                          		  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fExcTRB(cAlias,nReg,nOpcx)
                                
IF MsgYesNo( STR0047 ) //"Confirma a exclusao deste item?"

	RecLock(cAlias,.F.)
	dbDelete()
	MsUnlock()

Endif

Return

                                
                  
/*                                                                            
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ fChamaProc   º Autor ³ Kelly Soares          ³  05/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Permite selecionar um arquivo de retorno a ser processado. º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEM700                                          		  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fChamaProc(cAlias,nReg,nOpcx)

cBanco		:= 	TRB->TRB_BANCO
cNome		:= 	TRB->TRB_NOME
nLayout		:= 	Val(TRB->TRB_LAYOUT)
cArqConf	:= 	TRB->TRB_CONFIG
cRemRet		:= 	TRB->TRB_REMRET
cTipoPag	:= 	TRB->TRB_TIPOPG
cCPF 		:= 	TRB->TRB_POSCPF
cParcela	:= 	TRB->TRB_POSPAR
cValor		:= 	TRB->TRB_POSVAL
cVerba		:= 	TRB->TRB_VERBA
cConsQtd	:= 	TRB->TRB_QTCON
cNConsQtd	:= 	TRB->TRB_QTNCON
cConsVal	:= 	TRB->TRB_VLCON
cNConsVal	:= 	TRB->TRB_VLNCON

If fGetArqDados(@cArqDados)
	Processa( { |lEnd| GPM700Processa( nOpcx , nLayout , cArqConf ) , STR0001 } )
Endif

Return
                         

/*                                                                            
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ Gpm700processa  º Autor ³ Kelly Soares       ³  05/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Monta a tela com as informacoes do arquivo de dados.       º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ GPEM700                                          		  º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function Gpm700processa(nOpcx,nModelo,cArqConfig,lEnable)

Local aArea			:= GetArea()
Local aSvKeys		:= GetKeys()

Local bSet15   := {||}
Local bSet24   := {||}

Local nLidos := 0
Local nHdlCampos
Local nHdlDados
Local nHdlSaida
Local nTam
Local nDec   
Local nTamLinha
Local nX, nY
Local nComeco
Local nPos
Local nCont 		:= 0
Local nOrdem		:= 0
Local nMaxLin		:= 0
Local cFile
Local cUsado		:= ""
Local cAlerta		:= ""
Local cNovoValor	:= ""
Local cResto		:= ""
Local lFirst             
Local cConteudo     := ""

// -- variaveis para modelo SISPAG --------------
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ A - Header Arquivo       ³ 
	//³ B - Header  Lote         ³
	//³ D - Trailer Lote         ³
	//³ F - Trailer Arquivo      ³
	//³ G - Segmento I           ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local cHeadArq  	:= "A"
Local cTraiArq  	:= "F"
Local cHeadLote 	:= "B"
Local cTraiLote 	:= "D"
Local cDetaG    	:= "G"
// ----------------------------------------------

// -- variaveis para modelo CNAB 2 --------------
Local aHeader2		:= {}
Local aDetalhe2		:= {}
Local aTrailler2	:= {}
Local nTrailler		:= 0
Local nTag2			:= 0
// ----------------------------------------------

Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjCoords 	:= {}
Local aObjSize		:= {}

// -- variaveis para atualizacao de parametros --
Local aHelpP		:= {}
Local aHelpI		:= {}
Local aHelpE		:= {}
// ----------------------------------------------

Local aRegs	   		:= {}  

Local bCopy		:= { || NIL }			//-- Botao Copiar
Local bPaste	:= { || NIL }			//-- Botao Colar 
Local bDetalhes := { || fVlrParc( aCols[n,nCpCPF+1] , cChave ) }
Local bOk	    := { || fImpFolha(aList,aHeader) }
Local bSalvar   := { || fGeraArq(cArqSaida) }
Local aCopyTab	:= {} 
Local aButtons  := {}

DEFAULT lEnable		:= .T.

// -- Arrays que armazenam Header e Trailler ----
Private aHDArq		:= {}
Private aTRArq		:= {}
Private aArqConfig  := {}
// ----------------------------------------------

// -- variaveis para opcao 5 = Gerar Remessa ----
Private cX1Proc		:= ""
Private cX1Periodo	:= ""
Private cX1NumPag	:= ""
Private cX1Roteiro	:= ""
Private cArqSaida	:= ""
Private cPergRem	:= ""
Private cPergPag	:= ""
Private nConsVlr    := 1
Private lHeader     := .F.
Private lDetalhe    := .F.
Private lTrailler   := .F.
// ----------------------------------------------

Private oGet
Private oLbxArq
Private cLbxArq
Private oCor
Private oOk 		:= LoadBitmap( GetResources(), "LBOK" )
Private oNo 		:= LoadBitmap( GetResources(), "LBNO" )

Private cFormato	:= ""
Private cChave		:= ""
Private cExibe		:= ""
Private nCpCPF		:= 0
Private nCpPAR		:= 0
Private nCpVAL		:= 0
Private nCpCOD		:= 0
Private nOrdCOD		:= 0
Private nTamCOD		:= 0
Private nCpPAG		:= 0
Private nOrdPAG		:= 0
Private nTamPAG		:= 0
Private nCpQTD		:= 0
Private nTamQTD		:= 0
Private nCpQTDN		:= 0
Private nTamQTDN	:= 0
Private nCpVLR		:= 0
Private nTamVLR		:= 0
Private nDecVLR		:= 0
Private nCpVLRN		:= 0
Private nTamVLRN	:= 0
Private nDecVLRN	:= 0
Private nUsado		:= 0
Private nIndSRA		:= 0
Private aCols 		:= {}
Private aColsAux	:= {}
Private aColsTudo	:= {}
Private aHeader		:= {}
Private aList 		:= {}
Private aHead 		:= {}                  

Private cFilDesc	:= space(FWGETTAMFILIAL)
Private cMatDesc	:= ""
Private nValParcela := 0
Private nValCalc    := 0
Private nValNAplic  := 0
Private nQtConsig	:= 0
Private nQtNConsig	:= 0
Private nVlConsig	:= 0
Private nVlNConsig	:= 0

Private oBtnRep
Private oBtnNRep
Private oBtnTodos
Private oBtnParcial

Private oAzul 		:= LoadBitmap( GetResources(), "BR_AZUL" )
Private oVerde 		:= LoadBitmap( GetResources(), "BR_VERDE" )
Private oVermelho	:= LoadBitmap( GetResources(), "BR_VERMELHO" )

Private aRotina     := { { "chamada","Ft320Work",0,4} }

If nOpcx == 5

	If !Pergunte('GPE700B',.T.)
		Return
	Endif
	
	cX1Proc		:= mv_par01   // Processo
	cX1Periodo	:= mv_par02   // Periodo
	cX1NumPag	:= mv_par03   // Num. Pagto
	cX1Roteiro	:= mv_par04   // Roteiro 
	cArqSaida	:= mv_par05   // Arquivo de Saida
	cPergRem	:= mv_par06   // Codigo Remessa
	cPergPag	:= mv_par07   // Tipo Pagamento	   
	nConsVlr	:= mv_par08   // Consistir Valores Calculados
	cChave		:= cX1Periodo+cX1Roteiro+cX1NumPag+cVerba

Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo de configuracao.                              ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
IF !FILE(cArqConfig)
	Help(" ",1,"NOARQPAR")
	Return
Else
	nHdlCampos:=FOPEN(cArqConfig,0+64)
EndIF

             
SX3->( DbSelectArea("SX3") )
SX3->( DbSetorder(1) )
SX3->( DbSeek("SRA02") ) // SRA - Matricula
cUsado := SX3->X3_USADO

Do Case
	Case nModelo == 1 // CNAB PADRAO
		cHeader1	:= CHR(1)
		cTrailler1	:= CHR(3)
	Case nModelo == 2 // CNAB MODELO 2
		cHeader1	:= "H"
		cTrailler1	:= "T"
	Case nModelo == 3 // SISPAG
		cHeader1	:= "AB"
		cTrailler1	:= "DF"
EndCase	

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega configuracoes do arquivo.                            ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

If !( nModelo == 2 ) // Cnab Padrao e Sispag

	nCont  := 0
	nOrdem := 0
	nLidos := 0
	fSeek(nHdlCampos,0,0)
	nTamArq:=FSEEK(nHdlCampos,0,2)
	fSeek(nHdlCampos,0,0)

	While nLidos <= nTamArq
	
		xBuffer:=Space(85)
		FREAD(nHdlCampos,@xBuffer,85)
		cConteudo := UPPER(AllTrim( SubStr(xBuffer,24,60) ))
	
		IF  ( Empty(AllTrim(xBuffer)) ) .or. ;
			( SubStr(xBuffer,1,1) $ cHeader1 ) .or. ;
			( SubStr(xBuffer,1,1) $ cTrailler1 )
			
			If ( SubStr(xBuffer,1,1) $ cHeader1 )
				If SubStr(xBuffer,17,3)	= cRemRet
					nOrdem++
					nCpCOD  := nCont
					nTamCOD := Val(SubStr(xBuffer,20,3)) - Val(SubStr(xBuffer,17,3)) + 1
					nOrdCOD := nOrdem
				ElseIf SubStr(xBuffer,17,3)	= cTipoPag
					nOrdem++
					nCpPAG  := nCont
					nTamPAG := Val(SubStr(xBuffer,20,3)) - Val(SubStr(xBuffer,17,3)) + 1
					nOrdPAG := nOrdem
				Endif
				If "GP700ALT(" $ cConteudo							
					aAdd( aArqConfig , { "H", Val(SubStr(xBuffer,17,3)), Val(SubStr(xBuffer,20,3)), SubStr(cConteudo, 10, Len(cConteudo)-10) } )
					lHeader := .T.
				EndIf
			ElseIf ( SubStr(xBuffer,1,1) $ cTrailler1 )
				If SubStr(xBuffer,17,3)	= cConsQtd
					nCpQTD  := Val(cConsQtd)
					nTamQTD := Val(SubStr(xBuffer,20,3)) - Val(SubStr(xBuffer,17,3)) + 1
				ElseIf SubStr(xBuffer,17,3)	= cNConsQtd
					nCpQTDN  := Val(cNConsQtd)
					nTamQTDN := Val(SubStr(xBuffer,20,3)) - Val(SubStr(xBuffer,17,3)) + 1
				ElseIf SubStr(xBuffer,17,3)	= cConsVal
					nCpVLR  := Val(cConsVal)
					nTamVLR := Val(SubStr(xBuffer,20,3)) - Val(SubStr(xBuffer,17,3)) + 1
					nDecVLR := Val(SubStr(xBuffer,23,1))
				ElseIf SubStr(xBuffer,17,3)	= cNConsVal
					nCpVLRN  := Val(cNConsVal)
					nTamVLRN := Val(SubStr(xBuffer,20,3)) - Val(SubStr(xBuffer,17,3)) + 1
					nDecVLRN := Val(SubStr(xBuffer,23,1))
				Endif							
				If "GP700ALT(" $ cConteudo							
					aAdd( aArqConfig , { "T", Val(SubStr(xBuffer,17,3)), Val(SubStr(xBuffer,20,3)), SubStr(cConteudo, 10, Len(cConteudo)-10) } )
					lTrailler := .T.
				EndIf
			Endif
			
			nLidos+=85
			Loop

		Endif			

		If "GP700ALT(" $ cConteudo							
			aAdd( aArqConfig , { "D", Val(SubStr(xBuffer,17,3)), Val(SubStr(xBuffer,20,3)), SubStr(cConteudo, 10, Len(cConteudo)-10) } )
			lDetalhe := .T.
		Endif			

		nCont++
		nTam := 1+(Val(SubStr(xBuffer,20,3))-Val(SubStr(xBuffer,17,3)))
		nDec := Val(SubStr(xBuffer,23,1))
		aAdd( aHeader , { Substr(xBuffer,2,15) , ;		// TITULO
						  "campo"+StrZero(nCont,2) , ;	// CAMPO
						  "!@" , ;						// PICTURE
						  nTam , ;						// TAMANHO
						  nDec , ;						// DECIMAL
						  "" , ;						// VALID
						  cUsado , ;					// USADO
						  "C" , ;						// TIPO
						  "" , ;						// F3
						  "" } )					
		nLidos+=85          
		nTamLinha := Val(SubStr(xBuffer,20,3)) + 1
		
		If SubStr(xBuffer,17,3)	= cCPF
			nCpCPF := nCont
		ElseIf SubStr(xBuffer,17,3)	= cValor
			nCpVAL := nCont
		ElseIf SubStr(xBuffer,17,3)	= cParcela
			nCpPAR := nCont
		Endif
		
	EndDO
	
Else // Cnab Modelo 2

	nCont  := 0
	nOrdem := 0
	nLidos := 0
	fSeek(nHdlCampos,0,0)
	nTamArq:=FSEEK(nHdlCampos,0,2)
	fSeek(nHdlCampos,0,0)

	While nLidos <= nTamArq
	
		nTag2 := 0
		xBuffer:=Space(502)
		FREAD(nHdlCampos,@xBuffer,502)
				
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Armazena a estrutura do layout.                              ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While SubStr(xBuffer,1,1) == "1"
		
			nTag2 := 1
			
			If SubStr(xBuffer,3,1) == "H"
				aAdd( aHeader2 , SubStr(xBuffer,2,1) )
			Elseif SubStr(xBuffer,3,1) == "D"
				aAdd( aDetalhe2 , SubStr(xBuffer,2,1) )
			Elseif SubStr(xBuffer,3,1) == "T"
				aAdd( aTrailler2 , SubStr(xBuffer,2,1) )
			Endif
	
			nLidos += 502
			If nLidos <= nTamArq
				xBuffer:=Space(502)
				FREAD(nHdlCampos,@xBuffer,502)
			Endif
		
		Enddo
		
	//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
	//³ Armazena os dados do layout.                                 ³
	//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
		While SubStr(xBuffer,1,1) == "2"
		
			nTag2 := 1
			cConteudo := UPPER(AllTrim( SubStr(xBuffer,27,60) )) 

			IF  ( Empty(AllTrim(xBuffer)) ) .or. ;
				( SubStr(xBuffer,3,1) $ cHeader1 ) .or. ;
				( SubStr(xBuffer,3,1) $ cTrailler1 )
				
				If SubStr(xBuffer,3,1) $ cHeader1
				
					If SubStr(xBuffer,20,3)	= cRemRet
						nOrdem++				
						nCpCOD  := Val(cRemRet)
						nTamCOD := Val(SubStr(xBuffer,23,3)) - Val(SubStr(xBuffer,20,3)) + 1
						nOrdCOD := nOrdem
					ElseIf SubStr(xBuffer,20,3)	= cTipoPag
						nOrdem++				
						nCpPAG  := Val(cTipoPag)
						nTamPAG := Val(SubStr(xBuffer,23,3)) - Val(SubStr(xBuffer,20,3)) + 1
						nOrdPAG := nOrdem
					Endif
					If "GP700ALT(" $ cConteudo							
						aAdd( aArqConfig , { "H", Val(SubStr(xBuffer,20,3)), Val(SubStr(xBuffer,23,3)), SubStr(cConteudo, 10, Len(cConteudo)-10) } )
						lHeader := .T.
					EndIf
					
				ElseIf ( SubStr(xBuffer,3,1) $ cTrailler1 )
				
					If SubStr(xBuffer,20,3)	= cConsQtd
						nCpQTD  := Val(cConsQtd)
						nTamQTD := Val(SubStr(xBuffer,23,3)) - Val(SubStr(xBuffer,20,3)) + 1
					ElseIf SubStr(xBuffer,20,3)	= cNConsQtd
						nCpQTDN  := Val(cNConsQtd)
						nTamQTDN := Val(SubStr(xBuffer,23,3)) - Val(SubStr(xBuffer,20,3)) + 1
					ElseIf SubStr(xBuffer,20,3)	= cConsVal
						nCpVLR  := Val(cConsVal)
						nTamVLR := Val(SubStr(xBuffer,23,3)) - Val(SubStr(xBuffer,20,3)) + 1
						nDecVLR := Val(SubStr(xBuffer,26,1))
					ElseIf SubStr(xBuffer,20,3)	= cNConsVal
						nCpVLRN  := Val(cNConsVal)
						nTamVLRN := Val(SubStr(xBuffer,23,3)) - Val(SubStr(xBuffer,20,3)) + 1
						nDecVLRN := Val(SubStr(xBuffer,26,1))
					Endif											
					If "GP700ALT(" $ cConteudo							
						aAdd( aArqConfig , { "T", Val(SubStr(xBuffer,20,3)), Val(SubStr(xBuffer,23,3)), SubStr(cConteudo, 10, Len(cConteudo)-10) } )
						lTrailler := .T.
					EndIf
				Endif
				
				nLidos += 502
				If nLidos <= nTamArq
					xBuffer:=Space(502)
					FREAD(nHdlCampos,@xBuffer,502)
				Endif
				Loop
			Endif			

			If SubStr(xBuffer,3,1) == "D"
            
				If "GP700ALT(" $ cConteudo							
					aAdd( aArqConfig , { "D", Val(SubStr(xBuffer,20,3)), Val(SubStr(xBuffer,23,3)), SubStr(cConteudo, 10, Len(cConteudo)-10) } )
					lDetalhe := .T.
				EndIf
            
				nCont++
				nTam := 1+(Val(SubStr(xBuffer,23,3))-Val(SubStr(xBuffer,20,3)))
				nDec := Val(SubStr(xBuffer,26,1))
				aAdd( aHeader , { Substr(xBuffer,5,15) , ;		// TITULO
								  "campo"+StrZero(nCont,2) , ;	// CAMPO
								  "!@" , ;						// PICTURE
								  nTam , ;						// TAMANHO
								  nDec , ;						// DECIMAL
								  "" , ;						// VALID
								  cUsado , ;					// USADO
								  "C" , ;						// TIPO
								  "" , ;						// F3
								  "" } )					
				nTamLinha := Val(SubStr(xBuffer,23,3)) + 1
				
				If SubStr(xBuffer,20,3)	= cCPF
					nCpCPF := nCont
				ElseIf SubStr(xBuffer,20,3)	= cValor
					nCpVAL := nCont
				ElseIf SubStr(xBuffer,20,3)	= cParcela
					nCpPAR := nCont
				Endif	

			Endif
	
			nLidos += 502
			If nLidos <= nTamArq
				xBuffer:=Space(502)
				FREAD(nHdlCampos,@xBuffer,502)
			Endif
		
		Enddo		
		
		If nTag2 = 0
			nLidos += 502
		Endif
		
	Enddo	

Endif

If Empty(nCpCPF)
	cAlerta := oEmToAnsi(STR0057) //"CPF"
Endif
If Empty(nCpPAR)
	If Empty(cAlerta)
		cAlerta := oEmToAnsi(STR0085) //"Parcela"
	Else
		cAlerta += ", " + oEmToAnsi(STR0085)
	Endif
Endif
If Empty(nCpVAL) 
	If Empty(cAlerta)
		cAlerta := oEmToAnsi(STR0058) //"Valor"
	Else
		cAlerta += ", " + oEmToAnsi(STR0058) //"Valor"
	Endif
Endif	

If !Empty(cAlerta) 
	Alert(oEmToAnsi(STR0136) + " " + Upper(cAlerta) + " " + oEmToAnsi(STR0137))	//"Posição informada para campo XXXXX inválida. Verifique o arquivo de configuração e acerte o cadastro do layout."
	Return
Endif

nUsado := len(aHeader)
lFirst := .T.
            
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Abre o arquivo de dados.                                     ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
If Empty(cArqDados)
	Return
Endif

IF !FILE(cArqDados)
	Alert(STR0006)
	Return
Else
	nHdlDados:=FOPEN(cArqDados,0+64)
EndIF
    
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Carrega dados do arquivo.		                             ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
      
nTrailler	:= nTamLinha * len(aTrailler2) + len(aTrailler2)

nCont		:= 0
nLidos		:= 0
fSeek(nHdlDados,0,0)
nTamArq		:=FSEEK(nHdlDados,0,2)
fSeek(nHdlDados,0,0)

While nLidos <= nTamArq

	xBuffer:=Space(nTamLinha+1)
	FREAD(nHdlDados,@xBuffer,nTamLinha+1)

	// Ignora linha em branco
	If ( Empty(AllTrim(xBuffer)) )
		nLidos+=nTamLinha+1
		Loop
	Endif

	// No CNAB padrao, o detalhe sempre comeca na segunda linha
	If ( nModelo == 1 )
		If( lFirst )
			//Se o Header do arquivo padrao sera alterado conforme o arquivo de layout
			If lHeader
				xBuffer := GP700ALT("H", xBuffer)			
			EndIf
			aAdd( aHDArq , xBuffer ) // Guarda o Header na Array
			nLidos+=nTamLinha+1
			lFirst := .F.
			Loop
		Else
			If ( nLidos+nTamLinha+1 < nTamArq )
				nCont++
				//Se o Detalhe do arquivo padrao sera alterado conforme o arquivo de layout
				If lDetalhe
					xBuffer := GP700ALT("D", xBuffer)
				EndIf
				fGravaLin(nCont,xBuffer)
			Else
				//Se o Trailler do arquivo padrao sera alterado conforme o arquivo de layout
				If lTrailler
					xBuffer := GP700ALT("T", xBuffer)
				EndIf			
				aAdd( aTRArq , xBuffer ) // Guarda o Trailler na Array							
			Endif
		Endif
	Endif

	If ( nModelo == 2 )
	
		If( lFirst ) // Header
		
			//Se o Header do arquivo padrao sera alterado conforme o arquivo de layout
			If lHeader
				xBuffer := GP700ALT("H", xBuffer)			
			EndIf		

			aAdd ( aHDArq , xBuffer ) // Guarda o Header na Array
			aDel ( aHeader2 , len(aHeader2) )
			aSize( aHeader2 , len(aHeader2)-1 )
			nLidos+=nTamLinha+1
			If len(aHeader2) = 0
				lFirst := .F.
			Endif
			Loop

		Else // Detalhe e Trailler

			If ( nLidos+nTrailler < nTamArq )
				nCont++
				
				//Se o Detalhe do arquivo padrao sera alterado conforme o arquivo de layout
				If lDetalhe
					xBuffer := GP700ALT("D", xBuffer)			
				EndIf          
				
				fGravaLin(nCont,xBuffer)
			Else

				//Se o Trailler do arquivo padrao sera alterado conforme o arquivo de layout
				If lTrailler
					xBuffer := GP700ALT("T", xBuffer)			
				EndIf  
			
				aAdd ( aTRArq , xBuffer ) // Guarda o Trailler na Array
				aDel ( aTrailler2 , len(aTrailler2) )
				aSize( aTrailler2 , len(aTrailler2)-1 )
			Endif
			
		Endif		

	Endif
	
	// No SISPAG, considerar apenas o segmento I
	If 	( nModelo == 3 )
		If ( Substr(xBuffer,8,1) == "3" ) .AND. ( Substr(xBuffer,14,1) == "I" )
			nCont++
			//Se o Detalhe do arquivo padrao sera alterado conforme o arquivo de layout
			If lDetalhe
				xBuffer := GP700ALT("D", xBuffer)			
			EndIf			
			fGravaLin(nCont,xBuffer)
		ElseIf ( Substr(xBuffer,8,1) $ "01" )
			//Se o Header do arquivo padrao sera alterado conforme o arquivo de layout
			If lHeader
				xBuffer := GP700ALT("H", xBuffer)			
			EndIf		
			aAdd( aHDArq , xBuffer ) // Guarda o Header na Array									
		ElseIf ( Substr(xBuffer,8,1) $ "59" )
			//Se o Header do arquivo padrao sera alterado conforme o arquivo de layout
			If lTrailler
				xBuffer := GP700ALT("T", xBuffer)			
			EndIf
			aAdd( aTRArq , xBuffer ) // Guarda o Trailler na Array									
		Endif
	Endif
		
	nLidos+=nTamLinha+1
	
EndDO
	
If len(aCols) = 0
	Alert(oEmToAnsi(STR0121))
	Return
Endif

nMaxLin := nCont

If nOpcx == 4  // IMPORTAR ARQUIVO

	aAdd( aHead , "" )
	For nX := 1 to nUsado
		aAdd( aHead , aHeader[nX,1] )
	Next nX
	nUsado := len(aHead)
	
	For nX := 1 to len(aCols)
		aAdd( aList , Array(nUsado+2) )	
		aList[nX,1] := .T.
		For nY := 1 to nUsado
			aList[nX,nY+1] := aCols[nX,nY]
		Next nY
	Next nX
	
Elseif nOpcx == 5 // GERAR REMESSA

	aAdd( aHead , {   ""        , ;		// TITULO
					  "campo01" , ;		// CAMPO
					  "!@BMP"   , ;		// PICTURE
					  1         , ;		// TAMANHO
					  0         , ; 	// DECIMAL
					  ""        , ;		// VALID
					  cUsado    , ;		// USADO
					  "C"       , ;		// TIPO
					  ""        , ;		// F3
					  "" } )					

	For nX := 1 to nUsado		
		aAdd( aHead , { aHeader[nX,1] , aHeader[nX,2] , aHeader[nX,3] , aHeader[nX,4] , aHeader[nX,5] , ;
						aHeader[nX,6] , aHeader[nX,7] , aHeader[nX,8] , aHeader[nX,9] , aHeader[nX,10]} )
	Next nX
	
	aHeader := {}
	aHeader := aClone(aHead)
	nUsado  := len(aHeader)
	
	nVlConsig := 0
	For nX := 1 to len(aCols)

		If ( At( "." , aCols[nX,nCpVAL] ) > 0 , cFormato := "." , If ( At( "," , aCols[nX,nCpVAL] ) > 0 , cFormato := "," , cFormato := "" ) )

		nValParcela := If ( Empty(cFormato) .and. !Empty(aHeader[nCpVal+1][5]) , Val(aCols[nX,nCpVAL])/100 , Val(aCols[nX,nCpVAL]) ) // obter duas casas decimais caso ainda nao as contenha

		aAdd( aList , Array(nUsado+5) )	

		fBuscaSRC( aCols[nX,nCpCPF] , cChave )	

		aList[nX,1] := oCor
		For nY := 1 to nUsado+1
			aList[nX,nY+1] := aCols[nX,nY]
		Next nY
		aList[nX,nUsado+2] := nValParcela	// Valor da Parcela (sem formatacao)
		aList[nX,nUsado+3] := nValCalc		// Valor Descontado (sem formatacao)
		aList[nX,nUsado+4] := cFilDesc		// Filial do registro utilizado para desconto
		aList[nX,nUsado+5] := cMatDesc		// Matricula do registro utilizado para desconto
		
		If nValCalc > 0
			nQtConsig++					
			nVlConsig += nValCalc
		Endif
		
		If nValParcela > nValCalc
			nQtNConsig++
			nVlNConsig += ( nValParcela - nValCalc )
		Endif
		// Formatar valor a ser enviado no arquivo
		If Empty(cFormato) .and. !Empty(aHeader[nCpVal+1][5])
			cNovoValor := StrZero ( nValCalc*100 , aHeader[nCpVAL+1][4] )
		Else			
			If nValCalc > 0
				cResto	:= AllTrim(Str(Mod(nValCalc,NoRound(nValCalc,0))))
			Else 
				cResto	:= "00"
			Endif
			cNovoValor := StrZero ( nValCalc , aHeader[nCpVAL+1][4] - aHeader[nCpVAL+1][5] - 1 ) + cFormato + ;
						  SubStr  ( cResto   , At(cFormato,cResto)+1 )
		Endif

		aList[nX,nCpVAL+1] := cNovoValor
		
	Next nX

	aCols := {}
	aCols := aClone(aList)	
	
Endif

nPos := Ascan(aModelo, {|x| x[1] == Str(nModelo,1) })
         
aAdvSize		:= MsAdvSize()
aInfoAdvSize	:= { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 3 , 3 }
aAdd( aObjCoords , { 000 , 020 , .T. , .F. } )

If nOpcx == 4
	aAdd( aObjCoords , { 000 , 000 , .T. , .T. , .T. } )
Elseif nOpcx == 5
	aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
ENDIF
	
aObjSize		:= MsObjSize( aInfoAdvSize , aObjCoords )
         
DEFINE FONT oBold  NAME "Arial" SIZE 0, -11 BOLD
DEFINE FONT oBold1 NAME "Arial" SIZE 0, -11 
 
DEFINE MSDIALOG oDlgMain TITLE oEmToAnsi(STR0024) FROM aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMainWnd PIXEL
		
	@ aObjSize[1,1] , aObjSize[1,2] GROUP oGroup1 TO aObjSize[1,3] , aObjSize[1,4]*0.10 LABEL OemToAnsi(STR0009) OF oDlgMain PIXEL			// "Data Trans."
	oGroup1:oFont:= oBold1
	If nOpcx == 4
		@ aObjSize[1,1] , aObjSize[1,4]*0.11 GROUP oGroup2 TO aObjSize[1,3], aObjSize[1,4]*0.25 LABEL OemToAnsi(STR0015) OF oDlgMain PIXEL			// "Layout"			
		oGroup1:oFont:= oBold1
		@ aObjSize[1,1] , aObjSize[1,4]*0.26 GROUP oGroup2 TO aObjSize[1,3], aObjSize[1,4]*0.63 LABEL OemToAnsi(STR0007) OF oDlgMain PIXEL			// "Arq. Config."			
		oGroup1:oFont:= oBold1
		@ aObjSize[1,1] , aObjSize[1,4]*0.64 GROUP oGroup2 TO aObjSize[1,3], aObjSize[1,4]      LABEL OemToAnsi(STR0008) OF oDlgMain PIXEL			// "Arq. Dados"			
		oGroup1:oFont:= oBold1
	Elseif nOpcx == 5
		@ aObjSize[1,1] , aObjSize[1,4]*0.11 GROUP oGroup2 TO aObjSize[1,3] , aObjSize[1,4]*0.20 LABEL OemToAnsi(STR0015) OF oDlgMain PIXEL			// "Layout"			
		oGroup1:oFont:= oBold1
		@ aObjSize[1,1] , aObjSize[1,4]*0.21 GROUP oGroup2 TO aObjSize[1,3] , aObjSize[1,4]*0.47 LABEL OemToAnsi(STR0007) OF oDlgMain PIXEL			// "Arq. Config."			
		oGroup1:oFont:= oBold1
		@ aObjSize[1,1] , aObjSize[1,4]*0.48 GROUP oGroup2 TO aObjSize[1,3] , aObjSize[1,4]*0.74 LABEL OemToAnsi(STR0008) OF oDlgMain PIXEL			// "Arq. Dados"			
		oGroup1:oFont:= oBold1	
		@ aObjSize[1,1] , aObjSize[1,4]*0.75 GROUP oGroup2 TO aObjSize[1,3] , aObjSize[1,4] 	 LABEL OemToAnsi(STR0016) OF oDlgMain PIXEL			// "Arq. Saida"			
		oGroup1:oFont:= oBold1	
	Endif

	@  aObjSize[1,1]+10 , aObjSize[1,2]+10	SAY Dtoc(date())		SIZE 030,10 OF oDlgMain PIXEL FONT oBold
	If nOpcx == 4
	 	@ aObjSize[1,1]+10 , aObjSize[1,4]*0.11+10    SAY aModelo[nPos][2]	SIZE 050,10 OF oDlgMain PIXEL FONT oBold 
		@ aObjSize[1,1]+10 , aObjSize[1,4]*0.26+10    SAY Upper(cArqConfig)	SIZE 100,10 OF oDlgMain PIXEL FONT oBold 
	 	@ aObjSize[1,1]+10 , aObjSize[1,4]*0.64+10    SAY Upper(cArqDados)	SIZE 100,10 OF oDlgMain PIXEL FONT oBold 
	Elseif nOpcx == 5
	 	@ aObjSize[1,1]+10 , aObjSize[1,4]*0.11+10 SAY aModelo[nPos][2]						SIZE 050,10 OF oDlgMain PIXEL FONT oBold 
		@ aObjSize[1,1]+10 , aObjSize[1,4]*0.21+10 SAY Upper(Right(AllTrim(cArqConfig),45))	SIZE 100,10 OF oDlgMain PIXEL FONT oBold 
	 	@ aObjSize[1,1]+10 , aObjSize[1,4]*0.48+10 SAY Upper(Right(AllTrim(cArqDados),45))	SIZE 100,10 OF oDlgMain PIXEL FONT oBold 
	 	@ aObjSize[1,1]+10 , aObjSize[1,4]*0.75+10 SAY Upper(Right(AllTrim(cArqSaida),45))	SIZE 100,10 OF oDlgMain PIXEL FONT oBold 	
	Endif      

	If nOpcx == 4	// IMPORTAR ARQUIVO
	
		@ aObjSize[2,1] , aObjSize[2,2] LISTBOX oLbxArq VAR cLbxArq FIELDS HEADER  "";
			SIZE aObjSize[2,3] , aObjSize[2,4] ON DBLCLICK (aList:=fMarca(oLbxArq:nAt,aList),oLbxArq:Refresh()) PIXEL
		oLbxArq:SetArray(aList)
		oLbxArq:aHeaders := aHead
		oLbxArq:LHSCROLL := .T.
		oLbxArq:LVSCROLL := .T.
		oLbxArq:nFreeze  := 1
		cExibe := "{ || { "
		cExibe += "If( aList[oLbxArq:nAt,1] , oOk , oNo ) , "
		For nX := 1 to nUsado
			cExibe += "aList[oLbxArq:nAt,"+StrZero(nX+1,2)+"]"
			If nX < nUsado
				cExibe += " , "
			Endif
		Next nX
		cExibe += " } }"
		oLbxArq:bLine    := &cExibe
	   	oLbxArq:nAt      := 1
		oLbxArq:nRowPos  := 1   

	Else

 		oGet:=MsGetDados():New(aObjSize[2,1],aObjSize[2,2],aObjSize[2,3],aObjSize[2,4],1,"gp700LinOk","gp700TudOk",,.F.,,,,nMaxLin)
	
	Endif
  	                                                                                                          // .F. = NAO PERMITIR EXCLUSAO
	IF nOpcx == 4

		aAdd(aButtons, { "SDUSETDEL", { || fSelecionado(.T.) } , OemToAnsi(STR0080) } ) // //"Marca"
                                                                                                
		aAdd(aButtons, { "RPMNEW", { || fSelecionado(.F.) } , OemToAnsi(STR0081) } ) //"Desmarca""

		aAdd(aButtons, { "Ok", { || Eval(bOk) } , OemToAnsi(STR0066) } ) //"Importar"
	
	ElseIf nOpcx == 5

		aAdd(aButtons, { "SduSetDel", { || fFiltraDados(1) } , OemToAnsi(STR0115) } ) //"Repasse"
		    
		aAdd(aButtons, { "SduSoftSeek", { || fFiltraDados(2) } , OemToAnsi(STR0117) } ) //"Nao Repasse"
		
		aAdd(aButtons, { "Simulaca", { || fFiltraDados(3) } , OemToAnsi(STR0123) } ) //"Vlr.Parcial"
		
		aAdd(aButtons, { "SduPropr", { || fFiltraDados(4) } , OemToAnsi(STR0119) } ) //"Todos"
	
		aAdd(aButtons, { "SduPack", { || bDetalhes } , OemToAnsi(STR0125) } ) //"Gerar"
		SetKey(VK_F2,bDetalhes)
		
		aAdd(aButtons, { "SALVAR", { || Eval(bSalvar) } , OemToAnsi(STR0067) } ) //"Gerar"

	Endif	

	IF ( lEnable )
		bCopy		:= { || aCopyTab := fCopia(oGet:oBrowse:nAt) }
		bPaste		:= { || fColar( aCopyTab , .T.,oGet:oBrowse:nAt,.f.) }
			
		aAdd(aButtons, { "S4WB005N", { || bCopy } , OemToAnsi(STR0061) } ) // "Copiar"
			
			If Empty(aCopyTab)
				aAdd(aButtons, { "S4WB007N", { || bPaste } , OemToAnsi(STR0062) } ) // "Colar"
			EndIf 
	EndIf
	
	bSet15 := { || If ( nOpcx == 4 , Eval(bOk) , If ( nOpcx == 5 , Eval(bSalvar), {} )) }
	bSet24 := { || oDlgMain:End() }  
	
ACTIVATE MSDIALOG oDlgMain ON INIT EnchoiceBar(oDlgMain,bSet15,bSet24,NIL,aButtons ) CENTERED
                                                                                                            
RestArea( aArea )
RestKeys( aSvKeys , .T. )

Return  


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fGravaLin ºAutor  ³Kelly Soares        º Data ³  15.12.05   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Armazena no aCols o conteudo da linha do arquivo           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ gpm700                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                   
Static Function fGravaLin(nCont,xBuffer)

Local nX
Local nComeco	:= 1

aAdd( aCOls , Array(nUsado+2) )//1) )			
For nX := 1 to nUsado	
	aCols[nCont][nX]	:= Substr(xBuffer,nComeco,aHeader[nX][4])
	nComeco 			+= aHeader[nX][4]		                         
Next nX              
aCols[nCont][nUsado+1]	:= nCont

Return

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fGetArqDados ³ Autor ³ KELLY SOARES      ³ Data ³ 11.01.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Selecionar arquivo de dados.                               ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function fGetArqDados(cArq)

Local cType 	:= ""
Local aDir		:= {}
Local nDir		:= 0

cType := STR0077 //## |*.TXT|*.RET|*.REM|*.2RE|*.PAG"

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Comando para selecionar um arquivo.                          ³
//³ Parametro: GETF_LOCALFLOPPY - Inclui o floppy drive local.   ³
//³            GETF_LOCALHARD - Inclui o Harddisk local.         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
cArq 	:= cGetFile(cType, OemToAnsi(STR0078), 0,, .T.,GETF_LOCALHARD+GETF_LOCALFLOPPY)  // "Selecione arquivo "
aDir	:= { { cArq } }

For nDir := 1 To Len(aDir)
	cArq := aDir[nDir][1]

	If !Empty(cArq)
		If !File(cArq)
			MsgAlert(oEmToAnsi(STR0079) + cArq)  // "Arquivo nao encontrado "
			Return .F.
		EndIf
	EndIf
Next nDir

Return .T.

/*/
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fSelecionado ³ Autor ³ KELLY SOARES      ³ Data ³ 11.01.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Marca/Desmarca todos os elementos da listbox.              ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ Generico                                                   ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fSelecionado(lOpcao)
                                                   
Local nX

For nX := 1 to len(aList)
	aList[nX,1] := lOpcao
Next nX 

oLbxArq:SetArray(aList)
oLbxArq:bLine := &cExibe
oLbxArq:Refresh(.T.)

Return


/*
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fMarca   ³ Autor ³ Kelly                 ³ Data ³ 11.01.06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Marca e desmarca itens da ListBox						  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ GPEM700                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fMarca(nAt,aArray)

aArray[nAt,1]   := If(aArray[nAt,1], .F., .T.)

Return aArray


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fImpFolha ºAutor  ³Kelly Soares        º Data ³  10.01.06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³ Importa os valores da(s) parcela(s) para a folha.          º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ gpm700                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß
*/                   
Static Function fImpFolha(aArray,aCabec)

Local aArea			 := GetArea()

Local nX,nY, nZ
Local nAux 			 := 1
Local nPos			 := 0
Local nReg		 	 := len(aArray)
Local nContador		 := 0
Local nCon			 := 0
Local nContDoc		 := 0
Local nNumDoc 		 := 0
Local nValor		 := 0
Local cFil		 	 := space(FWGETTAMFILIAL)
Local cMat		 	 := ""
Local cCusto	 	 := ""      
Local cNome			 := ""      
Local cDepto		 := ""      
Local cItem			 := ""
Local cCLVL			 := ""	
Local cLog		 	 := ""
Local cFor			 := ""
Local cIndCond		 := ""
Local cSQL			 := ""
Local aCPF			 := {}
Local aNaoExiste	 := {}
Local aImportados    := {}
Local aLog		 	 := {}
Local aTitle	 	 := {}
Local lOk 	 	 	 := .T.
Local lSeq			 := .F.
Local dPagto
// ------- Pergunte -------------
Local nDestino	 	 := 0
Local nLancamento 	 := 0
Local nTipoVal		 := 0
Local cProcesso	 	 := ""
Local cPeriodo	 	 := ""
Local cNumPag	 	 := ""
Local cRoteiro	 	 := ""
Local cSituacoes 	 := ""
// ------------------------------

Private nQtdeLcto	 	:= 0
Private cLctoDiario	 	:= ""
Private aNaoImportados  := {}

Private lItemCLVL   := SuperGetMv( "MV_ITMCLVL", .F., "2" ) == "1"	// Verificar contabilizacao por item contabil e classe de valor 

nPos := Ascan( aArray , {|x| x[1] == .T. }  )
If nPos = 0
	MsgInfo(oEmToAnsi(STR0100))
	Return
Endif

If ( nCpCPF = 0 ) .or. ( nCpPAR = 0 ) .or. ( nCpVAL = 0 )
	Alert(oEmToAnsi(STR0105))
	Return
Endif

If !MsgYesNo(oEmToAnsi(STR0050),oEmToAnsi(STR0054)) //"Atencao ## Confirma a importacao para a folha?"
	Return
Endif

If !Pergunte('GPE700A',.T.)
	Return
Endif
		
cProcesso	:= mv_par01
cPeriodo	:= mv_par02
cNumPag	 	:= mv_par03
cRoteiro	:= mv_par04
nDestino	:= mv_par05  // 1 = Lanctos Mensais, 2 = Lanctos Futuros
nLancamento := mv_par06  // 1 = Substitui, 2 = Adiciona, 3 = Despreza
cSituacoes	:= mv_par07 
nTipoVal	:= mv_par08  // 1=Parcela, 2=Total

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Busca o numero do indice na tabela de acordo com a expressao indicada. ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
nIndSRA := RetOrder("SRA","RA_CIC+RA_FILIAL+RA_MAT")

SRA->( DBSELECTAREA('SRA') )
SRA->( DBSETORDER(nIndSRA) )

SRC->( DBSELECTAREA('SRC') )
SRC->( DBSETORDER(4) )   // FILIAL + MAT + PERIODO + ROTEIRO + NUMPAG + VERBA

SRK->( DBSELECTAREA('SRK') )
SRK->( DBSETORDER(4) )   // FILIAL + MAT + VERBA + PERIODO INICIO + NUMPAG

SRV->( DBSELECTAREA('SRV') )
SRV->( DBSETORDER(1) )
SRV->( DBSEEK(xFilial('SRV')+cVerba) )
nQtdeLcto   := VAL(SRV->RV_QTDLANC)
cLctoDiario := SRV->RV_LCTODIA

RCH->( DBSELECTAREA('RCH') )
RCH->( DBSETORDER(1) )
If RCH->( DBSEEK(xFilial('RCH')+cProcesso+cPeriodo+cNumPag+cRoteiro) ) .Or. ;
   RCH->( DBSEEK(xFilial('RCH')+cProcesso+cPeriodo+cNumPag) )
	dPagto := RCH->RCH_DTPAGO
EndIf

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ //Apagar registros dos lancamentos futuros, para tipo de nLancamento == 1 - Substitui  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to nReg
	IF ( !Empty(aArray[nX,nCpCPF+1]) ) .and. ( SRA->( DBSEEK(aArray[nX,nCpCPF+1]) ) )

		aCPF := {}	
		While SRA->( !Eof() ) .And. SRA->RA_CIC = aArray[nX,nCpCPF+1]
			aAdd(aCPF,{SRA->RA_FILIAL,SRA->RA_MAT,SRA->RA_CC,SRA->RA_NOME,SRA->RA_SITFOLH,SRA->RA_DEPTO, SRA->RA_ITEM, SRA->RA_CLVL})
			SRA->( DbSkip() )
		Enddo

		For nZ := 1 to Len(aCPF)                
			cFil   := aCPF[nZ,1]
			cMat   := aCPF[nZ,2]
			cCusto := aCPF[nZ,3]
			cNome  := aCPF[nZ,4]
			cDepto := aCPF[nZ,6]
			cItem  := aCPF[nZ,7]
			cCLVL  := aCPF[nZ,8]	
             							
			If nDestino == 1	// Lanctos Mensais
				SRC->(DbsetOrder(Retorder("SRC","RC_FILIAL+RC_CC+RC_MAT+RC_PD+RC_SEMANA+RC_SEQ")))
				If SRC->( DbSeek(cFil+cCusto+cMat+cVerba+cNumPag) )
					If nLancamento == 1  //Substitui
						While SRC->( !Eof() ) .and. ;
            			    SRC->RC_FILIAL + SRC->RC_CC + SRC->RC_MAT + SRC->RC_PD + SRC->RC_SEMANA == cFil + cCusto + cMat + cVerba + cNumPag
 						  RecLock( "SRC" , .F. , .T. )
						  SRC->( DbDelete() ) 									
					 	  SRC->( MsUnlock() ) 
						dbSkip()
						 Enddo
			 	     EndIF
                 EndIf

           	Else  // Lanctos Futuros						
           		SRK->(DbsetOrder(Retorder("SRK","RK_FILIAL+RK_MAT+RK_PD+RK_CC")))					
 				If SRK->( DbSeek(cFil+cMat+cVerba) )  
					If nLancamento == 1  //Substitui
						While SRK->( !Eof() ) .and. ;
	  			  		      SRK->RK_FILIAL + SRK->RK_MAT + SRK->RK_PD == cFil + cMat + cVerba
 							RecLock( "SRK" , .F. , .T. )
					  		SRK->( DbDelete() ) 									
					 		SRK->( MsUnlock() ) 
							dbSkip()
						Enddo
			 	    EndIF
 				EndIf				 	 
 		   	EndIf	
		Next nZ	 		
	EndIf
Next nX	


//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Adiciona os registros, conforme tipo de lacto   ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to nReg
	
//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Localiza o funcionario atraves do CPF.           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ

	IF ( !Empty(aArray[nX,nCpCPF+1]) ) .and. ( SRA->( DBSEEK(aArray[nX,nCpCPF+1]) ) )
	
		aCPF := {}	
		While SRA->( !Eof() ) .And. SRA->RA_CIC = aArray[nX,nCpCPF+1]
			aAdd(aCPF,{SRA->RA_FILIAL,SRA->RA_MAT,SRA->RA_CC,SRA->RA_NOME,SRA->RA_SITFOLH,SRA->RA_DEPTO, SRA->RA_ITEM, SRA->RA_CLVL})
			SRA->( DbSkip() )
		Enddo

		For nY := 1 to Len(aCPF)                
		
			cFil   := aCPF[nY,1]
			cMat   := aCPF[nY,2]
			cCusto := aCPF[nY,3]
			cNome  := aCPF[nY,4]
			cDepto := aCPF[nY,6]
			cItem  := aCPF[nY,7]
			cCLVL  := aCPF[nY,8]			
					
			If !aCPF[nY,5] $ cSituacoes
				aAdd( aNaoImportados , { cFil , cMat , cNome , oEmToAnsi(STR0107) + aCPF[nY,5] } )
				Loop
			Endif

			If aArray[nX,1] // Se estiver marcado...
	
				If nDestino == 1	// Lanctos Mensais
				
					lOk := .T.
				
					SRC->(DbsetOrder(Retorder("SRC","RC_FILIAL+RC_MAT+RC_PERIODO+RC_ROTEIR+RC_SEMANA+RC_PD")))
					If SRC->( DbSeek(cFil+cMat+cPeriodo+cRoteiro+cNumPag+cVerba) )						
	
				  	    If nLancamento == 1  //Substitui 
							If nQtdeLcto > 0
								nContador := 1							
								While SRC->( !Eof() ) .And. ;
									SRC->RC_FILIAL + SRC->RC_CC + SRC->RC_MAT + SRC->RC_PERIODO + SRC->RC_ROTEIR + SRC->RC_SEMANA + SRC->RC_PD == cFil + cCusto + cMat + cPeriodo + cRoteiro + cNumPag + cVerba
									SRC->( RecLock('SRC',.F.) )
									SRC->RC_SEQ := Str(nContador,1)
									SRC->( MsUnlock() )
									SRC->( DBSKIP() )					
									nContador ++
								Enddo           						           						
								If nContador <= nQtdeLcto
									lSeq := .T.
									SRC->( RecLock('SRC',.T.) )
								Else
									aAdd( aNaoImportados , { cFil , cMat , cNome , oEmToAnsi(STR0108) + Str(nQtdeLcto,1) } )
									lOk := .F.
								Endif
							Else
								aAdd( aNaoImportados , { cFil , cMat , cNome , oEmToAnsi(STR0109) + " " + oEmToAnsi(STR0110) + ;
						  													   Str(nQtdeLcto,1) + " / " + oEmToAnsi(STR0111) + cLctoDiario } )								
								lOk := .F.
							Endif
						ElseIf nLancamento == 2 // Adiciona
							If nQtdeLcto > 1 
								SRC->(DbsetOrder(Retorder("SRC","RC_FILIAL+RC_MAT+RC_PERIODO+RC_ROTEIR+RC_SEMANA+RC_PD")))
					
								If SRC->( DbSeek(cFil+cMat+cPeriodo+cRoteiro+cNumPag+cVerba) ) 
									nContador := 1	
									While SRC->( !Eof() ) .and. lOk == .T. .and. ;
										SRC->RC_FILIAL + SRC->RC_CC + SRC->RC_MAT + SRC->RC_PERIODO + SRC->RC_ROTEIR + SRC->RC_SEMANA + SRC->RC_PD == cFil + cCusto + cMat + cPeriodo + cRoteiro + cNumPag + cVerba
										If Val(aArray[nX,nCpPAR+1]) == SRC->RC_PARCELA
											lOk := .F.
											aAdd( aNaoImportados, { cFil , cMat , cNome , oEmToAnsi(STR0085) + aArray[nX,nCpPAR+1]})
											Exit 					   
                                        Endif
                                        lOk := .T.
                                        nContador ++ 
										SRC->( DBSKIP() )					
									Enddo 
									If nContador <= nQtdeLcto .and. lOk == .T.
										SRC->( RecLock('SRC',.T.) )
						            Else
										aAdd( aNaoImportados , { cFil , cMat , cNome , oEmToAnsi(STR0108) + Str(nQtdeLcto,1) } )
										lOk := .F.
									Endif
								Endif 
							Else	
								aAdd( aNaoImportados , { cFil , cMat , cNome , oEmToAnsi(STR0112) } )
								lOk := .F.
							Endif
						Else
							aAdd( aNaoImportados , { cFil , cMat , cNome , oEmToAnsi(STR0112) } )
							lOk := .F.
						Endif 
					Elseif nLancamento == 3  //Despreza
						aAdd( aNaoImportados , { cFil , cMat , cNome , oEmToAnsi(STR0112) } )
						lOk := .F.
					Else
						SRC->( RecLock('SRC',.T.) )		
						lOK := .T.
					Endif		
	
					If lOk
					
						SRC->RC_FILIAL	:= cFil
						SRC->RC_MAT		:= cMat
						SRC->RC_PD		:= cVerba
						SRC->RC_TIPO1	:= 'V' // Valor
	
						SRC->RC_VALOR	:= If ( At(".",aArray[nX,nCpVAL+1]) == 0 .AND. At(",",aArray[nX,nCpVAL+1]) == 0 .AND. !Empty(aCabec[nCpVal][5]) , ;
												Val(aArray[nX,nCpVAL+1])/100 , ;
												Val(aArray[nX,nCpVAL+1]) ;
											   ) // obter duas casas decimais caso ainda nao as contenha
	
						SRC->RC_DATA	:= dPagto 
						SRC->RC_DTREF 	:= Date()
						SRC->RC_CC		:= cCusto
						SRC->RC_PARCELA := Val(aArray[nX,nCpPAR+1])
						SRC->RC_TIPO2 	:= 'G'
						SRC->RC_PROCES 	:= cProcesso
						SRC->RC_PERIODO := cPeriodo
						SRC->RC_SEMANA  := cNumPag
						SRC->RC_ROTEIR 	:= cRoteiro
						SRC->RC_DEPTO 	:= cDepto
						If (lSeq == .F.)
							SRC->RC_SEQ := Str(nContador,1) 
						Else
							SRC->RC_SEQ := Str((nContador +1),1)
						Endif	
						If lItemCLVL
							SRC->RC_ITEM := cItem
							SRC->RC_CLVL := cCLVL
						Endif		
						SRC->( MsUnlock() )  
		
						aAdd( aImportados , { cFil , cMat , cNome , SRC->RC_PARCELA , SRC->RC_VALOR } )						
	            	Else
			            	aAdd( aNaoImportados , { cFil , cMat , cNome , oEmToAnsi(STR0112) } )
					Endif
					
				Else	// Lanctos Futuros
					nContDoc  	:=  0
					lOk 		:= .T.
 				 	SRK->(DbsetOrder(Retorder("SRK","RK_FILIAL+RK_MAT+RK_PD+RK_CC")))
 				 	If SRK->( DbSeek(cFil+cMat+cVerba) )						
						If nLancamento == 1   //Substitui
 							If nQtdeLcto > 0
								nContador := 1
								While SRK->( !Eof() ) .and. ;
	  						  	    SRK->RK_FILIAL + SRK->RK_MAT + SRK->RK_PD == cFil + cMat + cVerba
									nContDoc:=val(SRK->RK_DOCUMEN)
									nContador ++
									SRK->( DBSKIP() )					
								Enddo           						           						
								If nContador <= nQtdeLcto
									SRK->( RecLock('SRK',.T.) )
					            Else
									aAdd( aNaoImportados , { cFil , cMat , cNome , oEmToAnsi(STR0108) + Str(nQtdeLcto,1) } )
									lOk := .F.
								Endif
							Else
 								aAdd( aNaoImportados , { cFil , cMat , cNome , oEmToAnsi(STR0109) + " " + oEmToAnsi(STR0110) + Str(nQtdeLcto,1) } )
								lOk := .F.
							Endif   
	
						Elseif nLancamento == 2  //Adiciona   
						
							If nQtdeLcto > 1
								
								nContador := 1
								
							 	SRK->(DbsetOrder(Retorder("SRK","RK_FILIAL+RK_MAT+RK_PD+RK_CC")))

 				 				If SRK->( DbSeek(cFil+cMat+cVerba) )						
							
									While SRK->( !Eof() ) .and. lOk == .T. .and. ;
	  						  	   		SRK->RK_FILIAL + SRK->RK_MAT + SRK->RK_PD == cFil + cMat + cVerba
										If Val(aArray[nX,nCpPAR+1]) == SRK->RK_PARCELA
											lOk := .F.
											aAdd( aNaoImportados, { cFil , cMat , cNome , oEmToAnsi(STR0085) + aArray[nX,nCpPAR+1]})
											Exit 					   
                                        Endif
										nContador ++ 
										lOk := .T.
										SRK->( DBSKIP() )  					
									Enddo           						           						
									If nContador >= nQtdeLcto .and. lOk == .T.
										SRK->( RecLock('SRK',.T.) )
					            	Else
										aAdd( aNaoImportados , { cFil , cMat , cNome , oEmToAnsi(STR0108) + Str(nQtdeLcto,1) } )
										lOk := .F.
									Endif
								Endif   
							Endif    
						Elseif nLancamento == 3  //Despreza
	
							aAdd( aNaoImportados , { cFil , cMat , cNome , oEmToAnsi(STR0112) } )								
							lOk := .F.
	
						Endif			
					Elseif nLancamento == 3  //Despreza
						aAdd( aNaoImportados , { cFil , cMat , cNome , oEmToAnsi(STR0112) } )								
						lOk := .F.
					Else	
	
						SRK->( RecLock('SRK',.T.) )					
	
					Endif
	
					If lOk
					
						SRK->RK_FILIAL	:= cFil
						SRK->RK_MAT		:= cMat
						SRK->RK_PD		:= cVerba
	
						nValor := If ( At(".",aArray[nX,nCpVAL+1]) == 0 .AND. At(",",aArray[nX,nCpVAL+1]) == 0 .AND. !Empty(aCabec[nCpVal][5]) , ;
									   Val(aArray[nX,nCpVAL+1])/100 , ;
									   Val(aArray[nX,nCpVAL+1]) ;
									  ) // obter duas casas decimais caso ainda nao as contenha
	
						SRK->RK_VALORTO	:= If( nTipoVal == 1 , nValor * Val(aArray[nX,nCpPAR+1]) , nValor )
						SRK->RK_PARCELA := Val(aArray[nX,nCpPAR+1])
						SRK->RK_VALORPA	:= SRK->RK_VALORTO / SRK->RK_PARCELA
						SRK->RK_DTVENC 	:= dPagto
						SRK->RK_DTMOVI 	:= Date()
						SRK->RK_DOCUMEN := Strzero(nContDoc+1,6)
						SRK->RK_CC		:= cCusto       
						SRK->RK_PERINI  := cPeriodo
						SRK->RK_NUMPAGO := cNumPag
						SRK->RK_STATUS  := If( Empty(SRA->RA_SITFOLH), "2", SRA->RA_SITFOLH)
						SRK->RK_PROCES  := cProcesso
						If lItemCLVL
							SRK->RK_ITEM := cItem
							SRK->RK_CLVL := cCLVL
						Endif		
						SRK->( MsUnlock() )  				 
						
						aAdd( aImportados , { cFil , cMat , cNome , SRK->RK_PARCELA , SRK->RK_VALORTO/SRK->RK_PARCELA , SRK->RK_VALORTO } )						
	                
	                Endif
	                
				Endif	
					
				If ExistBlock("GPM70001")
					ExecBlock("GPM70001",.F.,.F.,{cFil,cMat,cVerba,nDestino})
				Endif	
					
			Else // Se nao foi marcado
			
				aAdd( aNaoImportados , { cFil , cMat , cNome , oEmToAnsi(STR0114) } )		
			
			Endif  
												
		Next nY

	Else
	
		aAdd( aNaoExiste , { oEmToAnsi(STR0102) + StrZero(nX,5) , aArray[nX,nCpCPF+1] } )
	
	Endif
				
Next nX

#IFnDEF TOP 
	fErase( cArqNtx + OrdBagExt() )
#Endif	

// Ordena Cpf's
aSort( aNaoExiste     ,,, {|x,y| x[1] < y[1] } )
// Ordena funcionarios por Filial e Chapa
aSort( aImportados    ,,, {|x,y| x[1] + x[2] < y[1] + y[2] } )
aSort( aNaoImportados ,,, {|x,y| x[1] + x[2] < y[1] + y[2] } )

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Monta LOG com resultado da importacao.           ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
aAdd( aTitle , oEmToAnsi(STR0092) )
aAdd( aLog , {} )
aAdd( aLog[nAux] , oEmToAnsi(STR0093) + Space(15-len(STR0093)) + ": " + If(nDestino==1,oEmToAnsi(STR0094),oEmToAnsi(STR0095)) )
aAdd( aLog[nAux] , oEmToAnsi(STR0106) + Space(15-len(STR0106)) + ": " + cVerba )
aAdd( aLog[nAux] , oEmToAnsi(STR0096) + Space(15-len(STR0096)) + ": " + cProcesso )
aAdd( aLog[nAux] , oEmToAnsi(STR0097) + Space(15-len(STR0097)) + ": " + Right(cPeriodo,2) + "/" + Left(cPeriodo,4) )
aAdd( aLog[nAux] , oEmToAnsi(STR0098) + Space(15-len(STR0098)) + ": " + cNumPag )
aAdd( aLog[nAux] , oEmToAnsi(STR0099) + Space(15-len(STR0099)) + ": " + cRoteiro )
If nDestino == 2
	aAdd( aLog[nAux] , oEmToAnsi(STR0103) + Space(15-len(STR0103)) + ": " + Right(DTOS(dPagto),2)+"/"+SubStr(DTOS(dPagto),5,2)+"/"+Left(DTOS(dPagto),4) )		
Endif

If len(aNaoExiste) > 0
	nAux ++
	aAdd( aLog , {} )
	aAdd( aTitle , oEmToAnsi(STR0091) )
	For nX := 1 to len(aNaoExiste)
		If Len(AllTrim(aNaoExiste[nX,2])) = 0
			aAdd( aLog[nAux] , aNaoExiste[nX,1] + ":" + STR0101 )			
		Else
			aAdd( aLog[nAux] , aNaoExiste[nX,1] + ":" + aNaoExiste[nX,2] )
		Endif
	Next nX	
Endif

If len(aImportados) > 0
	nAux ++
	aAdd( aLog , {} )
	aAdd( aTitle , oEmToAnsi(STR0086) )
	aAdd( aLog[nAux] , If( nDestino == 1 , oEmToAnsi(STR0087) , oEmToAnsi(STR0104) ) )
	aAdd( aLog[nAux] , replicate("-",130) )
	For nX := 1 to len(aImportados)
		If nDestino == 1		
			aAdd( aLog[nAux] , aImportados[nX,1] + Space(3) + aImportados[nX,2] + Space(2) + aImportados[nX,3] + Space(5) + StrZero(aImportados[nX,4],3) + Space(10) + Str(aImportados[nX,5],12,2) )
		Else
			aAdd( aLog[nAux] , aImportados[nX,1] + Space(3) + aImportados[nX,2] + Space(2) + aImportados[nX,3] + Space(5) + StrZero(aImportados[nX,4],3) + Space(10) + Str(aImportados[nX,5],12,2) + Space(8) + Str(aImportados[nX,6],12,2) )		
		Endif
	Next nX
Endif

If len(aNaoImportados) > 0
	nAux ++
	aAdd( aLog , {} )
	aAdd( aTitle , oEmToAnsi(STR0088) )
	aAdd( aLog[nAux] , oEmToAnsi(STR0089) )
	aAdd( aLog[nAux] , replicate("-",130) )
	For nX := 1 to len(aNaoImportados)
		aAdd( aLog[nAux] , aNaoImportados[nX,1] + Space(3) + aNaoImportados[nX,2] + Space(2) + aNaoImportados[nX,3] + Space(5) + aNaoImportados[nX,4] )
	Next nX
Endif

fMakeLog(aLog,aTitle,,,"GPM700"+DTOS(dDataBase),STR0090,"M","P",,.F.)//  "Log de Ocorrencias - Consignacao em Folha de Pagamento"

RestArea(aArea)

SRC->( DBCLOSEAREA() )
SRK->( DBCLOSEAREA() )

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³fGeraArq  ºAutor  ³Kelly Soares        º Data ³  03/01/06   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³Gera o arquivo de remessa para o banco, com o resultado     º±±
±±º          ³do processamento.                                           º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³gpem700                                                     º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß */
Static Function fGeraArq(cArquivo)

Local nX,nY
Local nHdlSaida
Local nCabec 	:= len(aHDArq)
Local nRodape	:= len(aTRArq)
Local cLinha	:= ""
Local cConteudo := ""
Local cNovoValor := ""

If !MsgYesNo( STR0122 ) //"Confirma a geracao do arquivo remessa ?"
	Return
Endif

If File(cArquivo)
	fErase(cArquivo) // Deleta o arquivo, caso ele ja exista
Endif
nHdlSaida := MSFCREATE(cArquivo,FC_NORMAL)
If nHdlSaida == -1   .or. fError() # 0 
	Help(" ",1,"SAVECONS")
Endif

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o header             	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to nCabec
	cConteudo := aHdArq[nX]
	// Atualiza o campo "Codigo Remessa/Retorno" de acordo com pergunte
	If ( nCpCOD > 0 ) .and. ( nX = nOrdCOD ) .and. !Empty(cPergRem)
		cConteudo := SubStr(aHdArq[nX],1,nCpCOD-1) + SubStr(cPergRem,1,nTamCOD) + SubStr(aHdArq[nX],nCpCOD+1)		
	Endif
	// Atualiza o campo "Tipo de Pagto" de acordo com pergunte
	If ( nCpPAG > 0 ) .and. ( nX = nOrdPAG ) .and. !Empty(cPergPag)
		cConteudo := SubStr(cConteudo,1,nCpPAG-1) + SubStr(cPergPag,1,nTamPAG) + SubStr(cConteudo,nCpPAG+2)
	Endif		
	fWrite( nHdlSaida , cConteudo )	
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o detalhe            	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
fJuntaTudo()
For nX := 1 to len(aColsTudo)
	For nY := 2 to nUsado
		cLinha += aColsTudo[nX][nY]	
	Next nY	
	cLinha += Chr(13) + Chr(10)
	fWrite( nHdlSaida , cLinha )
	cLinha := ""
Next nX

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Grava o trailler           	  ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
For nX := 1 to nRodape
	cConteudo := aTRArq[nX]

	If ! SubStr(cConteudo,4,4) == "9999"   // atualizar somente quando NAO for registro trailer de arquivo
	   	// QTDE DE PARCELAS CONSIGNADAS
		cConteudo := SubStr(cConteudo,1,nCpQTD-1) + StrZero(nQtConsig,nTamQTD) + SubStr(cConteudo,nCpQTD+nTamQTD)
		// QTDE DE PARCELAS NAO CONSIGNADAS	
		cConteudo := SubStr(cConteudo,1,nCpQTDN-1) + StrZero(nQtNConsig,nTamQTDN) + SubStr(cConteudo,nCpQTDN+nTamQTDN)
		// VALOR TOTAL DE PARCELAS CONSIGNADAS
		If nDecVLR > 0
			If Empty(cFormato)
				cNovoValor := StrZero ( nVlConsig*100 , nTamVLR )
			Else
				cResto := If(nVlConsig > 0,StrZero(Mod(nVlConsig,NoRound(nVlConsig,0)),4,2),"00")
				cNovoValor := StrZero ( Int(nVlConsig) , nTamVLR - nDecVLR - 1 ) + cFormato + ;
						  	  SubStr  ( cResto , At(cFormato,cResto)+1 )
			Endif
		Else
			cNovoValor := StrZero ( Int(nVlConsig*100) , nTamVLR )
		Endif
			
		cConteudo	:= SubStr(cConteudo,1,nCpVLR-1) + cNovoValor + SubStr(cConteudo,nCpVLR+nTamVLR)
		
		// VALOR TOTAL DE PARCELAS NAO CONSIGNADAS
		If nDecVLRN > 0
			If Empty(cFormato)
				cNovoValor := StrZero ( nVlNConsig*100 , nTamVLRN )
			Else
				cResto := If(nVlNConsig > 0,StrZero(Mod(nVlNConsig,NoRound(nVlNConsig,0)),4,2),"00")
				cNovoValor := StrZero ( Int(nVlNConsig) , nTamVLRN - nDecVLRN - 1 ) + cFormato + ;
						      SubStr  ( cResto , At(cFormato,cResto)+1 )
			Endif
		Else
			cNovoValor := StrZero ( Int(nVlNConsig*100) , nTamVLRN )
		Endif 
	EndIf
	
	If cTrailler1 $ 'DF' .and. ( SubStr(cConteudo,4,4) == "9999" )   // se for modelo 3 e registro trailler de arquivo, paginar apenas ate a 29 posicao. Demais posicao, de acordo com layout, gerar 'brancos'
	    cConteudo	:= SubStr(cConteudo,1,29) 
	else
		cConteudo	:= SubStr(cConteudo,1,nCpVLRN-1) + cNovoValor + SubStr(cConteudo,nCpVLRN+nTamVLRN)			
	EndIf
	
	If lTrailler
		cConteudo := GP700ALT("T", aTRArq[nX])			
	EndIf	
	    
	fWrite( nHdlSaida , cConteudo )
Next nX

fClose(nHdlSaida)        

MSGINFO( STR0023 + Chr(10) + Upper(cArqSaida) ) //## Arquivo gerado com sucesso!

fFiltraDados(4,.T.)

Return


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp700LinOk³ Autor ³Kelly Soares           ³ Data ³ 03/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Critica linha digitada                                      ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³gpem700                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function gp700LinOk()
                                   
Local lRet := .T.

Return lRet


/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³gp700TudOk³ Autor ³Kelly Soares           ³ Data ³ 03/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³                                                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³gpem700                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Function gp700TudOk()

Local lRet := .T.

Return lRet
                                                                               
                                                                               
/*/
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³fBuscaSRC ³ Autor ³Kelly Soares           ³ Data ³ 13/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³Busca vinculo do funcionario com SRC.                       ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³gpem700                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fBuscaSRC(cCpf,cChave)

Local nX
Local aArea := GetArea()
Local aCPF  := {}
Local nQtdLacto 

nValCalc    := 0
nValNAplic	:= 0	
cFilDesc	:= space(FWGETTAMFILIAL)
cMatDesc	:= ""

nIndSRA		:= RetOrder("SRA","RA_CIC+RA_FILIAL+RA_MAT")

SRV->( DBSELECTAREA('SRV') )
SRV->( DBSETORDER(1) )
SRV->( DBSEEK(xFilial('SRV')+left(cVerba,3) ))
nQtdLacto := VAL(SRV->RV_QTDLANC)   // QTDE O CODIGO PODE SER LANCADO

SRA->( DbSelectArea('SRA') )
SRA->( DBSETORDER(nIndSRA) )

SRC->( DbSelectArea('SRC') )
SRC->( DbSetOrder(4) )

If SRA->( DBSEEK(cCpf) )
	
	aCPF := {}	
	While SRA->( !Eof() ) .And. SRA->RA_CIC = cCpf
		aAdd(aCPF,{SRA->RA_FILIAL,SRA->RA_MAT,SRA->RA_CC,SRA->RA_NOME})
		SRA->( DbSkip() )
	Enddo

	For nX := 1 to Len(aCPF)         

		If SRC->( DbSeek(aCPF[nX,1]+aCPF[nX,2]+cChave) )
		
			While !( SRC->( Eof() ) ) .and. ;
				   ( SRC->RC_FILIAL+SRC->RC_MAT+SRC->RC_PERIODO+SRC->RC_ROTEIR+SRC->RC_SEMANA+SRC->RC_PD == aCPF[nX,1]+aCPF[nX,2]+cChave )             
				   
				If !nQtdLacto > 1 				   // SE A QTD PERMITIDA DE LACTO = 1 OU 0 
	 				nValCalc += SRC->RC_VALOR
					nValNAplic	+= SRC->RC_VNAOAPL
				
						If Empty(cMatDesc)
							cFilDesc := aCPF[nX,1]
							cMatDesc := aCPF[nX,2]
						Endif
				Else
					If SRC->RC_VALOR = nValParcela     // VLR DO LACTO =  VLR PARCELA DA REMESSA
						nValCalc := SRC->RC_VALOR
							If Empty(cMatDesc)
								cFilDesc := aCPF[nX,1]
								cMatDesc := aCPF[nX,2]
							Endif 
					else
						If nConsVlr == 2 
							If SRC->RC_VALOR > nValParcela .and. SRC->RC_TIPO2 # 'I'   // VLR DO LACTO >  VLR PARCELA DA REMESSA E VERBA NAO FOR INFORMADA
								If !MsgYesNo(oEmToAnsi(STR0159)+ "  " + oEmToAnsi(STR0160)+ "  " + SRC->RC_FILIAL+ " - " + SRC->RC_MAT+ " - " + AllTrim(Upper(aCPF[nX,4])) + " - " + oEmToAnsi(STR0161)+ "  " + Str(SRC->RC_VALOR,10,2)+ "  " + oEmToAnsi(STR0162)+ "  " + str(nValParcela,10,2)) //"Atencao ## Confirma geracao pelo valor da parcela?"
									oCor := oVermelho
									Return				   
								EndIf					
									nValCalc := nValParcela
									If Empty(cMatDesc)
										cFilDesc := aCPF[nX,1]
										cMatDesc := aCPF[nX,2]
									Endif 
							EndIf	
						EndIf
					EndiF		
						
				Endif 
				SRC->( DBSkip() )
				
			Enddo
		
		Endif
		
		If Empty(nValCalc+nValNAplic)
			oCor := oVermelho
		ElseIf nValNAplic > 0
			oCor := oAzul
		Else		
			oCor := oVerde
		Endif	

	Next nX
				
Else
	oCor := oVermelho
Endif

RestArea(aArea)

Return
                                                                               
                                                                               
/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fFiltraDados³ Autor ³Kelly Soares        ³ Data ³ 13/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Filtra o browse de acordo com a opcao desejada.            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ 1 = Repasse, 2 = Nao Repasse, 3 = Vlr. Parcial, 4 = Todos  ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³gpem700                                                     ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fFiltraDados(nOpcao,lSoFiltra)
                                                                               
Local nX
Local lCondicao                 
Local nOrdem := nUsado + 1

Default lSoFiltra := .F.

If !lSoFiltra	
	fJuntaTudo()
Endif	
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Faz o filtro                                     ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ */
For nX := 1 to len(aColsTudo)

	Do Case
		Case nOpcao == 1
			lCondicao := ( aColsTudo[nX,1] = oVerde )
		Case nOpcao == 2
			lCondicao := ( aColsTudo[nX,1] = oVermelho )
		Case nOpcao == 3
			lCondicao := ( aColsTudo[nX,1] = oAzul )
		Case nOpcao == 4
			lCondicao := .T.
	EndCase

	aAdd( If ( lCondicao , aCols , aColsAux ) , aColsTudo[nX] )

Next nX

aSort( aCols ,,, {|x,y| x[nOrdem] < y[nOrdem] } )

oGet:Goto(1)
oGet:oBrowse:Refresh(.T.)
                                                                               
If nOpcao == 1
	oBtnRep:Disable()
	oBtnNRep:Enable()
	oBtnParcial:Enable()
	oBtnTodos:Enable()
Elseif nOpcao == 2
	oBtnRep:Enable()
	oBtnNRep:Disable()
	oBtnParcial:Enable()
	oBtnTodos:Enable()
ELseif nOpcao == 3
 	oBtnRep:Enable()
	oBtnNRep:Enable()
	oBtnParcial:Disable()
	oBtnTodos:Enable()
Elseif nOpcao == 4
 	oBtnRep:Enable()
	oBtnNRep:Enable()
	oBtnParcial:Enable()
	oBtnTodos:Disable()
Endif

Return

/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fJuntaTudo  ³ Autor ³Kelly Soares        ³ Data ³ 16/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Unifica as arrays                                          ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gpem700                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fJuntaTudo()

Local nX
Local nOrdem := nUsado + 1
/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Unifica as arrays                                ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ */
aColsTudo := aClone(aCols)
If len(aColsAux) > 0
	For nX := 1 to len(aColsAux)
		aAdd( aColsTudo , aColsAux[nX] )
	Next nX
Endif
aSort( aColsTudo ,,, {|x,y| x[nOrdem] < y[nOrdem] } )
aCols	 := {}
aColsAux := {}

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ fVlrParc    ³ Autor ³Kelly Soares        ³ Data ³ 17/01/06 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Mostra os detalhes dos valores descontados parcialmente.   ³±±
±±³          ³ Acionada com a tecla de atalho F2.                         ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gpem700                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function fVlrParc(cCpf,cChave)

Local aArea := GetArea()

Local oDlg
Local oMain            
Local oGroup1
Local oGroup2
Local oGroup3
Local oFont1
Local oFont2a
Local oFont2b
Local oFont3
Local nOpcao := 0

Local cFil  	:= Replicate('0',FWGETTAMFILIAL)
Local cMat  	:= '000000'
Local cNome		:= oEmToAnsi(STR0133)
Local nPendente := Max(aCols[n,nUsado+2]-aCols[n,nUsado+3],0)  

Local bSet15 := {}
Local bSet24 := {}

//ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
//³ Declaração de arrays para dimensionar tela		         ³
//ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ
Local aAdvSize		:= {}
Local aInfoAdvSize	:= {}
Local aObjSize		:= {}
Local aObjCoords	:= {}

nIndSRA := RetOrder("SRA","RA_CIC+RA_FILIAL+RA_MAT")
SRA->( DbSelectArea('SRA') )
SRA->( DbSetOrder(nIndSRA) )
If SRA->( DBSEEK(cCpf) )
	While SRA->( !Eof() ) .And. SRA->RA_CIC = cCpf
		If SRA->RA_FILIAL+SRA->RA_MAT = aCols[n,nUsado+4]+aCols[n,nUsado+5]
			cFil  := SRA->RA_FILIAL
			cMat  := SRA->RA_MAT
			cNome := SRA->RA_NOME
		Endif
		SRA->( DbSkip()	)
	Enddo
Endif

/*
ÚÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ¿
³ Monta as Dimensoes dos Objetos         					   ³
ÀÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/
aAdvSize	 := MsAdvSize()
aAdvSize[5]		:=	550 //horizontal
aAdvSize[3]		:=	278 // LARGURA
aAdvSize[4]		:=	85  // ALTURA	
aAdvSize[6]		:=  200 //Vertical
aInfoAdvSize := { aAdvSize[1] , aAdvSize[2] , aAdvSize[3] , aAdvSize[4] , 3 , 3 }					 
aAdd( aObjCoords , { 000 , 020 , .T. , .F. } )
aAdd( aObjCoords , { 000 , 000 , .T. , .T. } )
aObjSize	 := MsObjSize( aInfoAdvSize , aObjCoords )
      
aObj2Coords := {}
aAdv2Size	 := aClone(aObjSize[2])
aInfo2AdvSize := { aAdv2Size[2] , aAdv2Size[1] , aAdv2Size[4] , aAdv2Size[3] , 1 , 0 }					 
aAdd( aObj2Coords , { 000 , 000 , .T. , .T. } )
aAdd( aObj2Coords , { 000 , 000 , .T. , .T. } )
aObj2Size	 := MsObjSize( aInfo2AdvSize , aObj2Coords ,,.T.)

DEFINE FONT oFont1     NAME "Arial"    		SIZE 0,-11 BOLD
DEFINE FONT oFont2a    NAME "Arial"    		SIZE 0,-12
DEFINE FONT oFont2b    NAME "Courier New"   SIZE 0,-13 BOLD
DEFINE FONT oFont3     NAME "Arial"    		SIZE 0,-13 BOLD

DEFINE MSDIALOG oDlg TITLE STR0125 FROM aAdvSize[7],0 TO aAdvSize[6],aAdvSize[5] OF oMain PIXEL  
	
	// FUNCIONARIO
	@aObjSize[1,1],aObjSize[1,2] GROUP oGroup1 TO aObjSize[1,3],aObjSize[1,4] PROMPT OemToAnsi(STR0127) OF oDlg PIXEL
	oGroup1:oFont := oFont1	
	@aObjSize[1,1]+10,aObjSize[1,2]+5 Say cFil+" / "+cMat+" - "+cNome PIXEL FONT oFont3 COLOR CLR_BLUE

	// PARCELA
	@aObj2Size[1][1],aObj2Size[1][2] GROUP oGroup2 TO aObj2Size[1][3],aObj2Size[1][4] PROMPT OemToAnsi(STR0085) OF oDlg PIXEL
	oGroup2:oFont := oFont1	
	
	@aObj2Size[1][1]+10,aObj2Size[1][2]+5  Say oEmToAnsi(STR0128) PIXEL FONT oFont2a COLOR CLR_BLUE 	// Numero
	@aObj2Size[1][1]+10,aObj2Size[1][2]+37 Say aCols[n,nCpPAR+1]  PIXEL FONT oFont2b COLOR CLR_BLUE
	@aObj2Size[1][1]+20,aObj2Size[1][2]+5  Say OemToAnsi(STR0129) PIXEL FONT oFont2a COLOR CLR_BLUE	// Valor
	@aObj2Size[1][1]+20,aObj2Size[1][2]+37 Say aCols[n,nUsado+2]  PIXEL FONT oFont2b COLOR CLR_BLUE PICTURE '!@E 999,999.99'

	// FOLHA
	@aObj2Size[2][1],aObj2Size[2][2] GROUP oGroup3 TO aObj2Size[2][3],aObj2Size[2][4] PROMPT OemToAnsi(STR0130) OF oDlg PIXEL
	oGroup3:oFont := oFont1	

	@aObj2Size[2][1]+10,aObj2Size[2][2]+5 Say oEmToAnsi(STR0131) PIXEL FONT oFont2a COLOR CLR_BLUE   // Descontado
	@aObj2Size[2][1]+10,aObj2Size[2][2]+37 Say aCols[n,nUsado+3]  PIXEL FONT oFont2b COLOR CLR_BLUE PICTURE '!@E 999,999.99'
    @aObj2Size[2][1]+20,aObj2Size[2][2]+5 Say OemToAnsi(STR0132) PIXEL FONT oFont2a COLOR CLR_BLUE  // Pendente
	@aObj2Size[2][1]+20,aObj2Size[2][2]+37 Say nPendente 		  PIXEL FONT oFont2b COLOR CLR_BLUE PICTURE '!@E 999,999.99'
                                         
	bSet15	:= {|| nOpcao:= 1,oDlg:End()}
	bSet24	:= {|| oDlg:End()}
	
ACTIVATE MSDIALOG oDlg ON INIT EnchoiceBar(oDlg , bSet15 , bSet24) CENTERED

RestArea(aArea)

Return


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÉÍÍÍÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍËÍÍÍÍÍÍÑÍÍÍÍÍÍÍÍÍÍÍÍÍ»±±
±±ºPrograma  ³ MyAppend ºAutor  ³Microsiga           º Data ³  12-05-02   º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÊÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºDesc.     ³                                                            º±±
±±º          ³                                                            º±±
±±ÌÍÍÍÍÍÍÍÍÍÍØÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¹±±
±±ºUso       ³ AP6                                                        º±±
±±ÈÍÍÍÍÍÍÍÍÍÍÏÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍÍ¼±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function MyAppend(cAlias,cFile)

Local aStru, ni, uValue, nTam

USE &cFile ALIAS XXX SHARED NEW VIA __LocalDriver
DbGotop()                                 
aStru := DbStruct()
While !XXX->(Eof())
	RecLock(cAlias,.t.)
	For ni := 1 to Len(aStru)
	uValue := XXX->(FieldGet(ni))
	IF aStru[ni,2] == "N"
		ntam := aStru[ni,3] - IIF(aStru[ni,4] > 0,aStru[ni,4]+1,0)
		IF uValue > ((10 ** nTam) - (1/(10**aStru[ni,4])) )
			uValue := 0
		Endif
	Endif   
	(cAlias)->(FieldPut(FieldPos(aStru[ni,1]),uValue))
	Next  
	(cAlias)->(MsUnlock())
	XXX->(dbSkip())
End
DbSelectArea("XXX")
DbCloseArea()
DbSelectArea(cAlias)
Return( NIL )


/*
ÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜÜ
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
±±ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿±±
±±³Fun‡…o    ³ GP700ALT    ³ Autor ³Marcelo Silveira    ³ Data ³ 23/04/09 ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´±±
±±³Descri‡…o ³ Altera a linha do arquivo conforme na posicao e conteudo   ³±±
±±³          ³ definidos no arquivo de layout.                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³Parametros³ cTipo = H, D ou T (Header, Detalhe ou Trailler)            ³±±
±±³          ³ cLine = Linha que sera alterada                            ³±±
±±ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´±±
±±³ Uso      ³ gpem700                                                    ³±±
±±ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ±±
±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±±
ßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßßß*/
Static Function GP700ALT( cTipo, cLine )

	Local i         := 0
	Local nPos      := 0
	Local nPosAnt   := 0
	Local nPosIni   := 0
	Local nCount    := 0
	Local cNewLine  := cLine	
	Local nTamLine  := Len( cLine )
	Local lConteudo := .T.
	
	Private xConteudo
	
	For i := 1 To Len( aArqConfig )
		nPos := aScan( aArqConfig, {|x| x[1] == cTipo }, nCount+1 )
		If nPos > 0 .And. nPos # nPosAnt       
			lConteudo := fa150Orig( aArqConfig[nPos][4] )                                     
			If lConteudo
				nPosIni := aArqConfig[nPos][2]
				If nPosIni > 1
					cNewLine := SubStr( cNewLine, 1, nPosIni-1 )
					cNewLine += xConteudo + SubStr( cLine, aArqConfig[nPos][3]+1, nTamLine )
					nPosAnt  := nPos
				Else					
					cNewLine := xConteudo + SubStr( cLine, aArqConfig[nPos][3]+1, nTamLine )
					nPosAnt  := nPos					
				EndIf
			EndIf
		Else
			Exit
		EndIf		
		nCount  := nPos		
	Next

Return( cNewLine )


/*                                	
ÚÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÂÄÄÄÄÄÄÂÄÄÄÄÄÄÄÄÄÄ¿
³Fun‡„o    ³ MenuDef		³Autor³  Luiz Gustavo     ³ Data ³12/01/2007³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄ´
³Descri‡„o ³Isola opcoes de menu para que as opcoes da rotina possam    ³
³          ³ser lidas pelas bibliotecas Framework da Versao 9.12 .      ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Sintaxe   ³< Vide Parametros Formais >									³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Uso      ³GPEM040                                                     ³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³ Retorno  ³aRotina														³
ÃÄÄÄÄÄÄÄÄÄÄÅÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄ´
³Parametros³< Vide Parametros Formais >									³
ÀÄÄÄÄÄÄÄÄÄÄÁÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÄÙ*/   

Static Function MenuDef()

Local aRotina :=  {  { STR0031   , 'fManutTRB' , 0 , 3 } ,;  	//'Incluir'
					  { STR0032   , 'fManutTRB' , 0 , 4 } ,;   //'Alterar' 
     				  { STR0033   , 'fExcTRB'   , 0 , 4 } ,;  	//'Excluir'
     				  { STR0059   , 'fChamaProc', 0 , 6 } ,;  	//'Importar Dados'  
     				  { STR0060   , 'fChamaProc', 0 , 7 } }  	//'Gerar Remessa'  

Return aRotina
